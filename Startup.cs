using Microsoft.Owin;
using Owin;

[assembly: OwinStartupAttribute(typeof(EcommerceAgain.Startup))]
namespace EcommerceAgain
{
    public partial class Startup
    {
        public void Configuration(IAppBuilder app)
        {
            ConfigureAuth(app);
        }
    }
}
