<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_Login.ascx.cs" Inherits="WUC_Login" %>
<style type="text/css">
    .style1
    {
        text-align: center;
        width: 266px;
    }
    .style2
    {
        width: 187px;
    }
    .style6
    {
        width: 187px;
        height: 52px;
    }
    .style7
    {
        text-align: center;
        width: 266px;
        height: 52px;
    }
    .style8
    {
        height: 52px;
    }
    .style9
    {
        width: 187px;
        height: 53px;
    }
    .style10
    {
        text-align: center;
        width: 266px;
        height: 53px;
    }
    .style11
    {
        height: 53px;
    }
    .style12
    {
        width: 187px;
        height: 19px;
    }
    .style13
    {
        text-align: center;
        width: 266px;
        height: 19px;
    }
    .style14
    {
        height: 19px;
    }
</style>

<table align="center" style="height: 307px; width: 681px">
    <tr>
        <td class="style2">
            &nbsp;</td>
        <td class="style1">
            <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="XX-Large" Text="login Screen"></asp:Label>
        </td>
        <td>
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style12">
        </td>
        <td class="style13">
            <asp:Label ID="lblmessage_login" runat="server" Font-Bold="True" 
                Font-Names="Andalus" Font-Size="Large" ForeColor="#CC0000"></asp:Label>
        </td>
        <td class="style14">
        </td>
    </tr>
    <tr>
        <td class="style6">
            <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="User Name :"></asp:Label>
        </td>
        <td class="style7">
            <asp:TextBox ID="txtlogin_UserName" runat="server" Font-Bold="True" 
                Font-Names="Andalus" Font-Size="Large" Height="30px" 
                style="text-align: center" Width="250px" ForeColor="Black"></asp:TextBox>
        </td>
        <td class="style8">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                ControlToValidate="txtlogin_UserName" ErrorMessage="Please insert User Name" 
                Font-Bold="True" Font-Size="Medium" ForeColor="#CC0000"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style2">
            <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Password :"></asp:Label>
        </td>
        <td class="style1">
            <asp:TextBox ID="txtlogin_UserPass" runat="server" Font-Bold="True" 
                Font-Names="Andalus" Font-Size="Large" Height="30px" 
                style="text-align: center" TextMode="Password" Width="250px" 
                ForeColor="Black"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                ControlToValidate="txtlogin_UserPass" 
                ErrorMessage="Please insert Your password" Font-Bold="True" Font-Size="Medium" 
                ForeColor="#CC0000"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style9">
        </td>
        <td class="style10">
            <asp:Button ID="btn_Login" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="Large" ForeColor="White" Height="36px" onclick="Button1_Click" 
                Text="Log in" Width="170px" />
        </td>
        <td class="style11">
        </td>
    </tr>
    <tr>
        <td class="style2">
            &nbsp;</td>
        <td class="style1">
            <asp:Button ID="btn_SignUP" runat="server" Font-Bold="True" 
                Font-Names="Andalus" Font-Size="Large" ForeColor="#CC0000" Height="36px" 
                onclick="btn_SignUP_Click" Text="Sign Up" Width="170px" />
        </td>
        <td>
            &nbsp;</td>
    </tr>
</table>

