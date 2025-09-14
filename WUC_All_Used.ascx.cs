using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WUC_All_Used : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString["Used_code"] != null)
        {
            SqlDataSource1.SelectCommand = "Select * From [Product_Used] Where Used_Code = " + Request.QueryString["Used_Code"];
        }

        else
        {
            SqlDataSource1.SelectCommand = "Select * From [Product_Used]";
        }
    }
}