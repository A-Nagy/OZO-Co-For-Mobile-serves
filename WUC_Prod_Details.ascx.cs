using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;


public partial class WUC_Prod_Details : System.Web.UI.UserControl
{
    OZO_Co_Class AMF = new OZO_Co_Class();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString["Pro_Code"] != null)
        SqlDataSource1.SelectCommand = "Select * From [Product] Where Pro_Code=" + Request.QueryString["Pro_Code"];
        AMF.runq(SqlDataSource1.SelectCommand);
        lblCode.Text = AMF.dt.Rows[0][0].ToString();
        lblName.Text = AMF.dt.Rows[0][1].ToString();
        lblDetails.Text = AMF.dt.Rows[0][2].ToString();
        lblColor.Text = AMF.dt.Rows[0][3].ToString();
        lblWarranty.Text = AMF.dt.Rows[0][4].ToString();
        lblQTY.Text = AMF.dt.Rows[0][5].ToString();
        lblPrice.Text = AMF.dt.Rows[0][6].ToString();

        ProIMG.ImageUrl = "ProductImage/" + lblCode.Text + ".jpg";
    }
    protected void BtnBuy_Click(object sender, EventArgs e)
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

        table = (DataTable) Session ["Cart"];
        DataRow row = table.NewRow();
        row[0] = lblCode.Text;
        row[1] = lblName.Text;
        row[2] = txtQTYWant.Text;
        row[3] = lblPrice.Text;
        row[4] = Convert.ToDouble( lblPrice.Text )*Convert.ToInt32 (txtQTYWant.Text);
        table.Rows.Add(row);

        Session["Cart"] = table;
        // Session.Timeout = 30;
        Response.Redirect("Shopping_Cart.aspx");
        
    }
}