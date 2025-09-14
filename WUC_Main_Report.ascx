<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_Main_Report.ascx.cs" Inherits="WUC_Main_Report" %>
<style type="text/css">
    .style1
    {
        text-align: center;
        height: 102px;
    }
    .style2
    {
        text-align: left;
        width: 314px;
    }
    .style3
    {
        text-align: right;
        width: 72px;
    }
</style>
<center>
<table align="center" style="height: 363px; width: 686px; margin-left: 273px">
    <tr>
        <td class="style1" colspan="2">
            <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="XX-Large" Text="Maintenance Report Screen"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style2">
            <asp:Label ID="Label4" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Customer Name :"></asp:Label>
        </td>
        <td class="style3">
            <asp:Label ID="lbl_Cust_Name" runat="server" Font-Bold="True" 
                Font-Names="Andalus" Font-Size="X-Large"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style2">
            <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Phone Name :"></asp:Label>
        </td>
        <td class="style3">
            <asp:Label ID="lbl_Phone_Name" runat="server" Font-Bold="True" 
                Font-Names="Andalus" Font-Size="X-Large"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style2">
            <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Maintenance Code :"></asp:Label>
        </td>
        <td class="style3">
            <asp:Label ID="lbl_Main_Code" runat="server" Font-Bold="True" 
                Font-Names="Andalus" Font-Size="X-Large"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style2">
            <asp:Label ID="Label5" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Maintenance Details :"></asp:Label>
        </td>
        <td class="style3">
            <asp:Label ID="lbl_Main_Details" runat="server" Font-Bold="True" 
                Font-Names="Andalus" Font-Size="X-Large"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style2">
            <asp:Label ID="Label6" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Maintenance Employee :"></asp:Label>
        </td>
        <td class="style3">
            <asp:Label ID="lbl_Main_Emp" runat="server" Font-Bold="True" 
                Font-Names="Andalus" Font-Size="X-Large"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style2">
            <asp:Label ID="Label7" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Spar Part Used :"></asp:Label>
        </td>
        <td class="style3">
            <asp:Label ID="lbl_Spar_Used" runat="server" Font-Bold="True" 
                Font-Names="Andalus" Font-Size="X-Large"></asp:Label>
        </td>
    </tr>
</table>
</center>
<asp:SqlDataSource ID="SqlDataSource1" runat="server" 
    ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
    SelectCommand="SELECT * FROM [Maintance]"></asp:SqlDataSource>


