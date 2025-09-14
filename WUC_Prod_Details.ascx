<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_Prod_Details.ascx.cs" Inherits="WUC_Prod_Details" %>
<style type="text/css">
    .style1
    {
        width: 23px;
    }
    .style2
    {
        height: 160px;
        width: 394px;
    }
    .style3
    {
        width: 217px;
    }
    .style4
    {
        width: 98px;
        text-align: left;
    }
    .style5
    {
        width: 394px;
        height: 43px;
        text-align: center;
    }
</style>

<body style="text-align: center">
    <table align="center" style="height: 384px; width: 858px">
        <tr>
            <td class="style1" rowspan="2">
                <asp:Image ID="ProIMG" runat="server" Height="387px" Width="332px" />
            </td>
            <td class="style2">
                <table align="center" style="height: 355px; width: 456px">
                    <tr>
                        <td class="style4">
                            <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Andalus" 
                                Font-Size="X-Large" Text="Code :"></asp:Label>
                        </td>
                        <td class="style3">
                            <asp:Label ID="lblCode" runat="server" Font-Bold="True" 
                                Font-Names="Britannic Bold" Font-Size="Large"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td class="style4">
                            <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Names="Andalus" 
                                Font-Size="X-Large" Text="Name :"></asp:Label>
                        </td>
                        <td class="style3">
                            <asp:Label ID="lblName" runat="server" Font-Bold="True" 
                                Font-Names="Britannic Bold" Font-Size="Large"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td class="style4">
                            <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Names="Andalus" 
                                Font-Size="X-Large" Text="Details :"></asp:Label>
                        </td>
                        <td class="style3">
                            <asp:Label ID="lblDetails" runat="server" Font-Bold="True" 
                                Font-Names="Britannic Bold" Font-Size="Large"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td class="style4">
                            <asp:Label ID="Label4" runat="server" Font-Bold="True" Font-Names="Andalus" 
                                Font-Size="X-Large" Text="Color :"></asp:Label>
                        </td>
                        <td class="style3">
                            <asp:Label ID="lblColor" runat="server" Font-Bold="True" 
                                Font-Names="Britannic Bold" Font-Size="Large"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td class="style4">
                            <asp:Label ID="Label8" runat="server" Font-Bold="True" Font-Names="Andalus" 
                                Font-Size="Large" Text="Warranty :"></asp:Label>
                        </td>
                        <td class="style3">
                            <asp:Label ID="lblWarranty" runat="server" Font-Bold="True" 
                                Font-Names="Britannic Bold" Font-Size="Large"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td class="style4">
                            <asp:Label ID="Label5" runat="server" Font-Bold="True" Font-Names="Andalus" 
                                Font-Size="Large" Text="Available :"></asp:Label>
                        </td>
                        <td class="style3">
                            <asp:TextBox ID="lblQTY" runat="server" Font-Bold="True" Font-Size="Medium" 
                                style="text-align: center" Width="100px" ForeColor="Black" Height="26px" 
                                ReadOnly="True"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="style4">
                            <asp:Label ID="Label6" runat="server" Font-Bold="True" Font-Names="Andalus" 
                                Font-Size="X-Large" Text="Price :"></asp:Label>
                        </td>
                        <td class="style3">
                            <asp:Label ID="lblPrice" runat="server" Font-Bold="True" 
                                Font-Names="Britannic Bold" Font-Size="Large"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td class="style4">
                            <asp:Label ID="Label7" runat="server" Font-Bold="True" Font-Names="Andalus" 
                                Font-Size="Large" Text="QTY Want :"></asp:Label>
                        </td>
                        <td class="style3">
                            <asp:TextBox ID="txtQTYWant" runat="server" Font-Bold="True" Font-Size="Medium" 
                                style="text-align: center" Width="100px" ForeColor="Black" Height="26px"></asp:TextBox>
                            <br />
            <asp:CompareValidator ID="CompareValidator1" runat="server" 
                ControlToCompare="lblQTY" 
                ErrorMessage="الكميه التى تريدها أكبر من المتاح لدينا" Font-Bold="True" 
                Font-Size="Medium" ForeColor="#CC0000" Operator="LessThan" 
                                ControlToValidate="txtQTYWant"></asp:CompareValidator>
                            <br />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                ControlToValidate="txtQTYWant" ErrorMessage="من فضلك أدخل الكميه التى تريدها" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td class="style5">
                <asp:Button ID="BtnBuy" runat="server" BackColor="#FFFFCC" Font-Bold="True" 
                    Font-Names="Andalus" Font-Size="X-Large" Height="39px" onclick="BtnBuy_Click" 
                    Text="Buy" Width="116px" ForeColor="Black" />
            </td>
        </tr>
    </table>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
        SelectCommand="SELECT * FROM [Product]"></asp:SqlDataSource>

