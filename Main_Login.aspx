<%@ Page Title="" Language="C#" MasterPageFile="~/Master2.master" AutoEventWireup="true" CodeFile="Main_Login.aspx.cs" Inherits="Main_Login" %>

<%@ Register src="WUCMainLogin.ascx" tagname="WUCMainLogin" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
    <uc1:WUCMainLogin ID="WUCMainLogin1" runat="server" />
    </form>
</asp:Content>

