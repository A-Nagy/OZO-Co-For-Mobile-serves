<%@ Page Title="" Language="C#" MasterPageFile="~/Master2.master" AutoEventWireup="true" CodeFile="Main_Report.aspx.cs" Inherits="Main_Report" %>

<%@ Register src="WUC_Main_Report.ascx" tagname="WUC_Main_Report" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
    <uc1:WUC_Main_Report ID="WUC_Main_Report1" runat="server" />
    </form>
</asp:Content>

