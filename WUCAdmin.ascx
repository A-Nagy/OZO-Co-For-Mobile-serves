<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUCAdmin.ascx.cs" Inherits="WUCAdmin" %>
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
        height: 69px;
    }
    .style4
    {
        text-align: center;
        width: 355px;
        height: 69px;
    }
    .style7
    {
        text-align: center;
        height: 39px;
    }
    .style8
    {
        text-align: center;
        width: 355px;
        height: 39px;
    }
    .style9
    {
        text-align: center;
        height: 54px;
    }
</style>

<table align="center" style="height: 357px; width: 614px; margin-bottom: 0px;">
    <tr>
        <td class="style9" colspan="3">
            <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Baskerville Old Face" 
                Font-Size="XX-Large" style="text-align: center" Text="Admin Page" 
                ForeColor="#CCCCCC" Font-Underline="True"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style1">
            &nbsp;</td>
        <td class="style2">
            <asp:LinkButton ID="LinkButton1" runat="server" BorderColor="Black" 
                Font-Bold="True" Font-Size="X-Large" Font-Underline="False" ForeColor="#0099FF" 
                onclick="LinkButton1_Click" Font-Names="Andalus">- Search in User -</asp:LinkButton>
        </td>
        <td class="style1">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style1">
            &nbsp;</td>
        <td class="style2">
            <asp:LinkButton ID="LinkButton3" runat="server" onclick="LinkButton3_Click" 
                BorderColor="Black" Font-Bold="True" Font-Size="X-Large" Font-Underline="False" 
                ForeColor="#0099FF" Font-Names="Andalus">- Search In Product -</asp:LinkButton>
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
                onclick="LinkButton2_Click" Font-Names="Andalus">- Search In Category -</asp:LinkButton>
        </td>
        <td class="style1">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style1">
            &nbsp;</td>
        <td class="style2">
            <asp:LinkButton ID="LinkButton7" runat="server" Font-Bold="True" 
                Font-Size="X-Large" Font-Underline="False" ForeColor="#0099FF" 
                onclick="LinkButton7_Click" Font-Names="Andalus">- Search In Accessories -</asp:LinkButton>
        </td>
        <td class="style1">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style1">
            &nbsp;</td>
        <td class="style2">
            <asp:LinkButton ID="LinkButton5" runat="server" Font-Bold="True" 
                Font-Size="X-Large" Font-Underline="False" ForeColor="#0099FF" 
                onclick="LinkButton5_Click" Font-Names="Andalus">- Search In Used Product -</asp:LinkButton>
        </td>
        <td class="style1">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style7">
            </td>
        <td class="style8">
            <asp:LinkButton ID="LinkButton6" runat="server" Font-Bold="True" 
                Font-Size="X-Large" Font-Underline="False" ForeColor="#0099FF" 
                onclick="LinkButton6_Click" Font-Names="Andalus">- Search In Access Category -</asp:LinkButton>
        </td>
        <td class="style7">
            </td>
    </tr>
    <tr>
        <td class="style3">
            </td>
        <td class="style4">
            <asp:LinkButton ID="LinkButton4" runat="server" BorderColor="Black" 
                Font-Bold="True" Font-Size="X-Large" Font-Underline="False" ForeColor="#CCCCCC" 
                onclick="LinkButton4_Click">((  Log Out  ))</asp:LinkButton>
        </td>
        <td class="style3">
            </td>
    </tr>
    </table>

