<%@ Page Title="" Language="C#" MasterPageFile="~/Master2.master" AutoEventWireup="true" CodeFile="All_Used.aspx.cs" Inherits="All_Used" %>

<%@ Register src="WUC_All_Used.ascx" tagname="WUC_All_Used" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
    <uc1:WUC_All_Used ID="WUC_All_Used1" runat="server" />
    </form>
</asp:Content>

