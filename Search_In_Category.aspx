<%@ Page Title="" Language="C#" MasterPageFile="~/Master2.master" AutoEventWireup="true" CodeFile="Search_In_Category.aspx.cs" Inherits="Search_In_Category" %>

<%@ Register src="WUC_Search_In_Category.ascx" tagname="WUC_Search_In_Category" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
    <uc1:WUC_Search_In_Category ID="WUC_Search_In_Category1" runat="server" />
    </form>
</asp:Content>

