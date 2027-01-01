using System.Net.Http.Headers;
using System.Text;
using DotNetSSO.API.Services;

namespace DotNetSSO.API.Middleware;

public sealed class AuthenticationMiddleware(RequestDelegate next)
{
    public async Task Invoke(HttpContext context, LdapService ldap)
    {
        if (!HttpMethods.IsGet(context.Request.Method) ||
            !(context.Request.Path.StartsWithSegments("/api/user") || context.Request.Path.StartsWithSegments("/api/users")))
        { await next(context); return; }
        var header = context.Request.Headers.Authorization.ToString();
        string? username = null, password = null;
        try
        {
            if (header.Length <= 4096 && AuthenticationHeaderValue.TryParse(header, out var auth) &&
                auth.Scheme.Equals("Basic", StringComparison.OrdinalIgnoreCase) && auth.Parameter is not null)
            {
                var decoded = new UTF8Encoding(false, true).GetString(Convert.FromBase64String(auth.Parameter));
                var index = decoded.IndexOf(':');
                if (index > 0) { username = decoded[..index]; password = decoded[(index + 1)..]; }
            }
        }
        catch (Exception ex) when (ex is FormatException or DecoderFallbackException) { }
        if (!LdapService.ValidCredentials(username, password))
        {
            context.Response.StatusCode = 401;
            context.Response.Headers.WWWAuthenticate = "Basic realm=\"Active Directory\", charset=\"UTF-8\"";
            await context.Response.WriteAsJsonAsync(new { error = "Authentication required" });
            return;
        }
        try
        {
            var profile = ldap.AuthenticateUser(username, password);
            if (profile is null)
            {
                context.Response.StatusCode = 401;
                await context.Response.WriteAsJsonAsync(new { error = "Authentication failed" });
                return;
            }
            context.Items["LdapUser"] = profile;
            context.Items["LdapLogin"] = username;
        }
        catch (DirectoryUnavailableException)
        {
            context.Response.StatusCode = 503;
            await context.Response.WriteAsJsonAsync(new { error = "Directory unavailable" });
            return;
        }
        await next(context);
    }
}
