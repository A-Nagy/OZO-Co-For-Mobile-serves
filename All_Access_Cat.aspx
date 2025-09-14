<%@ Page Title="" Language="C#" MasterPageFile="~/Master2.master" AutoEventWireup="true" CodeFile="All_Access_Cat.aspx.cs" Inherits="All_Access_Cat" %>

<%@ Register src="WUC_Access_Cat.ascx" tagname="WUC_Access_Cat" tagprefix="uc1" %>
<%@ Register src="WUC_All_Access_Cat.ascx" tagname="WUC_All_Access_Cat" tagprefix="uc2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
    <uc2:WUC_All_Access_Cat ID="WUC_All_Access_Cat1" runat="server" />
    </form>
</asp:Content>

