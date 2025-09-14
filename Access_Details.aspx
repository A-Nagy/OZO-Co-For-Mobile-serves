<%@ Page Title="" Language="C#" MasterPageFile="~/Master2.master" AutoEventWireup="true" CodeFile="Access_Details.aspx.cs" Inherits="Access_Details" %>

<%@ Register src="WUC_Access_Details.ascx" tagname="WUC_Access_Details" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
    <uc1:WUC_Access_Details ID="WUC_Access_Details1" runat="server" />
    </form>
</asp:Content>

