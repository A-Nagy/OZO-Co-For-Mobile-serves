<%@ Page Title="" Language="C#" MasterPageFile="~/Master2.master" AutoEventWireup="true" CodeFile="Search_In_Membar.aspx.cs" Inherits="Search_In_Membar" %>

<%@ Register src="WUC_SearchInMembar.ascx" tagname="WUC_SearchInMembar" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
    <uc1:WUC_SearchInMembar ID="WUC_SearchInMembar1" runat="server" />
    </form>
</asp:Content>

