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
    public partial class top : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = (String)Session["conn_max"];
            conn_max.Open();
            SqlCommand sql = new SqlCommand("SELECT * FROM FellowUsers WHERE UserLogin = '" + (String)Session["user_id"] + "'", conn_max);
            SqlDataReader rs = sql.ExecuteReader();
            if (rs.Read())
            {
                rs.Close();
                sql = new SqlCommand("SELECT * FROM FellowUsers WHERE UserLogin = '" + (String)Session["user_id"] + "' AND convert(date,getdate()) between AccessBeg and AccessEnd AND Approved = 1", conn_max);
                rs = sql.ExecuteReader();
                if (!rs.Read())
                {
                    Response.Write("<script>window.top.location.href(\"accessDenied.htm\");</script>");
                    Session.Abandon();
                    return;
                }
            }
            rs.Close();
            String MRN = (String)Session["MRN"],sp5="&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n"+
            "<html><body><head><title>MAX Lung</title></head>\n" +
            "<img src=uwmed-logo.gif border=0 style='margin-left:3px;margin-top:5px;margin-bottom:2px'>\n" +
            "<table class=menuTop><tr><td>&nbsp;&nbsp;MAX Lung <font color=orange size=1>(read only and static)</td>" +
            "<td align=center nowrap>");
            if (MRN != null)
            {
                DateTime begDt = DateTime.Now;
                String begMD = begDt.Month.ToString() + "/" + begDt.Day.ToString(),unitCd;
                if (begMD == "2/29") begMD = "2/28";
                sql = new SqlCommand("SELECT d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,''),t.TxDate,days=DateDiff(dd,'" + begMD + "/'+cast(datepart(yy,t.TxDate) as char(4)),t.TxDate)" +
                " FROM PatientDemographic d left join LungTransplants t" +
                " ON d.PatientID = t.PatientID" +
                " AND t.TxDate = (SELECT max(t1.TxDate) FROM LungTransplants t1 WHERE t.PatientID = t1.PatientID)" +
                " WHERE d.PatientID = " + (String)Session["ID"],conn_max);
                rs = sql.ExecuteReader();
                rs.Read();
                Response.Write(rs[0]+"&nbsp;&nbsp;&nbsp;<A HREF=https://epiccarelinksso.medical.washington.edu/Epiccarelink/common/epic_check.asp?mode=HEADERSSO&SA=20&mrn="+MRN+" TARGET=_blank><FONT COLOR=WHITE><u>"+MRN+"</u></FONT></A>");
                unitCd = function.GetPatUnit(MRN,(String)Session["conn_mindU"]);
                if (unitCd.Length > 0) Response.Write("&nbsp;&nbsp;&nbsp;<FONT COLOR=YELLOW>Current Inpatient "+unitCd);                
                if (rs["TxDate"].ToString().Length > 0)
                {
                    Response.Write("&nbsp;&nbsp;&nbsp;<FONT COLOR=WHITE>Tx Patient " + function.trim12AM(rs["TxDate"].ToString()));
                    DateTime endDt = begDt.AddMonths(3);
                    int days = (int)rs["days"];
                    if (days > 0 && days <= (endDt - begDt).TotalDays) Response.Write(" <font color=orange size=-2>anniv. in " + days + " days");
                }
                rs.Close();
                sql = new SqlCommand("SELECT * FROM LungBioSpecimenConsent" +
                " WHERE PatientID = " + (String)Session["ID"] +
                " AND isnull(WithdrewDate,'12/31/9999') > convert(date,getdate())",conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) Response.Write("&nbsp;&nbsp;&nbsp;<font color=yellow size=-2>Enrolled in Biorepository Research");
                rs.Close();
            }
            conn_max.Close();
            Response.Write("</td><td align=right>" +
            "<a class=menuTop target=_top href=default.aspx>home</a>"+sp5+
            "<a class=menuTop target=mindscapeFrame href="+Session["max1Url"]+"/vbs/lung/RNBreakCalendar.asp>RN break calendar</a>"+sp5+
            "<a class=menuTop target=mindscapeFrame href="+Session["max1Url"]+"/vbs/physicians.asp>physicians</a>"+sp5+
            "<a class=menuTop target=mindscapeFrame href="+Session["max1Url"]+"/vbs/profile.html>links</a>"+sp5+
            "<a class=menuTop href='mailto:mpeccoud@uw.edu;arich@uw.edu'>get help</a>"+sp5+
            "<a class=menuTop href=/logoff.htm target=_top>logoff</a>"+sp5+
            "</td></tr>\n" +
            "</table></body></html>\n");
        }
    }
}