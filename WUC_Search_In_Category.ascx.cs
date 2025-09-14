using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class WUC_Search_In_Category : System.Web.UI.UserControl
{
    int Catnum = 1;
    OZO_Co_Class amf = new OZO_Co_Class();
    protected void Page_Load(object sender, EventArgs e)
    {
        DataTable dt = new DataTable();

        amf.runq("Select Cat_NO from [Category]");
        for (int i = 0; i < amf.dt.Rows.Count; i++)
        {
            if (Catnum == Convert.ToDouble(amf.dt.Rows[i]["Cat_NO"]))
            {
                Catnum++;
            }

        }
        txtcat_No.Text = Catnum.ToString();
        lblmessageCat.Text = amf.errmsg;
    }
    protected void btnProduct_Click(object sender, EventArgs e)
    {
        amf.runq("Select Cat_NO from [Category]");
        for (int i = 0; i < amf.dt.Rows.Count; i++)
        {
            if (Catnum == Convert.ToDouble(amf.dt.Rows[i]["Cat_NO"]))
            {
                Catnum++;
            }

        }
        txtcat_No.Text = Catnum.ToString();
        lblmessageCat.Text = amf.errmsg;

        amf.rundml("insert into Category Values(" + txtcat_No.Text + ",N'" + txtcat_Name.Text + "')");
        GridView1.DataBind();
        if (FileUpload1.HasFile)
        {
            FileUpload1.SaveAs(Server.MapPath("CatImage") + "\\" + txtcat_No.Text + ".jpg");
            lblmessageCat.Text = "Sucsessfuly";
        }
        else
	{
        lblmessageCat.Text=amf.errmsg;
	}

        txtcat_No.Text = "";
        txtcat_Name.Text = "";
        


    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        
    }
    protected void GridView1_SelectedIndexChanged1(object sender, EventArgs e)
    {
        txtcat_No.Text = GridView1.SelectedRow.Cells[1].Text;
        txtcat_Name.Text = GridView1.SelectedRow.Cells[2].Text;
        Image1.ImageUrl = "catImage/" + txtcat_No.Text + ".jpg";
    }
    protected void tnUpdate_Click(object sender, EventArgs e)
    {
        amf.rundml("Update Category Set [Cat_Name]=N'"+txtcat_Name.Text+"'Where[Cat_NO]="+GridView1.SelectedRow.Cells[1].Text+"");
        GridView1.DataBind();
        if (FileUpload1.HasFile)
        {
            FileUpload1.SaveAs(Server.MapPath("CatImage") + "\\" + txtcat_No.Text + ".jpg");
        }
        
        //lblmessageCat.Text = "تمام يسطا";
        lblmessageCat.Text = amf.errmsg;
    }
    protected void btnDelete_Click(object sender, EventArgs e)
    {
        amf.rundml("Delete From Category Where Cat_NO='" + GridView1.SelectedRow.Cells[1].Text + "'");
        GridView1.DataBind();
        lblmessageCat.Text = "Delete Sucsessfully";
    }
    
    protected void Button1_Click(object sender, EventArgs e)
    {
        Response.Redirect("AdminPage.aspx");
    }
}