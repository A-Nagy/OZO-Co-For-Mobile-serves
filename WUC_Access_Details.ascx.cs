using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class WUC_Access_Details : System.Web.UI.UserControl
{
    OZO_Co_Class Arwa = new OZO_Co_Class();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString["Access_Code"] != null)
        SqlDataSource1.SelectCommand = "Select * From [Accessories] Where Access_Code=" + Request.QueryString["Access_Code"];
        Arwa.runq(SqlDataSource1.SelectCommand);
        lblCode.Text = Arwa.dt.Rows[0][0].ToString();
        lblName.Text = Arwa.dt.Rows[0][1].ToString();
        lblDetails.Text = Arwa.dt.Rows[0][2].ToString();
        lblColor.Text = Arwa.dt.Rows[0][3].ToString();
        lblWarranty.Text = Arwa.dt.Rows[0][4].ToString();
        lblPrice.Text = Arwa.dt.Rows[0][5].ToString();
        lbl_QTY.Text = Arwa.dt.Rows[0][6].ToString();


        Image1.ImageUrl = "Accessories/" + lblCode.Text + ".jpg";
    }
    protected void btn_Buy_Click(object sender, EventArgs e)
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
        row[2] = txt_QTY_Want.Text;
        row[3] = lblPrice.Text;
        row[4] = Convert.ToDouble(lblPrice.Text) * Convert.ToInt32(txt_QTY_Want.Text);
        table.Rows.Add(row);

        Session["Cart"] = table;
        // Session.Timeout = 30;
        Response.Redirect("Shopping_Cart.aspx");
    
    }
}