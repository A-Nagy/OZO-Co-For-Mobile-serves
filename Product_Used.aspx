<%@ Page Title="" Language="C#" MasterPageFile="~/Master2.master" AutoEventWireup="true" CodeFile="Product_Used.aspx.cs" Inherits="Product_Used" %>

<%@ Register src="WUC_Used_Pro.ascx" tagname="WUC_Used_Pro" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
    <uc1:WUC_Used_Pro ID="WUC_Used_Pro1" runat="server" />
    </form>
</asp:Content>

