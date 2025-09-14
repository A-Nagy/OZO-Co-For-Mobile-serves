using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WUC_All_Cat : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString["E"] != null)
        {
            SqlDataSource1.SelectCommand = String.Format("Select * from [Category] Where [Cat_Name] Like '%{0}%' ", Request.QueryString["E"].ToString());
        }
    }
}