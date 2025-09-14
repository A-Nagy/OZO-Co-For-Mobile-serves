<%@ Page Title="" Language="C#" MasterPageFile="~/AMF/MasterPage.master" AutoEventWireup="true" CodeFile="Fainaly_Invoice.aspx.cs" Inherits="Fainaly_Invoice" %>

<%@ Register src="WUC_Invoice.ascx" tagname="WUC_Invoice" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <uc1:WUC_Invoice ID="WUC_Invoice1" runat="server" />
</asp:Content>

