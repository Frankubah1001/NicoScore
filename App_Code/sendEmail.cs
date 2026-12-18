using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Linq;
using System.Net;
using System.Net.Mail;
using System.Web;
using RestSharp;

/// <summary>
/// Summary description for sendEmail
/// </summary>
public class sendCredentials
{
    static string smtpCredentials = ConfigurationManager.ConnectionStrings["smtpCredentials"].ConnectionString;
    private const string URL = "http://localhost:82/nicosms/SMSapi.php";

    public static string Send_Mail(string header, string mailSubject, string email, string mailContent, string templateLink, string templatePath)
    {
        string[] useSmtpCredentials = smtpCredentials.Split(',');
        try
        {
            string FilePath = System.Web.HttpContext.Current.Server.MapPath(templatePath);
            StreamReader str = new StreamReader(FilePath);
            string MailText = str.ReadToEnd();
            str.Close();

            MailText = MailText.Replace("[ContentHeader]", "" + header + "");
            MailText = MailText.Replace("[Content]", "" + mailContent + "");
            MailText = MailText.Replace("[LinkHref]", "" + templateLink + "");
            MailText = MailText.Replace("[LinkText]", "Go to Login");

            string subject = "" + mailSubject + "";

            //Base class for sending email
            MailMessage _mailmsg = new MailMessage();

            //Make TRUE because our body text is html
            _mailmsg.IsBodyHtml = true;

            //Set From Email ID
            _mailmsg.From = new MailAddress(useSmtpCredentials[4]);

            //Set To Email ID
            _mailmsg.To.Add(email);
            // _mailmsg.To.Add("seun_amole@curaxpharmaceuticals.com");

            //Set Subject
            _mailmsg.Subject = subject;

            //Set Body Text of Email 
            _mailmsg.Body = MailText;


            System.Net.Mail.MailMessage mail = new System.Net.Mail.MailMessage(useSmtpCredentials[1], email, "NICOScore", MailText);
            //pasing the Gmail credentials to send the email

            System.Net.ServicePointManager.SecurityProtocol = System.Net.SecurityProtocolType.Tls12 | System.Net.SecurityProtocolType.Tls11;

            System.Net.NetworkCredential mailAuthenticaion = new System.Net.NetworkCredential(useSmtpCredentials[1], useSmtpCredentials[2]);

            System.Net.Mail.SmtpClient mailclient = new System.Net.Mail.SmtpClient(useSmtpCredentials[0], Convert.ToInt32(useSmtpCredentials[3]));
            mailclient.EnableSsl = true;
            mailclient.UseDefaultCredentials = false;
            mailclient.Credentials = mailAuthenticaion;
            mail.IsBodyHtml = true;
            mailclient.Send(_mailmsg);

            return "Success";
        }
        catch(Exception ex)
        {
            // return "Failed";
            return "error" + ex.ToString();
        }
    }

    // public static string send_SMS(string recipient_phoneS, string recipient_name, string body)
    // {


    //    // Use a test phone number or the original one as needed
    //    string recipient_phone = "08038324513";

    //    // Use Substring (capital S) instead of substring
    //    recipient_phone = recipient_phone.Substring(1);

    //    recipient_phone = "234" + recipient_phone;

    //    var client = new RestClient("https://v3.api.termii.com/api/sms/send");
    //    client.Timeout = -1;
    //    var request = new RestRequest(Method.POST);
    //    request.AddHeader("Content-Type", "application/json");

    //    // Fix the JSON formatting and variable name (reipient_phone -> recipient_phone)
    //    string jsonBody = "{\r\n" +
    //        "\"to\":\"" + recipient_phone + "\",\r\n" +
    //        "\"from\":\"N-Alert\",\r\n" +
    //        "\"sms\":\"Your Pitason and SmartPro Verification Pin is 2222. (this is to figure out what body holds: " + body + " is for " + recipient_phoneS +
    //        ") It expires in 30 minutes.\",\r\n" +
    //        "\"type\":\"plain\",\r\n" +
    //        "\"api_key\":\"TLNNilyUwWqSsacHlBTkJGnxNvDKeBbwyTRsXWvEFSbWPgQAmtsUfyjhGlVWAr\",\r\n" +
    //        "\"channel\":\"dnd\"\r\n" +
    //        "}";

    //    request.AddParameter("application/json", jsonBody, ParameterType.RequestBody);
    //    IRestResponse response = client.Execute(request);
    //    Console.WriteLine(response.Content);

    //    return response.Content;


    // }


    //public static string send_SMS(string recipient_phoneS, string recipient_name, string body)
    //{
    //    string recipient_phone = "08038324513";
    //    recipient_phone = recipient_phone.Substring(1);
    //    recipient_phone = "234" + recipient_phone;

    //    var options = new RestClientOptions("https://v3.api.termii.com/api/sms/send")
    //    {
    //        MaxTimeout = -1
    //    };

    //    var client = new RestClient(options);

    //    var request = new RestRequest();
    //    request.Method = Method.Post;
    //    request.AddHeader("Content-Type", "application/json");

    //    var jsonBody = new
    //    {
    //        to = recipient_phone,
    //        from = "N-Alert",
    //        sms = "Your Pitason and SmartPro Verification Pin is 2222. ". body,
    //        type = "plain",
    //        api_key = "YOUR_API_KEY",
    //        channel = "dnd"
    //    };

    //    request.AddJsonBody(jsonBody);

    //    var response = client.Execute(request);
    //    return response.Content;
    //}



    public static string send_SMS(string recipient_phoneS, string recipient_name, string body)
    {
        string recipient_phone = "08038324513";
        recipient_phone = recipient_phone.Substring(1);
        recipient_phone = "234" + recipient_phone;

        var client = new RestClient("https://v3.api.termii.com/api/sms/send");
        client.Timeout = -1;

        var request = new RestRequest(Method.POST);
        request.AddHeader("Content-Type", "application/json");

        var payload = new
        {
            to = recipient_phone,
            from = "N-Alert",
            sms = "Your Pitason and SmartPro Verification Pin is 2222. " + body,
            type = "plain",
            api_key = ConfigurationManager.AppSettings["TermiiApiKey"],
            channel = "dnd"
        };

        string json = JsonConvert.SerializeObject(payload);

        request.AddParameter("application/json", json, ParameterType.RequestBody);

        IRestResponse response = client.Execute(request);

        return response.Content;
    }




}