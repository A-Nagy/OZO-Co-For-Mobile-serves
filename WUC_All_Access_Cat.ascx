<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_All_Access_Cat.ascx.cs" Inherits="WUC_All_Access_Cat" %>
<style type="text/css">
    .style1
    {
        width: 216px;
        text-align: center;
    }
</style>

<asp:SqlDataSource ID="SqlDataSource1" runat="server" 
    ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
    SelectCommand="SELECT * FROM [Accesssories_Category]"></asp:SqlDataSource>

    <center>
    <asp:DataList ID="DataList1" runat="server" CellPadding="25" 
    CellSpacing="30" DataKeyField="Access_Cat_No" DataSourceID="SqlDataSource1" 
    RepeatColumns="5">
        <ItemTemplate>
            <table align="center">
                <tr>
                    <td class="style1">
                        <asp:Label ID="Label1" runat="server" style="text-align: center" 
                            Text='<%# Eval("Access_Cat_Name") %>' Font-Bold="True" 
                            Font-Names="Andalus" Font-Size="X-Large"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="style1">
                     <a href="All_Accessories.aspx?Access_Cat_No=<%#Eval("Access_Cat_No") %> ">
                        <asp:Image ID="Image1" runat="server" Height="170px" 
                            ImageUrl='<%# "Access_Image/"+Eval("Access_Cat_NO")+".jpg" %>' 
                            Width="223px" />
                    </td>
                </tr>
            </table>
        </ItemTemplate>
</asp:DataList>
</center>


