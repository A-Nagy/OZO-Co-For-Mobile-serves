<%@ Page Title="" Language="C#" MasterPageFile="~/Master2.master" AutoEventWireup="true" CodeFile="Accessories.aspx.cs" Inherits="Accessories" %>

<%@ Register src="WUC_Accessories.ascx" tagname="WUC_Accessories" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
    <uc1:WUC_Accessories ID="WUC_Accessories1" runat="server" />
    </form>
</asp:Content>

