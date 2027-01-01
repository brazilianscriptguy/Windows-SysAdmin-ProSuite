using Microsoft.AspNetCore.Mvc;
using DotNetSSO.API.Models;

namespace DotNetSSO.API.Controllers;

[ApiController]
[Route("api/user")]
[Route("api/users")]
public sealed class UserController : ControllerBase
{
    [HttpGet("{username}")]
    public IActionResult GetUser(string username)
    {
        if (HttpContext.Items["LdapUser"] is not UserModel profile || HttpContext.Items["LdapLogin"] is not string login)
            return Unauthorized(new { error = "Authentication required" });
        if (!string.Equals(username, login, StringComparison.OrdinalIgnoreCase) &&
            !string.Equals(username, profile.Upn, StringComparison.OrdinalIgnoreCase))
            return StatusCode(403, new { error = "Forbidden" });
        return Ok(new { user = profile });
    }
}
