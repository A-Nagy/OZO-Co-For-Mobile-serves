using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WUCspar_Parts : System.Web.UI.UserControl
{
    OZO_Co_Class amf = new OZO_Co_Class();
    protected void btnCat_Click(object sender, EventArgs e)
    {
         amf.rundml("insert into [Spare_Parts] Values(" + txtSPartCode.Text + ",N'" + txtSPartName.Text + "',"+txtSPartQTY.Text+","+txtSPartPrice.Text+","+DropDownList1.SelectedValue+")");
        GridView1.DataBind();
        if (amf.errmsg == "ok")
        {
            lblmessageSpar_part.Text = "Add Sucsessfuly";
        }
        else
        {
            lblmessageSpar_part.Text = amf.errmsg;
        }
	
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        amf.rundml("Update [Spare_Parts] Set [Spare_Name]=N'"+txtSPartName.Text+"',[Spare_QTY]="+txtSPartQTY.Text+",[Spare_Price]="+txtSPartPrice.Text+" ,[Store_NO] = "+DropDownList1.SelectedValue+" Where[Spare_Code]="+GridView1.SelectedRow.Cells[1].Text+"");
        GridView1.DataBind();
        if (amf.errmsg == "ok")
        {
            lblmessageSpar_part.Text = "Updated sucsessfuly";
        }
        else
        {
            lblmessageSpar_part.Text = amf.errmsg;
        }
    }
    protected void  Button3_Click(object sender, EventArgs e)
{
        amf.rundml("Delete From [Spare_Parts] Where Spare_Code='" + GridView1.SelectedRow.Cells[1].Text + "'");
        GridView1.DataBind();
        if (amf.errmsg == "ok")
        {
            lblmessageSpar_part.Text = "Delete Sucsessfully";
        }
        else
        {
            lblmessageSpar_part.Text = amf.errmsg;
        }
}
    protected void Button2_Click(object sender, EventArgs e)
    {
        Response.Redirect("MainAdmin.aspx");
    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        txtSPartCode.Text = GridView1.SelectedRow.Cells[1].Text;
        txtSPartName.Text = GridView1.SelectedRow.Cells[2].Text;
        txtSPartQTY.Text = GridView1.SelectedRow.Cells[3].Text;
        txtSPartPrice.Text = GridView1.SelectedRow.Cells[4].Text;
        DropDownList1.SelectedValue = GridView1.SelectedRow.Cells[5].Text;
    }
    protected void Page_Load(object sender, EventArgs e)
    {

    }
}
