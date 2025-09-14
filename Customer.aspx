<%@ Page Title="" Language="C#" MasterPageFile="~/AMF/MasterPage.master" AutoEventWireup="true" CodeFile="Customer.aspx.cs" Inherits="Customer" %>

<%@ Register src="WUCCustomer.ascx" tagname="WUCCustomer" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <uc1:WUCCustomer ID="WUCCustomer1" runat="server" />
</asp:Content>

