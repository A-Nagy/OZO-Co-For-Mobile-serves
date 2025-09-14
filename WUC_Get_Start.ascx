<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_Get_Start.ascx.cs" Inherits="WUC_Get_Start" %>
<style type="text/css">
    .style3
    {
        width: 192px;
        text-align: center;
    }
    .style4
    {
        width: 205px;
        text-align: center;
    }
    .style5
    {
        width: 201px;
        text-align: center;
    }
</style>

<table align="center" style="height: 314px; width: 858px">
    <tr>
        <td class="style3">
            <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="&gt; New Product &lt;"></asp:Label>
        </td>
        <td class="style4">
            <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="&gt; Used Product &lt;"></asp:Label>
        </td>
        <td class="style5">
            <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Text="&gt; Accessories &lt;"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style3">
        <a href="AllCat.aspx?Cat_NO=<%#Eval("Cat_NO") %> ">
            <asp:Image ID="Image1" runat="server" Height="197px" 
                ImageUrl="~/OZO_IMG/ANDROID.png" Width="220px" />
                </a>
        </td>
        <td class="style4">
        <a href="All_Used.aspx ">
            <asp:Image ID="Image2" runat="server" Height="197px" 
                ImageUrl="~/OZO_IMG/multimedia.png" Width="228px" />
                </a>
        </td>
        <td class="style5">
        <a href="All_Access_Cat.aspx?Access_Cat_No=<%#Eval("Access_Cat_No") %> ">
            <asp:Image ID="Image3" runat="server" Height="197px" 
                ImageUrl="~/OZO_IMG/Tuziibanez-Profesional-Red-Audio-folder.ico" 
                Width="228px" />
                </a>
        </td>
    </tr>
    <tr>
        <td class="style3">
            <asp:Button ID="Button1" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Height="38px" onclick="Button1_Click" Text="Go" 
                Width="100px" />
        </td>
        <td class="style4">
            <asp:Button ID="Button2" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Height="38px" onclick="Button2_Click" Text="Go" 
                Width="100px" />
        </td>
        <td class="style5">
            <asp:Button ID="Button3" runat="server" Font-Bold="True" Font-Names="Andalus" 
                Font-Size="X-Large" Height="38px" onclick="Button3_Click" Text="Go" 
                Width="100px" />
        </td>
    </tr>
</table>

