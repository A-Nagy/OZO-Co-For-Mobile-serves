<%@ Page Title="" Language="C#" MasterPageFile="~/Master2.master" AutoEventWireup="true" CodeFile="All_Accessories.aspx.cs" Inherits="All_Accessories" %>

<%@ Register src="WUC_All_Access.ascx" tagname="WUC_All_Access" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
    <uc1:WUC_All_Access ID="WUC_All_Access1" runat="server" />
    </form>
</asp:Content>

