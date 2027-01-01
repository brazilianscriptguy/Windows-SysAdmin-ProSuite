using System.DirectoryServices.Protocols;
using System.Net;
using System.Text.RegularExpressions;
using DotNetSSO.API.Models;

namespace DotNetSSO.API.Services;

public sealed class DirectoryUnavailableException(Exception inner) : Exception("Directory unavailable", inner) { }

public sealed class LdapService(IConfiguration configuration)
{
    private sealed record Settings(string Host, int Port, string BaseDn, string BindDn, string Password, int Timeout);
    private Settings LoadSettings()
    {
        string Get(string name, string key, string fallback = "") =>
            Environment.GetEnvironmentVariable(name) ?? configuration["LdapSettings:" + key] ?? fallback;
        var host = Get("LDAP_HOST", "Host", "gc01.ad.brazilianscriptguy.com");
        if (!Regex.IsMatch(host, @"^[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?)+$") ||
            IPAddress.TryParse(host, out _))
            throw new InvalidOperationException("LDAP_HOST must be a GC DNS FQDN");
        if (!int.TryParse(Get("LDAP_PORT", "Port", "3268"), out var port) || port is not (3268 or 3269) ||
            !int.TryParse(Get("LDAP_TIMEOUT", "Timeout", "5"), out var timeout) || timeout is < 1 or > 30)
            throw new InvalidOperationException("Invalid GC port or timeout");
        var bindDn = Environment.GetEnvironmentVariable("LDAP_BIND_DN") ?? "";
        var password = Environment.GetEnvironmentVariable("LDAP_PASSWORD") ?? "";
        if (string.IsNullOrWhiteSpace(bindDn) || string.IsNullOrWhiteSpace(password) || password.Contains('\0'))
            throw new InvalidOperationException("Missing service credentials");
        return new Settings(host, port, Get("LDAP_BASE_DN", "BaseDn"), bindDn, password, timeout);
    }
    public static bool ValidCredentials(string? username, string? password) =>
        username is { Length: > 0 and <= 254 } && password is { Length: > 0 and <= 1024 } &&
        username == username.Trim() && !username.Any(char.IsControl) && !username.Contains('\\') &&
        !password.Contains('\0') && (!username.Contains('@') || Regex.IsMatch(username, @"^[^@]+@[^@]+$"));

    public static string UserFilter(string username)
    {
        var escaped = username.Replace("\\", "\\5c").Replace("*", "\\2a").Replace("(", "\\28")
            .Replace(")", "\\29").Replace("\0", "\\00");
        var attribute = username.Contains('@') ? "userPrincipalName" : "sAMAccountName";
        return $"(&(objectCategory=person)(objectClass=user)({attribute}={escaped}))";
    }
    private static LdapConnection Open(Settings settings)
    {
        var connection = new LdapConnection(new LdapDirectoryIdentifier(settings.Host, settings.Port, true, false))
        {
            AuthType = AuthType.Basic,
            AutoBind = false,
            Timeout = TimeSpan.FromSeconds(settings.Timeout)
        };
        try
        {
            connection.SessionOptions.ProtocolVersion = 3;
            connection.SessionOptions.ReferralChasing = ReferralChasingOptions.None;
            connection.SessionOptions.AutoReconnect = false;
            // WinLDAP/Schannel uses Windows certificate trust. Never override the verifier.
            if (settings.Port == 3269) connection.SessionOptions.SecureSocketLayer = true;
            else connection.SessionOptions.StartTransportLayerSecurity(null);
            return connection;
        }
        catch { connection.Dispose(); throw; }
    }
    public UserModel? AuthenticateUser(string? username, string? password)
    {
        if (!ValidCredentials(username, password)) return null;
        try
        {
            var settings = LoadSettings();
            string dn;
            UserModel profile;
            using (var lookup = Open(settings))
            {
                lookup.Bind(new NetworkCredential(settings.BindDn, settings.Password));
                var query = new SearchRequest(settings.BaseDn, UserFilter(username!), SearchScope.Subtree,
                    "sAMAccountName", "userPrincipalName", "displayName", "mail")
                {
                    Aliases = DereferenceAlias.Never,
                    SizeLimit = 2,
                    TimeLimit = TimeSpan.FromSeconds(settings.Timeout)
                };
                var result = (SearchResponse)lookup.SendRequest(query);
                if (result.ResultCode != ResultCode.Success || result.References.Count != 0 || result.Entries.Count != 1)
                    return null;
                var entry = result.Entries[0];
                string Field(string name) => entry.Attributes[name]?.Count > 0
                    ? entry.Attributes[name]![0]?.ToString() ?? "" : "";
                dn = entry.DistinguishedName;
                profile = new UserModel(Field("sAMAccountName"), Field("userPrincipalName"), Field("displayName"), Field("mail"));
                if (string.IsNullOrEmpty(dn) || string.IsNullOrEmpty(profile.Username)) return null;
            }
            using var user = Open(settings);
            try { user.Bind(new NetworkCredential(dn, password!)); return profile; }
            catch (LdapException exception) when (exception.ErrorCode == 49) { return null; }
        }
        catch (DirectoryOperationException exception) when (exception.Response?.ResultCode == ResultCode.SizeLimitExceeded)
        { return null; }
        catch (Exception exception) when (exception is LdapException or DirectoryOperationException or InvalidOperationException or PlatformNotSupportedException)
        { throw new DirectoryUnavailableException(exception); }
    }
}
