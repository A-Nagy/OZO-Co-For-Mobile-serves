using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WUCAllProduct : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString["Cat_NO"] != null)
        {
            SqlDataSource1.SelectCommand = "Select * From [Product] Where Cat_Code = " + Request.QueryString [ "Cat_NO" ];
        }

        else if (Request.QueryString["BS"] != null)
        {
            SqlDataSource1.SelectCommand = String.Format("Select * from [Product] Where [Pro_Name] Like '%{0}%' OR [Pro_Details] Like '%{0}%' OR [Pro_Price] Like '%{0}%' ", Request.QueryString["BS"].ToString());
        }

        else
        {
            SqlDataSource1.SelectCommand = "Select * From [Product]";
        }
        
    }
}