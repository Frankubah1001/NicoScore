using Google.Authenticator;
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class Home : System.Web.UI.Page
{
    String conStr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    string smtpCredentials = ConfigurationManager.ConnectionStrings["smtpCredentials"].ConnectionString;
    string siteUrl = ConfigurationManager.ConnectionStrings["siteUrl"].ConnectionString;

    string randomNumber;
    int Authenticate;
    string sess_customerName;
    string sess_email = "";
    string sess_customerID = "";

    #region 2F Authentication
    String AuthenticationCode
    {
        get
        {
            using (SqlConnection conn = new SqlConnection(conStr))
            {
                using (SqlCommand com = new SqlCommand("sp_RetrieveAuth", conn))
                {
                    com.CommandType = CommandType.StoredProcedure;
                    com.Parameters.AddWithValue("@userID", Convert.ToInt32(Session["sess_customerID1"]));
                    SqlDataAdapter da = new SqlDataAdapter(com);
                    DataSet ds = new DataSet();
                    da.Fill(ds);
                    if (ds != null)
                    {
                        if (ds.Tables[0].Rows.Count > 0)
                        {
                            ViewState["authentication"] = ds.Tables[0].Rows[0]["AuthenCode"];
                            if (ViewState["authentication"] != null)
                            {
                                return ViewState["authentication"].ToString().Trim();
                            }

                        }
                    }
                }
            }
            return String.Empty;
        }
        set
        {
            ViewState["authentication"] = value.Trim();
        }
    }
    #endregion
    protected void Page_Load(object sender, EventArgs e)
    {
        //Response.Redirect("B2CLandingPage.aspx");
        Response.Redirect("NICO_LandingPage.aspx");
    }
 }