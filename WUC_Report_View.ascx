<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_Report_View.ascx.cs" Inherits="WUC_Report_View" %>
<%@ Register assembly="CrystalDecisions.Web, Version=13.0.2000.0, Culture=neutral, PublicKeyToken=692fbea5521e1304" namespace="CrystalDecisions.Web" tagprefix="CR" %>

<style type="text/css">
    .style1
    {
        width: 455px;
        text-align: center;
    }
</style>

<table align="center" style="height: 358px; width: 583px">
    <tr>
        <td class="style1">
            <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Size="X-Large" 
                ForeColor="#CC0000" Text="The Reports"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style1">
            <CR:CrystalReportViewer ID="CrystalReportViewer1" runat="server" 
                AutoDataBind="True" DisplayToolbar="False" GroupTreeImagesFolderUrl="" 
                Height="1202px" ReportSourceID="CrystalReportSource1" ToolbarImagesFolderUrl="" 
                ToolPanelView="None" ToolPanelWidth="200px" Width="903px" />
            <CR:CrystalReportSource ID="CrystalReportSource1" runat="server">
                <Report FileName="rpt_Accress_View.rpt">
                </Report>
            </CR:CrystalReportSource>
        </td>
    </tr>
    <tr>
        <td class="style1">
            &nbsp;</td>
    </tr>
    <tr>
        <td class="style1">
            <asp:LinkButton ID="LinkButton1" runat="server" Font-Size="X-Large" 
                Font-Underline="False" onclick="LinkButton1_Click">Close</asp:LinkButton>
        </td>
    </tr>
</table>

