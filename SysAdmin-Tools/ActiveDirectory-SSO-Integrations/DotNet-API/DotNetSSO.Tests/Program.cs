using DotNetSSO.API.Services;

static void Require(bool condition, string message)
{
    if (!condition) throw new InvalidOperationException(message);
}
Require(LdapService.ValidCredentials("alice@example.test", "fixture"), "UPN rejected");
Require(!LdapService.ValidCredentials("alice", ""), "Empty password accepted");
Require(!LdapService.ValidCredentials("DOMAIN\\alice", "fixture"), "Ambiguous name accepted");
Require(LdapService.UserFilter("a*)(x=*").Contains(@"a\2a\29\28x=\2a"), "Filter escaping failed");
Console.WriteLine("Credential and filter tests passed.");
