using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WUCMain_Details : System.Web.UI.UserControl
{
    OZO_Co_Class body = new OZO_Co_Class();
    protected void btn_mainlogin_Click(object sender, EventArgs e)
    {
        body.rundml("Insert into Maintance Values(" + txt_Main_NO.Text + ",N'" + txt_Main_Phone.Text + "',N'" + txtMain_Details.Text+ "',"+DDLEmpID.SelectedValue+" ,N'"+DDLCustName.SelectedValue+"')");
        GridView1.DataBind();
        if (body.errmsg == "ok")
        {
            lblmessage_New_Main.Text = "Add Sucsessfully";
        }
        else
        {
            lblmessage_New_Main.Text = body.errmsg;
        }
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        body.rundml("Update [Maintance] Set [Phone_Name]=N'" + txt_Main_Phone.Text + "',[Main_Details]=N'" + txtMain_Details.Text + "',[Emp_ID]=" + DDLEmpID.SelectedValue+ " ,[Cust_Name] = N'" +DDLCustName.SelectedValue+ "' Where[Main_NO]=" + GridView1.SelectedRow.Cells[1].Text + "");
        GridView1.DataBind();
        if (body.errmsg == "ok")
        {
            lblmessage_New_Main.Text = "Updated sucsessfuly";
        }
        else
        {
            lblmessage_New_Main.Text = body.errmsg;
        }
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        body.rundml("Delete From [Maintance] Where Main_NO='" + GridView1.SelectedRow.Cells[1].Text + "'");
        GridView1.DataBind();
        if (body.errmsg == "ok")
        {
            lblmessage_New_Main.Text = "Delete Sucsessfully";
        }
        else
        {
            lblmessage_New_Main.Text = body.errmsg;
        }
    }
    protected void Button3_Click(object sender, EventArgs e)
    {
        Response.Redirect("MainAdmin.aspx");
    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        txt_Main_NO.Text = GridView1.SelectedRow.Cells[1].Text;
        txt_Main_Phone.Text = GridView1.SelectedRow.Cells[2].Text;
        txtMain_Details.Text = GridView1.SelectedRow.Cells[3].Text;
        DDLEmpID.SelectedValue = GridView1.SelectedRow.Cells[4].Text;
        DDLCustName.SelectedValue = GridView1.SelectedRow.Cells[5].Text;
    }
    protected void Page_Load(object sender, EventArgs e)
    {

    }
}