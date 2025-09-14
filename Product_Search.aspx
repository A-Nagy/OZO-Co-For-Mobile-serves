<%@ Page Title="" Language="C#" MasterPageFile="~/Master2.master" AutoEventWireup="true" CodeFile="Product_Search.aspx.cs" Inherits="Product_Search" %>

<%@ Register src="WUC_Search.ascx" tagname="WUC_Search" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
    <uc1:WUC_Search ID="WUC_Search1" runat="server" />
    </form>
</asp:Content>

