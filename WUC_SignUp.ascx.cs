using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WUC_SignUp : System.Web.UI.UserControl
{
    OZO_Co_Class AMF = new OZO_Co_Class();
    protected void Button1_Click(object sender, EventArgs e)
    {
        
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        txtU_Address.Text = "";
        txtU_Conf_Pass.Text = "";
        txtU_E_Mail.Text = "";
        txtU_Name.Text = "";
        txtU_Pass.Text = "";
        txtU_Phone.Text = "";
    }
    protected void btnsignup_Click(object sender, EventArgs e)
    {

        string E = AMF.rundml("Insert into Member Values(N'"+txtU_Name.Text+"',N'"+DDL_Gendar.SelectedValue+"','"+txtU_Phone.Text+"',N'"+txtU_Address.Text+"',N'"+txtU_E_Mail.Text+"',N'"+txtU_Pass.Text+"')");
        if (AMF.errmsg == "ok")
        {
            lblmessage.Text = E;
         //   Response.Redirect("Get_Started.aspx");
        }
        else
        {
            lblmessage.Text = AMF.errmsg;
        }
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        Response.Redirect("login.aspx");
    }
}