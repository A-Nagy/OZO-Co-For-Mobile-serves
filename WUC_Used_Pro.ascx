<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_Used_Pro.ascx.cs" Inherits="WUC_Used_Pro" %>
<style type="text/css">
    .style1
    {
        height: 39px;
    }
    .style2
    {
        height: 29px;
    }
    .style5
    {
        text-align: left;
    }
    .style6
    {
        width: 205px;
        text-align: right;
    }
    .style10
    {
        text-align: left;
        width: 118px;
    }
    .style12
    {
        width: 205px;
        height: 106px;
        text-align: right;
    }
    .style13
    {
        width: 205px;
        height: 128px;
        text-align: right;
    }
    .style19
    {
        width: 89px;
        text-align: right;
    }
    .style20
    {
        width: 89px;
        height: 106px;
        text-align: right;
    }
    .style22
    {
        width: 89px;
        height: 128px;
        text-align: right;
    }
    .style28
    {
        text-align: right;
    }
    .style29
    {
        text-align: left;
    }
    .style30
    {
        width: 205px;
        text-align: left;
    }
    .style31
    {
        width: 202px;
        text-align: left;
    }
    .style32
    {
        width: 202px;
        text-align: right;
    }
    .style33
    {
        text-align: left;
        height: 32px;
    }
    .style34
    {
        width: 202px;
        text-align: right;
        height: 32px;
    }
    .style35
    {
        width: 89px;
        text-align: right;
        height: 32px;
    }
    .style36
    {
        width: 205px;
        text-align: left;
        height: 32px;
    }
</style>
<center>
<table align="center" style="height: 546px; width: 725px">
    <tr>
    <center >
        <td class="style1" colspan="4">
            &nbsp;
            <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="‘Â«» „Õÿ¯„" 
                Font-Size="XX-Large" 
                Text="Used Product Screen"></asp:Label>
        </td>
        </center>
    </tr>
    <tr>
        <td class="style2" colspan="4">
            <asp:Label ID="lblmessageUsed" runat="server" Font-Bold="True" 
                Font-Names="Arial Black" Font-Size="X-Large" ForeColor="Red" 
                style="text-align: center"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style5">
            <asp:Label ID="lbl" runat="server" Font-Bold="True" Font-Names="arabswell_2" 
                Font-Size="X-Large" style="text-align: center">Code :</asp:Label>
        </td>
        <td class="style31">
            <asp:TextBox ID="txt_Used_Code" runat="server" Font-Bold="True" 
                Font-Size="Medium" Height="30px" Width="200px" style="text-align: center" 
                ReadOnly="True" ForeColor="Black"></asp:TextBox>
            <br />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                ControlToValidate="txt_Used_Code" ErrorMessage="من فضلك أدخل الكود" 
                Font-Bold="True" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td class="style19">
            <asp:Label ID="lbl0" runat="server" Font-Bold="True" Font-Names="arabswell_2" 
                Font-Size="X-Large" style="text-align: center">Name :</asp:Label>
        </td>
        <td class="style6">
            <asp:TextBox ID="txt_Used_Name" runat="server" Font-Bold="True" 
                Font-Size="Medium" Height="30px" Width="200px" style="text-align: center" 
                ForeColor="Black"></asp:TextBox>
            <br />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                ControlToValidate="txt_Used_Name" ErrorMessage="من فضلك أدخل اسم المنتج" 
                Font-Bold="True" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style10" rowspan="2">
            <asp:Label ID="lbl16" runat="server" Font-Bold="True" Font-Names="arabswell_2" 
                Font-Size="X-Large" style="text-align: center">Image :</asp:Label>
        </td>
        <td class="style31" rowspan="2">
            <asp:Image ID="Image1" runat="server" Height="155px" Width="200px" />
            <br />
            <asp:FileUpload ID="FileUpload1" runat="server" Width="135px" Height="21px" />
            <br />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
                ControlToValidate="FileUpload1" ErrorMessage="قم برفع صوره للمنتج" 
                Font-Bold="True" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td class="style20">
            <asp:Label ID="lbl11" runat="server" Font-Bold="True" Font-Names="arabswell_2" 
                Font-Size="X-Large" style="text-align: center">Details :</asp:Label>
        </td>
        <td class="style12">
            <asp:TextBox ID="txt_Used_Details" runat="server" Font-Bold="True" 
                Font-Size="Medium" Height="80px" TextMode="MultiLine" Width="200px" 
                style="text-align: center" ForeColor="Black"></asp:TextBox>
            <br />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                ControlToValidate="txt_Used_Details" ErrorMessage="قم بإدخال تفاصيل المنتج" 
                Font-Bold="True" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style22">
            <asp:Label ID="lbl15" runat="server" Font-Bold="True" Font-Names="arabswell_2" 
                Font-Size="X-Large" style="text-align: center">Price :</asp:Label>
        </td>
        <td class="style13">
            <asp:TextBox ID="txt_Used_Price" runat="server" Font-Bold="True" 
                Font-Size="Medium" Height="30px" Width="200px" style="text-align: center" 
                ontextchanged="txt_Used_Price_TextChanged" ForeColor="Black"></asp:TextBox>
            <br />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                ControlToValidate="txt_Used_Price" ErrorMessage="من فضلك أدخل السعر" 
                Font-Bold="True" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style5">
            <asp:Label ID="lbl17" runat="server" Font-Bold="True" Font-Names="arabswell_2" 
                Font-Size="X-Large" style="text-align: center">Category :</asp:Label>
        </td>
        <td class="style32">
            <div class="style29">
            <asp:DropDownList ID="DropDownList1" runat="server" 
                DataSourceID="SqlDataSource1" DataTextField="Cat_Name" DataValueField="Cat_NO" 
                Font-Bold="True" Font-Size="Medium" Height="30px" Width="200px" 
                    ForeColor="Black">
            </asp:DropDownList>
            </div>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT * FROM [Category]"></asp:SqlDataSource>
        </td>
        <td class="style19">
            <asp:Label ID="lbl18" runat="server" Font-Bold="True" Font-Names="arabswell_2" 
                Font-Size="X-Large" style="text-align: center">Store :</asp:Label>
        </td>
        <td class="style6">
            <asp:DropDownList ID="DropDownList2" runat="server" 
                DataSourceID="SqlDataSource2" DataTextField="Store_Address" 
                DataValueField="Store_NO" Font-Bold="True" Font-Size="Medium" Height="30px" 
                Width="200px" ForeColor="Black">
            </asp:DropDownList>
            <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT * FROM [Store]"></asp:SqlDataSource>
        </td>
    </tr>
    <tr>
        <td class="style33">
        </td>
        <td class="style34">
        </td>
        <td class="style35">
            </td>
        <td class="style36">
            </td>
    </tr>
    <tr>
        <td class="style5">
            &nbsp;</td>
        <td class="style28" colspan="2">
            <asp:Button ID="btnInsert" runat="server" BorderColor="Black" 
                Font-Bold="True" Font-Size="Large" onclick="btnInsert_Click" Text="Insert" 
                Width="100px" ForeColor="Black" Height="33px" />
            &nbsp;&nbsp;
            <asp:Button ID="BTNUpdate" runat="server" BorderColor="White" 
                Font-Bold="True" Font-Size="Large" ForeColor="White" Text="Update" 
                Width="100px" onclick="BTNUpdate_Click" Height="33px" />
            &nbsp;&nbsp;
            <asp:Button ID="Button3" OnClientClick="return confirm(' Are You sure to Delete This Product ? ')" runat="server" BackColor="Black" BorderColor="Red" 
                Font-Bold="True" Font-Size="Large" ForeColor="Red" Text="Delete" 
                Width="100px" onclick="Button3_Click" Height="33px" />
            &nbsp;&nbsp;
        </td>
        <td class="style30">
            <asp:Button ID="Button4" runat="server" BorderColor="#CC0000" Font-Bold="True" 
                Font-Size="Large" ForeColor="#CC0000" Text="Close" Width="100px" 
                onclick="Button4_Click" Height="33px" />
        </td>
    </tr>
    <tr>
        <td class="style5" colspan="4">
            <asp:GridView ID="GridViewUsed" runat="server" AutoGenerateColumns="False" 
                CellPadding="4" DataKeyNames="Used_Code" DataSourceID="SqlDataSource4" 
                ForeColor="Black" GridLines="Horizontal" 
                onselectedindexchanged="GridView1_SelectedIndexChanged" BorderStyle="None" 
                Caption="Data View" CaptionAlign="Top" Font-Bold="True" 
                Font-Names="Andalus" Width="739px" BackColor="White" BorderColor="#CCCCCC" 
                BorderWidth="1px">
                <Columns>
                    <asp:ButtonField ButtonType="Button" CommandName="Select" Text="&gt;&gt;" />
                    <asp:BoundField DataField="Used_Code" HeaderText="Used_Code" ReadOnly="True" 
                        SortExpression="Used_Code" />
                    <asp:BoundField DataField="Used_Name" HeaderText="Used_Name" 
                        SortExpression="Used_Name" />
                    <asp:BoundField DataField="Used_Details" HeaderText="Used_Details" 
                        SortExpression="Used_Details" />
                    <asp:BoundField DataField="Used_Price" HeaderText="Used_Price" 
                        SortExpression="Used_Price" />
                    <asp:BoundField DataField="Cat_Code" HeaderText="Cat_Code" 
                        SortExpression="Cat_Code" />
                    <asp:BoundField DataField="Store_NO" HeaderText="Store_NO" 
                        SortExpression="Store_NO" />
                </Columns>
                <EditRowStyle BorderStyle="Dashed" />
                <FooterStyle BackColor="#CCCC99" ForeColor="Black" />
                <HeaderStyle BackColor="#333333" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="White" ForeColor="Black" HorizontalAlign="Right" />
                <SelectedRowStyle BackColor="#CC3333" Font-Bold="True" ForeColor="White" />
                <SortedAscendingCellStyle BackColor="#F7F7F7" />
                <SortedAscendingHeaderStyle BackColor="#4B4B4B" />
                <SortedDescendingCellStyle BackColor="#E5E5E5" />
                <SortedDescendingHeaderStyle BackColor="#242121" />
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource3" runat="server"></asp:SqlDataSource>
            <asp:SqlDataSource ID="SqlDataSource4" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT * FROM [Product_Used]"></asp:SqlDataSource>
        </td>
    </tr>
    </table>
</center>

