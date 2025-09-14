using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WUC_Login : System.Web.UI.UserControl
{
    OZO_Co_Class saif = new OZO_Co_Class();
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        saif.runq(String.Format("select * from Member where mem_Name='{0}' And Password='{1}'", txtlogin_UserName.Text, txtlogin_UserPass.Text));
        if (saif.dt.Rows.Count != 0)
        {
            Session["login"] = saif.dt;

            if (txtlogin_UserName.Text == "Body")
            {
                Response.Redirect("AdminPage.aspx");
               // lblmessage_login.Text = "Welcome" + txtlogin_UserName.Text;
            }
            else if (txtlogin_UserName.Text == "AMF")
            {
                Response.Redirect("MainAdmin.aspx");
            }
            else
            {
                //lblmessage_login.Text = "Welcome" + txtlogin_UserName.Text;
                Response.Redirect("Get_Started.aspx");
            }
        }
        else
            lblmessage_login.Text = "Error in User or password";
    }
    protected void btn_SignUP_Click(object sender, EventArgs e)
    {
        Response.Redirect("SignUp.aspx");
    }
}