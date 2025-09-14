<%@ Page Title="" Language="C#" MasterPageFile="~/AMF/MasterPage.master" AutoEventWireup="true" CodeFile="MainAdmin.aspx.cs" Inherits="MainAdmin" %>

<%@ Register src="WUCMainAdmin.ascx" tagname="WUCMainAdmin" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <uc1:WUCMainAdmin ID="WUCMainAdmin1" runat="server" />
</asp:Content>

