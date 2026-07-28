using System;
using System.IO;
using System.Net;
using System.Text;
using System.Configuration;

public partial class Lipar_Api : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
         Response.ContentType = "application/json; charset=utf-8";
        Response.CacheControl = "no-cache";

        try
        {
            // اگر می‌خواهید فقط از داخل سرور باشد:
            bool localOnly = ToBool(ConfigurationManager.AppSettings["Proxy_LocalOnly"], false);
            if (localOnly && !IsLocalRequest())
            {
                WriteError("forbidden (local only)", 403);
                return;
            }

            ProcessSync();
        }
        catch (Exception ex)
        {
            WriteError(ex.Message, 500);
        }

        Response.End();
    }

    private void ProcessSync()
    {
        // Body
        string body;
        using (var sr = new StreamReader(Request.InputStream))
            body = sr.ReadToEnd();

        // endpoint (از Route یا QueryString)
        string endpoint = Convert.ToString(Page.RouteData.Values["aps"]);
        if (string.IsNullOrEmpty(endpoint))
            endpoint = Request.QueryString["aps"];
        endpoint = (endpoint ?? "").Trim().TrimStart('/');

        if (string.IsNullOrEmpty(endpoint))
        {
            WriteError("endpoint not provided");
            return;
        }

        // IP واقعی (اگر پشت پروکسی هستید)
        var xff = Request.ServerVariables["HTTP_X_FORWARDED_FOR"];
        var realIp = !string.IsNullOrEmpty(xff) ? xff.Split(',')[0].Trim() : Request.UserHostAddress;

        // Config
        string api_key = ConfigurationManager.AppSettings["Api_Key"];
        string baseUrl = ConfigurationManager.AppSettings["Api_Url"];   // مثلا http://127.0.0.1
        string port = ConfigurationManager.AppSettings["Api_Port"];     // مثلا 3000

        if (string.IsNullOrEmpty(baseUrl) || string.IsNullOrEmpty(port))
        {
            WriteError("Api_Url/Api_Port not configured");
            return;
        }

        string url = baseUrl.TrimEnd('/') + ":" + port + "/" + endpoint;

        // Proxy POST -> Node
        var req = (HttpWebRequest)WebRequest.Create(url);
        req.Method = "POST";
        req.ContentType = "application/json; charset=utf-8";
        req.Accept = "application/json";
        req.Timeout = 30000;         // 30s
        req.ReadWriteTimeout = 30000;

        // Headers
        if (!string.IsNullOrEmpty(api_key))
            req.Headers["x-api-key"] = api_key;

        req.Headers["x-api-ip"] = "0";
        // اگر می‌خواهید IP واقعی را بفرستید:
        // req.Headers["X-Forwarded-For"] = realIp;
        // req.Headers["X-Real-IP"] = realIp;

        // Write body
        var bytes = Encoding.UTF8.GetBytes(body ?? "");
        req.ContentLength = bytes.Length;
        using (var stream = req.GetRequestStream())
            stream.Write(bytes, 0, bytes.Length);

        // Read response
        try
        {
            using (var resp = (HttpWebResponse)req.GetResponse())
            using (var rs = resp.GetResponseStream())
            using (var reader = new StreamReader(rs))
            {
                Response.StatusCode = (int)resp.StatusCode;
                Response.Write(reader.ReadToEnd());
            }
        }
        catch (WebException wex)
        {
            // اگر Node خطا برگرداند، پاسخ را هم بخوانیم
            var resp = wex.Response as HttpWebResponse;
            if (resp != null)
            {
                using (var rs = resp.GetResponseStream())
                using (var reader = new StreamReader(rs))
                {
                    Response.StatusCode = (int)resp.StatusCode;
                    Response.Write(reader.ReadToEnd());
                }
                return;
            }

            WriteError(wex.Message);
        }
    }
 private bool ToBool(string v, bool def)
    {
        if (string.IsNullOrEmpty(v)) return def;
        v = v.Trim().ToLower();
        if (v == "1" || v == "true" || v == "yes") return true;
        if (v == "0" || v == "false" || v == "no") return false;
        return def;
    }
    private void WriteError(string msg)
    {
        Response.StatusCode = 500;
        // Escape ساده برای JSON
        msg = (msg ?? "").Replace("\\", "\\\\").Replace("\"", "\\\"");
        Response.Write("{\"success\":false,\"error\":\"" + msg + "\"}");
    }
	private bool IsLocalRequest()
    {
        // مطمئن‌ترین حالت
        if (Request.IsLocal) return true;

        // برخی محیط‌ها IsLocal درست عمل نمی‌کند، پس IP را هم چک می‌کنیم:
        string ip = Request.UserHostAddress ?? "";

        // بهتر است REMOTE_ADDR را هم لحاظ کنید
        string remoteAddr = Request.ServerVariables["REMOTE_ADDR"] ?? "";
        if (!string.IsNullOrEmpty(remoteAddr)) ip = remoteAddr;

        if (ip == "127.0.0.1") return true; // IPv4 loopback
        if (ip == "::1") return true;       // IPv6 loopback

        return false;
    }
	 private void WriteError(string msg, int statusCode)
    {
        Response.StatusCode = statusCode;
        msg = (msg ?? "").Replace("\\", "\\\\").Replace("\"", "\\\"");
        Response.Write("{\"success\":false,\"error\":\"" + msg + "\"}");
    }
}
