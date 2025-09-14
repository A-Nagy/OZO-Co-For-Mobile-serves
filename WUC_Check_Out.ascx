<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUC_Check_Out.ascx.cs" Inherits="WUC_Check_Out" %>
<%@ Register src="WUC_Login.ascx" tagname="WUC_Login" tagprefix="uc1" %>
<%@ Register src="WUC_Shopping_Cart.ascx" tagname="WUC_Shopping_Cart" tagprefix="uc2" %>
<style type="text/css">
    .style4
    {
        height: 30px;
    }
    .style5
    {
        width: 136px;
        text-align: left;
    }
    .style10
    {
        width: 125px;
        text-align: left;
        height: 48px;
    }
    .style12
    {
        text-align: left;
    }
    .style13
    {
        text-align: left;
    }
    .style14
    {
        width: 134px;
        text-align: left;
        height: 42px;
    }
    .style15
    {
        text-align: left;
        height: 42px;
    }
    .style17
    {
        width: 134px;
        text-align: left;
    }
    .style19
    {
        width: 136px;
        text-align: left;
        height: 47px;
    }
    .style20
    {
        text-align: left;
        width: 245px;
        height: 47px;
    }
    .style21
    {
        width: 136px;
        text-align: left;
        height: 45px;
    }
    .style22
    {
        text-align: left;
        width: 245px;
        height: 45px;
    }
    .style23
    {
        text-align: left;
        width: 245px;
    }
    .style24
    {
        height: 35px;
    }
    .style25
    {
        width: 134px;
        text-align: left;
        height: 48px;
    }
</style>
<body>
<center>
<asp:Wizard ID="Wizard1" runat="server" BackColor="Silver" 
    BorderColor="#FFDFAD" BorderWidth="1px" Font-Names="Verdana" Font-Size="0.8em" 
    Height="16px" style="font-size: medium; " Width="823px" 
        ActiveStepIndex="5" onactivestepchanged="Wizard1_ActiveStepChanged" 
        onfinishbuttonclick="Wizard1_FinishButtonClick">
    <HeaderStyle BackColor="#FFCC66" BorderColor="#FFFBD6" BorderStyle="Solid" 
        BorderWidth="2px" Font-Bold="True" Font-Size="0.9em" ForeColor="#333333" 
        HorizontalAlign="Center" />
    <NavigationButtonStyle BackColor="White" BorderColor="#CC9966" 
        BorderStyle="Solid" BorderWidth="1px" Font-Names="Verdana" Font-Size="0.8em" 
        ForeColor="#990000" />
    <SideBarButtonStyle ForeColor="White" />
    <SideBarStyle BackColor="#990000" Font-Size="0.9em" VerticalAlign="Top" />
    <WizardSteps>
        <asp:WizardStep runat="server" StepType="Start" title="Log in ">
            <uc1:WUC_Login ID="WUC_Login1" runat="server" />
        </asp:WizardStep>
        <asp:WizardStep runat="server" title="Shopping Cart">
            <uc2:WUC_Shopping_Cart ID="WUC_Shopping_Cart1" runat="server" />
        </asp:WizardStep>
        <asp:WizardStep runat="server" Title="Delivery Address">
            <table align="center" style="height: 260px; width: 618px">
                <tr>
                    <td class="style4" colspan="3">
                        <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Andalus" 
                            Font-Size="X-Large" Text="Delivery Address"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="style21">
                        <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Names="Andalus" 
                            Font-Size="Large" Text="Name :"></asp:Label>
                    </td>
                    <td class="style22">
                        <asp:TextBox ID="txt_Memb_Name" runat="server" Font-Bold="True" 
                            Font-Size="Medium" style="text-align: center" Width="200px" 
                            ForeColor="Black"></asp:TextBox>
                    </td>
                    <td rowspan="4">
                        <asp:Image ID="Image1" runat="server" Height="197px" 
                            ImageUrl="~/d12e4602f1c4898a1fc799b28ba4f3f2.jpg" style="margin-bottom: 0px" 
                            Width="199px" />
                    </td>
                </tr>
                <tr>
                    <td class="style5">
                        <asp:Label ID="Label9" runat="server" Font-Bold="True" Font-Names="Andalus" 
                            Font-Size="Large" Text="Full Name :"></asp:Label>
                    </td>
                    <td class="style23">
                        <asp:TextBox ID="txFull_Name" runat="server" Font-Bold="True" 
                            Font-Size="Medium" style="text-align: center" Width="200px" 
                            ForeColor="Black"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="style19">
                        <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Names="Andalus" 
                            Font-Size="Large" Text="Phone Number :"></asp:Label>
                    </td>
                    <td class="style20">
                        <asp:TextBox ID="txtPhoneNO" runat="server" Font-Bold="True" Font-Size="Medium" 
                            Width="200px" style="text-align: center" ForeColor="Black"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="style5">
                        <asp:Label ID="Label4" runat="server" Font-Bold="True" Font-Names="Andalus" 
                            Font-Size="Large" Text="Address :"></asp:Label>
                    </td>
                    <td class="style23">
                        <asp:TextBox ID="txtAddress" runat="server" Font-Bold="True" Font-Size="Medium" 
                            Height="60px" TextMode="MultiLine" Width="200px" 
                            style="text-align: center" ForeColor="Black"></asp:TextBox>
                    </td>
                </tr>
            </table>
        </asp:WizardStep>
        <asp:WizardStep runat="server" Title="Check Payment">
            <asp:RadioButtonList ID="RadioButtonList1" runat="server" Font-Bold="True" 
                Font-Names="Andalus" Font-Size="X-Large" Height="19px" Width="338px">
                <asp:ListItem>Creadit Card</asp:ListItem>
                <asp:ListItem>Cash in Delivery</asp:ListItem>
            </asp:RadioButtonList>
        </asp:WizardStep>
        <asp:WizardStep runat="server" StepType="Finish" Title="Payment">
            <table align="center" style="height: 232px; width: 590px">
                <tr>
                    <td colspan="3" class="style24">
                        <asp:Label ID="Label5" runat="server" Font-Bold="True" Font-Names="Andalus" 
                            Text="(( Payment ))" Font-Size="X-Large"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="style25">
                        <asp:Label ID="Label10" runat="server" Font-Bold="True" Font-Names="Andalus" 
                            Font-Size="Large" Text="Member Name :"></asp:Label>
                    </td>
                    <td class="style13">
                        <asp:TextBox ID="txtCart_Mem_Name" runat="server" Font-Bold="True" 
                            Font-Size="Medium" ForeColor="Black" Height="26px" style="text-align: center" 
                            Width="260px"></asp:TextBox>
                    </td>
                    <td class="style13" rowspan="4">
                        <asp:Image ID="Image2" runat="server" Height="173px" 
                            ImageUrl="~/MasterCard-Visa-Logo-Decal.jpg" Width="155px" />
                    </td>
                </tr>
                <tr>
                    <td class="style25">
                        <asp:Label ID="Label6" runat="server" Font-Bold="True" Font-Names="Andalus" 
                            Font-Size="Large" Text="Card Type :"></asp:Label>
                    </td>
                    <td class="style13">
                        <asp:DropDownList ID="DropDownList1" runat="server" Font-Bold="True" 
                            Font-Names="Berlin Sans FB Demi" Font-Size="Medium" ForeColor="Black" 
                            style="text-align: center" Width="260px">
                            <asp:ListItem>Visa Card</asp:ListItem>
                            <asp:ListItem>Master Card</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="style14">
                        <asp:Label ID="Label7" runat="server" Font-Bold="True" Font-Names="Andalus" 
                            Font-Size="Large" Text="Card Number :"></asp:Label>
                    </td>
                    <td class="style15">
                        <asp:TextBox ID="txtCartNO" runat="server" Font-Bold="True" Font-Size="Medium" 
                            Width="260px" style="text-align: center" ForeColor="Black" Height="26px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="style17">
                        <asp:Label ID="Label8" runat="server" Font-Bold="True" Font-Names="Andalus" 
                            Font-Size="Large" Text="Card Expires :"></asp:Label>
                    </td>
                    <td class="style12">
                        <asp:TextBox ID="txtCartExpire" runat="server" Font-Bold="True" 
                            Font-Size="Medium" Width="260px" style="text-align: center" 
                            ForeColor="Black" Height="27px"></asp:TextBox>
                    </td>
                </tr>
            </table>
        </asp:WizardStep>
        <asp:WizardStep runat="server" Title="Finish">
            <asp:Label ID="lblMSG" runat="server"></asp:Label>
        </asp:WizardStep>
    </WizardSteps>
</asp:Wizard>
</center>

