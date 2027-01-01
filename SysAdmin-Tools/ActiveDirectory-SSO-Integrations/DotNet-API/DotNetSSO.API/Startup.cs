using DotNetSSO.API.Services;
using DotNetSSO.API.Middleware;

namespace DotNetSSO.API;

public sealed class Startup(IConfiguration configuration)
{
    public IConfiguration Configuration { get; } = configuration;
    public void ConfigureServices(IServiceCollection services)
    {
        services.AddControllers();
        services.AddSingleton<LdapService>();
        services.Configure<Microsoft.AspNetCore.Server.Kestrel.Core.KestrelServerOptions>(options =>
            options.Limits.MaxRequestBodySize = 8192);
    }
    public void Configure(IApplicationBuilder app)
    {
        app.Use(async (context, next) =>
        {
            context.Response.Headers.CacheControl = "no-store";
            await next();
        });
        app.UseRouting();
        app.UseMiddleware<AuthenticationMiddleware>();
        app.UseEndpoints(endpoints => endpoints.MapControllers());
    }
}
