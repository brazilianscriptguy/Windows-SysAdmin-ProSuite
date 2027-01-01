using Microsoft.AspNetCore.Mvc;
using DotNetSSO.API.Services;

namespace DotNetSSO.API.Controllers;

[ApiController]
[Route("api/auth")]
public sealed class AuthController(LdapService ldapService) : ControllerBase
{
    [HttpPost("login")]
    public IActionResult Login([FromBody] LoginRequest request)
    {
        if (!LdapService.ValidCredentials(request.Username, request.Password))
            return BadRequest(new { error = "Invalid or missing credentials" });
        try
        {
            var profile = ldapService.AuthenticateUser(request.Username, request.Password);
            return profile is null ? Unauthorized(new { error = "Authentication failed" })
                : Ok(new { message = "Authentication successful", user = profile });
        }
        catch (DirectoryUnavailableException) { return StatusCode(503, new { error = "Directory unavailable" }); }
    }
}

public sealed record LoginRequest(string? Username, string? Password);
