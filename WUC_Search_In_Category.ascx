<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_Search_In_Category.ascx.cs" Inherits="WUC_Search_In_Category" %>
<style type="text/css">
    .style2
    {
        width: 139px;
        text-align: left;
    }
    .style3
    {
        text-align: center;
    }
    .style5
    {
        text-align: left;
        width: 4px;
    }
    .style9
    {
        text-align: center;
        height: 41px;
    }
    .style10
    {
        text-align: left;
        height: 41px;
        width: 207px;
    }
    .style13
    {
        text-align: center;
        width: 4px;
        height: 41px;
    }
    .style14
    {
        text-align: left;
        width: 207px;
    }
    .style15
    {
        width: 139px;
        text-align: left;
        height: 41px;
    }
    .style16
    {
        width: 139px;
        text-align: left;
        height: 96px;
    }
    .style17
    {
        text-align: left;
        width: 207px;
        height: 96px;
    }
    .style18
    {
        width: 139px;
        text-align: left;
        height: 21px;
    }
    .style19
    {
        text-align: left;
        height: 21px;
        width: 207px;
    }
</style>

<table align="center" style="height: 564px; width: 813px">
    <tr>
        <td class="style3" colspan="3">
            <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="XX-Large" style="text-align: center" 
                Text="Category Screen"></asp:Label>
        </td>
        <td class="style3">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style3" colspan="3">
            <asp:Label ID="lblmessageCat" runat="server" Font-Bold="True" 
                Font-Names="Arial Black" Font-Size="X-Large" ForeColor="Red" 
                style="text-align: center"></asp:Label>
        </td>
        <td class="style3">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style15">
            <asp:Label ID="lbl0" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large">Number :</asp:Label>
        </td>
        <td class="style10">
            <asp:TextBox ID="txtcat_No" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="32px" Width="265px" 
                style="text-align: center" ReadOnly="True"></asp:TextBox>
        </td>
        <td class="style5" rowspan="13">
            <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT * FROM [Category]"></asp:SqlDataSource>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server"></asp:SqlDataSource>
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" 
                CellPadding="4" DataKeyNames="Cat_NO" DataSourceID="SqlDataSource2" 
                onselectedindexchanged="GridView1_SelectedIndexChanged1" ForeColor="Black" 
                GridLines="Horizontal" style="text-align: center" Width="220px">
                <Columns>
                    <asp:ButtonField ButtonType="Button" CommandName="Select" Text="&gt;&gt;" />
                    <asp:BoundField DataField="Cat_NO" HeaderText="Cat_NO" ReadOnly="True" 
                        SortExpression="Cat_NO" />
                    <asp:BoundField DataField="Cat_Name" HeaderText="Cat_Name" 
                        SortExpression="Cat_Name" />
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
        </td>
        <td class="style5" rowspan="3">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style16">
            <asp:Label ID="lbl" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" style="text-align: left">Category Name :</asp:Label>
        </td>
        <td class="style17">
            <asp:TextBox ID="txtcat_Name" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="32px" Width="265px" 
                style="text-align: center"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="style2">
            <asp:Label ID="lbl3" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" style="text-align: left">Image :</asp:Label>
        </td>
        <td class="style14">
            <asp:Image ID="Image1" runat="server" Height="144px" Width="265px" 
                style="margin-left: 0px" />
            <asp:FileUpload ID="FileUpload1" runat="server" style="text-align: left" 
                Width="265px" />
        </td>
    </tr>
    <tr>
        <td class="style9" colspan="2">
            <asp:Button ID="btnAddNew" runat="server" Font-Bold="True" Font-Size="Large" 
                onclick="btnProduct_Click" Text="Add New" Width="103px" Height="33px" />
            <asp:Button ID="tnUpdate" runat="server" Font-Bold="True" Font-Size="Large" 
                Height="33px" onclick="tnUpdate_Click" Text="Update" Width="103px" 
                BorderColor="#33CCFF" ForeColor="#3366FF" />
            <asp:Button ID="btnDelete" OnClientClick="return confirm(' Are You sure to Delete This Category ? ')" runat="server" Font-Bold="True" Font-Size="Large" 
                onclick="btnDelete_Click" Text="Delete" Height="33px" Width="103px" 
                BackColor="Black" ForeColor="Red" />
            <asp:Button ID="Button1" runat="server" BorderColor="Black" Font-Bold="True" 
                Font-Size="Large" ForeColor="#CC0000" Height="33px" onclick="Button1_Click" 
                Text="Close" Width="103px" />
            </td>
        <td class="style13">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style13">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style13">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style9" colspan="2">
            &nbsp;</td>
        <td class="style13">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style9" colspan="2">
            &nbsp;</td>
        <td class="style13">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style9" colspan="2">
            &nbsp;</td>
        <td class="style13">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style9" colspan="2">
            &nbsp;</td>
        <td class="style13">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style9" colspan="2">
            &nbsp;</td>
        <td class="style13">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style9" colspan="2">
            &nbsp;</td>
        <td class="style13">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style9" colspan="2">
            &nbsp;</td>
        <td class="style13">
            &nbsp;</td>
    </tr>
    </table>

