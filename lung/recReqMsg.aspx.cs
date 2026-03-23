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
    public partial class recReqMsg : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String patientId=Request["ID"],reqId=Request["reqId"],conn_maxStr=(String)Session["conn_max"],maxUrl="https://"+HttpContext.Current.Request.Url.Host.ToString(),userId=(String)Session["user_id"],toSql,fromEmail="",toEmail="",req,msg;
            SqlCommand sql,sql1;
            SqlDataReader rs=null,rs1=null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            sql = new SqlCommand("SELECT r.*,MRN='U'+Replace(d.HospitalNum,'-',''),Name=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,'')" +
            " FROM RecReqs r,PatientDemographic d" +
            " WHERE r.PatientID = " + patientId +
            " AND r.ReqID = " + reqId +
            " AND r.PatientID = d.PatientID", conn_max);
            rs = sql.ExecuteReader();
            rs.Read();
            req = "<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>" +
            "<tr><td align=right><b>Requested:</td><td><a href=" + maxUrl + "/lung/default.aspx?tab=recreq&page=lung/patRecReqs.aspx&MRN=" + rs["MRN"] + "&ID=" + patientId + " target=_blank>" + function.trim12AM(rs["ReqDt"].ToString()) + "</a></td></tr>" +
            "<tr><td align=right><b>Type:</td><td>";
            if (rs["DocType"].ToString() == "Other") req = req + rs["DocTypeOth"].ToString();
            else req = req + rs["DocType"].ToString();
            req = req + "</td></tr><tr><td align=right><b>Source</td><td>";
            if (rs["DocSrc"].ToString() == "Other") req = req + rs["DocSrcOth"].ToString();
            else req = req + rs["DocSrc"].ToString();
            req = req + "</td></tr><tr><td align=right><b>Date Range:</td><td>";
            if (rs["BegDt"].ToString().Length > 0)
            {
                req = req + function.trim12AM(rs["BegDt"].ToString());
                if (rs["EndDt"].ToString().Length > 0) req = req + " to " + function.trim12AM(rs["EndDt"].ToString());
            }
            req = req + "</td></tr><tr><td align=right><b>PSS/PC:</td><td>" + rs["PSSPCID"] + "</td></tr>" +
            "<tr><td align=right><b>PSS Request:</td><td>" + function.trim12AM(rs["PSSReqDt"].ToString()) + "</td></tr>";
            if (rs["RecDt"].ToString().Length > 0) req = req + "<tr><td align=right><b>Received:</td><td>" + function.trim12AM(rs["RecDt"].ToString()) + "</td></tr>";
            req = req + "<tr valign=top><td align=right><b>Comments:</td><td>" + rs["Comment"].ToString().Replace("\n","<br>") + "</td></tr></table>";
            
            toSql = "SELECT e.EmployeeID,e.EmployLName,e.Email,UserId=r.addBy" +
            " FROM RecReqs r,LungEmployees e" +
            " WHERE r.addBy = e.EmployeeLogin" +
            " AND e.Inactive = 0" +
            " AND r.addBy <> '" + userId + "'" +
            " UNION SELECT e1.EmployeeID,e1.EmployLName,e1.Email,UserId=e1.EmployeeLogin" +
            " FROM LungEmployees e1" +
            " WHERE e1.Prefixe in ('PSS','PCC')" +
            " AND e1.EmployeeLogin <> '" + userId + "'" +
            " AND e1.Inactive = 0" +
            " ORDER BY e.EmployLName";
            
            if (Request["processForm"] == "1")
            {
                msg = Request["comment"].ToString().Replace("\n","<br>") + "<br><br>" + req;
            	fromEmail = function.GetEmployeeInfo("Email",(String)Session["user_id"],"lung",conn_maxStr);
                if (Request["toEmail"] == "on") toEmail = ";Uwlungtx@uw.edu";
                sql1 = new SqlCommand(toSql,conn_max1);
                rs1 = sql1.ExecuteReader();
                while (rs1.Read())
                {
                    if (Request["toEmail" + rs1["EmployeeID"]] == "on") toEmail = toEmail + ";" + rs1["Email"];
                }
                rs1.Close();
                if (toEmail.Length == 0)
                {
                    Response.Write("<p><font color=red><b>Must select one or more To Emails.");
                    return;
                }
            	function.SendMail(fromEmail,toEmail.Substring(1),fromEmail,Request["subj"],msg);
                Response.Write("<p><font color=purple><b>Email sent and you CCed.");
                return;
            }
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>Records Request Notification</title></head>\n" + function.GetPatHdr(patientId,conn_maxStr) +
            "<form action=recReqMsg.aspx?processForm=1&ID="+patientId+"&reqId="+reqId+" METHOD=post>\n" +
            "<table border=0 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=top><td align=right><b>Email To:</td><td>");
            
            sql1 = new SqlCommand(toSql,conn_max1);
            rs1 = sql1.ExecuteReader();
            while (rs1.Read())
            {
                Response.Write("<input type=checkbox name=toEmail" + rs1["EmployeeID"] + ">" + rs1["EmployLName"]);
                if ((String)rs1["UserId"] == (String)rs["addBy"]) Response.Write(" (requestor)");
                else if ((String)rs1["UserId"] == (String)rs["PSSPCID"]) Response.Write(" (assigned)");
                Response.Write("<br>");
            }
            rs1.Close();
            Response.Write("</td></tr>\n<tr><td align=right><b>Subject:</td><td><input type=text size=50 name=subj value='Records Request for " + rs["MRN"] + "'></td></tr>\n" +
            "<tr valign=top><td align=right><b>Message:</td>" +
            "<td><textarea style='font:10pt Arial' rows=6 cols=90 name=comment>In regard to the below records request for " + rs["Name"] + " (" + rs["MRN"] + "), ...</textarea></td></tr>\n" +
            "<tr><td></td><td>" + req + "</td></tr></table>\n<input type=Submit value=Send></form></body></html>");
            rs.Close();
            conn_max.Close();
            conn_max1.Close();
        }
    }
}