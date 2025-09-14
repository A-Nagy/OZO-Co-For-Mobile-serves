using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WUC_Invoice : System.Web.UI.UserControl
{
    OZO_Co_Class Amr = new OZO_Co_Class();
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button2_Click1(object sender, EventArgs e)
    {
        Amr.rundml("Insert into [Invoice] Values(" + txtInv_NO.Text + ",'" + txt_T_Date.Text + "','" + txt_R_Date.Text + "',N'" + txtWarranty.Text + "','" + txtPrice.Text + "',N'" + txtDetails.Text + "'," + DDL_Main_NO.SelectedValue + ",N'" + DDL_Cust_Name.SelectedValue + "')");
        GridView1.DataBind();
        if (Amr.errmsg == "ok")
        {
            lblMSG_Invoice.Text = "Successfuly";
        }
        else
        {
            lblMSG_Invoice.Text = Amr.errmsg;
        }
    }
    protected void Button1_Click1(object sender, EventArgs e)
    {
        Amr.rundml("Update [Invoice] Set [Taken_Date]='" + txt_T_Date.Text + "',[Receive_Date]='" + txt_R_Date.Text + "',[Warranty]=N'" + txtWarranty.Text + "' ,[Inv_Price]='"+txtPrice.Text+"',[Inv_Desc]=N'"+txtDetails.Text+"',[Main_NO]="+DDL_Main_NO.SelectedValue+",[Cust_Name] = N'" + DDL_Cust_Name.SelectedValue + "' Where[Inv_NO]=" + GridView1.SelectedRow.Cells[1].Text + "");
        GridView1.DataBind();
        if (Amr.errmsg == "ok")
        {
            lblMSG_Invoice.Text = "Updated sucsessfuly";
        }
        else
        {
            lblMSG_Invoice.Text = Amr.errmsg;
        }
    }
    protected void Button3_Click(object sender, EventArgs e)
    {
        Amr.rundml("Delete From [Invoice] Where [Inv_NO] =" + GridView1.SelectedRow.Cells[1].Text + "");
        GridView1.DataBind();
        lblMSG_Invoice.Text = "Delete Sucsessfully";
        lblMSG_Invoice.Text = Amr.errmsg;
    }
    protected void Button4_Click(object sender, EventArgs e)
    {
        Response.Redirect("MainAdmin.aspx");
    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        txtInv_NO.Text = GridView1.SelectedRow.Cells[1].Text;
        txt_T_Date.Text = GridView1.SelectedRow.Cells[2].Text;
        txt_R_Date.Text = GridView1.SelectedRow.Cells[3].Text;
        txtWarranty.Text = GridView1.SelectedRow.Cells[4].Text;
        txtPrice.Text = GridView1.SelectedRow.Cells[5].Text;
        txtDetails.Text = GridView1.SelectedRow.Cells[6].Text;
        DDL_Main_NO.SelectedValue = GridView1.SelectedRow.Cells[7].Text;
        DDL_Cust_Name.SelectedValue = GridView1.SelectedRow.Cells[8].Text;
        
    }
}