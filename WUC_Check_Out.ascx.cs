using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class WUC_Check_Out : System.Web.UI.UserControl
{
    int Ordernum = 1;
    string date = DateTime.Today.ToShortDateString();
    OZO_Co_Class Bro = new OZO_Co_Class ();

    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Wizard1_ActiveStepChanged(object sender, EventArgs e)
    {
        if (Session["login"] == null)
            Wizard1.ActiveStepIndex = 0;
    }
    protected void Wizard1_FinishButtonClick(object sender, WizardNavigationEventArgs e)
    {
        DataTable Cart = (DataTable) Session["Cart"] ;
        int Pro_ID;
        int QTY;
        double price;

        Bro.runq("select Order_NO from [Order]");
        for (int i = 0; i < Bro.dt.Rows.Count; i++)
        {
            if (Ordernum == Convert.ToDouble(Bro.dt.Rows[i]["Order_NO"]))
            {
                Ordernum++;
            }
        }

        if (Bro.errmsg == null && Session["Cart"] != null)
        {
            Bro.rundml("insert into [Order] values('" + Ordernum + "','" + date + "','" + txt_Memb_Name.Text + "','" + txFull_Name.Text + "','" + txtPhoneNO.Text + "','" + txtAddress.Text + "')");
      

            Bro.rundml("Insert Into Credit_Card values(" + txtCartNO.Text + ",'" + DropDownList1.Text + "',N'" + txtCartExpire.Text + "',N'" + txtCart_Mem_Name.Text + "') ");

            for (int x = 0; x < Cart.Rows.Count; x++)
            {

                Pro_ID = Convert.ToInt16(Cart.Rows[x][0].ToString());
                QTY = Convert.ToInt16(Cart.Rows[x][2].ToString());
                price = Convert.ToDouble(Cart.Rows[x][3].ToString());
            //    Label8.Text = Cart.Rows[x][3].ToString();

               Bro.rundml("insert into Order_Details values(' " + Ordernum + "' ,'" + Pro_ID + "','" + price + "','" + QTY + "')");
            }

            lblMSG.Text = "Buying successfully";           
        }
        else
        {
            lblMSG.Text = Bro.errmsg;
        }
    }
    
}