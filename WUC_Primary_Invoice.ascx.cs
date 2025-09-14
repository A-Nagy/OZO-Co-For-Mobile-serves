using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WUC_Primary_Invoice : System.Web.UI.UserControl
{
    OZO_Co_Class Bila = new OZO_Co_Class();
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btn_Record_Click(object sender, EventArgs e)
    {

        lblMSG_Primary_Inv.Text = "Under Control";

        //lblMSG_Primary_Inv.Text = Bila.errmsg;

    }
}