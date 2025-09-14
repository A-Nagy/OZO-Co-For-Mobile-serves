<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_Primary_Invoice.ascx.cs" Inherits="WUC_Primary_Invoice" %>
<style type="text/css">
    .style1
    {
        width: 204px;
    }
    .style2
    {
        text-align: center;
    }
    .style3
    {
        height: 11px;
    }
    .style4
    {
        text-align: center;
        height: 11px;
    }
    .style5
    {
        width: 204px;
        height: 11px;
    }
    .style6
    {
        height: 52px;
    }
    .style7
    {
        width: 204px;
        height: 52px;
    }
</style>

<center>
<table align="center" style="height: 317px; width: 650px">
    <tr>
        <td class="style6">
        </td>
        <td class="style6">
            <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="XX-Large" Text="Primary Invoice"></asp:Label>
        </td>
        <td class="style7">
        </td>
    </tr>
    <tr>
        <td class="style3">
        </td>
        <td class="style4">
            <asp:Label ID="lblMSG_Primary_Inv" runat="server" Font-Bold="True" 
                Font-Names="Andalus" Font-Size="Large" ForeColor="#CC0000"></asp:Label>
        </td>
        <td class="style5">
        </td>
    </tr>
    <tr>
        <td>
            <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Customer Name :"></asp:Label>
        </td>
        <td class="style2">
            <asp:TextBox ID="txt_Cust_Name" runat="server" Font-Bold="True" 
                Font-Size="Medium" Height="18px" Width="240px" style="text-align: center"></asp:TextBox>
        </td>
        <td class="style1">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                ControlToValidate="txt_Cust_Name" ErrorMessage="من فضلك أدخل إسم العميل" 
                Font-Bold="True" ForeColor="#CC0000"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td style="text-align: left">
            <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Maintance Code :"></asp:Label>
        </td>
        <td class="style2">
            <asp:TextBox ID="txt_Main_Code" runat="server" Font-Bold="True" 
                Font-Size="Medium" Height="18px" Width="240px" style="text-align: center"></asp:TextBox>
        </td>
        <td class="style1">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                ControlToValidate="txt_Main_Code" ErrorMessage="من فضلك أدخل كود عمليه الصيانه" 
                Font-Bold="True" ForeColor="#CC0000"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td style="text-align: left">
            <asp:Label ID="Label4" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Invoice NO :"></asp:Label>
        </td>
        <td class="style2">
            <asp:TextBox ID="txt_Inv_NO" runat="server" Font-Bold="True" Font-Size="Medium" 
                Height="18px" Width="240px" style="text-align: center"></asp:TextBox>
        </td>
        <td class="style1">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                ControlToValidate="txt_Inv_NO" ErrorMessage="من فضلك أدخل رقم الفاتوره" 
                Font-Bold="True" ForeColor="#CC0000"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td>
            &nbsp;</td>
        <td style="text-align: center">
            <asp:Button ID="btn_Record" runat="server" BorderColor="#0066FF" 
                Font-Bold="True" Font-Italic="False" Font-Names="Andalus" Font-Size="Large" 
                Height="29px" Text="Record Data" onclick="btn_Record_Click" />
        </td>
        <td class="style1">
            &nbsp;</td>
    </tr>
</table>
</center>

