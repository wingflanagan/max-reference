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

namespace TxEpic.max.heart
{
    public partial class apptPreTx : System.Web.UI.Page
    {
        protected SqlConnection conn_max1;
        protected void Page_Load(object sender, EventArgs e)
        {
            String userJob,sortBy=Request["sortBy"],patientId=Request["ID"];
            String sqlt,sqld="",sqlu,mySql,selected,study,daysDue,max1Url=(String)Session["max1Url"],maxUrl="https://"+HttpContext.Current.Request.Url.Host.ToString(),conn_maxStr=(String)Session["conn_max"];
            bool active=false,inactive=false;
            int referralId,cnt=0;
            SqlConnection conn_max;
            SqlCommand sql,sql1;
            SqlDataReader rs=null,rs1=null;
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            userJob=function.GetEmployeeInfo("Job",(String)Session["user_id"],"heart",conn_maxStr);
            if (patientId != null && patientId.Length > 0) sqld = " AND d.PatientID = " + patientId;
            
            mySql = "SELECT Name=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),w.PatientID,w.ReferralID,Status=Replace(wl.UNOSStatus,'Status ','')"+
            " FROM PatientDemographic d,WorkupHeart w,HeartWaitList wl"+
            " WHERE d.HeartPatientStatus not like 'Died%'"+sqld+
            " AND d.PatientID = w.PatientID"+
            " AND w.Status != 'Inactive'"+
            " AND w.ReferralID = wl.ReferralID"+
            " AND wl.WaitListID = (SELECT max(wl1.WaitListID) FROM HeartWaitList wl1 WHERE wl.ReferralID = wl1.ReferralID)"+
            " AND EXISTS (SELECT * FROM HeartAdditionalStudies s WHERE wl.ReferralID = s.ReferralID AND isnull(s.Complete,0) = 0 AND isnull(s.FUDue,0) > 0 AND s.StudyDate is not null)"+
            " AND NOT EXISTS (SELECT * FROM HeartTransplants t WHERE wl.ReferralID = t.ReferralID)"+
            " ORDER BY wl.UNOSStatus,Name";
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>Heart Pre-Tx Appointments</title></head>\n");
            /*
            if (userJob == "Nurse")
            {
                Response.Write("<form action=apptPreTx.aspx method=post>\n<input type=submit value=Save>");
                if (Request["update"] == "1") Response.Write(" <font color=purple><b>Save Successful!</b></font>");
            }
            */
            Response.Write("<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td width=300><font size=3><b>Heart Pre-Tx Appointments</td>" +
            "<td width=50></td><td><input type=button value=Print onclick='window.print();'></input></td></tr></table><br>\n" +
            "<TABLE BORDER=1 CELLPADDING=2 CELLSPACING=0 style='font:9pt Arial'>\n" +
            "<TR BGCOLOR=lightyellow><TD ALIGN=CENTER><B>Name</TD><TD ALIGN=CENTER><B>MRN</TD><TD ALIGN=CENTER><B>UNOS<br>Status</TD><TD ALIGN=CENTER><B>RHC</B><br>Last<hr>Due</TD>" +
            "<TD ALIGN=CENTER><B>Med Review</B><br>Last<hr>Due</TD><TD ALIGN=CENTER><B>Echo</B><br>Last<hr>Due</TD><TD ALIGN=CENTER><B>Annual Updates</B><br>Last<hr>Due</TD></TR>");
            /*
            if (Request["update"] == "1")
            {
                sql = new SqlCommand(mySql,conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    studyId = (int)rs["StudyID"];
                    sqlu = "UPDATE HeartAdditionalStudies SET ";
                    if (Request["complete" + studyId] == "on") sqlu = sqlu + "Complete = 1";
                    else sqlu = sqlu + "Complete = 0";
                    sql1 = new SqlCommand(sqlu + " WHERE StudyID = " + studyId,conn_max1);
                    sql1.ExecuteNonQuery();
                }
                rs.Close();
            }
            */
            sql = new SqlCommand(mySql,conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                if ((String)rs["Status"] != "7" && !active)
                {
                    Response.Write("<tr bgcolor=lightyellow><td colspan=9 align=center><b>ACTIVE</td></tr>");
                    active = true;
                }
                if ((String)rs["Status"] == "7" && !inactive)
                {
                    Response.Write("<tr bgcolor=lightyellow><td colspan=9 align=center><b>INACTIVE</td></tr>");
                    inactive = true;
                }
                referralId = (int)rs["ReferralID"];
                Response.Write("<TR><TD>" + rs["Name"] + "</TD>" +
                "<TD><a target=_blank href=" + maxUrl + "/heart/default.aspx?tab=pretx&MRN=" + rs["MRN"] + "&page=vbs/heart/pre-tx/studies.asp&ID=" + rs["PatientID"] + "&Referral=" + referralId + ">" + rs["MRN"] + "</a></TD>"+
                "<TD ALIGN=CENTER>" + rs["Status"] + "</TD>");
                Response.Write(getStudy("Heart Cath",referralId)+getStudy("Notable Medications",referralId)+getStudy("Echocardiogram",referralId)+getStudy("Social Work",referralId));
                //Response.Write("<TD ALIGN=CENTER><input type=checkbox name=complete" + studyId);
                //if ((bool)rs["Complete"]) Response.Write(" checked");
                //Response.Write("></TD></TR>\n");
                Response.Write("</TR>\n");
                ++cnt;
            }
            rs.Close();
            Response.Write("</table>");
            if (cnt == 0) Response.Write("<br><font color=purple><b>No Records</b></font><br>\n");
            //if (userJob == "Nurse") Response.Write("<input type=submit value=Save></form>");
            Response.Write("</body></html>");
            conn_max.Close();
            conn_max1.Close();
        }
        
        protected String getStudy(String study,int referralId)
        {
            String result="<TD>&nbsp;</TD>";
            SqlCommand sql = new SqlCommand("SELECT StudyDate,Due=DateAdd(month,isnull(FUDue,0),StudyDate),days=DateDiff(day,getdate(),DateAdd(month,isnull(FUDue,0),StudyDate))"+
            " FROM HeartAdditionalStudies"+
            " WHERE ReferralID = " + referralId +
            " AND Study = '" + study + "'" +
            " AND StudyDate is not null"+
            " AND isnull(Complete,0) = 0"+
            " AND isnull(FUDue,0) > 0"+
            " ORDER BY StudyDate desc",conn_max1);
            SqlDataReader rs = sql.ExecuteReader();
            if (rs.Read())
            {
                result = "<TD>" + String.Format("{0:MM/dd/yyyy}",rs["StudyDate"]) + "<hr>";
                if ((int)rs["days"] < 0) result = result + "<font color=red><b>";
                else if ((int)rs["days"] <= 90) result = result + "<font color=orange><b>";
                result = result + String.Format("{0:MM/dd/yyyy}",rs["Due"]) + "</TD>";
            }
            rs.Close();
            return result;
        }
    }
}