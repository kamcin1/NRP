<%@ Page Title="" Language="C#" MasterPageFile="~/Nrp_m_o.master" AutoEventWireup="true" CodeFile="PayMellat.aspx.cs" Inherits="PayMellat" %>

<asp:Content ID="Content_head" ContentPlaceHolderID="head" runat="Server">
    <style >
        .m2{
            margin :200px
        }
    </style>
</asp:Content>
<asp:Content ID="Content_body" ContentPlaceHolderID="CPH_Body" runat="Server">
    <asp:textbox id="txtAmount" runat="server" text="10000" CssClass ="m2" />
    <asp:button id="btnPay" runat="server" text="Pay" onclick="btnPay_Click" />
    <asp:literal id="litMsg" runat="server" />
</asp:Content>
<asp:Content ID="Content_js" ContentPlaceHolderID="CPH_js" runat="Server">
</asp:Content>

