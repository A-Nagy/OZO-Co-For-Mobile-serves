using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WUCCustomer : System.Web.UI.UserControl
{
    OZO_Co_Class BS = new OZO_Co_Class();
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btn_mainlogin_Click(object sender, EventArgs e)
    {
        BS.rundml("Insert into Customer Values(N'"+txtcustName.Text+"','"+txtcustPhone.Text+"',N'"+txtcustAddress.Text+"')");
        if (BS.errmsg == "ok")
        {
            lblmessageCustomer.Text = "Add Sucsessfully";
        }
        else
        {
            lblmessageCustomer.Text = BS.errmsg;
        }
    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        txtcustName.Text = GridView1.SelectedRow.Cells[1].Text;
        txtcustPhone.Text = GridView1.SelectedRow.Cells[2].Text;
        txtcustAddress.Text = GridView1.SelectedRow.Cells[3].Text;
    }
    protected void Button3_Click(object sender, EventArgs e)
    {
        Response.Redirect("MainAdmin.aspx");
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        BS.rundml("Delete From [Customer] Where Cust_Name='" + GridView1.SelectedRow.Cells[1].Text + "'");
        GridView1.DataBind();
        if (BS.errmsg == "ok")
        {
            lblmessageCustomer.Text = "Delete Sucsessfully";
        }
        else
        {
            lblmessageCustomer.Text = BS.errmsg;
        }
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        BS.rundml("Update [Customer] Set [Cust_Name]=N'" + txtcustName.Text + "',[Cust_Phone]=" + txtcustPhone.Text + ",[Cust_Address]=N'" + txtcustAddress.Text + "' Where[Cust_Name]=" + GridView1.SelectedRow.Cells[1].Text + "");
        GridView1.DataBind();
        if (BS.errmsg == "ok")
        {
            lblmessageCustomer.Text = "Updated sucsessfuly";
        }
        else
        {
            lblmessageCustomer.Text = BS.errmsg;
        }
    }
}