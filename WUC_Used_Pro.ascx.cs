using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class WUC_Used_Pro : System.Web.UI.UserControl
{
    int Used_NO = 1;
    OZO_Co_Class Arwa = new OZO_Co_Class();
    protected void Page_Load(object sender, EventArgs e)
    {
        DataTable dt = new DataTable();
        Arwa.runq("Select Used_Code from [Product_Used]");
        for (int i = 0; i < Arwa.dt.Rows.Count; i++)
        {
            if (Used_NO == Convert.ToDouble(Arwa.dt.Rows[i]["Used_Code"]))
            {
                Used_NO++;
            }

        }
        txt_Used_Code.Text = Used_NO.ToString();
        lblmessageUsed.Text = Arwa.errmsg;
    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        txt_Used_Code.Text = GridViewUsed.SelectedRow.Cells[1].Text;
        txt_Used_Name.Text = GridViewUsed.SelectedRow.Cells[2].Text;
        txt_Used_Details.Text = GridViewUsed.SelectedRow.Cells[3].Text;
        txt_Used_Price.Text = GridViewUsed.SelectedRow.Cells[4].Text;
        DropDownList1.SelectedValue = GridViewUsed.SelectedRow.Cells[5].Text;
        DropDownList2.SelectedValue = GridViewUsed.SelectedRow.Cells[6].Text;
        Image1.ImageUrl = "Used_Pro_IMG/" + txt_Used_Code.Text + ".jpg";
    }
    protected void btnInsert_Click(object sender, EventArgs e)
    {

        Arwa.runq("Select Used_Code from [Product_Used]");
        for (int i = 0; i < Arwa.dt.Rows.Count; i++)
        {
            if (Used_NO == Convert.ToDouble(Arwa.dt.Rows[i]["Used_Code"]))
            {
                Used_NO++;
            }

        }
        txt_Used_Code.Text = Used_NO.ToString();
        lblmessageUsed.Text = Arwa.errmsg;


        Arwa.rundml("insert into [Product_Used] Values(" + txt_Used_Code.Text + ",N'" + txt_Used_Name.Text + "',N'"+txt_Used_Details.Text+"',"+txt_Used_Price.Text+","+DropDownList1.SelectedValue+","+DropDownList2.SelectedValue+")");
        GridViewUsed.DataBind();
        if (FileUpload1.HasFile)
        {
            FileUpload1.SaveAs(Server.MapPath("Used_Pro_IMG") + "\\" + txt_Used_Code.Text + ".jpg");
            lblmessageUsed.Text = "Sucsessfuly";
        }


        else
        {
            lblmessageUsed.Text = Arwa.errmsg;
        }

        txt_Used_Code.Text = "";
        txt_Used_Details.Text = "";
        txt_Used_Name.Text = "";
        txt_Used_Price.Text = "";
    }
    protected void BTNUpdate_Click(object sender, EventArgs e)
    {
        Arwa.rundml("Update [Product_Used] Set [Used_Name]=N'" + txt_Used_Name.Text + "', [Used_Details]=N'"+txt_Used_Details.Text+"',[Used_Price]="+txt_Used_Price.Text+",[Cat_Code]="+DropDownList1.SelectedValue+",[Store_NO]="+DropDownList2.SelectedValue+" Where[Used_Code] = " + GridViewUsed.SelectedRow.Cells[1].Text + "");
        GridViewUsed.DataBind();
        if (FileUpload1.HasFile)
        {
            FileUpload1.SaveAs(Server.MapPath("Used_Pro_IMG") + "\\" + txt_Used_Code.Text + ".jpg");
            
        }
            lblmessageUsed.Text = "ok ^_^";
        
            lblmessageUsed.Text = Arwa.errmsg;
        
    }
    protected void Button3_Click(object sender, EventArgs e)
    {
        Arwa.rundml("Delete From [Product_Used] Where Used_Code='" + GridViewUsed.SelectedRow.Cells[1].Text + "'");
        GridViewUsed.DataBind();
        lblmessageUsed.Text = "Delete Sucsessfully";
    }
    protected void Button4_Click(object sender, EventArgs e)
    {
        Response.Redirect("AdminPage.aspx");
    
    }
    protected void txt_Used_Price_TextChanged(object sender, EventArgs e)
    {

    }
}