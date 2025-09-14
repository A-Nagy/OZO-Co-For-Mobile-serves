<%@ Page Title="" Language="C#" MasterPageFile="~/Master2.master" AutoEventWireup="true" CodeFile="Report_View.aspx.cs" Inherits="Report_View" %>

<%@ Register src="WUC_Report_View.ascx" tagname="WUC_Report_View" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
    <uc1:WUC_Report_View ID="WUC_Report_View1" runat="server" />
    </form>
</asp:Content>

