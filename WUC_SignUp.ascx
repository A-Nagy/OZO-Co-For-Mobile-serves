<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_SignUp.ascx.cs" Inherits="WUC_SignUp" %>
<style type="text/css">
    .style1
    {
        width: 179px;
    }
    .style2
    {
        width: 255px;
        text-align: center;
    }
    .style3
    {
        width: 179px;
        height: 28px;
    }
    .style5
    {
        height: 28px;
        width: 182px;
    }
    .style6
    {
        width: 182px;
    }
    .style7
    {
        height: 28px;
        width: 255px;
        text-align: center;
    }
    .style8
    {
        width: 179px;
        height: 63px;
    }
    .style9
    {
        width: 255px;
        text-align: center;
        height: 63px;
    }
    .style10
    {
        width: 182px;
        height: 63px;
    }
    .style11
    {
        height: 56px;
    }
    .style12
    {
        width: 179px;
        height: 52px;
    }
    .style13
    {
        width: 255px;
        text-align: center;
        height: 52px;
    }
    .style14
    {
        width: 182px;
        height: 52px;
    }
    .style15
    {
        width: 179px;
        height: 33px;
    }
    .style16
    {
        height: 33px;
        width: 255px;
        text-align: center;
    }
    .style17
    {
        height: 33px;
        width: 182px;
    }
</style>

<table align="center" style="height: 450px; width: 611px">
    <tr>
        <td colspan="3" style="text-align: center" class="style11">
            <asp:Label ID="lblsignup" runat="server" Font-Bold="True" Font-Size="XX-Large" 
                Font-Strikeout="False" ForeColor="White" style="text-align: center" 
                Text="Sign Up In Our Site"></asp:Label>
        </td>
    </tr>
    <tr>
        <td colspan="3" style="text-align: center">
            <asp:Label ID="lblmessage" runat="server" Font-Bold="True" Font-Size="Large" 
                Font-Strikeout="False" ForeColor="Red" style="text-align: center"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style1">
            <asp:Label ID="lblUser" runat="server" Font-Bold="True" Font-Size="X-Large" 
                Font-Strikeout="False" ForeColor="White" style="text-align: center" 
                Text="User Name :" Font-Names="Andalus"></asp:Label>
        </td>
        <td class="style2">
            <asp:TextBox ID="txtU_Name" runat="server" Font-Bold="True" Font-Size="Medium" 
                Width="230px" Height="30px" style="text-align: center" ForeColor="Black"></asp:TextBox>
        </td>
        <td class="style6">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                ControlToValidate="txtU_Name" ErrorMessage="من فضلك قم بإدخال إسمك" 
                Font-Size="Small" ForeColor="Red" Font-Bold="True"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style3">
            <asp:Label ID="lblUser2" runat="server" Font-Bold="True" Font-Size="X-Large" 
                Font-Strikeout="False" ForeColor="White" style="text-align: center" 
                Text="Gendar :" Font-Names="Andalus"></asp:Label>
        </td>
        <td class="style7">
            <asp:DropDownList ID="DDL_Gendar" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="33px" style="text-align: center" 
                Width="230px" BackColor="White">
                <asp:ListItem Value="M">Male</asp:ListItem>
                <asp:ListItem Value="F">Female</asp:ListItem>
            </asp:DropDownList>
        </td>
        <td class="style5">
        </td>
    </tr>
    <tr>
        <td class="style1">
            <asp:Label ID="lblUser3" runat="server" Font-Bold="True" Font-Size="X-Large" 
                Font-Strikeout="False" ForeColor="White" style="text-align: center" 
                Text="Phone :" Font-Names="Andalus"></asp:Label>
        </td>
        <td class="style2">
            <asp:TextBox ID="txtU_Phone" runat="server" Font-Bold="True" Font-Size="Medium" 
                Height="30px" Width="230px" style="text-align: center" ForeColor="Black"></asp:TextBox>
        </td>
        <td class="style6">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                ControlToValidate="txtU_Phone" ErrorMessage="أدخل رقم الهاتف" 
                Font-Size="Small" ForeColor="Red" Font-Bold="True"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style1">
            <asp:Label ID="lblUser4" runat="server" Font-Bold="True" Font-Size="X-Large" 
                Font-Strikeout="False" ForeColor="White" style="text-align: center" 
                Text="Address :" Font-Names="Andalus"></asp:Label>
        </td>
        <td class="style2">
            <asp:TextBox ID="txtU_Address" runat="server" Font-Bold="True" 
                Font-Size="Medium" Width="230px" style="text-align: center" Height="30px" 
                ForeColor="Black"></asp:TextBox>
        </td>
        <td class="style6">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
                ControlToValidate="txtU_Address" ErrorMessage="من فضلك قم بإدخال العنوان" 
                Font-Size="Small" ForeColor="Red" Font-Bold="True"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style1">
            <asp:Label ID="lblUser5" runat="server" Font-Bold="True" Font-Size="X-Large" 
                Font-Strikeout="False" ForeColor="White" style="text-align: center" 
                Text="E-Mail :" Font-Names="Andalus"></asp:Label>
        </td>
        <td class="style2">
            <asp:TextBox ID="txtU_E_Mail" runat="server" Font-Bold="True" Font-Size="Medium" 
                Width="230px" style="text-align: center" Height="30px" ForeColor="Black"></asp:TextBox>
        </td>
        <td class="style6">
            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
                ControlToValidate="txtU_E_Mail" ErrorMessage="E-Mail Like XXXX@XXX.com" 
                Font-Size="Small" ForeColor="Red" 
                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" 
                Font-Bold="True"></asp:RegularExpressionValidator>
        </td>
    </tr>
    <tr>
        <td class="style12">
            <asp:Label ID="lblUser6" runat="server" Font-Bold="True" Font-Size="X-Large" 
                Font-Strikeout="False" ForeColor="White" style="text-align: center" 
                Text="Password :" Font-Names="Andalus"></asp:Label>
        </td>
        <td class="style13">
            <asp:TextBox ID="txtU_Pass" runat="server" Font-Bold="True" Font-Size="Medium" 
                TextMode="Password" Width="230px" style="text-align: center" Height="30px" 
                ForeColor="Black"></asp:TextBox>
        </td>
        <td class="style14">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" 
                ControlToValidate="txtU_Pass" ErrorMessage="من فضلك قم بإدخال كلمه المرور" 
                Font-Size="Small" ForeColor="Red" Font-Bold="True"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style15">
            <asp:Label ID="lblUser7" runat="server" Font-Bold="True" Font-Size="Large" 
                Font-Strikeout="False" ForeColor="White" style="text-align: center" 
                Text="confirm Pass :" Font-Names="Andalus"></asp:Label>
        </td>
        <td class="style16">
            <asp:TextBox ID="txtU_Conf_Pass" runat="server" Font-Bold="True" 
                Font-Size="Medium" TextMode="Password" Width="230px" 
                style="text-align: center" Height="30px" ForeColor="Black"></asp:TextBox>
        </td>
        <td class="style17">
            <asp:CompareValidator ID="CompareValidator1" runat="server" 
                ControlToCompare="txtU_Pass" ControlToValidate="txtU_Conf_Pass" 
                ErrorMessage="كملتين المرور غير متطابقتين" Font-Size="Small" 
                ForeColor="Red" Font-Bold="True"></asp:CompareValidator>
        </td>
    </tr>
    <tr>
        <td class="style8">
            </td>
        <td class="style9">
            <asp:Button ID="btnsignup" runat="server" Font-Bold="True" Font-Size="Medium" 
                Font-Underline="False" onclick="btnsignup_Click" Text="sign up" 
                Width="105px" Height="35px" BorderColor="White" ForeColor="White" />
            &nbsp;&nbsp;&nbsp;
            <asp:Button ID="btnLogin" runat="server" BorderColor="#CC0000" Font-Bold="True" 
                Font-Names="Andalus" Font-Size="Large" ForeColor="#CC0000" Height="36px" 
                onclick="btnLogin_Click" Text="Log in" Width="105px" />
        </td>
        <td class="style10">
            </td>
    </tr>
    </table>

