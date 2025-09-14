<%@ Page Title="" Language="C#" MasterPageFile="~/Master2.master" AutoEventWireup="true" CodeFile="Allproduct.aspx.cs" Inherits="Allproduct" %>

<%@ Register src="WUCAllProduct.ascx" tagname="WUCAllProduct" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
    <uc1:WUCAllProduct ID="WUCAllProduct1" runat="server" />
    </form>
</asp:Content>

