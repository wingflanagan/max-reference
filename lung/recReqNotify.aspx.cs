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
    public partial class recReqNotify : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String patientId=Request["ID"],reqId=Request["reqId"],PSSPCID=Request["PSSPCID"],conn_maxStr=(String)Session["conn_max"];
            String maxUrl="https://"+HttpContext.Current.Request.Url.Host.ToString(),fromEmail,toEmail,toName,subj,msg;
            SqlConnection conn_max;
            SqlCommand sql;
            SqlDataReader rs=null;
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            toName = function.GetEmployeeInfo("EmployFName",PSSPCID,"lung",conn_maxStr) + " " + function.GetEmployeeInfo("EmployLName",PSSPCID,"lung",conn_maxStr);
            toEmail = function.GetEmployeeInfo("Email",PSSPCID,"lung",conn_maxStr);
            sql = new SqlCommand("SELECT MRN='U'+Replace(d.HospitalNum,'-',''),Name=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,'')" +
            " FROM RecReqs r,PatientDemographic d" +
            " WHERE r.PatientID = " + patientId +
            " AND r.ReqID = " + reqId +
            " AND r.PatientID = d.PatientID", conn_max);
            rs = sql.ExecuteReader();
            rs.Read();
            subj = "New Records Request in MAX for " + rs["MRN"];
            msg = "There's a new records request in MAX for " + rs["Name"] + " (" + rs["MRN"] + "). <a href=" + maxUrl + "/lung/default.aspx?tab=recreq&page=lung/recReqs.aspx target=_blank>Click to View</a>.";
            rs.Close();
            conn_max.Close();
            
            if (Request["processForm"] == "1")
            {
            	fromEmail = function.GetEmployeeInfo("Email",(String)Session["user_id"],"lung",conn_maxStr);
            	function.SendMail(fromEmail,toEmail,fromEmail,subj,msg);
                Response.Write("<p><font color=purple><b>Email sent and you CCed.");
                return;
            }
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>Records Request Notification</title></head>\n" + function.GetPatHdr(patientId,conn_maxStr) +
            "<form action=recReqNotify.aspx?processForm=1&PSSPCID="+PSSPCID+"&ID="+patientId+"&reqId="+reqId+" METHOD=post>\n" +
            "<table border=0 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr><td align=right><b>Email To:</td><td>" + toName + " (" + toEmail + ")</td></tr>\n" +
            "<tr><td align=right><b>Subject:</td><td>" + subj + "</td></tr>\n" +
            "<tr><td align=right><b>Message:</td><td>" + msg + "</td></tr>\n" +
            "</table><input type=Submit value=Send></form></body></html>");
        }
    }
}