using System;
using System.Web;
using System.Web.Compilation;
using System.Web.Routing;

public class AshxRouteHandler : IRouteHandler
{
    private readonly string _virtualPath;

    public AshxRouteHandler(string virtualPath)
    {
        _virtualPath = virtualPath;
    }

    public IHttpHandler GetHttpHandler(RequestContext requestContext)
    {
        return (IHttpHandler)BuildManager.CreateInstanceFromVirtualPath(
            _virtualPath, typeof(IHttpHandler)
        );
    }
}
