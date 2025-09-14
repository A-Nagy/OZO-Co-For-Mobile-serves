using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class WUC_Used_Details : System.Web.UI.UserControl
{
    OZO_Co_Class AYA = new OZO_Co_Class();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString["Used_Code"]!=null)
        {
            SqlDataSource1.SelectCommand = "Select * From [Product_Used] where [Used_Code]=" + Request.QueryString["Used_Code"];
            AYA.runq(SqlDataSource1.SelectCommand);
            lblCode.Text = AYA.dt.Rows[0][0].ToString();
            lblName.Text = AYA.dt.Rows[0][1].ToString();
            lblDetails.Text = AYA.dt.Rows[0][2].ToString();
            lblPrice.Text = AYA.dt.Rows[0][3].ToString();
            Image1.ImageUrl = "Used_Pro_IMG/" + lblCode.Text + ".jpg";
        }
    }
    protected void btn_Buy_Used_Click(object sender, EventArgs e)
    {
        
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        DataTable table = new DataTable();

        if (Session["Cart"] == null)
        {
            table.Columns.Add("Code");
            table.Columns.Add("Name");
            table.Columns.Add("Quantity");
            table.Columns.Add("Price");
            table.Columns.Add("Total");
        }
        else

            table = (DataTable)Session["Cart"];
        DataRow row = table.NewRow();
        row[0] = lblCode.Text;
        row[1] = lblName.Text;
        row[2] = txtQTY_Want.Text;
        row[3] = lblPrice.Text;
        row[4] = Convert.ToDouble(lblPrice.Text) * Convert.ToInt32(txtQTY_Want.Text);
        table.Rows.Add(row);

        Session["Cart"] = table;
        //Session.Timeout = 30;
        Response.Redirect("Shopping_Cart.aspx");
        
    }
}