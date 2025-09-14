<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUCProduct.ascx.cs" Inherits="WUCProduct" %>
<style type="text/css">
    .style3
    {
        text-align: left;
        height: 65px;
        width: 194px;
    }
    .style6
    {
        text-align: center;
    }
    .style7
    {
        width: 210px;
    }
    .style8
    {
        height: 65px;
        width: 210px;
    }
    .style10
    {
        width: 194px;
        text-align: left;
    }
    .style14
    {
        width: 194px;
        text-align: left;
        height: 50px;
    }
    .style15
    {
        width: 210px;
        height: 50px;
    }
    .style21
    {
        width: 194px;
        text-align: left;
        height: 64px;
    }
    .style22
    {
        width: 210px;
        height: 64px;
    }
    .style32
    {
        width: 174px;
    }
    .style33
    {
        height: 65px;
        width: 174px;
    }
    .style35
    {
        width: 203px;
    }
    .style36
    {
        height: 65px;
        width: 203px;
    }
    .style37
    {
        height: 12px;
    }
    .style38
    {
        text-align: left;
        height: 75px;
        width: 194px;
    }
    .style39
    {
        height: 75px;
        width: 210px;
    }
    .style40
    {
        height: 75px;
        width: 174px;
    }
    .style41
    {
        height: 75px;
        width: 203px;
    }
</style>
<center>
<table align="center" style="height: 758px; width: 1108px">
    <tr>
        <td colspan="4" style="text-align: center">
            <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="XX-Large" style="text-align: center" 
                Text="Product Screen"></asp:Label>
        </td>
    </tr>
    <tr>
        <td colspan="4" style="text-align: center" class="style37">
            <asp:Label ID="lblmessageProduct" runat="server" Font-Bold="True" 
                Font-Names="Arial Black" Font-Size="X-Large" ForeColor="Red" 
                style="text-align: center"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style38">
            <asp:Label ID="lbl" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" style="text-align: center">Product Code :</asp:Label>
        </td>
        <td class="style39">
            <asp:TextBox ID="txtpro_ID" runat="server" Font-Bold="True" Font-Size="Medium" 
                Height="30px" Width="223px" ontextchanged="txtpro_ID_TextChanged" 
                ReadOnly="True" style="text-align: center" ForeColor="Black"></asp:TextBox>
        </td>
        <td class="style40">
            <asp:Label ID="lbl0" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" style="text-align: center">Product Name :</asp:Label>
        </td>
        <td class="style41">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                ControlToValidate="txtpro_Name" ErrorMessage="من فضلك أدخل إسم المنتج" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
            <br />
            <asp:TextBox ID="txtpro_Name" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="37px" Width="223px" 
                style="text-align: center"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="style14">
            <asp:Label ID="lbl11" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" style="text-align: center">Product Details :</asp:Label>
        </td>
        <td class="style15">
            <asp:TextBox ID="txtpro_Details" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="60px" Width="223px" 
                style="text-align: center" TextMode="MultiLine"></asp:TextBox>
            <br />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                ControlToValidate="txtpro_Details" ErrorMessage="من فضلك أدخل تفاصيل المنتج" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
        </td>
        <td class="style32" rowspan="3">
            <asp:Label ID="lbl16" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" style="text-align: center">Product Image :</asp:Label>
        </td>
        <td class="style35" rowspan="3">
            <asp:FileUpload ID="FileUploadProduct" runat="server" Height="24px" />
            <br />
            <asp:Image ID="Prod_Image" runat="server" Height="197px" Width="235px" 
                style="text-align: left" />
        </td>
    </tr>
    <tr>
        <td class="style10">
            <asp:Label ID="lbl12" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" style="text-align: center">Product Color :</asp:Label>
        </td>
        <td class="style7">
            <asp:TextBox ID="txtpro_Color" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="30px" Width="223px" 
                style="text-align: center"></asp:TextBox>
            <br />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
                ControlToValidate="txtpro_Color" ErrorMessage="من فضلك لون المنتج" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style21">
            <asp:Label ID="lbl13" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" style="text-align: center">Warrantty :</asp:Label>
        </td>
        <td class="style22">
            <asp:TextBox ID="txtpro_Warranty" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="30px" Width="223px" 
                style="text-align: center"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="style10">
            <asp:Label ID="lbl14" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" style="text-align: center">Quantity :</asp:Label>
        </td>
        <td class="style7">
            <asp:TextBox ID="txtpro_QTY" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="30px" Width="223px" 
                style="text-align: center"></asp:TextBox>
            <br />
            <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" 
                ControlToValidate="txtpro_QTY" ErrorMessage="من فضلك أدخل عدد القطع" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
        </td>
        <td class="style32">
            <asp:Label ID="lbl15" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" style="text-align: center">Product Price :</asp:Label>
        </td>
        <td class="style35">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" 
                ControlToValidate="txtpro_Price" ErrorMessage="من فضلك أدخل السعر" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
            <br />
            <asp:TextBox ID="txtpro_Price" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="30px" Width="223px" 
                style="text-align: center; margin-top: 0px;"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="style3">
            <asp:Label ID="lbl17" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" style="text-align: center">Product Category :</asp:Label>
        </td>
        <td class="style8">
            <asp:DropDownList ID="DDL_Pro_Cat" runat="server" DataSourceID="SqlDataSource1" 
                DataTextField="Cat_Name" DataValueField="Cat_NO" Font-Bold="True" 
                Font-Size="Medium" Height="30px" Width="223px" ForeColor="Black" 
                style="text-align: center">
            </asp:DropDownList>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT * FROM [Category]"></asp:SqlDataSource>
        </td>
        <td class="style33">
            <asp:Label ID="lbl18" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" style="text-align: center">Product Store :</asp:Label>
        </td>
        <td class="style36">
            <asp:DropDownList ID="DDL_Pro_Store" runat="server" 
                DataSourceID="SqlDataSource2" DataTextField="Store_Address" 
                DataValueField="Store_NO" Font-Bold="True" Font-Size="Medium" Height="30px" 
                Width="223px" ForeColor="Black" style="text-align: center">
            </asp:DropDownList>
            <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT * FROM [Store]"></asp:SqlDataSource>
        </td>
    </tr>
    <tr>
        <td class="style6" colspan="4">
            <asp:Button ID="btnProduct" runat="server" Font-Bold="True" Font-Size="Medium" 
                onclick="btnProduct_Click" Text="Add New" Width="100px" Height="30px" />
            &nbsp;&nbsp;
            <asp:Button ID="btnUpdate" runat="server" Font-Bold="True" Font-Size="Medium" 
                Height="30px" onclick="btnUpdate_Click" Text="Update" Width="100px" 
                ForeColor="#3333FF" />
            &nbsp;&nbsp;
            <asp:Button ID="btn_Delete" runat="server" Font-Bold="True" Font-Size="Large" 
                ForeColor="#CC0000" Height="30px" onclick="Button1_Click" Text="Delete" 
                Width="95px" />
&nbsp;&nbsp;
            <asp:Button ID="btn_Clear" runat="server" Font-Bold="True" Font-Size="Large" 
                Height="30px" onclick="Button2_Click" Text="Clear" Width="90px" />
&nbsp;&nbsp;
            <asp:Button ID="btnclose" runat="server" Font-Bold="True" Font-Size="Medium" 
                ForeColor="Red" Height="30px" onclick="btnclose_Click" Text="Close" 
                Width="100px" />
        </td>
    </tr>
    <tr>
        <td colspan="4" style="direction: ltr">
            <asp:GridView ID="GridViewProduct" runat="server" AutoGenerateColumns="False" 
                CellPadding="3" DataKeyNames="Pro_Code" DataSourceID="SqlDataSource3" 
                ForeColor="Black" GridLines="Horizontal" 
                onselectedindexchanged="GridView1_SelectedIndexChanged" 
                style="text-align: center" BackColor="White" BorderColor="#CCCCCC" 
                BorderStyle="None" BorderWidth="1px" CellSpacing="3" Width="1074px">
                <Columns>
                    <asp:ButtonField ButtonType="Button" CommandName="Select" Text="&gt;&gt;" />
                    <asp:BoundField DataField="Pro_Code" HeaderText="Pro_Code" ReadOnly="True" 
                        SortExpression="Pro_Code" />
                    <asp:BoundField DataField="Pro_Name" HeaderText="Pro_Name" 
                        SortExpression="Pro_Name" />
                    <asp:BoundField DataField="Pro_Details" HeaderText="Pro_Details" 
                        SortExpression="Pro_Details" />
                    <asp:BoundField DataField="Pro_Color" HeaderText="Pro_Color" 
                        SortExpression="Pro_Color" />
                    <asp:BoundField DataField="Pro_Warranty" HeaderText="Pro_Warranty" 
                        SortExpression="Pro_Warranty" />
                    <asp:BoundField DataField="Pro_QTY" HeaderText="Pro_QTY" 
                        SortExpression="Pro_QTY" />
                    <asp:BoundField DataField="Pro_Price" HeaderText="Pro_Price" 
                        SortExpression="Pro_Price" />
                    <asp:BoundField DataField="Cat_Code" HeaderText="Cat_Code" 
                        SortExpression="Cat_Code" />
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
                SelectCommand="SELECT * FROM [Product]"></asp:SqlDataSource>
        </td>
    </tr>
</table>
</center>

