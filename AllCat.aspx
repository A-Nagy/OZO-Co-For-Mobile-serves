<%@ Page Title="" Language="C#" MasterPageFile="~/Master2.master" AutoEventWireup="true" CodeFile="AllCat.aspx.cs" Inherits="AllCat" %>

<%@ Register src="WUC_All_Cat.ascx" tagname="WUC_All_Cat" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
    <uc1:WUC_All_Cat ID="WUC_All_Cat1" runat="server" />
    </form>
</asp:Content>

