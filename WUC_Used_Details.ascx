<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_Used_Details.ascx.cs" Inherits="WUC_Used_Details" %>
<style type="text/css">
    .style2
    {
        height: 35px;
    }
    .style3
    {
        height: 44px;
    }
    .style4
    {
        height: 118px;
    }
</style>

<table align="center" style="height: 265px; width: 657px">
    <tr>
        <td rowspan="2">
            <asp:Image ID="Image1" runat="server" Height="252px" Width="300px" />
        </td>
        <td class="style4">
            <table align="center" style="height: 193px; width: 436px">
                <tr>
                    <td style="text-align: left">
                        <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Andalus" 
                            Font-Size="X-Large" Text="Code :"></asp:Label>
                    </td>
                    <td>
                        <asp:Label ID="lblCode" runat="server" Font-Bold="True" 
                            Font-Names="Cooper Black" Font-Size="Large"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Names="Andalus" 
                            Font-Size="X-Large" Text="Name :"></asp:Label>
                    </td>
                    <td>
                        <asp:Label ID="lblName" runat="server" Font-Bold="True" 
                            Font-Names="Cooper Black" Font-Size="Large"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="style2">
                        <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Names="Andalus" 
                            Font-Size="X-Large" Text="Details :"></asp:Label>
                    </td>
                    <td class="style2">
                        <asp:Label ID="lblDetails" runat="server" Font-Bold="True" 
                            Font-Names="Cooper Black" Font-Size="Large"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="style3">
                        <asp:Label ID="Label4" runat="server" Font-Bold="True" Font-Names="Andalus" 
                            Font-Size="X-Large" Text="Price :"></asp:Label>
                    </td>
                    <td class="style3">
                        <asp:Label ID="lblPrice" runat="server" Font-Bold="True" 
                            Font-Names="Cooper Black" Font-Size="Large"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label5" runat="server" Font-Bold="True" Font-Names="Andalus" 
                            Font-Size="X-Large" Text="Quantity Want :"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtQTY_Want" runat="server" Font-Bold="True" 
                            Font-Names="Book Antiqua" Font-Size="Medium" style="text-align: center" 
                            Width="100px" ForeColor="Black" Height="29px"></asp:TextBox>
                        <br />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                ControlToValidate="txtQTY_Want" ErrorMessage="من فضلك أدخل الكميه التى تريدها" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
                    </td>
                </tr>
            </table>
        </td>
    </tr>
    <tr>
        <td style="text-align: center">
            <asp:Button ID="Button1" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" ForeColor="White" Height="45px" onclick="Button1_Click" 
                Text="Buy" Width="103px" />
        </td>
    </tr>
</table>
<asp:SqlDataSource ID="SqlDataSource1" runat="server" 
    ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
    SelectCommand="SELECT * FROM [Product_Used]"></asp:SqlDataSource>

