<%@ Page Title="" Language="C#" MasterPageFile="~/Master2.master" AutoEventWireup="true" CodeFile="Pro_Details.aspx.cs" Inherits="Pro_Details" %>

<%@ Register src="WUC_Prod_Details.ascx" tagname="WUC_Prod_Details" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
    <uc1:WUC_Prod_Details ID="WUC_Prod_Details1" runat="server" />
    </form>
</asp:Content>

