using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class B2CSuccess : System.Web.UI.Page
{
    string sess_customerID = "";
    protected void Page_Load(object sender, EventArgs e)
    {
        sess_customerID = Session["sess_customerID"].ToString();
    }
}