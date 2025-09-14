<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_All_Access.ascx.cs" Inherits="WUC_All_Access" %>
<style type="text/css">
    .style1
    {
        width: 4px;
        text-align: center;
    }
    .style2
    {
        width: 4px;
        height: 32px;
        text-align: center;
    }
</style>

<asp:SqlDataSource ID="SqlDataSource1" runat="server" 
    ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
    SelectCommand=""></asp:SqlDataSource>
    <center>
<asp:DataList ID="DataList1" runat="server" DataKeyField="Access_Code" 
    DataSourceID="SqlDataSource1" CellPadding="10" CellSpacing="15" RepeatColumns="5">
    <ItemTemplate>
    
        <table align="center" style="height: 185px; width: 217px">
            <tr>
                <td class="style2">
                    <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Andalus" 
                        Font-Size="X-Large" Height="35px" Text='<%# Eval("Access_Name") %>'></asp:Label>
                </td>
            </tr>
            <tr>
                <td class="style1">

                <a href="Access_Details.aspx?Access_Code=<%#Eval("Access_Code") %> ">
                    <asp:Image ID="Image1" runat="server" Height="150px" 
                        ImageUrl='<%# "Accessories/"+Eval("Access_Code")+".jpg" %>' Width="211px" />
                </a>
                </td>
            </tr>
        </table>
    </ItemTemplate>
</asp:DataList>
</center>

