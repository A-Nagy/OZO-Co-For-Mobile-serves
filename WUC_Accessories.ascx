<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_Accessories.ascx.cs" Inherits="WUC_Accessories" %>
<style type="text/css">

    .style9
    {
        text-align: left;
        height: 55px;
    }
    .style11
    {
        height: 55px;
        width: 293px;
        text-align: left;
    }
    .style6
    {
        text-align: center;
    }
    .style15
    {
        height: 55px;
        width: 183px;
    }
    .style17
    {
        width: 183px;
    }
    .style19
    {
        width: 293px;
        text-align: left;
    }
    .style20
    {
        text-align: center;
    }
    .style21
    {
        text-align: center;
        height: 25px;
    }
    .style22
    {
        text-align: left;
        height: 88px;
    }
    .style23
    {
        width: 293px;
        text-align: left;
        height: 88px;
    }
    .style24
    {
        width: 183px;
        height: 88px;
    }
    .style25
    {
        text-align: left;
        height: 94px;
    }
    .style26
    {
        width: 293px;
        text-align: left;
        height: 94px;
    }
    .style27
    {
        width: 183px;
        height: 94px;
    }
    .style28
    {
        text-align: left;
    }
</style>

<table align="center" style="height: 582px; width: 978px">
    <tr>
        <td class="style21" colspan="4">
            <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="‘Â«» „Õÿ¯„" 
                Font-Size="XX-Large" style="text-align: center" Text="Accessories Screen"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style21" colspan="4">
            <asp:Label ID="lblmessageAccess" runat="server" Font-Bold="True" 
                Font-Names="Arial Black" Font-Size="X-Large" ForeColor="Red" 
                style="text-align: center"></asp:Label>
            <br />
        </td>
    </tr>
    <tr>
        <td class="style9">
            <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Code :"></asp:Label>
        </td>
        <td class="style11">
            <asp:TextBox ID="txtAccess_Code" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="25px" style="text-align: center" 
                Width="223px" ReadOnly="True"></asp:TextBox>
        </td>
        <td class="style15">
            <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Name :"></asp:Label>
        </td>
        <td class="style15">
            <asp:TextBox ID="txtAccess_Name" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="25px" style="text-align: center" 
                Width="223px"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
                ControlToValidate="txtAccess_Name" ErrorMessage="من فضلك إسم الإكسسوار" 
                Font-Bold="True" Font-Size="Medium" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style28">
            <asp:Label ID="Label4" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Details :"></asp:Label>
        </td>
        <td class="style19">
            <asp:TextBox ID="txtAccess_Details" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="25px" style="text-align: center" 
                Width="223px"></asp:TextBox>
            <br />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" 
                ControlToValidate="txtAccess_Details" ErrorMessage="من فضلك التفاصيل" 
                Font-Bold="True" Font-Size="Medium" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
        </td>
        <td class="style17">
            &nbsp;</td>
        <td class="style17" rowspan="3">
            <asp:FileUpload ID="FileUpload1" runat="server" Height="20px" />
            <br />
            <asp:Image ID="Image1" runat="server" Height="160px" Width="218px" />
        </td>
    </tr>
    <tr>
        <td class="style28">
            <asp:Label ID="Label5" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Color :"></asp:Label>
        </td>
        <td class="style19">
            <asp:TextBox ID="txtAccess_Color" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="25px" style="text-align: center" 
                Width="223px"></asp:TextBox>
        </td>
        <td class="style17">
            <asp:Label ID="Label11" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Image :"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style22">
            <asp:Label ID="Label7" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Warranty :"></asp:Label>
        </td>
        <td class="style23">
            <asp:TextBox ID="txtAccess_Warranty" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="25px" style="text-align: center" 
                Width="223px"></asp:TextBox>
        </td>
        <td class="style24">
            </td>
    </tr>
    <tr>
        <td class="style25">
            <asp:Label ID="Label8" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Price :"></asp:Label>
        </td>
        <td class="style26">
            <asp:TextBox ID="txtAccess_Price" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="25px" style="text-align: center" 
                Width="223px"></asp:TextBox>
            <br />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" 
                ControlToValidate="txtAccess_Price" ErrorMessage="من فضلك أدخل السعر" 
                Font-Bold="True" Font-Size="Medium" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
        </td>
        <td class="style27">
            <asp:Label ID="Label10" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Category :"></asp:Label>
        </td>
        <td class="style27">
            <asp:DropDownList ID="DDL_Access_Cat" runat="server" 
                DataSourceID="SqlDataSource1" DataTextField="Access_Cat_Name" 
                DataValueField="Access_Cat_No" Font-Bold="True" Font-Size="Medium" 
                Height="25px" Width="223px" ForeColor="Black">
            </asp:DropDownList>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT * FROM [Accesssories_Category]"></asp:SqlDataSource>
        </td>
    </tr>
    <tr>
        <td class="style28">
            <asp:Label ID="Label9" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Quantity :"></asp:Label>
        </td>
        <td class="style19">
            <asp:TextBox ID="txtAccess_QTY" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="25px" style="text-align: center" 
                Width="223px"></asp:TextBox>
            <br />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" 
                ControlToValidate="txtAccess_QTY" ErrorMessage="من فضلك أدخل الكميه" 
                Font-Bold="True" Font-Size="Medium" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
        </td>
        <td class="style17">
            <asp:Label ID="Label6" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Store :"></asp:Label>
        </td>
        <td class="style17">
            <asp:DropDownList ID="DDL_Access_Store" runat="server" 
                DataSourceID="SqlDataSource2" DataTextField="Store_Address" 
                DataValueField="Store_NO" Font-Bold="True" Font-Size="Medium" Height="25px" 
                Width="223px" ForeColor="Black">
            </asp:DropDownList>
            <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT * FROM [Store]"></asp:SqlDataSource>
        </td>
    </tr>
    <tr>
        <td class="style6" colspan="4">
            <asp:Button ID="btnProduct" runat="server" BackColor="#FFFF99" Font-Bold="True" 
                Font-Size="Medium" Height="30px" onclick="btnProduct_Click" Text="Add New" 
                Width="100px" ForeColor="Black" />
            &nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="btnUpdate" runat="server" BackColor="#00FFCC" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="30px" onclick="btnUpdate_Click" 
                Text="Update" Width="100px" />
            &nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="btnclose" runat="server" Font-Bold="True" Font-Size="Medium" 
                ForeColor="Red" Height="30px" onclick="btnclose_Click" Text="Close" 
                Width="100px" />
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:Button ID="BtnDel" OnClientClick="return confirm(' Are You sure to Delete This Product ? ')" runat="server" BackColor="Black" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Red" Height="30px" onclick="BtnDel_Click" 
                Text="Delete" Width="100px" />
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            </td>
    </tr>
    <tr>
        <td colspan="4" style="direction: ltr" class="style20">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                CellPadding="4" DataKeyNames="Access_Code" DataSourceID="SqlDataSource3" 
                ForeColor="Black" GridLines="Horizontal" 
                onselectedindexchanged="GridView1_SelectedIndexChanged" 
                style="text-align: center" BackColor="White" BorderColor="#CCCCCC" 
                BorderStyle="None" BorderWidth="1px" Width="1001px">
                <Columns>
                    <asp:ButtonField ButtonType="Button" CommandName="Select" Text="&gt;&gt;" />
                    <asp:BoundField DataField="Access_Code" HeaderText="Access_Code" 
                        ReadOnly="True" SortExpression="Access_Code" />
                    <asp:BoundField DataField="Access_Name" HeaderText="Access_Name" 
                        SortExpression="Access_Name" />
                    <asp:BoundField DataField="Access_Details" HeaderText="Access_Details" 
                        SortExpression="Access_Details" />
                    <asp:BoundField DataField="Access_Color" HeaderText="Access_Color" 
                        SortExpression="Access_Color" />
                    <asp:BoundField DataField="Access_Warranty" HeaderText="Access_Warranty" 
                        SortExpression="Access_Warranty" />
                    <asp:BoundField DataField="Access_Price" HeaderText="Access_Price" 
                        SortExpression="Access_Price" />
                    <asp:BoundField DataField="Access_QTY" HeaderText="Access_QTY" 
                        SortExpression="Access_QTY" />
                    <asp:BoundField DataField="Access_Cat_Code" HeaderText="Access_Cat_Code" 
                        SortExpression="Access_Cat_Code" />
                    <asp:BoundField DataField="Store_NO" HeaderText="Store_NO" 
                        SortExpression="Store_NO" />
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
            <asp:SqlDataSource ID="SqlDataSource3" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT * FROM [Accessories]"></asp:SqlDataSource>
        </td>
    </tr>
</table>

