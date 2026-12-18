using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class _Default : System.Web.UI.Page
{
    public string appendPayment, dis_BizName, dis_email, dis_publicKey, dis_paymentRef, dis_planCode, dis_lastname, dis_firstname, dis_amount, status, type;

    public string Ais_appendPayment { get { return appendPayment; } }
    public string Ais_email        { get { return dis_email; } }
    public string Ais_publicKey    { get { return dis_publicKey; } }
    public string Ais_paymentRef   { get { return dis_paymentRef; } }
    public string Ais_lastname     { get { return dis_lastname; } }
    public string Ais_firstname    { get { return dis_firstname; } }
    public string Ais_amount       { get { return dis_amount; } }

    // Paystack public key
// REPLACE THE PAYSTACK_PUBLIC_KEY LINE WITH:
private static string PAYSTACK_PUBLIC_KEY
{
    get
    {
        return ConfigurationManager.ConnectionStrings["PaystackPublicKey"].ConnectionString;
    }
}

    // ── Shared helper: builds a Paystack v2 script ───────────────────────────
    // Uses document.createElement to inject the v2 SDK — this is the only
    // reliable way to load + execute a script injected after page load.
    // Compatible with .NET 4.0 / C# 5 -- no string interpolation used.
    private string BuildPaystackScript(
        string email,
        string firstName,
        string lastName,
        long   amountKobo,
        string reference,
        string successUrl,
        string cancelUrl)
    {
        return
            "<script type='text/javascript'>" +

            "(function(){" +

            // Step 1: Remove any existing Paystack scripts (v1 or stale v2)
            "  var oldScripts = document.querySelectorAll('script[src*=\"paystack\"]');" +
            "  for(var i = 0; i < oldScripts.length; i++){" +
            "    oldScripts[i].parentNode.removeChild(oldScripts[i]);" +
            "  }" +

            // Step 2: Dynamically create and inject the v2 SDK script tag
            "  var s = document.createElement('script');" +
            "  s.src = 'https://js.paystack.co/v2/inline.js';" +
            "  s.type = 'text/javascript';" +

            // Step 3: Open the popup only AFTER the v2 SDK has fully loaded
            "  s.onload = function(){" +
            "    var popup = new PaystackPop();" +
            "    popup.newTransaction({" +
            "      key:       '" + PAYSTACK_PUBLIC_KEY + "'," +
            "      email:     '" + email + "'," +
            "      amount:    " + amountKobo.ToString() + "," +
            "      firstName: '" + firstName + "'," +
            "      lastName:  '" + lastName + "'," +
            "      currency:  'NGN'," +
            "      ref:       '" + reference + "'," +
            "      onSuccess: function(transaction){" +
            "        window.location.href = '" + successUrl + "';" +
            "      }," +
            "      onCancel: function(){" +
            "        window.location.href = '" + cancelUrl + "';" +
            "      }" +
            "    });" +
            "  };" +

            // Step 4: Append to <head> to trigger the load
            "  document.head.appendChild(s);" +

            "})();" +
            "returnToTab();" +
            "</script>";
    }

    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        dis_email     = "Hello";
        dis_lastname  = "Aliu";
        dis_firstname = "Babatunde";
        int subCategory = 1;

        int getPrice = 5000;
        dis_amount = getPrice.ToString();

        GetRandomAux();

        globalAccessCodes paymentfunctions = new globalAccessCodes();
        DataTable paymentDataTable = new DataTable();

        int initiateNewPayment = paymentfunctions.initiateNewPayment(1, dis_paymentRef, dis_amount, subCategory);

        if (initiateNewPayment > 0)
        {
            Response.Write(dis_email);

            long priceKobo = (long)getPrice * 100;

            string successUrl = "/confirmpayment.aspx?ref=" + dis_paymentRef;
            string cancelUrl  = "/confirmpayment.aspx?ref=" + dis_paymentRef;

            appendPayment = BuildPaystackScript(
                dis_email,
                dis_firstname,
                dis_lastname,
                priceKobo,
                dis_paymentRef,
                successUrl,
                cancelUrl);

            iniPayment.InnerHtml = appendPayment;
        }
    }

    int    packageID;
    int    getLastRowID;
    string getPackageID;
    int    getPackagePrice;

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