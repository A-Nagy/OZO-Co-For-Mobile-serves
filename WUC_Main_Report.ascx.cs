using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WUC_Main_Report : System.Web.UI.UserControl
{

    OZO_Co_Class Body = new OZO_Co_Class();

    protected void Page_Load(object sender, EventArgs e)
    {
        int Emp_ID;
        string Emp_Name;

        int Spare_Code;
        string Spar_Name;

       // if (Session["Cust_Name"].ToString() != null)
        if (Request.QueryString["Cust_Name"] != null)
        SqlDataSource1.SelectCommand = "Select * From [Maintance] Where Cust_Name = " + Session["Cust_Name"].ToString();
        Body.runq(SqlDataSource1.SelectCommand);

        lbl_Cust_Name.Text = Body.dt.Rows[0][4].ToString();
        lbl_Phone_Name.Text = Body.dt.Rows[0][1].ToString();
        lbl_Main_Code.Text = Body.dt.Rows[0][0].ToString();
        lbl_Main_Details.Text = Body.dt.Rows[0][2].ToString();
        lbl_Main_Emp.Text = Body.dt.Rows[0][3].ToString();
        lbl_Spar_Used.Text = Body.dt.Rows[0][5].ToString();

        Emp_ID = Convert.ToInt32(lbl_Main_Emp.Text);
        Body.runq("select Emp_Name From Employee Where Emp_ID = '" + Emp_ID + "'");
        Emp_Name = Body.dt.Rows[0][0].ToString();
        lbl_Main_Emp.Text = Emp_Name;


        Spare_Code = Convert.ToInt32(lbl_Spar_Used.Text);
        Body.runq("select Spare_Name From Spare_Parts Where Spare_Code = '" + Spare_Code + "'");
        Spar_Name = Body.dt.Rows[0][0].ToString();
        lbl_Spar_Used.Text = Spar_Name;

        {
           
            //if (Request.QueryString["Cust_Name"] != null)
            //{
            //    SqlDataSource1.SelectCommand = "Select * From [Maintance] Where Cust_Name =" + Request.QueryString["Cust_Name"];
               

                


            

            //else
            //{
            //    SqlDataSource1.SelectCommand = "Select * From [Invoice]";
            //}


            //int Inv_NO;
            //double Inv_Price;





        }
    }
}