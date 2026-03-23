using System;
using System.Collections;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;

namespace TxEpic.max.lung
{
    public partial class recRecNotify : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String patientId=Request["ID"],docId=Request["docId"],conn_maxStr=(String)Session["conn_max"];
            String maxUrl="https://"+HttpContext.Current.Request.Url.Host.ToString(),fromEmail="",toEmail="",subj,msg;
            SqlConnection conn_max;
            SqlCommand sql;
            SqlDataReader rs=null;
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            sql = new SqlCommand("SELECT MRN='U'+Replace(HospitalNum,'-',''),Name=LastName+', '+FirstName+' '+isnull(MiddleName,'')" +
            " FROM PatientDemographic" +
            " WHERE PatientID = " + patientId, conn_max);
            rs = sql.ExecuteReader();
            rs.Read();
            subj = "New Document in MAX for " + rs["MRN"];
            msg = "There's a new document in MAX for " + rs["Name"] + " (" + rs["MRN"] + "). <a href=" + maxUrl + "/lung/docDownload.aspx?ID=" + patientId + "&DocID=" + Request["docId"] + " target=_blank>Click to View</a>.";
            rs.Close();
            
            if (Request["processForm"] == "1")
            {
            	fromEmail = function.GetEmployeeInfo("Email",(String)Session["user_id"],"lung",conn_maxStr);
                if (Request["toEmail"] == "on") toEmail = ";Uwlungtx@uw.edu";
                sql = new SqlCommand("SELECT NPI,AttendingEmail FROM LungAttendings WHERE RecRecNotif = 1 ORDER by FullName",conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    if (Request["toEmail" + rs[0]] == "on") toEmail = toEmail + ";" + rs[1];
                }
                rs.Close();
                if (toEmail.Length == 0)
                {
                    Response.Write("<p><font color=red><b>Must select one or more To Emails.");
                    return;
                }
            	function.SendMail(fromEmail,toEmail.Substring(1),fromEmail,subj,msg);
                Response.Write("<p><font color=purple><b>Email sent and you CCed.");
                return;
            }
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>Records Request Notification</title></head>\n" + function.GetPatHdr(patientId,conn_maxStr) +
            "<form action=recRecNotify.aspx?processForm=1&ID="+patientId+"&docId="+docId+" METHOD=post>\n" +
            "<table border=0 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=top><td align=right><b>Email To:</td><td><input type=checkbox name=toEmail>Uwlungtx<br>");
            
            sql = new SqlCommand("SELECT NPI,Name FROM LungAttendings WHERE RecRecNotif = 1 ORDER BY FullName",conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                Response.Write("<input type=checkbox name=toEmail" + rs[0] + ">" + rs[1] + "<br>");
            }
            rs.Close();
            conn_max.Close();
            Response.Write("</td></tr>\n<tr><td align=right><b>Subject:</td><td>" + subj + "</td></tr>\n" +
            "<tr><td align=right><b>Message:</td><td>" + msg + "</td></tr>\n" +
            "</table><input type=Submit value=Send></form></body></html>");
        }
    }
}