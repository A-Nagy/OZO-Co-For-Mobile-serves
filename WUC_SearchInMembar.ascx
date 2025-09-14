<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_SearchInMembar.ascx.cs" Inherits="WUC_SearchInMembar" %>
<style type="text/css">
    .style1
    {
        text-align: center;
    }
    .style2
    {
        text-align: center;
        height: 300px;
    }
    .style3
    {
        text-align: center;
        height: 56px;
    }
</style>

<table align="center" style="height: 435px; width: 642px">
    <tr>
        <td class="style1">
            <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Baskerville Old Face" 
                Font-Size="XX-Large" style="text-align: center" Text="Our Membar"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style1">
            <asp:Label ID="lblmessage_Our_Membar" runat="server" Font-Bold="True" 
                Font-Names="Arial Black" Font-Size="X-Large" ForeColor="Red" 
                style="text-align: center"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style1">
            <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Size="Large" 
                Text="To Add New Member Click here &gt;&gt;" Height="26px"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="Button3" runat="server" Font-Bold="True" Font-Size="Large" 
                ForeColor="White" Height="35px" onclick="Button3_Click" Text=" Add New" 
                Width="200px" Font-Names="Andalus" />
        </td>
    </tr>
    <tr>
        <td class="style2">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                CellPadding="4" DataKeyNames="mem_Name" DataSourceID="SqlDataSource1" 
                ForeColor="Black" GridLines="Horizontal" BackColor="White" 
                BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px">
                <Columns>
                    <asp:ButtonField ButtonType="Button" CommandName="Select" Text="&gt;&gt;" />
                    <asp:BoundField DataField="mem_Name" HeaderText="mem_Name" ReadOnly="True" 
                        SortExpression="mem_Name" />
                    <asp:BoundField DataField="mem_Gendar" HeaderText="mem_Gendar" 
                        SortExpression="mem_Gendar" />
                    <asp:BoundField DataField="mem_Phone" HeaderText="mem_Phone" 
                        SortExpression="mem_Phone" />
                    <asp:BoundField DataField="mem_Address" HeaderText="mem_Address" 
                        SortExpression="mem_Address" />
                    <asp:BoundField DataField="mem_E_Mail" HeaderText="mem_E_Mail" 
                        SortExpression="mem_E_Mail" />
                    <asp:BoundField DataField="Password" HeaderText="Password" 
                        SortExpression="Password" />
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
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT * FROM [Member]"></asp:SqlDataSource>
        </td>
    </tr>
    <tr>
        <td class="style3">
            <asp:Button ID="btnDel" OnClientClick="return confirm(' Are You sure to Delete This Member ? ')"  runat="server" BorderColor="#CC0000" Font-Bold="True" 
                Font-Names="Andalus" Font-Size="Large" ForeColor="#CC0000" Height="35px" 
                onclick="btnDel_Click" Text="Delete" Width="195px" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="Button2" runat="server" BorderColor="Black" Font-Bold="True" 
                Font-Size="Large" ForeColor="#CC0000" Height="35px" onclick="Button2_Click" 
                Text="Close" Width="200px" Font-Names="Andalus" />
        </td>
    </tr>
    </table>

