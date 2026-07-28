
using ir.shaparak.bpm;

using System;
using System.Configuration;
using System.Net;
using System.Web;

public class MellatGateway
{
    public long TerminalId;
    public string UserName;
    public string Password;
    public string StartPayUrl;

    public MellatGateway()
    {
        TerminalId = long.Parse(ConfigurationManager.AppSettings["Mellat_TerminalId"]);
        UserName = ConfigurationManager.AppSettings["Mellat_UserName"];
        Password = ConfigurationManager.AppSettings["Mellat_Password"];
        StartPayUrl = ConfigurationManager.AppSettings["Mellat_StartPayUrl"];
    }

    public static void EnsureTls12()
    {
        // TLS 1.2 = 3072 (برای پروژه‌های قدیمی)
        try
        {
            ServicePointManager.SecurityProtocol =
                ServicePointManager.SecurityProtocol | (SecurityProtocolType)3072;
        }
        catch { }
    }

    public static string[] SplitResult(string raw)
    {
        return (raw ?? "").Split(',');
    }

    public static string BuildCallbackUrl(HttpRequest req, string relativePath)
    {
        string abs = VirtualPathUtility.ToAbsolute(relativePath);
        return req.Url.Scheme + "://" + req.Url.Authority + abs;
    }

    public static long NewOrderId()
    {
        // یکتا (برای تست)
        return long.Parse(DateTime.Now.ToString("yyyyMMddHHmmssfff"));
    }

    public string CreatePostFormHtml(string refId)
    {
        return
            "<form id='mellatForm' method='post' action='" + HttpUtility.HtmlEncode(StartPayUrl) + "'>" +
            "<input type='hidden' name='RefId' value='" + HttpUtility.HtmlEncode(refId) + "' />" +
            "</form>" +
            "<script>document.getElementById('mellatForm').submit();</script>";
    }

    // ====== مهم: Namespace سرویس را مطابق پروژه خودتان تنظیم کنید ======
    private PaymentGatewayImplService NewClient()
    {
        return new PaymentGatewayImplService();
    }
    // ===============================================================

    // نسخه‌ای که امضای جدید سرویس را پوشش می‌دهد (مطابق tooltip شما)
    public string PayRequest(
        long orderId,
        long amount,
        string localDate,
        string localTime,
        string additionalData,
        string callbackUrl,
        string payerId,
        string mobileNo,
        string encPan,
        string panHiddenMode,
        string cartItem,
        string enc
    )
    {
        var client = NewClient();

        // امضای سرویس شما:
        // bpPayRequest(long terminalId, string userName, string userPassword, long orderId, long amount,
        //             string localDate, string localTime, string additionalData, string callBackUrl,
        //             string payerId, string mobileNo, string encPan, string panHiddenMode,
        //             string cartItem, string enc)
        return client.bpPayRequest(
            TerminalId, UserName, Password,
            orderId, amount,
            localDate, localTime,
            additionalData, callbackUrl,
            payerId, mobileNo,
            encPan, panHiddenMode,
            cartItem, enc
        );
    }

    // یک overload ساده برای استفاده راحت‌تر (C#5 سازگار)
    public string PayRequestBasic(
        long orderId,
        long amount,
        string localDate,
        string localTime,
        string additionalData,
        string callbackUrl,
        long payerId,
        string mobileNo
    )
    {
        // مقادیر پیش‌فرض امن/خالی برای پارامترهای اضافی
        string payerIdStr = payerId.ToString();
        string encPan = "";
        string panHiddenMode = ""; // اگر بانک مقدار خاص خواست (مثلاً "0") همینجا بگذارید
        string cartItem = "";
        string enc = "";

        return PayRequest(
            orderId, amount, localDate, localTime,
            additionalData, callbackUrl,
            payerIdStr, mobileNo,
            encPan, panHiddenMode,
            cartItem, enc
        );
    }

    public string VerifyRequest(long orderId, long saleOrderId, long saleReferenceId)
    {
        var client = NewClient();
        return client.bpVerifyRequest(
            TerminalId, UserName, Password,
            orderId, saleOrderId, saleReferenceId
        );
    }

    public string SettleRequest(long orderId, long saleOrderId, long saleReferenceId)
    {
        var client = NewClient();
        return client.bpSettleRequest(
            TerminalId, UserName, Password,
            orderId, saleOrderId, saleReferenceId
        );
    }
}
