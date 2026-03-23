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

namespace TxEpic.max
{
    public partial class studies : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request["process"] == "1")
            {
            	Response.Write("<script language=javascript>\n" +
            	"function doProcess(){\nlocation.replace('studies.aspx?action=" + Request["action"] + "&studyBegDt=" + Request["studyBegDt"] + "&studyEndDt=" + Request["studyEndDt"] + "&MRN=" + Request["MRN"] + "&ID=" + Request["ID"] + "&Referral=" + Request["Referral"] + "&Tx=" + Request["Tx"] + "&app=" + Request["app"] + "');\n}\n" +
            	"</script>\n" +
            	"<body onLoad='javascript:doProcess();return false'>\n" +
            	"<p align=center><font face=arial size=2><b>Please wait...</b></font><br><br>\n" +
            	"<img src=wait.gif></p>\n" +
            	"</body>");
            	return;
            }
            String MRN=Request["MRN"],patientId=Request["ID"],referralId=Request["Referral"],txId=Request["Tx"],app=Request["app"],tStudies,tStudyCode,tSql="",studyBegDt="",studyEndDt="",study="",oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            String user_id=(String)Session["user_id"],conn_maxStr=(String)Session["conn_max"],user_job=function.GetEmployeeInfo("Job",user_id,app,conn_maxStr);
            DateTime minDt=DateTime.Now,maxDt=DateTime.Now;
            int cols=1;
            SqlCommand sql,sql1,sql2;
            SqlDataReader rs=null,rs1=null,rs2=null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            SqlConnection conn_max2 = new SqlConnection();
            conn_max2.ConnectionString = conn_maxStr;
            conn_max2.Open();
            
            if (txId.Length == 0)
            {
                tStudies = app + "OtherStudies";
                tStudyCode = app + "StudyCode";
            }
            else
            {
                tStudies = app + "TxStudies";
                tStudyCode = app + "TxStudyCode";
                tSql = " AND t.TxID = " + txId;
            }
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX Studies</title></head>\n");
            sql = new SqlCommand("SELECT d.*,w.ReferralDate,t.TxDate" +
            " FROM PatientDemographic d,WorkupHeart w LEFT JOIN HeartTransplants t ON w.ReferralID = t.ReferralID" + tSql +
            " WHERE d.PatientID = " + patientId +
            " AND d.PatientID = w.PatientID" +
            " AND w.ReferralID = " + referralId, conn_max);
            rs = sql.ExecuteReader();
            if (rs.Read())
            {
            	Response.Write("<table width=635 border=0 cellpadding=0 cellspacing=0 style='font:11pt Arial;color:purple'>\n" +
            	"<tr><td><b>" + (String)rs["LastName"] + ", " + (String)rs["FirstName"] + " " + rs["MiddleName"].ToString() + "&nbsp;&nbsp;U" + rs["HospitalNum"].ToString().Replace("-","") + "</td>");
            	if (txId.Length == 0) Response.Write("<td><b>Referred " + function.trim12AM(rs["ReferralDate"].ToString()) + "</td>");
            	else Response.Write("<td><b>Tx " + function.trim12AM(rs["TxDate"].ToString()) + "</td>");
            	Response.Write("<td align=right><input type=button value=Print onclick='window.print();'></input></td></tr>\n" +
            	"<tr><td colspan=3><hr noshade size=1></td></tr></table>\n");
            }
            rs.Close();
            // get min & max study dates
            sql = new SqlCommand("SELECT isnull(min(StudyDt),getdate()),isnull(max(StudyDt),getdate()) FROM " + tStudies + " WHERE ReferralID = '" + referralId + "'", conn_max);
            rs = sql.ExecuteReader();
            if (rs.Read())
            {
                minDt = (DateTime)rs[0];
                maxDt = (DateTime)rs[1];
            }
            rs.Close();
            studyBegDt = minDt.ToString();
            studyEndDt = maxDt.ToString();
            
            if (Request["action"] == "FromTo")
            {
                studyBegDt = Request["studyBegDt"].Trim();
                studyEndDt = Request["studyEndDt"].Trim();
            }
            studyBegDt = function.trimTime(studyBegDt);
            studyEndDt = function.trimTime(studyEndDt);
            
            // display study hdr
            if (user_job == "Nurse") Response.Write("<p><form action=studyUpd.aspx?ID=" + patientId + "&Referral=" + referralId + "&MRN=" + MRN + "&act=Add&studyDt=&Tx=" + txId + "&app=" + app + " method=post name=studyUpd><input type=submit value='Add Studies'></form></p>\n");
            Response.Write("<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n<tr><td align=center bgcolor=#dbdbdb>Year</td>");
            
            // display study dates
            sql = new SqlCommand("SELECT DISTINCT StudyDt,datepart(yyyy,StudyDt) FROM " + tStudies +
            " WHERE ReferralID = " + referralId +
            " AND StudyDt between '" + studyBegDt + " 00:00:00' and '" + studyEndDt + " 23:59:59'" +
            " ORDER BY StudyDt desc", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                Response.Write("<td align=center>" + rs[1] + "</td>");
                ++cols;
            }
            rs.Close();
            Response.Write("</tr>\n");
            
            // display studies
            sql = new SqlCommand("SELECT Study" +
            " FROM " + tStudyCode +
            " ORDER BY StudySeq", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                study = (String)rs["Study"];
                Response.Write("<tr bgcolor=" + bgColor + "><td align=center bgcolor=#dbdbdb>" + study + "</td>");
                
                sql1 = new SqlCommand("SELECT DISTINCT StudyDt,StudyYr=datepart(yyyy,StudyDt) FROM " + tStudies +
                " WHERE ReferralID = " + referralId +
                " AND StudyDt between '" + studyBegDt + " 00:00:00' and '" + studyEndDt + " 23:59:59'" +
                " ORDER BY StudyDt desc", conn_max1);
                rs1 = sql1.ExecuteReader();
                while (rs1.Read())
                {
                    sql2 = new SqlCommand("SELECT Finding FROM " + tStudies +
                    " WHERE ReferralID = " + referralId +
                    " AND StudyDt = '" + rs1["StudyDt"] + "'" +
                    " AND Study = '" + study + "'", conn_max2);
                    rs2 = sql2.ExecuteReader();
                    if (rs2.Read())
                    {                    
                        if (study != "Entered By")
                            Response.Write("<td>" + rs2["Finding"].ToString().Replace("\n","<br>") + "</td>");
                        else
                        {
                            Response.Write("<td align=center>" + rs2["Finding"]);
                            if (user_job == "Nurse") Response.Write("<br><a href='studyUpd.aspx?ID=" + patientId + "&Referral=" + referralId + "&MRN=" + MRN + "&act=Change&studyDt=" + rs1["StudyDt"] + "&studyYr=" + rs1["StudyYr"] + "&Tx=" + txId + "&app=" + app + "'>Change</a>");                        
                            Response.Write("</td>");
                        }
                    }
                    else Response.Write("<td>&nbsp</td>");
                    rs2.Close();
                }
                rs1.Close();
                Response.Write("</tr>\n");
            	if (bgColor == oddColor) bgColor = evnColor;
            	else bgColor = oddColor;
            }
            rs.Close();
            conn_max.Close();
            conn_max1.Close();
            conn_max2.Close();
            Response.Write("</table></body></html>");
        }
    }
}