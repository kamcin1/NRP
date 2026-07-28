<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PayMellat.aspx.cs" Inherits="PayMellat" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>
        .m2 {
            margin: 200px
        }
    </style>
</head>
<body>
    <form id="form_main" runat="server">
        <div>
            <asp:TextBox ID="txtAmount" runat="server" Text="10000" CssClass="m2" />
            <asp:Button ID="btnPay" runat="server" Text="Pay" OnClick="btnPay_Click" />
            <asp:Literal ID="litMsg" runat="server" />
        </div>
    </form>
</body>
</html>
