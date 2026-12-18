using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class subscriptionPage : System.Web.UI.Page
{
    string subscriberID;
    string userId;
    String siteUrl = ConfigurationManager.ConnectionStrings["siteUrl"].ConnectionString;

    public string appendPayment, dis_BizName, dis_email, dis_publicKey, dis_paymentRef, dis_planCode, dis_lastname, dis_firstname, dis_amount, status, type;

    public string Ais_appendPayment   { get { return appendPayment; } }
    public string dis_currentPlanName { get; set; }
    public string Ais_currentPlanName { get { return dis_currentPlanName; } }
    public string Ais_email           { get { return dis_email; } }
    public string Ais_publicKey       { get { return dis_publicKey; } }
    public string Ais_paymentRef      { get { return dis_paymentRef; } }
    public string Ais_lastname        { get { return dis_lastname; } }
    public string Ais_firstname       { get { return dis_firstname; } }
    public string Ais_amount          { get { return dis_amount; } }

    string constr                    = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    string sess_customerID           = "";
    string sess_BusinessName         = "";
    string sess_FirstName            = "";
    string sess_MiddleName           = "";
    string sess_LastName             = "";
    string sess_Email                = "";
    string sess_BVN                  = "";
    string sess_AcctInfo             = "";
    string sess_SubscriptionCategory = "";
    string sess_AccountType          = "";
    string sess_subStatus            = "";
    int subCategory;
    int subPrice;
    int verifyStatus;
    int getPackID;
    int reportCount;
    int reportVolume;
    int getPackage;
    string packageHasFree;

    private string PAYSTACK_PUBLIC_KEY
    {
        get { return ConfigurationManager.ConnectionStrings["PaystackPublicKey"].ConnectionString; }
    }

    // ── TriggerPaystackPopup ─────────────────────────────────────────────────
    // IMPORTANT RULES:
    //   1. NO <script src> tag - v2 SDK is loaded once in MasterPage.master <head>
    //   2. NO 'channels' array - this is a v1 parameter; v2 channels are set in Paystack Dashboard
    //   3. NO @"" verbatim strings - plain + concatenation only
    //   4. Uses ClientScript.RegisterStartupScript - the only reliable way to run injected JS
    private void TriggerPaystackPopup(
        string email,
        string firstName,
        string lastName,
        long   amountKobo,
        string reference,
        string successUrl,
        string cancelUrl)
    {
        string js =
            "if (typeof PaystackPop === 'undefined') {" +
            "  alert('Paystack v2 SDK not loaded. Check MasterPage.master has the v2 script tag in head.');" +
            "} else {" +
            "  var popup = new PaystackPop();" +
            "  popup.newTransaction({" +
            "    key:       '" + PAYSTACK_PUBLIC_KEY + "'," +
            "    email:     '" + email + "'," +
            "    amount:    " + amountKobo.ToString() + "," +
            "    firstName: '" + firstName + "'," +
            "    lastName:  '" + lastName + "'," +
            "    currency:  'NGN'," +
            "    ref:       '" + reference + "'," +
            "    onSuccess: function(transaction) {" +
            "      window.location.href = '" + successUrl + "&trxref=' + transaction.reference;" +
            "    }," +
            "    onCancel: function() {" +
            "      window.location.href = '" + cancelUrl + "';" +
            "    }" +
            "  });" +
            "}";

        ClientScript.RegisterStartupScript(this.GetType(), "PaystackPopup", js, true);
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        getPrice();

        if (Session["sess_customerID"] == null)
        {
            Response.Redirect("NICO_LoginPage.aspx?Please+sign+in");
            return;
        }

        DataSet ds = new DataSet();
        personalOrCorporate.Value = Session["sess_AccountType"].ToString();

        using (SqlConnection con = new SqlConnection(constr))
        {
            SqlCommand cmd = new SqlCommand("select VerifyAcct from ExtendedUser WHERE userID=@userID", con);
            cmd.Parameters.AddWithValue("@userID", Session["sess_customerID"].ToString());
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(ds);
            if (ds != null && ds.Tables[0].Rows.Count > 0)
                verifyStatus = Convert.ToInt32(ds.Tables[0].Rows[0]["VerifyAcct"].ToString());
        }

        if (verifyStatus == 0)
        {
            Session["2FactorVerify"] = "NotExist";
            Response.Redirect("SetupAccount.aspx?message=To+ensure+the+safety+of+your+account+,+please+setup+a+2-Factor+Authentication+method+before+you+subscribe&2factor=1");
        }
        else if (verifyStatus >= 1)
        {
            getPrice();
            string script = "window.onload = function() { successMe(); };";
            ClientScript.RegisterStartupScript(this.GetType(), "successMe()", script, true);

            sess_customerID           = Session["sess_customerID"].ToString();
            sess_BusinessName         = Session["sess_BusinessName"].ToString();
            sess_FirstName            = Session["sess_FirstName"].ToString();
            sess_MiddleName           = Session["sess_MiddleName"].ToString();
            sess_LastName             = Session["sess_LastName"].ToString();
            sess_Email                = Session["sess_Email"].ToString();
            sess_BVN                  = Session["sess_BVN"].ToString();
            sess_AcctInfo             = Session["sess_AcctInfo"].ToString();
            sess_SubscriptionCategory = Session["sess_SubscriptionCategory"].ToString();
            sess_AccountType          = Session["sess_AccountType"].ToString();
            sess_subStatus            = Session["sess_subscriptionStatus"].ToString();

            bool hasActiveSub = HasActiveSubscription();
            hdnHasActiveSubscription.Value = hasActiveSub.ToString().ToLower();

            if (!IsPostBack)
            {
                BindDataList();

                if (Request.QueryString["message"] != null)
                {
                    string message = Request.QueryString["message"];
                    string scripts = "window.onload = function(){ alert('" + message + "')};";
                    ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", scripts, true);
                }

                using (SqlConnection con = new SqlConnection(constr))
                {
                    SqlCommand cmd = new SqlCommand("select packageID,reportCount from ReportSubscription WHERE ID=@userID", con);
                    cmd.Parameters.AddWithValue("@userID", Session["sess_customerID"].ToString());
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataSet ds2 = new DataSet();
                    da.Fill(ds2);
                    if (ds2 != null && ds2.Tables[0].Rows.Count > 0)
                    {
                        getPackage  = Convert.ToInt32(ds2.Tables[0].Rows[0]["packageID"].ToString());
                        reportCount = Convert.ToInt32(ds2.Tables[0].Rows[0]["reportCount"].ToString());
                    }
                }

                using (SqlConnection con = new SqlConnection(constr))
                {
                    SqlCommand cmdd = new SqlCommand("select reportVolume from subscriptionPackage WHERE packageID=@ID", con);
                    cmdd.Parameters.AddWithValue("@ID", getPackage);
                    SqlDataAdapter daa = new SqlDataAdapter(cmdd);
                    DataSet ds1 = new DataSet();
                    daa.Fill(ds1);
                    if (ds1 != null && ds1.Tables[0].Rows.Count > 0)
                        reportVolume = Convert.ToInt32(ds1.Tables[0].Rows[0]["reportVolume"].ToString());
                }

                if (sess_subStatus == "0")
                {
                    loadSubscription();
                    freeTrialVerification();
                }
                else if (sess_subStatus == "1")
                {
                    if (Session["sess_SubscriptionCategory"].ToString() == "1" && reportCount == 0)
                    {
                        subscriptionInfo.Visible = false;
                        subscriptionInfo.Attributes.Add("style", "display:none");
                        SubscriptionOn.InnerHtml = "You are currently subscribed to <a style='cursor:none;' class='btn btn-primary'>One Off Billing Plan</a>";
                    }
                    else if (Session["sess_SubscriptionCategory"].ToString() == "1" && reportCount == 1)
                    {
                        loadSubscription();
                        subscriptionInfo.Visible = true;
                    }
                    else if (Session["sess_SubscriptionCategory"].ToString() == "2" && reportCount < reportVolume)
                    {
                        subscriptionInfo.Visible = false;
                        subscriptionInfo.Attributes.Add("style", "display:none");

                        using (SqlConnection con = new SqlConnection(constr))
                        {
                            SqlCommand cmd = new SqlCommand("select packageID from ReportSubscription WHERE ID=@userID", con);
                            cmd.Parameters.AddWithValue("@userID", Session["sess_customerID"].ToString());
                            SqlDataAdapter da = new SqlDataAdapter(cmd);
                            DataSet ds2 = new DataSet();
                            da.Fill(ds2);
                            if (ds2 != null && ds2.Tables[0].Rows.Count > 0)
                                getPackage = Convert.ToInt32(ds2.Tables[0].Rows[0]["packageID"].ToString());
                        }

                        using (SqlConnection con = new SqlConnection(constr))
                        {
                            SqlCommand cmdd = new SqlCommand("select packageName from subscriptionPackage WHERE packageID=@ID", con);
                            cmdd.Parameters.AddWithValue("@ID", getPackage);
                            SqlDataAdapter daa = new SqlDataAdapter(cmdd);
                            DataSet ds1 = new DataSet();
                            daa.Fill(ds1);
                            if (ds1 != null && ds1.Tables[0].Rows.Count > 0)
                                SubscriptionOn.InnerHtml = "You are currently subscribed to "
                                    + "<a style='cursor:none;' class='btn btn-primary'>"
                                    + ds1.Tables[0].Rows[0]["packageName"].ToString()
                                    + " Plan</a>";
                        }
                    }
                    else if (Session["sess_SubscriptionCategory"].ToString() == "2" && reportCount == reportVolume)
                    {
                        loadSubscription();
                        subscriptionInfo.Visible = true;
                    }
                }
            }
        }
    }

 private bool HasActiveSubscription()
{
    using (SqlConnection con = new SqlConnection(constr))
    {
        SqlCommand cmd = new SqlCommand(
            "SELECT rs.Status, rs.reportCount, rs.packageID, " +
            "ISNULL(sp.packageName, 'One Off Billing') AS PlanName, " +
            "ISNULL(sp.reportVolume, 1) AS reportVolume " +
            "FROM ReportSubscription rs " +
            "LEFT JOIN subscriptionPackage sp ON rs.packageID = sp.packageID " +
            "WHERE rs.ID = @userID", con);
        cmd.Parameters.AddWithValue("@userID", Session["sess_customerID"].ToString());
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataSet ds = new DataSet();
        da.Fill(ds);
        if (ds != null && ds.Tables[0].Rows.Count > 0)
        {
            string subscriptionStatus = ds.Tables[0].Rows[0]["Status"].ToString();
            int    rc                 = Convert.ToInt32(ds.Tables[0].Rows[0]["reportCount"].ToString());
            int    reportVolume       = Convert.ToInt32(ds.Tables[0].Rows[0]["reportVolume"].ToString());
            dis_currentPlanName       = ds.Tables[0].Rows[0]["PlanName"].ToString();

            // Only block if status=1, has reports remaining, AND not exhausted
            // reportVolume = -1 means unlimited
            if (subscriptionStatus == "1" && rc > 0)
            {
                // For unlimited plans (-1), always consider active
                if (reportVolume == -1) return true;
                // For limited plans, only active if reports not fully used
                if (rc < reportVolume) return true;
                // rc == reportVolume means exhausted — allow resubscription
                return false;
            }
        }
    }
    return false;
}

    public void freeTrialVerification()
    {
        if (packageHasFree == "1")
        {
            string trialDat = "";
            SqlConnection con4 = new SqlConnection(constr);
            con4.Open();
            SqlCommand cmd4 = new SqlCommand("SELECT FreeTrial FROM ReportSubscription WHERE ID = @userID", con4);
            cmd4.Parameters.AddWithValue("@userID", Session["sess_customerID"].ToString());
            SqlDataReader sdr4 = cmd4.ExecuteReader();
            while (sdr4.Read())
                trialDat = sdr4["FreeTrial"].ToString();
            con4.Close();
            freeTrialCheckbox.Visible = (trialDat != "1");
            freeTrialText.Visible     = (trialDat != "1");
        }
    }

    public void loadSubscription()
    {
        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand("SELECT packageID_sub, reportCount FROM ReportSubscription WHERE ID=@userID"))
            {
                cmd.CommandType = CommandType.Text;
                cmd.Parameters.AddWithValue("@userID", sess_customerID);
                cmd.Connection = con;
                con.Open();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    sdr.Read();
                    getPackID = Convert.ToInt32(sdr["packageID_sub"].ToString());
                    sdr.Close();
                    if (getPackID == 1)
                    {
                        lblPackagePrice.Text            = "&#8358;" + lblPrice.Text;
                        lblPackageName.Text             = "One Off Billing";
                        getloadDuration.InnerHtml       = "One Off";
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
                                lblPackagePrice.Text = "&#8358;" + sdrr["price"].ToString();
                                Session["packPrice"] = sdrr["price"].ToString();
                                lblPackageName.Text  = sdrr["packageName"].ToString();
                                litCurrentPlan.Text  = sdrr["packageName"].ToString();
                                string getVolume = sdrr["reportVolume"].ToString();
                                packageHasFree   = sdrr["sevenDaysFree"].ToString();
                                getloadNumberofReport.InnerHtml = (getVolume == "-1") ? "Unlimited" : getVolume;
                                getloadDuration.InnerText       = sdrr["duration"].ToString() + " Months";
                            }
                        }
                    }
                }
                con.Close();
            }
        }
    }

    protected void lnkPay_Click(object sender, EventArgs e)
    {
        if (HasActiveSubscription())
        {
            ClientScript.RegisterStartupScript(this.GetType(), "AlreadySubscribedModal", "showAlreadySubscribedModal();", true);
            return;
        }

        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmdd = new SqlCommand("SELECT subscriptionCategory_sub FROM ReportSubscription WHERE ID=@userID", con))
            {
                cmdd.CommandType = CommandType.Text;
                cmdd.Parameters.AddWithValue("@userID", Session["sess_customerID"].ToString());
                con.Open();
                using (SqlDataReader sdrr = cmdd.ExecuteReader())
                {
                    sdrr.Read();
                    Session["getCategory"] = Convert.ToInt32(sdrr["subscriptionCategory_sub"].ToString());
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
            dis_email       = sess_Email;
            dis_lastname    = sess_LastName;
            dis_firstname   = sess_FirstName;
            subCategory     = Convert.ToInt32(sess_SubscriptionCategory);
            getPackagePrice = Convert.ToInt32(Session["packPrice"].ToString());
            dis_amount      = getPackagePrice.ToString();
            GetRandomAux();
            userId = sess_customerID;

            globalAccessCodes paymentfunctions = new globalAccessCodes();
            int initiateNewPayment = paymentfunctions.initiateNewPayment(userId, dis_paymentRef, dis_amount, subCategory);

            if (initiateNewPayment > 0)
            {
                long priceKobo = (long)getPackagePrice * 100;
                int  trial_val = 0;
                if (freeTrialCheckbox.Checked)
                {
                    priceKobo = 10 * 100;
                    trial_val = 1;
                }
                string successUrl = "confirmpayment.aspx?ref=" + dis_paymentRef + "&trial=" + trial_val.ToString();
                string cancelUrl  = "confirmpayment.aspx?ref=" + dis_paymentRef;
                TriggerPaystackPopup(dis_email, dis_firstname, dis_lastname, priceKobo, dis_paymentRef, successUrl, cancelUrl);
            }
        }
    }

    private void getPrice()
    {
        SqlConnection con   = new SqlConnection(constr);
        SqlCommand    Comm1 = new SqlCommand("select price from oneOffBillingSubscription", con);
        con.Open();
        SqlDataReader DR1 = Comm1.ExecuteReader();
        if (DR1.Read())
            lblPrice.Text = DR1.GetValue(0).ToString();
        con.Close();
    }

    private void BindDataList()
    {
        using (SqlConnection con = new SqlConnection(constr))
        {
            SqlCommand cmd = new SqlCommand("select * from subscriptionPackage", con);
            con.Open();
            dlSubscribersPlan.DataSource = cmd.ExecuteReader();
            dlSubscribersPlan.DataBind();
            con.Close();
        }
    }

    protected void btnPay_Click(object sender, EventArgs e)
    {
        if (HasActiveSubscription())
        {
            ClientScript.RegisterStartupScript(this.GetType(), "AlreadySubscribedModal", "showAlreadySubscribedModal();", true);
            return;
        }
        lblModalPrice.Text          = "&#8358;" + lblPrice.Text;
        lblProductTitle.Text        = "Instant Credit Report";
        getDuration.InnerHtml       = "One Off";
        getNumberofReport.InnerHtml = "1";
        ClientScript.RegisterStartupScript(GetType(), "OpenProduct", "OpenProduct(i);", true);
        myModal.Visible = true;

        strquery = "UPDATE ReportSubscription SET subscriptionCategory=1, packageID = 1 where ID = '"
                   + Session["sess_customerID"].ToString() + "'";
        SqlConnection cn = new SqlConnection(constr);
        cn.Open();
        using (SqlCommand cmd2 = new SqlCommand(strquery, cn))
            cmd2.ExecuteScalar();
        cn.Close();
        Session["packageID"] = 1;
    }

    string strquery;

    protected void btnPreview_Click(object sender, EventArgs e)
    {
        if (HasActiveSubscription())
        {
            ClientScript.RegisterStartupScript(this.GetType(), "AlreadySubscribedModal", "showAlreadySubscribedModal();", true);
            return;
        }
        ClientScript.RegisterStartupScript(GetType(), "OpenProduct", "OpenProduct(i);", true);
        myModal.Visible = true;
    }

    protected void dlSubscribersPlan_ItemCommand(object source, DataListCommandEventArgs e)
    {
        ClientScript.RegisterStartupScript(GetType(), "OpenProduct", "OpenProduct(i);", true);
        myModal.Visible = true;
        dlSubscribersPlan.SelectedIndex = e.Item.ItemIndex;

        lblModalPrice.Text   = "&#8358;" + ((Label)dlSubscribersPlan.SelectedItem.FindControl("lblPrice")).Text;
        Session["subPrice"]  = ((Label)dlSubscribersPlan.SelectedItem.FindControl("lblPrice")).Text;
        getPackageID         = ((Label)dlSubscribersPlan.SelectedItem.FindControl("lblGetID")).Text;
        Session["packageID"] = getPackageID.ToString();
        lblProductTitle.Text = ((Label)dlSubscribersPlan.SelectedItem.FindControl("lblPackageName")).Text;

        string getVolume = ((Label)dlSubscribersPlan.SelectedItem.FindControl("lblReportVolume")).Text;
        getNumberofReport.InnerHtml = (getVolume == "-1") ? "Unlimited" : getVolume;
        getDuration.InnerText       = ((Label)dlSubscribersPlan.SelectedItem.FindControl("lblDuration")).Text + " Months";

        strquery = "UPDATE ReportSubscription SET subscriptionCategory_sub=2, packageID_sub = '"
                   + getPackageID + "' where ID = '" + Session["sess_customerID"].ToString() + "'";
        SqlConnection cn = new SqlConnection(constr);
        cn.Open();
        using (SqlCommand cmd2 = new SqlCommand(strquery, cn))
            cmd2.ExecuteScalar();
        cn.Close();
    }

    int    packageID;
    int    getLastRowID;
    string getPackageID;
    int    getPackagePrice;

    public void InstantSubscription()
    {
        try
        {
            dis_email     = sess_Email;
            dis_lastname  = sess_LastName;
            dis_firstname = sess_FirstName;
            subCategory   = Convert.ToInt32(sess_SubscriptionCategory);
            int price     = Convert.ToInt32(lblPrice.Text);
            dis_amount    = price.ToString();
            GetRandomAux();
            userId = sess_customerID;

            globalAccessCodes paymentfunctions = new globalAccessCodes();
            int initiateNewPayment = paymentfunctions.initiateNewPayment(userId, dis_paymentRef, dis_amount, subCategory);

            if (initiateNewPayment > 0)
            {
                long   priceKobo  = (long)price * 100;
                string successUrl = "confirmpayment.aspx?ref=" + dis_paymentRef;
                string cancelUrl  = "confirmpayment.aspx?ref=" + dis_paymentRef;
                TriggerPaystackPopup(dis_email, dis_firstname, dis_lastname, priceKobo, dis_paymentRef, successUrl, cancelUrl);
            }
        }
        catch (Exception ex)
        {
            string msg = ex.Message;
        }
    }

    protected void lnkSubscribe_Click(object sender, EventArgs e)
    {
        if (HasActiveSubscription())
        {
            ClientScript.RegisterStartupScript(this.GetType(), "AlreadySubscribedModal", "showAlreadySubscribedModal();", true);
            return;
        }

        SqlConnection cn = new SqlConnection(constr);
        cn.Open();
        strquery = "UPDATE ReportSubscription SET subscriptionCategory_sub=1, packageID_sub = 1 where ID = '"
                   + Session["sess_customerID"].ToString() + "'";
        using (SqlCommand cmd = new SqlCommand(strquery, cn))
            cmd.ExecuteNonQuery();
        cn.Close();

        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmdd = new SqlCommand("SELECT subscriptionCategory_sub FROM ReportSubscription WHERE ID=@userID", con))
            {
                cmdd.CommandType = CommandType.Text;
                cmdd.Parameters.AddWithValue("@userID", Session["sess_customerID"].ToString());
                con.Open();
                using (SqlDataReader sdrr = cmdd.ExecuteReader())
                {
                    sdrr.Read();
                    Session["getmyCategory"] = Convert.ToInt32(sdrr["subscriptionCategory_sub"].ToString());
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
            dis_email       = sess_Email;
            dis_lastname    = sess_LastName;
            dis_firstname   = sess_FirstName;
            subCategory     = Convert.ToInt32(sess_SubscriptionCategory);
            getPackagePrice = Convert.ToInt32(lblPrice.Text);
            dis_amount      = getPackagePrice.ToString();
            GetRandomAux();
            userId = sess_customerID;

            globalAccessCodes paymentfunctions = new globalAccessCodes();
            int initiateNewPayment = paymentfunctions.initiateNewPayment(userId, dis_paymentRef, dis_amount, subCategory);

            if (initiateNewPayment > 0)
            {
                long   priceKobo  = (long)getPackagePrice * 100;
                string successUrl = "confirmpayment.aspx?ref=" + dis_paymentRef;
                string cancelUrl  = "confirmpayment.aspx?ref=" + dis_paymentRef;
                TriggerPaystackPopup(dis_email, dis_BizName, "", priceKobo, dis_paymentRef, successUrl, cancelUrl);
            }
        }
    }

    void GetRandomAux()
    {
        string characters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz1234567890";
        int    length     = 13;
        string otp        = string.Empty;
        for (int i = 0; i < length; i++)
        {
            string character;
            do
            {
                int index = new Random().Next(0, characters.Length);
                character = characters[index].ToString();
            } while (otp.IndexOf(character) != -1);
            otp += character;
        }
        dis_paymentRef = otp;
    }
}