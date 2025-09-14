<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WUCMain_Fainally_Invoice.ascx.cs" Inherits="WUCMain_Fainally_Invoice" %>
<style type="text/css">
    .style1
    {
        text-align: center;
    }
    .style2
    {
        text-align: left;
    }
    .style3
    {
        text-align: center;
    }
    .style4
    {
        text-align: center;
        height: 21px;
    }
    .style5
    {
        text-align: left;
        height: 21px;
    }
    .style6
    {
        text-align: center;
        height: 23px;
    }
    .style7
    {
        text-align: left;
        height: 23px;
    }
</style>
<table align="center" style="height: 452px; width: 639px">
    <tr>
        <td class="style1" colspan="3">
            <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Chiller" 
                Font-Size="XX-Large" style="text-align: center" Text="فاتوره الصيانه"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style3" colspan="3">
            <asp:Label ID="lblmessage_Fainally_Invoice" runat="server" Font-Bold="True" 
                Font-Names="Arial Black" Font-Size="X-Large" ForeColor="Red" 
                style="text-align: center"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style3">
            &nbsp;</td>
        <td class="style1">
            <asp:DropDownList ID="DropDownList1" runat="server" 
                DataSourceID="SqlDataSource1" DataTextField="Cust_Name" 
                DataValueField="Cust_Name" Font-Bold="True" Font-Size="Medium" Height="33px" 
                Width="227px">
            </asp:DropDownList>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT [Cust_Name] FROM [Customer]"></asp:SqlDataSource>
        </td>
        <td class="style2">
            <asp:Label ID="lbl" runat="server" Font-Bold="True" Font-Names="Arial Black" 
                Font-Size="X-Large" style="text-align: center">: إسم العميل</asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style3">
            &nbsp;</td>
        <td class="style1">
            <asp:DropDownList ID="DropDownList2" runat="server" 
                DataSourceID="SqlDataSource2" DataTextField="Main_NO" 
                DataValueField="Main_NO" Font-Bold="True" Font-Size="Medium" Height="33px" 
                Width="227px">
            </asp:DropDownList>
            <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT * FROM [Maintance]"></asp:SqlDataSource>
        </td>
        <td class="style2">
            <asp:Label ID="lbl1" runat="server" Font-Bold="True" Font-Names="Arial Black" 
                Font-Size="X-Large" style="text-align: center">: كود الصيانه</asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style3">
            &nbsp;</td>
        <td class="style1">
            <asp:DropDownList ID="DropDownList3" runat="server" 
                DataSourceID="SqlDataSource3" DataTextField="Phone_Name" 
                DataValueField="Phone_Name" Font-Bold="True" Font-Size="Medium" Height="33px" 
                Width="227px">
            </asp:DropDownList>
            <asp:SqlDataSource ID="SqlDataSource3" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT [Phone_Name] FROM [Maintance]"></asp:SqlDataSource>
        </td>
        <td class="style2">
            <asp:Label ID="lbl2" runat="server" Font-Bold="True" Font-Names="Arial Black" 
                Font-Size="X-Large" style="text-align: center">: نوع الموبايل</asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style3">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                ControlToValidate="txt_inv_No" ErrorMessage="من فضلك رقم الفاتوره" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
        </td>
        <td class="style1">
            <asp:TextBox ID="txt_inv_No" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="32px" Width="223px"></asp:TextBox>
        </td>
        <td class="style2">
            <asp:Label ID="lbl0" runat="server" Font-Bold="True" Font-Names="Arial Black" 
                Font-Size="X-Large" style="text-align: center">: رقم الفاتوره</asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style4">
        </td>
        <td class="style4">
            <asp:TextBox ID="txt_Taken_Date" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="32px" Width="223px" 
                TextMode="Date"></asp:TextBox>
        </td>
        <td class="style5">
            <asp:Label ID="lbl3" runat="server" Font-Bold="True" Font-Names="Arial Black" 
                Font-Size="X-Large" style="text-align: center">: تاريخ الإستلام</asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style3">
            &nbsp;</td>
        <td class="style1">
            <asp:TextBox ID="txtReceive_Date" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="32px" Width="223px" 
                TextMode="Date"></asp:TextBox>
        </td>
        <td class="style2">
            <asp:Label ID="lbl4" runat="server" Font-Bold="True" Font-Names="Arial Black" 
                Font-Size="X-Large" style="text-align: center">: تاريخ التسليم</asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style3">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                ControlToValidate="txt_inv_No" ErrorMessage="أدخل تفاصيل الصيانه" 
                Font-Bold="True" Font-Size="Large" ForeColor="#CC0000" 
                style="text-align: right"></asp:RequiredFieldValidator>
        </td>
        <td class="style1">
            <asp:TextBox ID="txtMain_Details" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="85px" Width="223px" 
                TextMode="MultiLine"></asp:TextBox>
        </td>
        <td class="style2">
            <asp:Label ID="lbl5" runat="server" Font-Bold="True" Font-Names="Arial Black" 
                Font-Size="X-Large" style="text-align: center">: تفاصيل الصيانه</asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style3">
            &nbsp;</td>
        <td class="style1">
            <asp:TextBox ID="txtMain_Price" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="32px" Width="223px" 
                TextMode="Number"></asp:TextBox>
        </td>
        <td class="style2">
            <asp:Label ID="lbl6" runat="server" Font-Bold="True" Font-Names="Arial Black" 
                Font-Size="X-Large" style="text-align: center">: تكلفه الصيانه</asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style3">
            &nbsp;</td>
        <td class="style1">
            <asp:TextBox ID="txtMain_Warranty" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="32px" Width="223px"></asp:TextBox>
        </td>
        <td class="style2">
            <asp:Label ID="lbl7" runat="server" Font-Bold="True" Font-Names="Arial Black" 
                Font-Size="X-Large" style="text-align: center">: الضمان إن وجد</asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style6">
        </td>
        <td class="style6">
            <asp:TextBox ID="txt_Inv_Disc" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="32px" Width="223px" 
                TextMode="Number"></asp:TextBox>
        </td>
        <td class="style7">
            <asp:Label ID="lbl8" runat="server" Font-Bold="True" Font-Names="Arial Black" 
                Font-Size="X-Large" style="text-align: center">: الخصم على الصيانه</asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style3">
            &nbsp;</td>
        <td class="style1">
            <asp:TextBox ID="txt_Inv_Total" runat="server" Font-Bold="True" 
                Font-Size="Medium" ForeColor="Black" Height="32px" Width="223px"></asp:TextBox>
        </td>
        <td class="style2">
            <asp:Label ID="lbl9" runat="server" Font-Bold="True" Font-Names="Arial Black" 
                Font-Size="X-Large" style="text-align: center">: إجمالى التكلفه</asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style3">
            &nbsp;</td>
        <td class="style1">
            <asp:DropDownList ID="DropDownList4" runat="server" 
                DataSourceID="SqlDataSource4" DataTextField="Cust_Address" 
                DataValueField="Cust_Address" Font-Bold="True" Font-Size="Medium" Height="33px" 
                Width="227px">
            </asp:DropDownList>
            <asp:SqlDataSource ID="SqlDataSource4" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT [Cust_Address] FROM [Customer]"></asp:SqlDataSource>
        </td>
        <td class="style2">
            <asp:Label ID="lbl10" runat="server" Font-Bold="True" Font-Names="Arial Black" 
                Font-Size="X-Large" style="text-align: center">: عنوان العميل</asp:Label>
        </td>
    </tr>
    <tr>
        <td class="style3">
            &nbsp;</td>
        <td class="style1">
            <asp:Button ID="Btn_Inv_Insert" runat="server" Font-Bold="True" 
                Font-Size="Large" Text="تسجيل" Width="159px" 
                onclick="Btn_Inv_Insert_Click1" />
        </td>
        <td class="style2">
            &nbsp;</td>
    </tr>
</table>


