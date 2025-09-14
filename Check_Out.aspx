<%@ Page Title="" Language="C#" MasterPageFile="~/Master2.master" AutoEventWireup="true" CodeFile="Check_Out.aspx.cs" Inherits="Check_Out" %>

<%@ Register src="WUC_Check_Out.ascx" tagname="WUC_Check_Out" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
    <uc1:WUC_Check_Out ID="WUC_Check_Out1" runat="server" />
    </form>
</asp:Content>

