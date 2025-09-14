<%@ Page Title="" Language="C#" MasterPageFile="~/AMF/MasterPage.master" AutoEventWireup="true" CodeFile="Main_Process.aspx.cs" Inherits="Main_Process" %>

<%@ Register src="WUCMain_Details.ascx" tagname="WUCMain_Details" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <uc1:WUCMain_Details ID="WUCMain_Details1" runat="server" />
</asp:Content>

