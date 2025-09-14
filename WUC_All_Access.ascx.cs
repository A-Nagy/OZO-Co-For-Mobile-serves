using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WUC_All_Access : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString["Access_Cat_NO"] != null)
        {
            SqlDataSource1.SelectCommand = "Select * From [Accessories] Where Access_Cat_Code = " + Request.QueryString["Access_Cat_NO"];
        }
        else if (Request.QueryString["BS"] != null)
        {
            SqlDataSource1.SelectCommand = String.Format("Select * from [Accessories] Where [Access_Name] Like '%{0}%' OR [Access_Details] Like '%{0}%' OR [Access_Price] Like '%{0}%' ", Request.QueryString["BS"].ToString());
        }

        else
        {
            SqlDataSource1.SelectCommand = "Select * From [Accessories]";
        }
    }
}