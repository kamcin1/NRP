<%@ WebHandler Language="C#" Class="Image" %>

using System;
using System.Configuration;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Threading.Tasks;
using System.Web;

public class Image : HttpTaskAsyncHandler
{
    private static readonly HttpClient client = new HttpClient();

    public override async Task ProcessRequestAsync(HttpContext context)
    {
        context.Response.BufferOutput = false;
        var baseUrl = (ConfigurationManager.AppSettings["Api_Url"] ?? "").TrimEnd('/');
        if (string.IsNullOrEmpty(baseUrl))
        {
            context.Response.StatusCode = 500;
            context.Response.Write("Image_Url not configured");
            return;
        }
        var req = context.Request;
        var res = context.Response;
        var action = (req["action"] ?? "get").ToLowerInvariant();
        var type = (req["type"] ?? "7581").ToLowerInvariant();
        try
        {
            // فهرست تصاویر: GET /ImagesProxy.ashx  یا  GET /ImagesProxy.ashx?action=list
            if (req.HttpMethod == "GET" && (action == string.Empty || action == "list"))
            {
                var nodeUrl = baseUrl + ":" + type + "/api/images";
                using (var nodeResp = await client.GetAsync(nodeUrl, HttpCompletionOption.ResponseHeadersRead))
                {
                    res.StatusCode = (int)nodeResp.StatusCode;
                    res.ContentType = nodeResp.Content.Headers.ContentType.ToString() ?? "application/json";
                    await nodeResp.Content.CopyToAsync(res.OutputStream);
                }
                return;
            }

            // متادیتا: GET /ImagesProxy.ashx?action=meta&name=photo.jpg
            if (req.HttpMethod == "GET" && action == "meta")
            {
                var name = req["name"]; if (string.IsNullOrEmpty(name)) { res.StatusCode = 400; res.Write("name required"); return; }
                var nodeUrl = baseUrl + ":" + type + "/api/images/" + Uri.EscapeDataString(name) + "/meta";
                using (var nodeResp = await client.GetAsync(nodeUrl, HttpCompletionOption.ResponseHeadersRead))
                {
                    res.StatusCode = (int)nodeResp.StatusCode;
                    res.ContentType = nodeResp.Content.Headers.ContentType.ToString() ?? "application/json";
                    await nodeResp.Content.CopyToAsync(res.OutputStream);
                }
                return;
            }

            // دریافت فایل: GET /ImagesProxy.ashx?action=get&name=photo.jpg
            if (req.HttpMethod == "GET" && action == "get")
            {
                var name = req["name"]; if (string.IsNullOrEmpty(name)) { res.StatusCode = 400; res.Write("name required"); return; }
                var nodeUrl = baseUrl + ":" + type + "/api/images/" + Uri.EscapeDataString(name);
                using (var nodeResp = await client.GetAsync(nodeUrl, HttpCompletionOption.ResponseHeadersRead))
                {
                    res.StatusCode = (int)nodeResp.StatusCode;
                    res.ContentType = nodeResp.Content.Headers.ContentType.ToString() ?? "application/octet-stream";
                    var cd = nodeResp.Content.Headers.ContentDisposition;
                    if (cd != null) res.AddHeader("Content-Disposition", cd.ToString());
                    await nodeResp.Content.CopyToAsync(res.OutputStream);
                }
                return;
            }
            // آپلود: POST /ImagesProxy.ashx  (form-data: file=<FILE>)
            if (req.HttpMethod == "POST")
            {
                if (req.Files.Count == 0) { res.StatusCode = 400; res.Write("file required"); return; }
                var file = req.Files[0];
                using (var content = new MultipartFormDataContent())
                {
                    var streamContent = new StreamContent(file.InputStream);
                    if (!string.IsNullOrEmpty(file.ContentType))
                        streamContent.Headers.ContentType = new MediaTypeHeaderValue(file.ContentType);
                    content.Add(streamContent, "\"file\"", "\"" + file.FileName + "");

                    var nodeUrl = baseUrl + ":" + type + "/api/images";
                    using (var nodeResp = await client.PostAsync(nodeUrl, content))
                    {
                        res.StatusCode = (int)nodeResp.StatusCode;
                        res.ContentType = nodeResp.Content.Headers.ContentType.ToString() ?? "application/json";
                        await nodeResp.Content.CopyToAsync(res.OutputStream);
                    }
                }
                return;
            }

            // حذف: DELETE /ImagesProxy.ashx?name=photo.jpg
            if (req.HttpMethod == "DELETE")
            {
                var name = req["name"]; if (string.IsNullOrEmpty(name)) { res.StatusCode = 400; res.Write("name required"); return; }
                var nodeUrl = baseUrl + "/api/images/" + Uri.EscapeDataString(name);
                using (var nodeResp = await client.DeleteAsync(nodeUrl))
                {
                    res.StatusCode = (int)nodeResp.StatusCode;
                    res.ContentType = nodeResp.Content.Headers.ContentType.ToString() ?? "application/json";
                    await nodeResp.Content.CopyToAsync(res.OutputStream);
                }
                return;
            }

            res.StatusCode = 405; // Method Not Allowed
            res.Write("Method/Action not supported");
        }
        catch (Exception ex)
        {
            res.StatusCode = 502; // Bad Gateway
            res.Write("Upstream error: " + ex.Message);
        }
    }

    public override bool IsReusable { get { return true; } }
}