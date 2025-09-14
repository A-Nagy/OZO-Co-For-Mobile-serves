<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUCCustomer.ascx.cs" Inherits="WUCCustomer" %>
<style type="text/css">
    .style1
    {
        width: 164px;
        text-align: right;
    }
    .style2
    {
        width: 62px;
        text-align: center;
    }
    .style5
    {
        width: 62px;
        text-align: center;
        height: 58px;
    }
    .style6
    {
        width: 164px;
        height: 58px;
        text-align: right;
    }
    .style7
    {
        width: 170px;
        text-align: left;
    }
    .style8
    {
        width: 170px;
        height: 58px;
        text-align: left;
    }
</style>
<table align="center" style="height: 403px; width: 783px">
    <tr>
        <td colspan="3" style="text-align: center">
            <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="XX-Large" style="text-align: center" 
                Text="Maintenance Customer"></asp:Label>
        </td>
    </tr>
    <tr>
        <td colspan="3" style="text-align: center">
            <asp:Label ID="lblmessageCustomer" runat="server" Font-Bold="True" 
                Font-Names="Arabic Typesetting" Font-Size="XX-Large" ForeColor="Red" 
                style="text-align: center"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style7">
            <asp:Label ID="lbl0" runat="server" Font-Bold="True" Font-Names="arabswell_2" 
                Font-Size="X-Large" style="text-align: left">Name :</asp:Label>
        </td>
        <td class="style2">
            <asp:TextBox ID="txtcustName" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="20px" Width="250px" 
                style="text-align: center"></asp:TextBox>
        </td>
        <td class="style1">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                ControlToValidate="txtcustName" ErrorMessage="من فضلك أدخل إسم العميل" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style7">
            <asp:Label ID="lbl1" runat="server" Font-Bold="True" Font-Names="arabswell_2" 
                Font-Size="X-Large" style="text-align: left">Phone Number :</asp:Label>
        </td>
        <td class="style2">
            <asp:TextBox ID="txtcustPhone" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="20px" Width="250px" 
                style="text-align: center; margin-left: 0px;"></asp:TextBox>
        </td>
        <td class="style1">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                ControlToValidate="txtcustPhone" ErrorMessage="من فضلك أدخل رقم هاتف العميل" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style8">
            <asp:Label ID="lbl2" runat="server" Font-Bold="True" Font-Names="arabswell_2" 
                Font-Size="X-Large" style="text-align: left">Address :</asp:Label>
        </td>
        <td class="style5">
            <asp:TextBox ID="txtcustAddress" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="90px" Width="250px" 
                style="margin-left: 0px;" TextMode="MultiLine"></asp:TextBox>
        </td>
        <td class="style6">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                ControlToValidate="txtcustAddress" ErrorMessage="من فضلك أدخل عنوان العميل" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td colspan="3" style="text-align: center">
            <asp:Button ID="btn_Customer" runat="server" Font-Bold="True" 
                Font-Size="Large" style="text-align: center" Text="Add New" Width="110px" 
                onclick="btn_mainlogin_Click" BorderColor="#0066FF" ForeColor="#0066FF" 
                Font-Names="Andalus" Height="30px" />
            <asp:Button ID="Button1" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="Large" Height="30px" Text="Update" BackColor="#FFFF99" 
                onclick="Button1_Click" Width="110px" />
            <asp:Button ID="Button2" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="Large" Height="30px" Text="Delete" BackColor="Black" 
                BorderColor="#CC0000" ForeColor="#CC0000" onclick="Button2_Click" 
                Width="110px" />
            <asp:Button ID="Button3" runat="server" BorderColor="#CC0000" Font-Bold="True" 
                Font-Names="Andalus" Font-Size="Large" ForeColor="#CC0000" Height="30px" 
                Text="Close" onclick="Button3_Click" Width="110px" />
        </td>
    </tr>
    <tr>
        <td colspan="3" style="text-align: center">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                CellPadding="4" DataKeyNames="Cust_Name" DataSourceID="SqlDataSource1" 
                ForeColor="#333333" GridLines="None" 
                onselectedindexchanged="GridView1_SelectedIndexChanged">
                <AlternatingRowStyle BackColor="White" />
                <Columns>
                    <asp:ButtonField ButtonType="Button" CommandName="Select" Text="&gt;&gt;" />
                    <asp:BoundField DataField="Cust_Name" HeaderText="Cust_Name" ReadOnly="True" 
                        SortExpression="Cust_Name" />
                    <asp:BoundField DataField="Cust_Phone" HeaderText="Cust_Phone" 
                        SortExpression="Cust_Phone" />
                    <asp:BoundField DataField="Cust_Address" HeaderText="Cust_Address" 
                        SortExpression="Cust_Address" />
                </Columns>
                <FooterStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#FFCC66" ForeColor="#333333" HorizontalAlign="Center" />
                <RowStyle BackColor="#FFFBD6" ForeColor="#333333" />
                <SelectedRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="Navy" />
                <SortedAscendingCellStyle BackColor="#FDF5AC" />
                <SortedAscendingHeaderStyle BackColor="#4D0000" />
                <SortedDescendingCellStyle BackColor="#FCF6C0" />
                <SortedDescendingHeaderStyle BackColor="#820000" />
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT * FROM [Customer]"></asp:SqlDataSource>
        </td>
    </tr>
</table>

