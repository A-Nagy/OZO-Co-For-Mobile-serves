<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUCAllProduct.ascx.cs" Inherits="WUCAllProduct" %>
<style type="text/css">
    .style1
    {
        text-align: center;
    }
    .style2
    {
        text-align: center;
        height: 23px;
    }
</style>

<body style="text-align: center">

<asp:SqlDataSource ID="SqlDataSource1" runat="server" 
    ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
    SelectCommand=""></asp:SqlDataSource>
    <center>
<asp:DataList ID="DataList1" runat="server" CellPadding="20" 
    DataKeyField="Pro_Code" DataSourceID="SqlDataSource1" RepeatColumns="5" 
            RepeatDirection="Horizontal" CellSpacing="20">
    <ItemTemplate>
        <table align="center" style="height: 134px; width: 188px">
            <tr>
                <td class="style1">
                    <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Size="Large" 
                        Text='<%# Eval("Pro_Name") %>' Font-Names="arabswell_2"></asp:Label>
                </td>
            </tr>
            <tr>
                <td class="style1">

                <a href="Pro_details.aspx?Pro_Code=<%#Eval("Pro_Code") %> ">
                    <asp:Image ID="Image1" runat="server" Height="140px" 
                        ImageUrl='<%# "ProductImage/"+Eval("Pro_Code")+".jpg" %>' Width="180px" />
                        </a>
                </td>
            </tr>
        </table>
        <br />
        <br />
    </ItemTemplate>
</asp:DataList>
</center>

