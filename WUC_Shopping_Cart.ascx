<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_Shopping_Cart.ascx.cs" Inherits="WUC_Shopping_Cart" %>
<style type="text/css">
    .style1
    {
        width: 4px;
        text-align: center;
    }
    .style2
    {
        width: 4px;
        height: 39px;
        text-align: center;
    }
    .style3
    {
        width: 4px;
        height: 61px;
        text-align: center;
    }
    .style4
    {
        width: 4px;
        text-align: center;
        height: 213px;
    }
    .style5
    {
        width: 4px;
        height: 53px;
        text-align: center;
    }
</style>

<table align="center" style="height: 255px; width: 600px">
    <tr>
        <td class="style2">
            <asp:Label ID="Label1" runat="server" Font-Bold="True" Text="Shopping Cart" 
                Font-Names="Andalus" Font-Size="XX-Large" Height="46px" Width="594px"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style3">
            <asp:LinkButton ID="LinkButton1" runat="server" Font-Bold="True" 
                Font-Size="X-Large" Font-Underline="False" ForeColor="Red" 
                onclick="LinkButton1_Click" Width="592px">Go to Check Out</asp:LinkButton>
        </td>
    </tr>
    <tr>
        <td class="style4">
        <center>
            <asp:GridView ID="GridViewCart" runat="server" CellPadding="4" 
                BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" 
                Font-Bold="True" Font-Names="Andalus" Font-Size="Medium" Height="69px" 
                Width="593px" ForeColor="Black" GridLines="Horizontal" 
                onselectedindexchanged="GridViewCart_SelectedIndexChanged">
                <Columns>
                    <asp:ButtonField ButtonType="Button" CommandName="Select" Text="&gt;&gt;" />
                </Columns>
                <FooterStyle BackColor="#CCCC99" ForeColor="Black" />
                <HeaderStyle BackColor="#333333" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="White" ForeColor="Black" HorizontalAlign="Right" />
                <SelectedRowStyle BackColor="#CC3333" Font-Bold="True" ForeColor="White" />
                <SortedAscendingCellStyle BackColor="#F7F7F7" />
                <SortedAscendingHeaderStyle BackColor="#4B4B4B" />
                <SortedDescendingCellStyle BackColor="#E5E5E5" />
                <SortedDescendingHeaderStyle BackColor="#242121" />
            </asp:GridView>
            </center>
        </td>
    </tr>
    <tr>
        <td class="style5">
            <asp:Label ID="Label2" runat="server" Font-Bold="True" Text="Total" 
                Font-Names="Andalus" Font-Size="XX-Large" Height="46px" Width="78px"></asp:Label>
            <br />
            <asp:Label ID="lblTotal" runat="server" Font-Bold="True" 
                Font-Names="Andalus" Font-Size="Large" ForeColor="#00ADAC" Height="36px" 
                Width="342px"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style1">
            <asp:Button ID="Button1" OnClientClick="return confirm(' Are You sure to Delete This Product ? ')" runat="server" Text="Remove Selected Item" 
                BackColor="White" BorderColor="#CC0000" Font-Bold="True" Font-Size="Large" 
                ForeColor="#CC0000" onclick="Button1_Click" Width="289px" Height="29px" />
        </td>
    </tr>
</table>

