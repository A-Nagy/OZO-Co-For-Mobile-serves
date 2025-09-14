using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WUC_Get_Start : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        Response.Redirect("AllCat.aspx");
    }
    protected void Button3_Click(object sender, EventArgs e)
    {
        Response.Redirect("All_Access_Cat.aspx");
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        Response.Redirect("All_Used.aspx");
    }
}