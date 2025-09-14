<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUCMainLogin.ascx.cs" Inherits="WUCMainLogin" %>
<style type="text/css">
    .style2
    {
        text-align: center;
        }
    .style18
    {
        height: 28px;
    }
    .style19
    {
        width: 242px;
        text-align: left;
        height: 9px;
    }
    .style21
    {
        width: 290px;
        text-align: center;
        height: 9px;
    }
    .style22
    {
        height: 81px;
    }
    .style23
    {
        width: 242px;
        text-align: left;
        height: 48px;
    }
    .style24
    {
        width: 290px;
        text-align: center;
        direction: ltr;
        height: 48px;
    }
    .style25
    {
        width: 242px;
        text-align: left;
        height: 46px;
    }
    .style26
    {
        width: 290px;
        text-align: center;
        direction: ltr;
        height: 46px;
    }
</style>

<table align="center" style="height: 200px; width: 659px">
    <tr>
        <td colspan="2" style="text-align: center" class="style18">
            <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="XX-Large" style="text-align: center" Text="Maintenance Login"></asp:Label>
        </td>
    </tr>
    <tr>
        <td colspan="2" style="text-align: center">
            <asp:Label ID="lblmessageMainlogin" runat="server" Font-Bold="True" 
                Font-Names="Arial Black" Font-Size="X-Large" ForeColor="Red" 
                style="text-align: center"></asp:Label>
        </td>
    </tr>
    <tr>
        <td colspan="2" style="text-align: center" class="style22">
            <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" style="text-align: center" 
                Text="(( الجزء الخاص بالصيانه تحت الإنشاء والتطبيق ))" ForeColor="Red"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style23">
            <asp:Label ID="lbl" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" style="text-align: center">Customer Name :</asp:Label>
            <br />
            <br />
        </td>
        <td class="style24">
            <asp:TextBox ID="txtCust" runat="server" Font-Bold="True" 
                Font-Size="Medium" Height="30px" Width="250px" style="text-align: center" 
                ForeColor="Black"></asp:TextBox>
            <br />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                ControlToValidate="txtCust" ErrorMessage="من فضلك أدخل إسم العميل" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style25">
            <asp:Label ID="lbl0" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" style="text-align: center">Maintance Code :</asp:Label>
            <br />
            <br />
        </td>
        <td class="style26">
            <asp:TextBox ID="txtMain_Code" runat="server" Font-Bold="True" 
                Font-Size="Medium" Height="30px" Width="250px" style="text-align: center" 
                ForeColor="Black"></asp:TextBox>
            <br />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                ControlToValidate="txtMain_Code" ErrorMessage="من فضلك أدخل كود الصيانه " 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style19">
        </td>
        <td class="style21">
        </td>
    </tr>
    <tr>
        <td class="style2" colspan="2">
            <asp:Button ID="btn_mainlogin" runat="server" Font-Bold="True" 
                Font-Size="Large" style="text-align: center" Text="Enter" Width="142px" 
                onclick="btn_mainlogin_Click" Height="29px" />
            </td>
    </tr>
</table>

