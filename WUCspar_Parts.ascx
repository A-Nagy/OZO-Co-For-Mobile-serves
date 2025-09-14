<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUCspar_Parts.ascx.cs" Inherits="WUCspar_Parts" %>
<style type="text/css">
    .style1
    {
        text-align: center;
        width: 288px;
    }
    .style2
    {
        text-align: left;
        width: 120px;
    }
</style>
<center>
<table align="center" style="height: 442px; width: 529px; margin-left: 0px">
    <tr>
        <td colspan="3" style="text-align: center">
            <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Chiller" 
                Font-Size="XX-Large" style="text-align: center" 
                Text="قطع غيار الصيانه "></asp:Label>
        </td>
    </tr>
    <tr>
        <td colspan="3" style="text-align: center">
            <asp:Label ID="lblmessageSpar_part" runat="server" Font-Bold="True" 
                Font-Names="arabswell_2" Font-Size="X-Large" ForeColor="Red" 
                style="text-align: center"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style2">
            <asp:Label ID="lbl" runat="server" Font-Bold="True" Font-Names="arabswell_2" 
                Font-Size="X-Large" style="text-align: center">Code :</asp:Label>
        </td>
        <td class="style1">
            <asp:TextBox ID="txtSPartCode" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="20px" Width="200px" 
                style="text-align: center"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                ControlToValidate="txtSPartCode" ErrorMessage="أدخل كود القطعه" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style2">
            <asp:Label ID="lbl0" runat="server" Font-Bold="True" Font-Names="arabswell_2" 
                Font-Size="X-Large" style="text-align: center">Name :</asp:Label>
        </td>
        <td class="style1">
            <asp:TextBox ID="txtSPartName" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="20px" Width="200px" 
                style="text-align: center"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                ControlToValidate="txtSPartName" ErrorMessage="أدخل إسم القطعه" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style2">
            <asp:Label ID="lbl1" runat="server" Font-Bold="True" Font-Names="arabswell_2" 
                Font-Size="X-Large" style="text-align: center">Quntity :</asp:Label>
        </td>
        <td class="style1">
            <asp:TextBox ID="txtSPartQTY" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="20px" Width="200px" 
                style="text-align: center"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                ControlToValidate="txtSpartQTY" ErrorMessage="أدخل عدد القطع" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style2">
            <asp:Label ID="lbl2" runat="server" Font-Bold="True" Font-Names="arabswell_2" 
                Font-Size="X-Large" style="text-align: center">Price :</asp:Label>
        </td>
        <td class="style1">
            <asp:TextBox ID="txtSPartPrice" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="20px" Width="200px" 
                style="text-align: center"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                ControlToValidate="txtSPartPrice" ErrorMessage="أخل سعر القطعه" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style2">
            <asp:Label ID="lbl3" runat="server" Font-Bold="True" Font-Names="arabswell_2" 
                Font-Size="X-Large" style="text-align: center">Store :</asp:Label>
        </td>
        <td class="style1">
            <asp:DropDownList ID="DropDownList1" runat="server" 
                DataSourceID="SqlDataSource1" DataTextField="Store_Address" 
                DataValueField="Store_NO" Font-Bold="True" Font-Size="Medium" Height="25px" 
                Width="200px">
            </asp:DropDownList>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT [Store_NO], [Store_Address] FROM [Store]">
            </asp:SqlDataSource>
        </td>
        <td>
            &nbsp;</td>
    </tr>
    <tr>
        <td colspan="3" style="text-align: center">
            <asp:Button ID="btnCat" runat="server" Font-Bold="True" Font-Size="Large" 
                Text="Add" Width="100px" onclick="btnCat_Click" BackColor="#33CCCC" 
                BorderColor="Black" Font-Names="arabswell_2" />
            <br />
            <asp:Button ID="Button1" runat="server" BorderColor="Blue" Font-Bold="True" 
                Font-Size="Large" ForeColor="#0066FF" onclick="Button1_Click" Text="Update" 
                Width="80px" />
            <asp:Button ID="Button3" OnClientClick="return confirm(' Are You sure to Delete This Spar part ? ')" runat="server" BackColor="Black" BorderColor="Red" 
                Font-Bold="True" Font-Size="Large" ForeColor="Red" onclick="Button3_Click" 
                Text="Delete" Width="80px" />
            <asp:Button ID="Button2" runat="server" BorderColor="Red" Font-Bold="True" 
                Font-Size="Large" ForeColor="Red" onclick="Button2_Click" Text="Close" 
                Width="80px" />
        </td>
    </tr>
    <tr>
        <td colspan="3" style="text-align: center">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                CellPadding="4" DataKeyNames="Spare_Code" DataSourceID="SqlDataSource2" 
                ForeColor="#333333" GridLines="None" Font-Bold="True" 
                Font-Names="arabswell_2" 
                onselectedindexchanged="GridView1_SelectedIndexChanged">
                <AlternatingRowStyle BackColor="White" />
                <Columns>
                    <asp:ButtonField ButtonType="Button" CommandName="Select" Text="&gt;&gt;" />
                    <asp:BoundField DataField="Spare_Code" HeaderText="Spare_Code" ReadOnly="True" 
                        SortExpression="Spare_Code" />
                    <asp:BoundField DataField="Spare_Name" HeaderText="Spare_Name" 
                        SortExpression="Spare_Name" />
                    <asp:BoundField DataField="Spare_QTY" HeaderText="Spare_QTY" 
                        SortExpression="Spare_QTY" />
                    <asp:BoundField DataField="Spare_Price" HeaderText="Spare_Price" 
                        SortExpression="Spare_Price" />
                    <asp:BoundField DataField="Store_NO" HeaderText="Store_NO" 
                        SortExpression="Store_NO" />
                </Columns>
                <EditRowStyle BackColor="#2461BF" />
                <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#EFF3FB" />
                <SelectedRowStyle BackColor="#D1DDF1" Font-Bold="True" ForeColor="#333333" />
                <SortedAscendingCellStyle BackColor="#F5F7FB" />
                <SortedAscendingHeaderStyle BackColor="#6D95E1" />
                <SortedDescendingCellStyle BackColor="#E9EBEF" />
                <SortedDescendingHeaderStyle BackColor="#4870BE" />
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT * FROM [Spare_Parts]"></asp:SqlDataSource>
        </td>
    </tr>
</table>
</center>

