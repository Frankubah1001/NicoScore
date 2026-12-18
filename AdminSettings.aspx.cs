using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.HtmlControls;
using System.Drawing;
public partial class AdminSettings : System.Web.UI.Page
{
    string constr = ConfigurationManager.ConnectionStrings["dbconnection"].ConnectionString;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            retrieveRecord();
        }
    }
    SqlCommand cmd;

    protected void btnSave_Click(object sender, EventArgs e)
    {
        using (SqlConnection conn = new SqlConnection(constr))
        {
            try
            {
                cmd = new SqlCommand("update Settings set bvnCount=@bvnCount,dobCount=@dobCount,nameCount=@nameCount,RCNumberCount=@RCNumber, suspendDuration=@suspendDuration WHERE rowID=@rowID", conn);
                cmd.Parameters.AddWithValue("@rowID", 1);
                cmd.Parameters.AddWithValue("@bvnCount", txtBVNAttempt.Text);
                cmd.Parameters.AddWithValue("@dobCount", txtDOBAttempt.Text);
                cmd.Parameters.AddWithValue("@nameCount", txtNameAttempt.Text);
                cmd.Parameters.AddWithValue("@RCNumber", txtRCNumberAttempt.Text);
                cmd.Parameters.AddWithValue("@suspendDuration", ddl_duration.SelectedValue);

                if (conn.State == ConnectionState.Closed)
                {
                    conn.Open();
                }
                cmd.ExecuteNonQuery();

                retrieveRecord();
                Response.Write("<script>let countdownTimer = 1;</script>");
                divDangerAlert.Visible = true;
                divDangerAlert.InnerHtml = "Record Updated Successfully";
            }
            catch (Exception ex)
            {
                Response.Write("Error Occured : " + ex.Message.ToString());
            }
            finally
            {
                cmd.Dispose();
                conn.Close();
            }
        }
    }
    protected void retrieveRecord()
    {
        using (SqlConnection con = new SqlConnection(constr))
        {
            using (SqlCommand cmd = new SqlCommand("SELECT bvnCount,dobCount,nameCount,RCNumberCount,suspendDuration  FROM Settings WHERE rowID = 1"))
            {
                cmd.CommandType = CommandType.Text;
                cmd.Connection = con;
                con.Open();
                using (SqlDataReader sdr = cmd.ExecuteReader())
                {
                    sdr.Read();
                    txtBVNAttempt.Text = sdr["bvnCount"].ToString();
                    txtDOBAttempt.Text = sdr["dobCount"].ToString();
                    txtNameAttempt.Text = sdr["nameCount"].ToString();
                    txtRCNumberAttempt.Text = sdr["RCNumberCount"].ToString();
                    ddl_duration.SelectedValue = sdr["suspendDuration"].ToString();
                }
                con.Close();
            }
        }
    }
}