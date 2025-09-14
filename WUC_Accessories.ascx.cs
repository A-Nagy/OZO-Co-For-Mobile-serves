using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using CrystalDecisions.CrystalReports.Engine;
using CrystalDecisions.CrystalReports;
using CrystalDecisions.Shared;

public partial class WUC_Accessories : System.Web.UI.UserControl
{
    int Access_NO = 1;
    OZO_Co_Class Eman = new OZO_Co_Class();
    protected void Page_Load(object sender, EventArgs e)
    {
        DataTable dt = new DataTable();
        Eman.runq("Select Access_Code from [Accessories]");
        for (int i = 0; i < Eman.dt.Rows.Count; i++)
        {
            if (Access_NO == Convert.ToDouble(Eman.dt.Rows[i]["Access_Code"]))
            {
                Access_NO++;
            }

        }
        txtAccess_Code.Text = Access_NO.ToString();
        lblmessageAccess.Text = Eman.errmsg;
    }
    protected void btnProduct_Click(object sender, EventArgs e)
    {

        Eman.runq("Select Access_Code from [Accessories]");
        for (int i = 0; i < Eman.dt.Rows.Count; i++)
        {
            if (Access_NO == Convert.ToDouble(Eman.dt.Rows[i]["Access_Code"]))
            {
                Access_NO++;
            }

        }
        txtAccess_Code.Text = Access_NO.ToString();
        lblmessageAccess.Text = Eman.errmsg;


     string A= Eman.rundml("insert into [Accessories] Values(" + txtAccess_Code.Text + ",N'" + txtAccess_Name.Text + "',N'"+txtAccess_Details.Text+"',N'"+txtAccess_Color.Text+"',N'"+txtAccess_Warranty.Text+"',"+txtAccess_Price.Text+","+txtAccess_QTY.Text+","+DDL_Access_Cat.SelectedValue+","+DDL_Access_Store.SelectedValue+")");
        
        if (FileUpload1.HasFile)
        {
            FileUpload1.SaveAs(Server.MapPath("Accessories") + "\\" + txtAccess_Code.Text + ".jpg");
            lblmessageAccess.Text = "Sucsessfuly";
        }
            GridView1.DataBind();
           
            if (A == "ok")
            {

                lblmessageAccess.Text = A;
                lblmessageAccess.Text = "Add Successfully";
            }
        else
        {
            lblmessageAccess.Text = Eman.errmsg;
        }

     //   txtAccess_Code.Text = "";
        txtAccess_Name.Text = "";
        txtAccess_Color.Text = "";
        txtAccess_Details.Text = "";
        txtAccess_Price.Text="";
        txtAccess_QTY.Text = "";
        txtAccess_Warranty.Text = "";
    }
    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        Eman.rundml("Update [Accessories] Set [Access_Name]=N'" + txtAccess_Name.Text + "',[Access_Details]=N'"+txtAccess_Details.Text+"',[Access_Color]=N'"+txtAccess_Color.Text+"',[Access_Warranty]=N'"+txtAccess_Warranty.Text+"',[Access_Price]='"+txtAccess_Price.Text+"',[Access_QTY]="+txtAccess_QTY.Text+",[Access_Cat_Code]="+DDL_Access_Cat.SelectedValue+",[Store_NO]="+DDL_Access_Store.SelectedValue+" Where[Access_Code]=" + GridView1.SelectedRow.Cells[1].Text + "");
        GridView1.DataBind();
        if (FileUpload1.HasFile)
        {
            FileUpload1.SaveAs(Server.MapPath("Accessories") + "\\" + txtAccess_Code.Text + ".jpg");
        }
        //lblmessageCat.Text = "تمام يسطا";
        lblmessageAccess.Text = Eman.errmsg;
    }
    protected void BtnDel_Click(object sender, EventArgs e)
    {
        Eman.rundml("Delete From [Accessories] Where [Access_Code] ='" + GridView1.SelectedRow.Cells[1].Text + "'");
        GridView1.DataBind();
        lblmessageAccess.Text = "Deleted Sucsessfully";
        txtAccess_Color.Text = "";
        txtAccess_Details.Text = "";
        txtAccess_Name.Text = "";
        txtAccess_Price.Text = "";
        txtAccess_QTY.Text = "";
        txtAccess_Warranty.Text = "";
        
        //DDL_Access_Cat.SelectedValue = "";
        //DDL_Access_Store.SelectedValue = "";
    }
    protected void btnclose_Click(object sender, EventArgs e)
    {
        Response.Redirect("AdminPage.aspx");
    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        txtAccess_Code.Text = GridView1.SelectedRow.Cells[1].Text;
        txtAccess_Name.Text = GridView1.SelectedRow.Cells[2].Text;
        txtAccess_Details.Text = GridView1.SelectedRow.Cells[3].Text;
        txtAccess_Color.Text = GridView1.SelectedRow.Cells[4].Text;
        txtAccess_Warranty.Text = GridView1.SelectedRow.Cells[5].Text;
        txtAccess_Price.Text = GridView1.SelectedRow.Cells[6].Text;
        txtAccess_QTY.Text = GridView1.SelectedRow.Cells[7].Text;
        DDL_Access_Cat.SelectedValue = GridView1.SelectedRow.Cells[8].Text;
        DDL_Access_Store.SelectedValue = GridView1.SelectedRow.Cells[9].Text;
        Image1.ImageUrl = "Accessories/" + txtAccess_Code.Text + ".jpg";
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        txtAccess_Color.Text = "";
        txtAccess_Details.Text = "";
        txtAccess_Name.Text = "";
        txtAccess_Price.Text = "";
        txtAccess_QTY.Text = "";
        txtAccess_Warranty.Text = "";
    }
    protected void Button1_Click1(object sender, EventArgs e)
    {

    }
}