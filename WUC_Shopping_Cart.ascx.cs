using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class WUC_Shopping_Cart : System.Web.UI.UserControl
{
    OZO_Co_Class AMF = new OZO_Co_Class();
    protected void Page_Load(object sender, EventArgs e)
    {
        GridViewCart.DataSource = (DataTable)Session["Cart"];
        GridViewCart.DataBind();

        double total=0;
        int x = 0;

        for (x = 0; x < GridViewCart.Rows.Count; x++)
        {
            total += Convert.ToDouble(GridViewCart.Rows[x].Cells[5].Text);

            lblTotal.Text = "Total OF Order =  " + total.ToString() + " For All Products";
        }
    }
    protected void LinkButton1_Click(object sender, EventArgs e)
    {
        Response.Redirect("Check_Out.aspx");
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
      
        
        
        
        //  OZO_Co_Class con = new OZO_Co_Class();

        //con.rundml("Delete From Session[cart] Where ProNo=" + GridViewCart.Rows[e.RowIndex]);

        //GridViewCart.DataBind();
       

        /*Amr.rundml("Delete From [Invoice] Where [Inv_NO] =" + GridView1.SelectedRow.Cells[1].Text + "");
        GridView1.DataBind();
        lblMSG_Invoice.Text = "Delete Sucsessfully";
        lblMSG_Invoice.Text = Amr.errmsg;
         */
        

        //OZO_Co_Class AMF = new OZO_Co_Class();
        //AMF.rundml("Delete From Session[Cart] Where Code =" +  GridViewCart.Rows[e.RowIndex] ) ;
        //GridViewCart.DataBind();

        GridViewCart.DataSource = (DataTable)Session["Cart"];
         //Session["cart"] = GridViewCart.DeleteRow[];
    }
    protected void GridViewCart_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
}