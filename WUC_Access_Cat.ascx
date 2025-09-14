<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_Access_Cat.ascx.cs" Inherits="WUC_Access_Cat" %>
<style type="text/css">


    .style3
    {
        text-align: center;
    }
    .style9
    {
        text-align: center;
        height: 41px;
    }
    .style10
    {
        text-align: center;
        height: 41px;
        width: 403px;
        direction: ltr;
    }
    .style13
    {
        text-align: center;
        width: 4px;
        }
    .style15
    {
        width: 277px;
        text-align: left;
        height: 32px;
    }
    .style16
    {
        text-align: center;
        height: 32px;
        width: 403px;
        direction: ltr;
    }
    .style17
    {
        text-align: left;
        width: 4px;
        height: 32px;
    }
    .style18
    {
        text-align: left;
        width: 4px;
        height: 41px;
    }
    .style21
    {
        text-align: left;
        height: 41px;
    }
    .style23
    {
        text-align: center;
        height: 13px;
        width: 403px;
        direction: ltr;
    }
    .style24
    {
        text-align: center;
        height: 13px;
    }
    </style>

<table align="center" style="height: 371px; width: 815px">
    <tr>
        <td class="style3" colspan="3">
            <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="XX-Large" style="text-align: center" 
                Text="Accessories Category Screen"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style3" colspan="3">
            <asp:Label ID="lblmessageCat" runat="server" Font-Bold="True" 
                Font-Names="Arial Black" Font-Size="X-Large" ForeColor="Red" 
                style="text-align: center"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style15">
            <asp:Label ID="lbl0" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" style="text-align: left">Access Number :</asp:Label>
        </td>
        <td class="style16">
            <asp:TextBox ID="txtAccess_cat_No" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="30px" style="text-align: center" 
                Width="265px" ReadOnly="True"></asp:TextBox>
        </td>
        <td class="style17">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" 
                ControlToValidate="txtAccess_cat_No" ErrorMessage="من فضلك أدخل كود الفئه" 
                Font-Bold="True" ForeColor="#990000" Width="170px"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style21">
            <asp:Label ID="lbl" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" style="text-align: left">Category Name :</asp:Label>
        </td>
        <td class="style10">
            <asp:TextBox ID="txtAccess_cat_Name" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="30px" style="text-align: center" 
                Width="265px"></asp:TextBox>
        </td>
        <td class="style18">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" 
                ControlToValidate="txtAccess_cat_Name" ErrorMessage="من فضلك أدخل إسم الفئه" 
                Font-Bold="True" ForeColor="#990000" Width="170px"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="style21">
            <asp:Label ID="lbl3" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" style="text-align: left">Access Image :</asp:Label>
        </td>
        <td class="style10">
            <asp:FileUpload ID="FileUpload1" runat="server" style="text-align: center" 
                Width="265px" Height="25px" />
        </td>
        <td class="style18">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style9" colspan="3">
            <asp:Button ID="btnAddNew" runat="server" BackColor="Black" Font-Bold="True" 
                Font-Size="Large" Height="33px" onclick="btnProduct_Click" Text="Add New" 
                Width="103px" />
            &nbsp;
            <asp:Button ID="tnUpdate" runat="server" BackColor="#33CCCC" 
                BorderColor="#33CCFF" Font-Bold="True" Font-Size="Large" ForeColor="Black" 
                Height="33px" onclick="tnUpdate_Click" Text="Update" Width="103px" />
            &nbsp;
            <asp:Button ID="btnDelete" OnClientClick="return confirm(' Are You sure to Delete This Category ? ')" runat="server" BackColor="Black" Font-Bold="True" 
                Font-Size="Large" ForeColor="Red" Height="33px" onclick="btnDelete_Click" 
                Text="Delete" Width="103px" />
            &nbsp;
            <asp:Button ID="btnClose" runat="server" BorderColor="Black" Font-Bold="True" 
                Font-Size="Large" ForeColor="#CC0000" Height="33px" onclick="Button1_Click" 
                Text="Close" Width="103px" />
        </td>
    </tr>
    <tr>
        <td class="style24">
        </td>
        <td class="style23">
        </td>
        <td class="style13" rowspan="2">
            <asp:Image ID="ImageAccess" runat="server" Height="235px" 
                style="margin-left: 0px" Width="216px" />
        </td>
    </tr>
    <center>
    <tr>
        <td class="style9">
            &nbsp;</td>
        <td class="style10">
            &nbsp;&nbsp;&nbsp;&nbsp;
            <asp:GridView ID="GridViewAccess_Cat" runat="server" 
                AutoGenerateColumns="False" BackColor="White" BorderColor="#999999" 
                BorderStyle="Solid" BorderWidth="1px" CellPadding="3" 
                DataKeyNames="Access_Cat_No" DataSourceID="SqlDataSource2" 
                onselectedindexchanged="GridView1_SelectedIndexChanged1" ForeColor="Black" 
                GridLines="Vertical">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:ButtonField ButtonType="Button" CommandName="Select" Text="&gt;&gt;" />
                    <asp:BoundField DataField="Access_Cat_No" HeaderText="Access_Cat_No" 
                        ReadOnly="True" SortExpression="Access_Cat_No" />
                    <asp:BoundField DataField="Access_Cat_Name" HeaderText="Access_Cat_Name" 
                        SortExpression="Access_Cat_Name" />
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
            <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT * FROM [Accesssories_Category]"></asp:SqlDataSource>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT * FROM [Category]"></asp:SqlDataSource>
        </td>
    </tr>
    </center>
</table>

