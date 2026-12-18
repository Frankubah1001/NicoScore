using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class Activation : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        try
        {
            if (!this.IsPostBack)
            {
                string constr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;

                string activationCode = !string.IsNullOrEmpty(Request.QueryString["ActivationCode"])
                    ? Request.QueryString["ActivationCode"]
                    : Guid.Empty.ToString();

                // FIX: Decode the Base64-encoded email from the query string
                // (SignUp_New.aspx.cs now encodes the email to avoid spam filters)
                string rawUserID = Request.QueryString["userID"];
                string userEmail = DecodeUserID(rawUserID);

                using (SqlConnection con = new SqlConnection(constr))
                {
                    using (SqlCommand cmd = new SqlCommand(
                        "DELETE FROM UserActivation WHERE ActivationCode = @ActivationCode"))
                    {
                        using (SqlDataAdapter sda = new SqlDataAdapter())
                        {
                            cmd.CommandType = CommandType.Text;
                            cmd.Parameters.AddWithValue("@ActivationCode", activationCode);
                            cmd.Connection = con;
                            con.Open();
                            int rowsAffected = cmd.ExecuteNonQuery();
                            con.Close();

                            if (rowsAffected == 1)
                            {
                                ClientScript.RegisterStartupScript(
                                    this.GetType(), "myModal", "var regSuccess = 1;", true);

                                // FIX: Use decoded email + parameterised query (prevents SQL injection)
                                using (SqlConnection conn = new SqlConnection(constr))
                                {
                                    using (SqlCommand cmmd = new SqlCommand(
                                        "UPDATE ReportSubscription SET verificationStatus = 1 WHERE Email = @Email",
                                        conn))
                                    {
                                        cmmd.Parameters.AddWithValue("@Email", userEmail);
                                        conn.Open();
                                        cmmd.ExecuteNonQuery();
                                        conn.Close();
                                    }
                                }
                            }
                            else
                            {
                                ClientScript.RegisterStartupScript(
                                    this.GetType(), "myModal", "var regSuccess = 2;", true);
                            }
                        }
                    }
                }
            }
        }
        catch (Exception ex)
        {
            ex.Message.ToString();
        }
    }

    /// <summary>
    /// Decodes a URL-safe Base64-encoded email address back to plain text.
    /// SignUp_New encodes the email before putting it in the activation link
    /// to avoid spam filters flagging raw email addresses in URLs.
    /// Falls back to returning the raw value so old unencoded links still work.
    /// </summary>
    private string DecodeUserID(string encodedUserID)
    {
        if (string.IsNullOrEmpty(encodedUserID))
            return string.Empty;

        try
        {
            // Reverse the URL-safe Base64 substitutions: - → +  and  _ → /
            string base64 = encodedUserID
                                .Replace("-", "+")
                                .Replace("_", "/");

            // Re-pad to a valid Base64 length (must be a multiple of 4)
            int pad = base64.Length % 4;
            if (pad == 2) base64 += "==";
            else if (pad == 3) base64 += "=";

            byte[] bytes = Convert.FromBase64String(base64);
            return System.Text.Encoding.UTF8.GetString(bytes);
        }
        catch
        {
            // Decoding failed — the value is probably a plain email from an old link
            return encodedUserID;
        }
    }
}