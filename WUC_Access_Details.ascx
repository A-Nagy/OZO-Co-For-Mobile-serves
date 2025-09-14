<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_Access_Details.ascx.cs" Inherits="WUC_Access_Details" %>
<style type="text/css">
    .style1
    {
        height: 285px;
    }
    .style2
    {
        width: 171px;
    }
    .style3
    {
        width: 352px;
    }
    .style4
    {
        text-align: center;
    }
</style>

<table align="center" style="height: 384px; width: 736px">
    <tr>
        <td rowspan="2" class="style3">
            <asp:Image ID="Image1" runat="server" Height="398px" Width="285px" />
        </td>
        <td class="style1">
            <table align="center" style="height: 332px; width: 408px">
                <tr>
                    <td class="style2">
                        <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Size="X-Large" 
                            Text="Code :"></asp:Label>
                    </td>
                    <td class="style4">
                        <asp:Label ID="lblCode" runat="server" Font-Bold="True" Font-Size="X-Large"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="style2">
                        <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Size="X-Large" 
                            Text="Name :"></asp:Label>
                    </td>
                    <td class="style4">
                        <asp:Label ID="lblName" runat="server" Font-Bold="True" Font-Size="X-Large"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="style2">
                        <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Size="X-Large" 
                            Text="Details :"></asp:Label>
                    </td>
                    <td class="style4">
                        <asp:Label ID="lblDetails" runat="server" Font-Bold="True" Font-Size="X-Large"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="style2">
                        <asp:Label ID="Label4" runat="server" Font-Bold="True" Font-Size="X-Large" 
                            Text="Color :"></asp:Label>
                    </td>
                    <td class="style4">
                        <asp:Label ID="lblColor" runat="server" Font-Bold="True" Font-Size="X-Large"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="style2">
                        <asp:Label ID="Label5" runat="server" Font-Bold="True" Font-Size="X-Large" 
                            Text="Warranty :"></asp:Label>
                    </td>
                    <td class="style4">
                        <asp:Label ID="lblWarranty" runat="server" Font-Bold="True" Font-Size="X-Large"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="style2">
                        <asp:Label ID="Label6" runat="server" Font-Bold="True" Font-Size="X-Large" 
                            Text="Price :"></asp:Label>
                    </td>
                    <td class="style4">
                        <asp:Label ID="lblPrice" runat="server" Font-Bold="True" Font-Size="X-Large"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="style2">
                        <asp:Label ID="Label7" runat="server" Font-Bold="True" Font-Size="X-Large" 
                            Text="Available :"></asp:Label>
                    </td>
                    <td class="style4">
                        <asp:TextBox ID="lbl_QTY" runat="server" Font-Bold="True" Font-Size="Medium" 
                            ForeColor="Black" Height="27px" ReadOnly="True" style="text-align: center" 
                            Width="100px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="style2">
                        <asp:Label ID="Label8" runat="server" Font-Bold="True" Font-Size="Large" 
                            Text="Quantity Wanted :"></asp:Label>
                    </td>
                    <td class="style4">
                        <asp:TextBox ID="txt_QTY_Want" runat="server" Height="27px" Width="100px" 
                            Font-Bold="True" Font-Size="Medium" style="text-align: center" 
                            ForeColor="Black"></asp:TextBox>
                        <br />
                    </td>
                </tr>
            </table>
        </td>
    </tr>
    <tr>
        <td style="text-align: center">
            <asp:CompareValidator ID="CompareValidator2" runat="server" 
                ControlToValidate="txt_QTY_Want" 
                ErrorMessage="الكميه التى تريدها أكبر من الكميه المتاحه" Font-Bold="True" 
                ForeColor="#CC0000" Operator="LessThan" ControlToCompare="lbl_QTY"></asp:CompareValidator>
            <br />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                ControlToValidate="txt_QTY_Want" ErrorMessage="من فضلك أدخل الكميه التى تريدها" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
                    <br />
                    <br />
            <asp:Button ID="Button1" runat="server" Font-Bold="True" 
                Font-Names="Arabic Typesetting" Font-Size="XX-Large" Height="39px" 
                onclick="Button1_Click" Text="Buy" Width="100px" />
        </td>
    </tr>
</table>
<asp:SqlDataSource ID="SqlDataSource1" runat="server" 
    ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
    SelectCommand="SELECT * FROM [Accessories]"></asp:SqlDataSource>

