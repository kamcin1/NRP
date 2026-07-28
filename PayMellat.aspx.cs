using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;


using ir.shaparak.bpm;
public partial class PayMellat : System.Web.UI.Page
{

    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnPay_Click(object sender, EventArgs e)
    {
        MellatGateway.EnsureTls12();

        long amount;
        if (!long.TryParse(txtAmount.Text, out amount) || amount <= 0)
        {
            litMsg.Text = "<div style='color:red'>مبلغ نامعتبر است.</div>";
            return;
        }

        MellatGateway gw = new MellatGateway();

        long orderId = MellatGateway.NewOrderId();
        string callbackUrl = MellatGateway.BuildCallbackUrl(Request, "~/MellatCallback.aspx");

        DateTime now = DateTime.Now;
        string localDate = now.ToString("yyyyMMdd");
        string localTime = now.ToString("HHmmss");

        string additionalData = "TEST";

        // طبق امضای جدید:
        long payerId = 0;
        string mobileNo = ""; // اگر دارید: "09xxxxxxxxx"

        try
        {
            string result = gw.PayRequestBasic(
                orderId, amount, localDate, localTime,
                additionalData, callbackUrl,
                payerId, mobileNo
            );

            string[] parts = MellatGateway.SplitResult(result);

            int rc;
            int resCode = (parts.Length > 0 && int.TryParse(parts[0].Trim(), out rc)) ? rc : -999;

            if (resCode != 0 || parts.Length < 2)
            {
                litMsg.Text = "<div style='color:red'>bpPayRequest Failed. ResCode=" + resCode +
                              " Raw=" + HttpUtility.HtmlEncode(result) + "</div>";
                return;
            }

            string refId = parts[1].Trim();

            string html = gw.CreatePostFormHtml(refId);

            Response.Clear();
            Response.ContentType = "text/html; charset=utf-8";
            Response.Write(html);
            Response.End();
        }
        catch (Exception ex)
        {
            litMsg.Text = "<div style='color:red'>Error: " + HttpUtility.HtmlEncode(ex.Message) + "</div>";
        }
    }
}