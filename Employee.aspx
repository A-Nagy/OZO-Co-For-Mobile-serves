<%@ Page Title="" Language="C#" MasterPageFile="~/AMF/MasterPage.master" AutoEventWireup="true" CodeFile="Employee.aspx.cs" Inherits="Employee" %>

<%@ Register src="WUCEmployee.ascx" tagname="WUCEmployee" tagprefix="uc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <uc1:WUCEmployee ID="WUCEmployee1" runat="server" />
</asp:Content>

