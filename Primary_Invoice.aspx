<%@ Page Title="" Language="C#" MasterPageFile="~/AMF/MasterPage.master" AutoEventWireup="true" CodeFile="Primary_Invoice.aspx.cs" Inherits="Primary_Invoice" %>

<%@ Register src="WUC_Primary_Invoice.ascx" tagname="WUC_Primary_Invoice" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <uc1:WUC_Primary_Invoice ID="WUC_Primary_Invoice1" runat="server" />
</asp:Content>

