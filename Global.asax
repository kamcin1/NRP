<%@ Application Language="C#" %>
<%@ Import Namespace="System.Web.Routing" %>

<script RunAt="server">

    void Application_Start(object sender, EventArgs e)
    {
        RegisterRoutes(RouteTable.Routes);
    }

    static void RegisterRoutes(RouteCollection routes)
    {

        routes.MapPageRoute("menu", "menu", "~/test.aspx");
        // image/{id} -> /Lipar/image.ashx (اگر مشکلی دیدید، باید RouteHandler سفارشی بدهیم)
        routes.Add("image_noid",
              new Route("image", new AshxRouteHandler("~/Lipar/image.ashx"))
          );

        routes.Add("image_withid",
            new Route("image/{id}", new RouteValueDictionary { { "id", "0" } },
                new AshxRouteHandler("~/Lipar/image.ashx"))
        );

        // /lipar/api/* -> /lipar/Api.aspx
        routes.MapPageRoute("lipar_api", "lipar/api/{*aps}", "~/lipar/Api.aspx", true,
            new RouteValueDictionary { { "aps", "" } });
        routes.MapPageRoute("Hotel_list", "hl/{id}", "~/Hotel.aspx", true,
                 new RouteValueDictionary {
                                        { "id", "0" }
                 });
        routes.MapPageRoute("Hotel_det", "hs/{id}", "~/Hotels.aspx", true,
                 new RouteValueDictionary {
                                        { "id", "0" }
                 });
    }

    void Application_Error(object sender, EventArgs e)
    {
        Exception ex = Server.GetLastError();
        // اینجا اگر خواستید لاگ کنید
        // سپس تصمیم بگیرید ClearError لازم هست یا نه
    }

</script>
