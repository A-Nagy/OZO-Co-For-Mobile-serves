<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUCMainAdmin.ascx.cs" Inherits="WUCMainAdmin" %>
<style type="text/css">

    .style1
    {
        text-align: center;
    }
    .style2
    {
        text-align: center;
        width: 355px;
    }
    .style3
    {
        text-align: center;
        height: 61px;
    }
    .style4
    {
        text-align: center;
        height: 57px;
    }
    .style5
    {
        text-align: center;
        width: 355px;
        height: 57px;
    }
</style>

<table align="center" style="height: 261px; width: 614px">
    <tr>
        <td class="style3" colspan="3">
            <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Baskerville Old Face" 
                Font-Size="XX-Large" style="text-align: center" Text="Maintenance Admin" 
                ForeColor="#CCCCCC" Font-Underline="True"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style1">
            &nbsp;</td>
        <td class="style2">
            <asp:LinkButton ID="LinkButton1" runat="server" BorderColor="Black" 
                Font-Bold="True" Font-Size="X-Large" Font-Underline="False" ForeColor="#0099FF" 
                onclick="LinkButton1_Click" Font-Names="Andalus">- Our Customer -</asp:LinkButton>
        </td>
        <td class="style1">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style1">
            &nbsp;</td>
        <td class="style2">
            <asp:LinkButton ID="LinkButton2" runat="server" BorderColor="Black" 
                Font-Bold="True" Font-Size="X-Large" Font-Underline="False" ForeColor="#0099FF" 
                onclick="LinkButton2_Click" Font-Names="Andalus">- Maintenance Process -</asp:LinkButton>
        </td>
        <td class="style1">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style1">
            &nbsp;</td>
        <td class="style2">
            <asp:LinkButton ID="LinkButton3" runat="server" Font-Bold="True" 
                Font-Size="X-Large" Font-Underline="False" ForeColor="#0099FF" 
                onclick="LinkButton3_Click" Font-Names="Andalus">- Search In Spar parts -</asp:LinkButton>
        </td>
        <td class="style1">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style1">
            &nbsp;</td>
        <td class="style2">
            <asp:LinkButton ID="LinkButton4" runat="server" Font-Bold="True" 
                Font-Names="Andalus" Font-Size="X-Large" Font-Underline="False" 
                ForeColor="#0099FF" onclick="LinkButton4_Click1">- Fainally Invoice -</asp:LinkButton>
        </td>
        <td class="style1">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style1">
            &nbsp;</td>
        <td class="style2">
            <asp:LinkButton ID="LinkButton5" runat="server" Font-Bold="True" 
                Font-Names="Andalus" Font-Size="X-Large" Font-Underline="False" 
                ForeColor="#0099FF">- FFF -</asp:LinkButton>
        </td>
        <td class="style1">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style4">
            </td>
        <td class="style5">
            <asp:LinkButton ID="LinkButton_log_out" runat="server" BorderColor="Black" 
                Font-Bold="True" Font-Size="X-Large" Font-Underline="False" ForeColor="#CCCCCC" 
                onclick="LinkButton4_Click">(( Log Out ))</asp:LinkButton>
        </td>
        <td class="style4">
            </td>
    </tr>
    </table>


