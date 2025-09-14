<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_All_Cat.ascx.cs" Inherits="WUC_All_Cat" %>
<style type="text/css">
    .style1
    {
        width: 68px;
        text-align: center;
    }
</style>

<asp:SqlDataSource ID="SqlDataSource1" runat="server" 
    ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
    SelectCommand="SELECT * FROM [Category]"></asp:SqlDataSource>
    <Center>
<asp:DataList ID="DataList1" runat="server" DataKeyField="Cat_NO" 
    DataSourceID="SqlDataSource1" RepeatColumns="5" CellPadding="25" CellSpacing="30">
    <ItemTemplate>
        <table align="center" style="height: 134px; width: 133px">
            <tr>
                <td class="style1">
                    <asp:Label ID="Label1" runat="server" style="text-align: center" 
                        Text='<%# Eval("Cat_Name") %>' Font-Bold="True" Font-Size="X-Large" 
                        Font-Names="Andalus"></asp:Label>
                </td>
            </tr>
            <tr>
                <td class="style1">

                <a href="Allproduct.aspx?Cat_NO=<%#Eval("Cat_NO") %> ">
                    <asp:Image ID="Image1" runat="server" Height="161px" 
                        ImageUrl='<%# "CatImage/"+Eval("Cat_NO")+".jpg" %>' Width="216px" />
                        </a> 
                </td>
            </tr>
        </table>
    </ItemTemplate>
</asp:DataList>
</Center>

