using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class WUC_Access_Cat : System.Web.UI.UserControl
{
    int Catnum = 1;
    OZO_Co_Class Yosra = new OZO_Co_Class();
    protected void Page_Load(object sender, EventArgs e)
    {
        DataTable dt = new DataTable();

        Yosra.runq("Select Access_Cat_NO from [Accesssories_Category]");
        for (int i = 0; i < Yosra.dt.Rows.Count; i++)
        {
            if (Catnum == Convert.ToDouble(Yosra.dt.Rows[i]["Access_Cat_NO"]))
            {
                Catnum++;
            }

        }
        txtAccess_cat_No.Text = Catnum.ToString();
        lblmessageCat.Text = Yosra.errmsg;
    }
    protected void GridView1_SelectedIndexChanged1(object sender, EventArgs e)
    {
        txtAccess_cat_No.Text = GridViewAccess_Cat.SelectedRow.Cells[1].Text;
        txtAccess_cat_Name.Text = GridViewAccess_Cat.SelectedRow.Cells[2].Text;
        ImageAccess.ImageUrl = "Access_Image/" + txtAccess_cat_No.Text + ".jpg";
    }
    protected void btnProduct_Click(object sender, EventArgs e)
    {
        Yosra.runq("Select Access_Cat_NO from [Accesssories_Category]");
        for (int i = 0; i < Yosra.dt.Rows.Count; i++)
        {
            if (Catnum == Convert.ToDouble(Yosra.dt.Rows[i]["Access_Cat_NO"]))
            {
                Catnum++;
            }

        }
        txtAccess_cat_No.Text = Catnum.ToString();
        lblmessageCat.Text = Yosra.errmsg;

        Yosra.rundml("insert into [Accesssories_Category] Values(" + txtAccess_cat_No.Text + ",'" + txtAccess_cat_Name.Text + "')");
        GridViewAccess_Cat.DataBind();
        if (FileUpload1.HasFile)
        {
            FileUpload1.SaveAs(Server.MapPath("Access_Image") + "\\" + txtAccess_cat_No.Text + ".jpg");
            lblmessageCat.Text = "Sucsessfuly";
        }
        else
        {
            lblmessageCat.Text = Yosra.errmsg;
        }

        txtAccess_cat_No.Text = "";
        txtAccess_cat_Name.Text = "";
    }
    protected void tnUpdate_Click(object sender, EventArgs e)
    {
        Yosra.rundml("Update [Accesssories_Category] Set [Access_Cat_Name]='" + txtAccess_cat_Name.Text + "'Where[Access_Cat_NO]=" + GridViewAccess_Cat.SelectedRow.Cells[1].Text + "");
        GridViewAccess_Cat.DataBind();
        if (FileUpload1.HasFile)
        {
            FileUpload1.SaveAs(Server.MapPath("Access_Image") + "\\" + txtAccess_cat_No.Text + ".jpg");
        }
        //lblmessageCat.Text = "تمام يسطا";
        lblmessageCat.Text = Yosra.errmsg;
    }
    protected void btnDelete_Click(object sender, EventArgs e)
    {
        Yosra.rundml("Delete From [Accesssories_Category] Where [Access_Cat_NO] ='" + GridViewAccess_Cat.SelectedRow.Cells[1].Text + "'");
        GridViewAccess_Cat.DataBind();
        if (Yosra.errmsg == "ok")
        {
            lblmessageCat.Text = "Deleted Sucsessfully";
        }
        else
        {
            lblmessageCat.Text = Yosra.errmsg;
        }
        //lblmessageCat.Text = "Delete Sucsessfully";
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        Response.Redirect("AdminPage.aspx");
    }
}