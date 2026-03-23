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
    public partial class fuApptEvents : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String patientId=Request["ID"],referralId=Request["Referral"],Event,EventDate,EventTime,EventDesc,oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            String conn_maxStr=(String)Session["conn_max"],userJob=function.GetEmployeeInfo("Job",(String)Session["user_id"],"lung",conn_maxStr),max1Url=(String)Session["max1Url"];
            DateTime EventDttm = DateTime.Now;
            int seq=0;
            SqlCommand sql,sql1;
            SqlDataReader rs=null,rs1=null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body style='font:10pt Arial'><head><title>MAX Lung Pre-Tx F/U Appts</title></head>\n" + function.GetPatHdr(patientId,conn_maxStr) +
            "<b>Lung Pre-Transplant Follow-up Appointments</b><p/>\n");
            
            if (Request["btnSubmit"] == "Save & View Letter")
            {
                sql = new SqlCommand("SELECT * FROM LungFUApptEventCode ORDER BY Event", conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
            	{
                    ++seq;
                    EventDate = Request["EventDate"+seq].Trim();
                    EventTime = Request["EventTime"+seq].Trim();
                    
            	    if (EventDate.Length > 0 || EventTime.Length > 0)
            	    {
            	        if (EventDate.Length > 0 && EventTime.Length > 0)
            	        {
            	            try
            	            {
            	                EventDttm = Convert.ToDateTime(EventDate + " " + EventTime);
            	            }
            	            catch
            	            {
            	                Response.Write("<P><B>" + EventDate + " " + EventTime + " <FONT COLOR=RED>is an invalid datetime!</FONT></B></P>");
            	                return;
            	            }
            	        }
            	        else if (EventDate.Length == 0) EventDate = "12/31/9999";
            	        
            		sql1 = new SqlCommand("DELETE FROM LungFUApptEvents" +
            		" WHERE ReferralID = " + referralId +
            		" AND Event = '" + Request["Event"+seq] + "'",conn_max1);
            		sql1.ExecuteNonQuery();
            		
            		sql1 = new SqlCommand("INSERT INTO LungFUApptEvents VALUES(" +
            		referralId + ",'" +
            		Request["Event"+seq] + "','" +
            		EventDate + "','" +
            		EventTime + "','" +
            		Request["EventDesc"+seq].Replace("'","''") + "')",conn_max1);
            		sql1.ExecuteNonQuery();
            	    }
            	    else
            	    {
            		sql1 = new SqlCommand("DELETE FROM LungFUApptEvents" +
            		" WHERE ReferralID = " + referralId +
            		" AND Event = '" + Request["Event"+seq] + "'",conn_max1);
            		sql1.ExecuteNonQuery();            	    
            	    }
            	}
            	rs.Close();
                Response.Write("<script language=javascript>window.open('"+max1Url+"/vbs/lung/reports/FUApptLetter.asp?ID="+patientId+"&Referral="+referralId+"','report');</script>");
            }
            if (userJob == "Nurse")
            {
                Response.Write("<form action=fuApptEvents.aspx?ID=" + patientId + "&Referral=" + referralId + " method=post>\n" +
                "<input type=submit name=btnSubmit value='Save & View Letter'><p/>\n");
            }
            Response.Write("<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n" +
            "<tr bgcolor=lightyellow><td align=center>Event</td><td align=center>Date</td><td align=center>Time</td><td align=center>Description</td></tr>\n");
            
            seq = 0;
            sql = new SqlCommand("SELECT * FROM LungFUApptEventCode ORDER BY Event", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                ++seq;
                Event = (String)rs["Event"];
                
                sql1 = new SqlCommand("SELECT * FROM LungFUApptEvents" +
                " WHERE ReferralID = " + referralId +
                " AND Event = '" + Event + "'", conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read())
                {
                     EventDate = function.trimTime(rs1["EventDate"].ToString());
                     EventTime = rs1["EventTime"].ToString();
                     EventDesc = rs1["EventDesc"].ToString();
                }
                else
                {
                     EventDate = "";
                     EventTime = "";
                     EventDesc = "";
                }
                rs1.Close();
            	if (EventDate == "12/31/9999") EventDate = "";
                Response.Write("<tr bgcolor=" + bgColor + "><td align=center bgcolor=#dbdbdb>" + Event + "<input type=hidden name=Event"+seq+" value='" + Event + "'></td>" +
                "<td><input style='font:8pt Arial' type=text size=10 maxlength=10 name=EventDate"+seq+" value='" + EventDate + "' onBlur=\"validate_date(this,'Appt Date')\"></td>" +
                "<td><input style='font:8pt Arial' type=text size=8 maxlength=20 name=EventTime"+seq+" value='" + EventTime + "'></td>" +
                "<td><textarea style='font:8pt Arial' rows=2 cols=70 name=EventDesc"+seq+">" + EventDesc + "</textarea></td></tr>");
            	if (bgColor == oddColor) bgColor = evnColor;
            	else bgColor = oddColor;
            }
            rs.Close();
            conn_max.Close();
            conn_max1.Close();
            Response.Write("</table>\n");
            if (userJob == "Nurse") Response.Write("<p><input type=submit name=btnSubmit value='Save & View Letter'></p></form>\n");
            Response.Write("</body></html>");
        }
    }
}