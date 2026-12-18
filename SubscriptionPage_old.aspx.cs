using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class SubscriptionPage : System.Web.UI.Page
{
    string subscriberID;
    string userId;
    String siteUrl = ConfigurationManager.ConnectionStrings["siteUrl"].ConnectionString;
    //int PageSize = 10;
    //int error = 0;
    //string filterToSubscriberID = "";
    //int filterTosubscriberActive = 0;
    public string appendPayment, dis_BizName, dis_email, dis_publicKey, dis_paymentRef, dis_planCode, dis_lastname, dis_firstname, dis_amount, status, type;

    public string Ais_appendPayment { get { return appendPayment; } }

    public string Ais_email { get { return dis_email; } }
    public string Ais_publicKey { get { return dis_publicKey; } }
    public string Ais_paymentRef { get { return dis_paymentRef; } }

    public string Ais_lastname { get { return dis_lastname; } }
    public string Ais_firstname { get { return dis_firstname; } }
    public string Ais_amount { get { return dis_amount; } }
    string constr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    string sess_customerID = "";
    string sess_BusinessName = "";
    string sess_FirstName = "";
    string sess_MiddleName = "";
    string sess_LastName = "";
    string sess_Email = "";
    string sess_BVN = "";
    string sess_AcctInfo = "";
    string sess_SubscriptionCategory = "";
    string sess_AccountType = "";
    string sess_subStatus = "";
    int subCategory;
    int subPrice;
    int verifyStatus;
    int getPackID;

    int getPackage;
    protected void Page_Load(object sender, EventArgs e)
    {
        getPrice();
        if (Session["sess_customerID"] == null)
        {
            Response.Redirect("/B2CLandingPage.aspx?Please+sign+in");
            return;
        }
        DataSet ds = new DataSet();
        
        using (SqlConnection con = new SqlConnection(constr))
        {

            SqlCommand cmd = new SqlCommand("select VerifyAcct from ExtendedUser WHERE userID=@userID", con);
            cmd.Parameters.AddWithValue("@userID", Session["sess_customerID"].ToString());
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(ds);
           
            if (ds != null)
            {
                
                if (ds.Tables[0].Rows.Count > 0)
                {
                     verifyStatus = Convert.ToInt32(ds.Tables[0].Rows[0]["VerifyAcct"].ToString());
           
                }
            }
        
        }

        if (verifyStatus == 0)
        {
            Session["2FactorVerify"] = "NotExist";
            Response.Redirect("SetupAccount.aspx?message=To+ensure+the+safety+of+your+account+,+please+setup+a+2-Factor+Authentication+method+before+you+subscribe&2factor=1");

        }
        else if (verifyStatus >= 1)
        {
            //BindDataList();
            getPrice();
            string script = "window.onload = function() { successMe(); };";
            ClientScript.RegisterStartupScript(this.GetType(), "successMe()", script, true);
            sess_customerID = Session["sess_customerID"].ToString();
            sess_BusinessName = Session["sess_BusinessName"].ToString();
            sess_FirstName = Session["sess_FirstName"].ToString();
            sess_MiddleName = Session["sess_MiddleName"].ToString();
            sess_LastName = Session["sess_LastName"].ToString();
            sess_Email = Session["sess_Email"].ToString();
            sess_BVN = Session["sess_BVN"].ToString();
            sess_AcctInfo = Session["sess_AcctInfo"].ToString();
            sess_SubscriptionCategory = Session["sess_SubscriptionCategory"].ToString();
            sess_AccountType = Session["sess_AccountType"].ToString();
            sess_subStatus = Session["sess_subscriptionStatus"].ToString();
            
            //Response.Write(Session["sess_customerID"].ToString());
            if (!IsPostBack)
            {
                BindDataList();
                if (Request.QueryString["message"] != null)
                {
                    string message = Request.QueryString["message"];
                    string scripts = "window.onload = function(){ alert('";
                    scripts += message;
                    scripts += "')};";
                    ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", scripts, true);
                }
                if (sess_subStatus == "0")
                {
                    using (SqlConnection con = new SqlConnection(constr))
                    {
                        using (SqlCommand cmd = new SqlCommand("SELECT packageID FROM ReportSubscription WHERE ID=@userID"))
                        {
                            cmd.CommandType = CommandType.Text;
                            cmd.Parameters.AddWithValue("@userID", sess_customerID);
                            cmd.Connection = con;
                            con.Open();
                            using (SqlDataReader sdr = cmd.ExecuteReader())
                            {
                                sdr.Read();
                                getPackID = Convert.ToInt32(sdr["packageID"].ToString());
                                sdr.Close();
                                if (getPackID == 1)
                                {
                                    lblPackagePrice.Text = "₦" + lblPrice.Text;
                                    lblPackageName.Text = "One Off Billing";
                                    getloadDuration.InnerHtml = "One Off";
                                    getloadNumberofReport.InnerHtml = "1";
                                }
                                else
                                {
                                    using (SqlCommand cmdd = new SqlCommand("SELECT * FROM SubscriptionPackage WHERE packageID=@packageID"))
                                    {
                                        cmdd.CommandType = CommandType.Text;
                                        cmdd.Parameters.AddWithValue("@packageID", getPackID);
                                        cmdd.Connection = con;

                                        using (SqlDataReader sdrr = cmdd.ExecuteReader())
                                        {
                                            sdrr.Read();
                                            lblPackagePrice.Text = "₦" + sdrr["price"].ToString();
                                            Session["packPrice"] = sdrr["price"].ToString();
                                            //Response.Write(Session["packPrice"].ToString());
                                            lblPackageName.Text = sdrr["packageName"].ToString();
                                            string getVolume = sdrr["reportVolume"].ToString();
                                            if (getVolume == "-1")
                                            {
                                                getloadNumberofReport.InnerHtml = "Unlimited";
                                            }
                                            else
                                            {
                                                getloadNumberofReport.InnerHtml = getVolume;
                                            }
                                            getloadDuration.InnerText = sdrr["duration"].ToString() + " Months";

                                        }
                                    }
                                }
                            }
                            con.Close();

                        }
                    }

                    //SubscriptionOff.Visible = true;
                    //if (sess_SubscriptionCategory == "1")
                    //{
                    //    //If a user select one off billing oneOFF Billing
                    //    panelSubscriptionPlan.Visible = false;
                    //    panelOneOff.Visible = true;
                    //    getPrice();
                    //}
                    //else if (sess_SubscriptionCategory == "2")
                    //{
                    //    //If a user select subscription plan
                    //    panelOneOff.Visible = false;
                    //    panelSubscriptionPlan.Visible = true;
                    //    BindDataList();

                    //}
                }
                else if (sess_subStatus == "1")
                {
                    subscriptionInfo.Visible = false;
                    subscriptionInfo.Attributes.Add("style", "display:none");
                    //upgradePlan.Visible = true;
                    if (Session["sess_SubscriptionCategory"].ToString() == "1")
                    {
                        SubscriptionOn.InnerHtml = "You are currently subscribed to <a style='cursor:none;' class='btn btn-primary'>One Off Billing Plan</a>";
                    }
                    else if (Session["sess_SubscriptionCategory"].ToString() == "2")
                    {
                        using (SqlConnection con = new SqlConnection(constr))
                        {
                            SqlCommand cmd = new SqlCommand("select packageID from ReportSubscription WHERE ID=@userID", con);
                            cmd.Parameters.AddWithValue("@userID", Session["sess_customerID"].ToString());
                            SqlDataAdapter da = new SqlDataAdapter(cmd);
                            DataSet ds2 = new DataSet();
                            da.Fill(ds2);
                            if (ds2 != null)
                            {
                                if (ds2.Tables[0].Rows.Count > 0)
                                {
                                    getPackage = Convert.ToInt32(ds2.Tables[0].Rows[0]["packageID"].ToString());
                                }
                            }
                        }
                        using (SqlConnection con = new SqlConnection(constr))
                        {
                            SqlCommand cmdd = new SqlCommand("select packageName from subscriptionPackage WHERE packageID=@ID", con);
                            cmdd.Parameters.AddWithValue("@ID", getPackage);
                            SqlDataAdapter daa = new SqlDataAdapter(cmdd);
                            DataSet ds1 = new DataSet();
                            daa.Fill(ds1);
                            if (ds1 != null)
                            {
                                if (ds1.Tables[0].Rows.Count > 0)
                                {
                                    SubscriptionOn.InnerHtml = "You are currently subscribed to " + "<a style='cursor:none;' class='btn btn-primary'>" + (ds1.Tables[0].Rows[0]["packageName"].ToString() + " Plan</a>");
                                }
                            }
                        }

                    }
                }
            }
        }
    }

    //protected void rbnOneOff_CheckedChanged(object sender, EventArgs e)
    //{
    //    if (rbnOneOff.Checked == true)
    //    {
    //        panelSubscriptionPlan.Visible = false;
    //        panelOneOff.Visible = true;
            
    //    }

    //}
    //protected void rbnMonthly_CheckedChanged(object sender, EventArgs e)
    //{
        
    //    if (rbnMonthly.Checked == true)
    //    {
    //        panelOneOff.Visible = false;
    //        panelSubscriptionPlan.Visible = true;
           


    //    }

    //}
   
    protected void lnkPay_Click(object sender, EventArgs e)
    {
        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmdd = new SqlCommand("SELECT subscriptionCategory FROM ReportSubscription WHERE ID=@userID",con))
            {
                cmdd.CommandType = CommandType.Text;
                cmdd.Parameters.AddWithValue("@userID", Session["sess_customerID"].ToString());
                cmdd.Connection = con;
                con.Open();
                using (SqlDataReader sdrr = cmdd.ExecuteReader())
                {
                    sdrr.Read();
                    Session["getCategory"] = Convert.ToInt32(sdrr["subscriptionCategory"].ToString());
                }
                con.Close();
            }
        }
        if (Session["getCategory"].ToString() == "1")
        {
            InstantSubscription();
        }
        else if (Session["getCategory"].ToString() == "2")
        {
            dis_email = sess_Email;
            dis_lastname = sess_LastName;
            dis_firstname = sess_FirstName;
            subCategory = Convert.ToInt32(sess_SubscriptionCategory);
            getPackagePrice = Convert.ToInt32(Session["packPrice"].ToString());
            //getPackagePrice = 10;
            //Response.Write(getPackagePrice);
            dis_publicKey = "pk_live_134f82c885c9ce8b73ceacb0a27ec196e98f4fc0";//should be fetched from root admin config
                                                                               //dis_publicKey = "";//should be fetched from root admin config
                                                                               //dis_amount = getPackagePrice.ToString();
            dis_amount = "10";
            GetRandomAux();
            userId = sess_customerID;
            //add payment info to db
            globalAccessCodes paymentfunctions = new globalAccessCodes();
            DataTable paymentDataTable = new DataTable();

            int initiateNewPayment = paymentfunctions.initiateNewPayment(userId, dis_paymentRef, dis_amount, subCategory);
            if (initiateNewPayment > 0)
            {
                int priceKobo = getPackagePrice * 100;
                dis_amount = priceKobo.ToString();
                //dis_amount = "100";
                appendPayment = "<script src = 'https://js.paystack.co/v1/inline.js' ></script>" +
    "<script>" +

                "     function payWithPaystack() {" +
    "                    var handler = PaystackPop.setup({" +
                       " key: '" + dis_publicKey + "'," +
                         "   email: '" + dis_email + "'," +
                        "    amount: '" + dis_amount + "'," +
                          "  firstname: '" + dis_BizName + "'," +


                            "ref: '" + dis_paymentRef + "', " +
                           " onClose: function(){" +
                            //"    alert('Window closed.');" +
                            "   window.location.href = 'confirmpayment.aspx?ref=" + dis_paymentRef + "';" +
                            "}," +
                            "callback: function(response){" +
                             "   var message = 'Payment complete! Reference: ' + response.reference;" +
                              "   window.location.href = 'confirmpayment.aspx?ref=" + dis_paymentRef + "';" +
                            "}" +
                       " }); " +

                    "     handler.openIframe();" +
                    "}" +
     "    payWithPaystack(); returnToTab();  </script>";

                iniPayment.InnerHtml = appendPayment;
            }
        }
    }
    private void getPrice()
    {
        SqlConnection con = new SqlConnection(constr);
        SqlCommand Comm1 = new SqlCommand("select price from oneOffBillingSubscription", con);
        con.Open();
        SqlDataReader DR1 = Comm1.ExecuteReader();
        if (DR1.Read())
        {
            lblPrice.Text = DR1.GetValue(0).ToString();
        }
        con.Close();
    }

    private void BindDataList()
    {

        using (SqlConnection con = new SqlConnection(constr))
        {
            SqlCommand cmd = new SqlCommand("select * from subscriptionPackage", con);
            con.Open();
            cmd.ExecuteNonQuery();

            dlSubscribersPlan.DataSource = cmd.ExecuteReader();
            dlSubscribersPlan.DataBind();
            con.Close();
        }
    }
    protected void btnPay_Click(object sender, EventArgs e)
    {

        lblModalPrice.Text = "₦" + lblPrice.Text;
        lblProductTitle.Text = "Instant Credit Report";
        getDuration.InnerHtml = "One Off";
        getNumberofReport.InnerHtml = "1";
        ClientScript.RegisterStartupScript(GetType(), "OpenProduct", "OpenProduct(i);", true);
        myModal.Visible = true;
        strquery = "UPDATE ReportSubscription SET subscriptionCategory=1, packageID = 1 where ID = '" + Session["sess_customerID"].ToString() + "'";
        SqlConnection cn = new SqlConnection(constr);
        cn.Open();
        using (SqlCommand cmd2 = new SqlCommand(strquery, cn))
        {
            cmd2.ExecuteScalar();
        }
        cn.Close();
        Session["packageID"] = 1; //1 is a constant for One off report
    }
    string strquery;
    protected void btnPreview_Click(object sender, EventArgs e)
    {

        ClientScript.RegisterStartupScript(GetType(), "OpenProduct", "OpenProduct(i);", true);
        myModal.Visible = true;

    }
    protected void dlSubscribersPlan_ItemCommand(object source, DataListCommandEventArgs e)
    {
        //Response.Write(lblModalPrice.Text);
        
        //Response.Write(lblProductTitle.Text);
        ClientScript.RegisterStartupScript(GetType(), "OpenProduct", "OpenProduct(i);", true);
        myModal.Visible = true;
        dlSubscribersPlan.SelectedIndex = e.Item.ItemIndex;
        lblModalPrice.Text = "₦" + ((Label)dlSubscribersPlan.SelectedItem.FindControl("lblPrice")).Text;
        
        Session["subPrice"] = ((Label)dlSubscribersPlan.SelectedItem.FindControl("lblPrice")).Text;
        getPackageID = ((Label)dlSubscribersPlan.SelectedItem.FindControl("lblGetID")).Text;
        //Response.Write(getPackageID);
        Session["packageID"] = getPackageID.ToString();
        lblProductTitle.Text = ((Label)dlSubscribersPlan.SelectedItem.FindControl("lblPackageName")).Text;
        string getVolume = ((Label)dlSubscribersPlan.SelectedItem.FindControl("lblReportVolume")).Text ;
        if (getVolume=="-1")
        {
            getNumberofReport.InnerHtml = "Unlimited";
        }
        else
        {
            getNumberofReport.InnerHtml = getVolume;
        }
        getDuration.InnerText = ((Label)dlSubscribersPlan.SelectedItem.FindControl("lblDuration")).Text + " Months";
        
        strquery = "UPDATE ReportSubscription SET subscriptionCategory=2, packageID = '" + getPackageID + "' where ID = '" + Session["sess_customerID"].ToString() + "'";
        SqlConnection cn = new SqlConnection(constr);
        cn.Open();
        using (SqlCommand cmd2 = new SqlCommand(strquery, cn))
        {
            cmd2.ExecuteScalar();
        }
        cn.Close();
        //Response.Write(lblModalPrice.Text);
        //Response.Write(subPrice);
        //Response.Write(getPackageID);
        //Response.Write(lblProductTitle.Text);

    }
    int packageID;
    int getLastRowID;

    string getPackageID;
    int getPackagePrice;
   

    public void InstantSubscription ()
    {
        try
        {
            dis_email = sess_Email;
            dis_lastname = sess_LastName;
            dis_firstname = sess_FirstName;

            subCategory = Convert.ToInt32(sess_SubscriptionCategory);
            dis_publicKey = "pk_live_134f82c885c9ce8b73ceacb0a27ec196e98f4fc0";//should be fetched from root admin config

            int getPrice = Convert.ToInt32(lblPrice.Text);
            dis_amount = getPrice.ToString();
            //dis_amount = "10";
            GetRandomAux();
            userId = sess_customerID;
            //add payment info to db
            globalAccessCodes paymentfunctions = new globalAccessCodes();
            DataTable paymentDataTable = new DataTable();

            

            int initiateNewPayment = paymentfunctions.initiateNewPayment(userId, dis_paymentRef, dis_amount, subCategory);
            
            if (initiateNewPayment > 0)
            {
                int priceKobo = getPrice * 100;
                dis_amount = priceKobo.ToString();
                //dis_amount = "100";
                appendPayment = "<script src = 'https://js.paystack.co/v1/inline.js' ></script>" +
                "<script>" +

                "     function payWithPaystack() {" +
                "                    var handler = PaystackPop.setup({" +
                    " key: '" + dis_publicKey + "'," +
                        "   email: '" + dis_email + "'," +
                    "    amount: '" + dis_amount + "'," +
                        "  firstname: '" + dis_firstname + "'," +
                        " lastname: '" + dis_lastname + "'," +

                        "ref: '" + dis_paymentRef + "', " +
                        " onClose: function(){" +
                        //"    alert('Window closed.');" +
                        "   window.location.href = 'confirmpayment.aspx?ref=" + dis_paymentRef + "';" +
                        "}," +
                        "callback: function(response){" +
                            "   var message = 'Payment complete! Reference: ' + response.reference;" +
                            "   window.location.href = 'confirmpayment.aspx?ref=" + dis_paymentRef + "';" +
                        "}" +
                    " }); " +

                "     handler.openIframe();" +
                "}" +
                "    payWithPaystack(); returnToTab();  </script>";
                
                iniPayment.InnerHtml = appendPayment;
            }
        }
        catch (Exception ex)
        {
            ex.Message.ToString();
        }
    }
    protected void lnkSubscribe_Click(object sender, EventArgs e)
    {
        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmdd = new SqlCommand("SELECT subscriptionCategory FROM ReportSubscription WHERE ID=@userID", con))
            {
                cmdd.CommandType = CommandType.Text;
                cmdd.Parameters.AddWithValue("@userID", Session["sess_customerID"].ToString());
                cmdd.Connection = con;
                con.Open();
                using (SqlDataReader sdrr = cmdd.ExecuteReader())
                {
                    sdrr.Read();
                    Session["getmyCategory"] = Convert.ToInt32(sdrr["subscriptionCategory"].ToString());
                }
                con.Close();
            }
        }
        if (Session["getmyCategory"].ToString() == "1")
        {
            InstantSubscription();
        }
        else if (Session["getmyCategory"].ToString() == "2")
        {
            dis_email = sess_Email;
            dis_lastname = sess_LastName;
            dis_firstname = sess_FirstName;
            subCategory = Convert.ToInt32(sess_SubscriptionCategory);
            getPackagePrice =Convert.ToInt32(Session["subPrice"].ToString());
            //Response.Write(getPackagePrice);
            dis_publicKey = "pk_live_134f82c885c9ce8b73ceacb0a27ec196e98f4fc0";//should be fetched from root admin config
                                                                               //dis_publicKey = "";//should be fetched from root admin config
            //dis_amount = getPackagePrice.ToString();
            dis_amount ="10";
            GetRandomAux();
            userId = sess_customerID;
            //add payment info to db
            globalAccessCodes paymentfunctions = new globalAccessCodes();
            DataTable paymentDataTable = new DataTable();
      
            int initiateNewPayment = paymentfunctions.initiateNewPayment(userId, dis_paymentRef, dis_amount, subCategory);
            if (initiateNewPayment > 0)
            {
                int priceKobo = getPackagePrice * 100;
                dis_amount = priceKobo.ToString();
                //dis_amount = "100";
                appendPayment = "<script src = 'https://js.paystack.co/v1/inline.js' ></script>" +
    "<script>" +

                "     function payWithPaystack() {" +
    "                    var handler = PaystackPop.setup({" +
                       " key: '" + dis_publicKey + "'," +
                         "   email: '" + dis_email + "'," +
                        "    amount: '" + dis_amount + "'," +
                          "  firstname: '" + dis_BizName + "'," +


                            "ref: '" + dis_paymentRef + "', " +
                           " onClose: function(){" +
                            //"    alert('Window closed.');" +
                            "   window.location.href = 'confirmpayment.aspx?ref=" + dis_paymentRef + "';" +
                            "}," +
                            "callback: function(response){" +
                             "   var message = 'Payment complete! Reference: ' + response.reference;" +
                              "   window.location.href = 'confirmpayment.aspx?ref=" + dis_paymentRef + "';" +
                            "}" +
                       " }); " +

                    "     handler.openIframe();" +
                    "}" +
     "    payWithPaystack(); returnToTab();  </script>";

                iniPayment.InnerHtml = appendPayment;
            }
        }
    }
    void GetRandomAux()
    {
        string alphabets = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
        string small_alphabets = "abcdefghijklmnopqrstuvwxyz";
        string numbers = "1234567890";

        string characters = "";

        characters += alphabets + small_alphabets + numbers;

        int length = int.Parse("13");
        string otp = string.Empty;
        for (int i = 0; i < length; i++)
        {
            string character = string.Empty;
            do
            {
                int index = new Random().Next(0, characters.Length);
                character = characters.ToCharArray()[index].ToString();
            } while (otp.IndexOf(character) != -1);
            otp += character;
        }
        dis_paymentRef = otp;

    }
}