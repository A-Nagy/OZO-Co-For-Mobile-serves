using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WUC_SearchInMembar : System.Web.UI.UserControl
{
    OZO_Co_Class AMF = new OZO_Co_Class();
    
   
    protected void Button2_Click(object sender, EventArgs e)
    {
        Response.Redirect("AdminPage.aspx");
    }

    protected void Button3_Click(object sender, EventArgs e)
    {
        Response.Redirect("signup.aspx");
    }
    protected void btnDel_Click(object sender, EventArgs e)
    {
        {
            AMF.rundml("Delete From Member Where mem_Name='" + GridView1.SelectedRow.Cells[1].Text + "'");
            GridView1.DataBind();
            //   lblmessage_Our_Membar.Text = AMF.errmsg;
            lblmessage_Our_Membar.Text = "Data Deleted Successfully ";
        }
    }
}