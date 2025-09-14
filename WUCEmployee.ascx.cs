using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WUCEmployee : System.Web.UI.UserControl
{
  //  int EMP_ID = 1;
    OZO_Co_Class amf = new OZO_Co_Class();
    protected void Page_Load(object sender, EventArgs e)
    {
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
       /* amf.runq("select Emp_ID from [Employee]");
        for (int i = 0; i < amf.dt.Rows.Count; i++)
        {
            if (EMP_ID == Convert.ToDouble(amf.dt.Rows[i]["Emp_ID"]))
            {
                EMP_ID++;
            }
        } */
        amf.rundml("insert into [Employee] values ( "+txtEmp_ID.Text+", N'"+txtEmp_Name.Text+"',"+txtEmp_Phone.Text+",N'"+txtEmpAddress.Text+"','"+DDL_Emp_Gendar.SelectedValue+"','"+txtEmp_E_Mail.Text+"',N'"+txtEmp_BDate.Text+"')");
        GridView1.DataBind();
        if (FileUploadEmp.HasFile)
        {
            FileUploadEmp.SaveAs(Server.MapPath("EmployeeImage") + "\\" + txtEmp_ID.Text + ".jpg");
            lblmessageEmployee.Text = "Sucsessfuly";
        }
        else
        {
            lblmessageEmployee.Text = amf.errmsg;
        }
    }
    protected void txtEmp_ID_TextChanged(object sender, EventArgs e)
    {

    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {

        txtEmp_ID.Text = GridView1.SelectedRow.Cells[1].Text;
        txtEmp_Name.Text = GridView1.SelectedRow.Cells[2].Text;
        txtEmp_Phone.Text = GridView1.SelectedRow.Cells[3].Text;
        txtEmpAddress.Text = GridView1.SelectedRow.Cells[4].Text;
        DDL_Emp_Gendar.SelectedValue = GridView1.SelectedRow.Cells[5].Text;
        txtEmp_E_Mail.Text = GridView1.SelectedRow.Cells[6].Text;
        txtEmp_BDate.Text = GridView1.SelectedRow.Cells[7].Text;
        Image1.ImageUrl = "EmployeeImage/" + txtEmp_ID.Text + ".jpg";
    }
    protected void Button1_Click1(object sender, EventArgs e)
    {
        Response.Redirect("MainAdmin.aspx");
    }
    protected void btnDel_Click(object sender, EventArgs e)
    {
        {
            amf.rundml("Delete From Employee Where Emp_ID='" + GridView1.SelectedRow.Cells[1].Text + "'");
            GridView1.DataBind();
            lblmessageEmployee.Text = "Delete Sucsessfully";
        }
    }
    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        amf.rundml("Update Employee Set [Emp_Name]=N'" + txtEmp_Name.Text + "',[Emp_Phone]="+txtEmp_Phone.Text+",[Emp_Address]=N'"+txtEmpAddress.Text+"',[Emp_Gendar]'"+DDL_Emp_Gendar.SelectedValue+"',[E_Mail]=N'"+txtEmp_E_Mail.Text+"',[B_Date]'"+txtEmp_BDate.Text+"'Where[Emp_ID]=" + GridView1.SelectedRow.Cells[1].Text + "");
        GridView1.DataBind();
        if (FileUploadEmp.HasFile)
        {
            FileUploadEmp.SaveAs(Server.MapPath("EmployeeImage") + "\\" + txtEmp_ID.Text + ".jpg");
        }
    }
}