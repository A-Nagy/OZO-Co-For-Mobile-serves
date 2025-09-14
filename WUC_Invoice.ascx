<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_Invoice.ascx.cs" Inherits="WUC_Invoice" %>
<style type="text/css">
    .style4
    {
        text-align: center;
        width: 186px;
        height: 35px;
    }
    .style6
    {
        text-align: left;
        width: 186px;
        height: 2px;
    }
    .style7
    {
        text-align: center;
        height: 2px;
    }
    .style8
    {
        text-align: left;
        height: 2px;
    }
    .style9
    {
        text-align: center;
        height: 35px;
    }
    .style10
    {
        height: 35px;
    }
    .style11
    {
        text-align: center;
        height: 20px;
    }
    .style12
    {
        text-align: left;
        width: 186px;
        height: 26px;
    }
    .style14
    {
        text-align: left;
        height: 26px;
    }
    .style15
    {
        text-align: center;
        height: 26px;
    }
    .style16
    {
        text-align: left;
        width: 186px;
        height: 31px;
    }
    .style18
    {
        text-align: left;
        height: 31px;
    }
    .style19
    {
        text-align: center;
        height: 31px;
    }
    .style20
    {
        text-align: left;
        width: 186px;
        height: 22px;
    }
    .style21
    {
        text-align: center;
        height: 22px;
    }
    .style22
    {
        text-align: left;
        height: 22px;
    }
    .style23
    {
        text-align: left;
        width: 186px;
        height: 40px;
    }
    .style24
    {
        text-align: center;
        height: 40px;
    }
    .style25
    {
        text-align: left;
        height: 40px;
    }
    .style26
    {
        text-align: left;
        width: 186px;
        height: 23px;
    }
    .style27
    {
        text-align: center;
        height: 23px;
    }
    .style28
    {
        text-align: left;
        height: 23px;
    }
    .style29
    {
        height: 18px;
    }
    .style30
    {
        text-align: center;
        height: 72px;
    }
    .style35
    {
        text-align: left;
        width: 186px;
        height: 18px;
    }
    .style36
    {
        text-align: center;
        height: 18px;
    }
    .style37
    {
        text-align: center;
        height: 49px;
    }
</style>

<table align="center" style="height: 562px; width: 766px">
    <tr>
        <td class="style4">
            </td>
        <td class="style9">
            <asp:Label ID="Label9" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="XX-Large" Text="Fainal Invoice "></asp:Label>
        </td>
        <td class="style10">
            </td>
    </tr>
    <tr>
        <td class="style11" colspan="3">
            <asp:Label ID="lblMSG_Invoice" runat="server" Font-Bold="True" Font-Names=" " 
                Font-Size="Large" ForeColor="Red"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style6">
            <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Invoice NO :"></asp:Label>
        </td>
        <td class="style7">
            <asp:TextBox ID="txtInv_NO" runat="server" Font-Bold="True" Font-Size="Medium" 
                Height="17px" Width="230px" style="text-align: center"></asp:TextBox>
        </td>
        <td class="style8">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                ControlToValidate="txtInv_NO" ErrorMessage="من فضلك أدخل رقم الفاتوره" 
                Font-Bold="True" ForeColor="#CC0000"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style12">
            <asp:Label ID="Label8" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Customer Name :"></asp:Label>
        </td>
        <td class="style15">
            <asp:DropDownList ID="DDL_Cust_Name" runat="server" 
                DataSourceID="SqlDataSource2" DataTextField="Cust_Name" 
                DataValueField="Cust_Name" Font-Bold="True" Font-Size="Medium" Height="30px" 
                Width="230px" BackColor="Silver">
            </asp:DropDownList>
            <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT * FROM [Customer]"></asp:SqlDataSource>
        </td>
        <td class="style14">
            </td>
    </tr>
    <tr>
        <td class="style16">
            <asp:Label ID="Label7" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Phone Name :"></asp:Label>
        </td>
        <td class="style19">
            <asp:DropDownList ID="DDL_Main_NO" runat="server" BackColor="Silver" 
                DataSourceID="SqlDataSource3" DataTextField="Phone_Name" 
                DataValueField="Main_NO" Font-Bold="True" Font-Size="Medium" Height="30px" 
                Width="230px">
            </asp:DropDownList>
            <asp:SqlDataSource ID="SqlDataSource3" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT * FROM [Maintance]"></asp:SqlDataSource>
        </td>
        <td class="style18">
            </td>
    </tr>
    <tr>
        <td class="style16">
            <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Taken Date :"></asp:Label>
        </td>
        <td class="style19">
            <asp:TextBox ID="txt_T_Date" runat="server" Font-Bold="True" Font-Size="Medium" 
                Height="17px" TextMode="Date" Width="230px" style="text-align: center"></asp:TextBox>
        </td>
        <td class="style18">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                ControlToValidate="txtInv_NO" ErrorMessage="من فضلك أدخل تارخ الإستلام" 
                Font-Bold="True" ForeColor="#CC0000"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style20">
            <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Receive Date :"></asp:Label>
        </td>
        <td class="style21">
            <asp:TextBox ID="txt_R_Date" runat="server" Font-Bold="True" Font-Size="Medium" 
                Height="17px" TextMode="Date" Width="230px" style="text-align: center"></asp:TextBox>
        </td>
        <td class="style22">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                ControlToValidate="txtInv_NO" ErrorMessage="من فضلك أدخل تاريخ التسليم" 
                Font-Bold="True" ForeColor="#CC0000"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style23">
            <asp:Label ID="Label6" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Details :"></asp:Label>
        </td>
        <td class="style24">
            <asp:TextBox ID="txtDetails" runat="server" Font-Bold="True" Font-Size="Medium" 
                Height="60px" TextMode="MultiLine" Width="230px" 
                style="text-align: center"></asp:TextBox>
        </td>
        <td class="style25">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                ControlToValidate="txtInv_NO" ErrorMessage="من فضلك أدخل التفاصيل" 
                Font-Bold="True" ForeColor="#CC0000"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style26">
            <asp:Label ID="Label4" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Warranty :"></asp:Label>
        </td>
        <td class="style27">
            <asp:TextBox ID="txtWarranty" runat="server" Font-Bold="True" 
                Font-Size="Medium" Height="17px" Width="230px" style="text-align: center"></asp:TextBox>
        </td>
        <td class="style28">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" 
                ControlToValidate="txtInv_NO" ErrorMessage="من فضلك أدخل الضمان إن وجد" 
                Font-Bold="True" ForeColor="#CC0000"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style35">
            <asp:Label ID="Label5" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="Price :"></asp:Label>
        </td>
        <td class="style36">
            <asp:TextBox ID="txtPrice" runat="server" Font-Bold="True" Font-Size="Medium" 
                Height="17px" Width="230px" style="text-align: center"></asp:TextBox>
        </td>
        <td class="style29">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
                ControlToValidate="txtInv_NO" ErrorMessage="من فضلك أدخل السعر" 
                Font-Bold="True" ForeColor="#CC0000"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style37" colspan="3">
            <asp:Button ID="Button2" runat="server" BackColor="#FFFFCC" BorderColor="Black" 
                Font-Bold="True" Font-Names="Andalus" Font-Size="Large" ForeColor="Black" 
                Height="28px" Text="Record" Width="100px" onclick="Button2_Click1" />
&nbsp;
            <asp:Button ID="Button1" runat="server" BackColor="#CCCCCC" 
                BorderColor="#0099FF" Font-Bold="True" Font-Names="Andalus" Font-Size="Large" 
                ForeColor="#0066FF" Height="28px" Text="Update" Width="100px" 
                onclick="Button1_Click1" />
&nbsp;
            <asp:Button ID="Button3" runat="server" BackColor="Black" BorderColor="#CC0000" 
                Font-Bold="True" Font-Names="Andalus" Font-Size="Large" ForeColor="#CC0000" 
                Height="28px" Text="Delete" Width="100px" onclick="Button3_Click" />
&nbsp;
            <asp:Button ID="Button4" runat="server" BorderColor="#CC0000" Font-Bold="True" 
                Font-Names="Andalus" Font-Size="Large" ForeColor="#CC0000" Height="28px" 
                Text="Close" Width="100px" onclick="Button4_Click" />
        </td>
    </tr>
    <tr>
        <td class="style30" colspan="3">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                CellPadding="4" DataKeyNames="Inv_NO" DataSourceID="SqlDataSource1" 
                ForeColor="#333333" GridLines="None" 
                onselectedindexchanged="GridView1_SelectedIndexChanged">
                <AlternatingRowStyle BackColor="White" />
                <Columns>
                    <asp:ButtonField ButtonType="Button" CommandName="Select" Text="&gt;&gt;" />
                    <asp:BoundField DataField="Inv_NO" HeaderText="Inv_NO" ReadOnly="True" 
                        SortExpression="Inv_NO" />
                    <asp:BoundField DataField="Taken_Date" HeaderText="Taken_Date" 
                        SortExpression="Taken_Date" />
                    <asp:BoundField DataField="Receive_Date" HeaderText="Receive_Date" 
                        SortExpression="Receive_Date" />
                    <asp:BoundField DataField="Warranty" HeaderText="Warranty" 
                        SortExpression="Warranty" />
                    <asp:BoundField DataField="Inv_Price" HeaderText="Inv_Price" 
                        SortExpression="Inv_Price" />
                    <asp:BoundField DataField="Inv_Desc" HeaderText="Inv_Desc" 
                        SortExpression="Inv_Desc" />
                    <asp:BoundField DataField="Main_NO" HeaderText="Main_NO" 
                        SortExpression="Main_NO" />
                    <asp:BoundField DataField="Cust_Name" HeaderText="Cust_Name" 
                        SortExpression="Cust_Name" />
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
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT * FROM [Invoice]"></asp:SqlDataSource>
        </td>
    </tr>
</table>

