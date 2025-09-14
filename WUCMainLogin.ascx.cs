using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WUCMainLogin : System.Web.UI.UserControl

{
    OZO_Co_Class BS = new OZO_Co_Class();
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btn_mainlogin_Click(object sender, EventArgs e)
    {
        //BS.runq(String.Format("select * from [login_Main_Cust] where Cust_Name='{0}' And Inv_NO='{1}'  And Main_NO='{2}' ", txtCust.Text, txtInv_NO.Text,txtMain_Code.Text));
        //BS.runq("select * from login_Main_Cust  WHERE(Cust_Name = N'"+txtCust.Text+"') AND (Inv_NO = "+txtInv_NO.Text+") AND (Main_NO = "+txtMain_Code.Text+")  ");
        BS.runq(String.Format ("select * from Customer where Cust_Name='{0}' And Cust_Password='{1}'" , txtCust.Text , txtMain_Code.Text));
        if (BS.dt.Rows.Count!=0)
        {
            //txtCust.Text = "";
            txtCust.Text = "";
            //txtMain_Code.Text = "";
          //  Session["Customer_Name"] = txtCust.Text;

           Response.Redirect("Main_Report.aspx");

                Session["Cust_Name"] = txtCust.Text;
            
            
        }
        else
	{
        lblmessageMainlogin.Text = BS.errmsg;
        //lblmessageMainlogin.Text = "Please Insert the Correct Data";
	}


        //BS.runq("select * from login_Main_Cust  WHERE(Cust_Name = N'ah') AND (Inv_NO = 2) AND (Main_NO = 4)  ");

        //if (BS.dt.Rows.Count != 0)
        //{
        //    //txtCust.Text = "";
        //    //txtInv_NO.Text = "";
        //    //txtMain_Code.Text = "";
        //    Session["Customer_Name"] = txtCust.Text;

        //    Response.Redirect("Main_Report.aspx");

        //    Session["Inv_NO"] = txtInv_NO.Text;


        //}
        //else
        //{
        //    lblmessageMainlogin.Text = BS.errmsg;
        //    //lblmessageMainlogin.Text = "Please Insert the Correct Data";
        //}

    }
}