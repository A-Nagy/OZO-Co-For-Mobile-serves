using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;


public partial class WUCProduct : System.Web.UI.UserControl
{
   int Product_Code = 1;
    OZO_Co_Class amf = new OZO_Co_Class();
    protected void Page_Load(object sender, EventArgs e)
    {
        DataTable dt = new DataTable();

        amf.runq("Select Pro_Code from [Product]");
        for (int i = 0; i < amf.dt.Rows.Count; i++)
        {
            if (Product_Code == Convert.ToDouble(amf.dt.Rows[i]["Pro_Code"]))
            {
                Product_Code++;
            }
            
        }
        txtpro_ID.Text = Product_Code.ToString();
        lblmessageProduct.Text = amf.errmsg;
    }
    
    protected void btnProduct_Click(object sender, EventArgs e)
    {

        amf.runq("Select Pro_Code from [Product]");
        for (int i = 0; i < amf.dt.Rows.Count; i++)
        {
            if (Product_Code == Convert.ToDouble(amf.dt.Rows[i]["Pro_Code"]))
            { 
                Product_Code++; 
            }

        }
        txtpro_ID.Text = Product_Code.ToString();
        lblmessageProduct.Text = amf.errmsg;


      string s=  amf.rundml("INSERT INTO [Product] (Pro_Code, Pro_Name, Pro_Details, Pro_Color, Pro_Warranty, Pro_QTY, Pro_Price, Cat_Code, Store_NO)  VALUES  ("+txtpro_ID.Text+", N'"+txtpro_Name.Text+"', N'"+txtpro_Details.Text+"', N'"+txtpro_Color.Text+"', N'"+txtpro_Warranty.Text+"', "+txtpro_QTY.Text+", "+txtpro_Price.Text+", "+DDL_Pro_Cat.SelectedValue+", "+DDL_Pro_Store.SelectedValue+")");

      if (FileUploadProduct.HasFile)
      {
          FileUploadProduct.SaveAs(Server.MapPath("ProductImage") + "\\" + txtpro_ID.Text + /*"\\" + txtpro_Color.Text + */".jpg");
      }

      GridViewProduct.DataBind();
        if (s== "ok")
        {
           
            lblmessageProduct.Text = s;
            lblmessageProduct.Text = "Add Successfully";
        }
        else
        {
            lblmessageProduct.Text = s;
        }
        txtpro_Name.Text = "";
        txtpro_Details.Text = "";
        txtpro_Price.Text = "";
        txtpro_QTY.Text = "";
        txtpro_Warranty.Text = "";
        txtpro_Color.Text = "";
        //txtpro_ID.Text = "";
        
    }
    
    protected void GridViewProduct_SelectedIndexChanged(object sender, EventArgs e)
    {
        
    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        txtpro_ID.Text = GridViewProduct.SelectedRow.Cells[1].Text;
        txtpro_Name.Text = GridViewProduct.SelectedRow.Cells[2].Text;
        txtpro_Details.Text = GridViewProduct.SelectedRow.Cells[3].Text;
        txtpro_Color.Text = GridViewProduct.SelectedRow.Cells[4].Text;
        txtpro_Warranty.Text = GridViewProduct.SelectedRow.Cells[5].Text;
        txtpro_QTY.Text = GridViewProduct.SelectedRow.Cells[6].Text;
        txtpro_Price.Text = GridViewProduct.SelectedRow.Cells[7].Text;
        DDL_Pro_Cat.SelectedValue = GridViewProduct.SelectedRow.Cells[8].Text;
        DDL_Pro_Store.SelectedValue = GridViewProduct.SelectedRow.Cells[9].Text;
        Prod_Image.ImageUrl = "ProductImage/" + txtpro_ID.Text + ".jpg";
    }
    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        amf.rundml("Update Product Set Pro_Name=N'" + txtpro_Name.Text + "', Pro_Details= N'" + txtpro_Details.Text + "' , [Pro_color]=N'" + txtpro_Color.Text + "',[Pro_Warranty]=N'" + txtpro_Warranty.Text + "',[Pro_QTY]=" + txtpro_QTY.Text + ",[Pro_Price]='" + txtpro_Price.Text + "',[Cat_Code]='" + DDL_Pro_Cat.SelectedValue + "',[Store_NO]='" + DDL_Pro_Store.SelectedValue + "' Where [Pro_Code]='" + GridViewProduct.SelectedRow.Cells[1].Text + "' ");
        GridViewProduct.DataBind();
        if (FileUploadProduct.HasFile)
        {
            FileUploadProduct.SaveAs(Server.MapPath("ProductImage") + "\\" + txtpro_ID.Text + /*"\\"+txtpro_Color.Text+*/ ".jpg");
        }
        
        lblmessageProduct.Text = "Updated Successfully";
        lblmessageProduct.Text = amf.errmsg;
    }
    protected void BtnDel_Click(object sender, EventArgs e)
    {
       
       
    }
    protected void btnclose_Click(object sender, EventArgs e)
    {
        Response.Redirect("AdminPage.aspx");
    }

    protected void txtpro_ID_TextChanged(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        amf.rundml("Delete From Product Where [Pro_Code] =" + GridViewProduct.SelectedRow.Cells[1].Text + "");
        GridViewProduct.DataBind();
        lblmessageProduct.Text = "Delete Sucsessfully";
        lblmessageProduct.Text = amf.errmsg;

        txtpro_Color.Text = "";
        txtpro_Details.Text = "";
        //txtpro_ID.Text = "";
        txtpro_Name.Text = "";
        txtpro_Price.Text = "";
        txtpro_QTY.Text = "";
        txtpro_Warranty.Text = "";
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        txtpro_Color.Text = "";
        txtpro_Details.Text = "";
        //txtpro_ID.Text = "";
        txtpro_Name.Text = "";
        txtpro_Price.Text = "";
        txtpro_QTY.Text = "";
        txtpro_Warranty.Text = "";
    }
}