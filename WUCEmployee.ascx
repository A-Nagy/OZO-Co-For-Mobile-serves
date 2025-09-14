<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUCEmployee.ascx.cs" Inherits="WUCEmployee" %>
<style type="text/css">
    .style1
    {
        height: 39px;
    }
    .style2
    {
        width: 260px;
        text-align: center;
    }
    .style3
    {
        width: 205px;
        text-align: left;
    }
    .style4
    {
        width: 205px;
        text-align: left;
        height: 49px;
    }
    .style5
    {
        width: 260px;
        text-align: center;
        height: 49px;
    }
    .style6
    {
        height: 49px;
    }
</style>

<table align="center" style="height: 366px; width: 692px">
    <tr>
        <td class="style1" colspan="3" style="text-align: center">
            <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Chiller" 
                Font-Size="XX-Large" style="text-align: center" Text="شاشه الموظفين"></asp:Label>
        </td>
    </tr>
    <tr>
        <td colspan="3" style="text-align: center">
            <asp:Label ID="lblmessageEmployee" runat="server" Font-Bold="True" 
                Font-Names="Arial Black" Font-Size="X-Large" ForeColor="Red" 
                style="text-align: center"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style3">
            <asp:Label ID="lbl6" runat="server" Font-Bold="True" Font-Names="Arial Black" 
                Font-Size="Large" style="text-align: center">Employee Image :</asp:Label>
        </td>
        <td class="style2">
            <asp:Image ID="Image1" runat="server" Height="150px" Width="220px" />
        </td>
        <td>
            <asp:FileUpload ID="FileUploadEmp" runat="server" Width="167px" />
        </td>
    </tr>
    <tr>
        <td class="style3">
            <asp:Label ID="lbl" runat="server" Font-Bold="True" Font-Names="Arial Black" 
                Font-Size="X-Large" style="text-align: center">Employee ID :</asp:Label>
        </td>
        <td class="style2">
            <asp:TextBox ID="txtEmp_ID" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="20px" Width="223px" 
                ontextchanged="txtEmp_ID_TextChanged" style="text-align: center"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
                ControlToValidate="txtEmp_ID" ErrorMessage="لا يجب ترك هذا الحقل فارغاً" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style3">
            <asp:Label ID="lbl0" runat="server" Font-Bold="True" Font-Names="Arial Black" 
                Font-Size="X-Large" style="text-align: center">Name :</asp:Label>
        </td>
        <td class="style2">
            <asp:TextBox ID="txtEmp_Name" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="20px" Width="223px" 
                style="text-align: center"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                ControlToValidate="txtEmp_Name" ErrorMessage="لا يجب ترك هذا الحقل فارغاً" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style4">
            <asp:Label ID="lbl3" runat="server" Font-Bold="True" Font-Names="Arial Black" 
                Font-Size="X-Large" style="text-align: center">Gendar :</asp:Label>
        </td>
        <td class="style5">
            <asp:DropDownList ID="DDL_Emp_Gendar" runat="server" Font-Bold="True" 
                Font-Size="Medium" Height="30px" style="text-align: center" Width="218px" 
                BackColor="Silver">
                <asp:ListItem Value="M">Male</asp:ListItem>
                <asp:ListItem Value="F">Female</asp:ListItem>
            </asp:DropDownList>
        </td>
        <td class="style6">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style3">
            <asp:Label ID="lbl2" runat="server" Font-Bold="True" Font-Names="Arial Black" 
                Font-Size="X-Large" style="text-align: center">Address :</asp:Label>
        </td>
        <td class="style2">
            <asp:TextBox ID="txtEmpAddress" runat="server" Font-Bold="True" 
                Font-Size="Medium" Height="70px" style="text-align: center" 
                TextMode="MultiLine" Width="220px"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                ControlToValidate="txtEmpAddress" ErrorMessage="لا يجب ترك هذا الحقل فارغاً" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style3">
            <asp:Label ID="lbl1" runat="server" Font-Bold="True" Font-Names="Arial Black" 
                Font-Size="Large" style="text-align: center">Phone Number :</asp:Label>
        </td>
        <td class="style2">
            <asp:TextBox ID="txtEmp_Phone" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="20px" Width="220px" 
                style="text-align: center"></asp:TextBox>
        </td>
        <td>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                ControlToValidate="txtEmp_Phone" ErrorMessage="لا يجب ترك هذا الحقل فارغاً" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style3">
            <asp:Label ID="lbl4" runat="server" Font-Bold="True" Font-Names="Arial Black" 
                Font-Size="X-Large" style="text-align: center">E-Mail :</asp:Label>
        </td>
        <td class="style2">
            <asp:TextBox ID="txtEmp_E_Mail" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="20px" Width="223px" 
                style="text-align: center"></asp:TextBox>
        </td>
        <td>
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style3">
            <asp:Label ID="lbl5" runat="server" Font-Bold="True" Font-Names="Arial Black" 
                Font-Size="X-Large" style="text-align: center">Birth Date :</asp:Label>
        </td>
        <td class="style2">
            <asp:TextBox ID="txtEmp_BDate" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="20px" Width="223px" 
                TextMode="Date" style="text-align: center"></asp:TextBox>
        </td>
        <td>
            &nbsp;</td>
    </tr>
    <tr>
        <td colspan="3" style="text-align: center">
            <asp:Button ID="BtnEmployee" runat="server" Font-Bold="True" Font-Size="Large" 
                Text="Add New" Width="160px" onclick="Button1_Click" BackColor="#FFFF99" 
                BorderColor="#FF6600" />
            <asp:Button ID="btnUpdate" runat="server" BorderColor="#0066FF" 
                Font-Bold="True" Font-Size="Large" ForeColor="#0066FF" Height="33px" 
                onclick="btnUpdate_Click" Text="Update" Width="160px" />
            <asp:Button ID="btnDel" runat="server" BackColor="Black" BorderColor="Red" 
                Font-Bold="True" Font-Size="Large" ForeColor="Red" Height="33px" 
                onclick="btnDel_Click" Text="Delete" Width="160px" />
            <asp:Button ID="Button1" runat="server" Font-Bold="True" Font-Size="Large" 
                ForeColor="Red" Height="33px" onclick="Button1_Click1" Text="Close" 
                Width="160px" />
        </td>
    </tr>
    <tr>
        <td colspan="3" style="text-align: center">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" 
                CellPadding="3" DataKeyNames="Emp_ID" DataSourceID="SqlDataSource1" 
                ForeColor="Black" GridLines="Vertical" 
                onselectedindexchanged="GridView1_SelectedIndexChanged">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:ButtonField ButtonType="Button" CommandName="Select" Text="&gt;&gt;" />
                    <asp:BoundField DataField="Emp_ID" HeaderText="Emp_ID" ReadOnly="True" 
                        SortExpression="Emp_ID" />
                    <asp:BoundField DataField="Emp_Name" HeaderText="Emp_Name" 
                        SortExpression="Emp_Name" />
                    <asp:BoundField DataField="Emp_Phone" HeaderText="Emp_Phone" 
                        SortExpression="Emp_Phone" />
                    <asp:BoundField DataField="Emp_Address" HeaderText="Emp_Address" 
                        SortExpression="Emp_Address" />
                    <asp:BoundField DataField="Emp_Gendar" HeaderText="Emp_Gendar" 
                        SortExpression="Emp_Gendar" />
                    <asp:BoundField DataField="E_Mail" HeaderText="E_Mail" 
                        SortExpression="E_Mail" />
                    <asp:BoundField DataField="B_Date" HeaderText="B_Date" 
                        SortExpression="B_Date" />
                </Columns>
                <FooterStyle BackColor="#CCCCCC" />
                <HeaderStyle BackColor="Black" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#999999" ForeColor="Black" HorizontalAlign="Center" />
                <SelectedRowStyle BackColor="#000099" Font-Bold="True" ForeColor="White" />
                <SortedAscendingCellStyle BackColor="#F1F1F1" />
                <SortedAscendingHeaderStyle BackColor="#808080" />
                <SortedDescendingCellStyle BackColor="#CAC9C9" />
                <SortedDescendingHeaderStyle BackColor="#383838" />
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT * FROM [Employee]"></asp:SqlDataSource>
        </td>
    </tr>
</table>

