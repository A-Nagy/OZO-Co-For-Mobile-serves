<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_All_Used.ascx.cs" Inherits="WUC_All_Used" %>
<style type="text/css">
    .style1
    {
        height: 16px;
    }
</style>

<center style="height: 57px">
<asp:Label ID="Label2" runat="server" 
        Text="تنويه : يمكنك إستبدال جهازك القديم بجهاز جديد من خلال أحد فروعنا" 
        Font-Bold="True" Font-Size="Large"></asp:Label>
</center>

<asp:SqlDataSource ID="SqlDataSource1" runat="server" 
    ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
    SelectCommand=""></asp:SqlDataSource>
    <center>
<asp:DataList ID="DataList1" runat="server" DataKeyField="Used_Code" 
    DataSourceID="SqlDataSource1" CellPadding="20" CellSpacing="25" RepeatColumns="3">
    <ItemTemplate>
        <table align="center" style="height: 177px; width: 185px">
            <tr>
                <td class="style1" style="text-align: center">
                    <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Size="Large" 
                        Text='<%# Eval("Used_Name") %>'></asp:Label>
                </td>
            </tr>
            <tr>
                <td style="text-align: center">

                <a href="Used_Details.aspx?Used_Code=<%#Eval("Used_Code") %> ">
                    <asp:Image ID="Image1" runat="server" Height="150px" 
                        ImageUrl='<%# "Used_Pro_IMG/"+Eval("Used_Code")+".jpg" %>' Width="200px" />
                        </a>
                </td>
            </tr>
        </table>
    </ItemTemplate>
</asp:DataList>
</center>

