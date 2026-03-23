using System;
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
    public partial class praOrders : System.Web.UI.Page
    {
        protected SqlConnection conn_max1;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request["process"] == "1")
            {
            	Response.Write("<script language=javascript>\n" +
            	"function doProcess(){\nlocation.replace('praOrders.aspx?sortBy=" + Request["sortBy"] + "');\n}\n" +
            	"</script>\n" +
            	"<body onLoad='javascript:doProcess();return false'>\n" +
            	"<p align=center><font face=arial size=2><b>Please wait...</b></font><br><br>\n" +
            	"<img src=/wait.gif></p>\n" +
            	"</body>");
            	return;
            }
            String conn_maxStr=(String)Session["conn_max"],userId=(String)Session["user_id"],userJob,sortBy=Request["sortBy"];
            String mySql,sqli,MRN,nextAppt,oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            int patientId,orderEpic;
            SqlConnection conn_max;
            SqlCommand sql,sql1;
            SqlDataReader rs=null,rs1=null;
            SqlConnection conn_mindU;
            SqlCommand sqlm;
            SqlDataReader rsm=null;            
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            conn_mindU = new SqlConnection();
            conn_mindU.ConnectionString = (String)Session["conn_mindU"];
            conn_mindU.Open();
            function.LogAccess(userId,"heart",Request.ServerVariables["PATH_INFO"],null,null,conn_maxStr);
            userJob = function.GetEmployeeInfo("Job",userId,"heart",conn_maxStr);
            Response.Write("<html><body bgcolor=white style='font:10pt Arial'><head><title>Heart Pre-Tx PRA Orders</title></head>\n" +
            "<form action=praOrders.aspx?update=1&sortBy=" + sortBy + " method=post>\n" +
            "<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td><b>Heart Pre-Tx PRA Orders as of " + DateTime.Now + "</td><td width=50></td><td><input type=button value=Print onclick='window.print();'></td></tr></table>\n");
            mySql = "SELECT Name=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,d.HeartPatientStatus,pt.MechSptDevice,pt.InotropicSupport,PRAID=isnull(p.PRAID,0),p.PRADate,r.OrderDate,OrderEpic=isnull(r.OrderEpic,0)" +
            " FROM PatientDemographic d" +
            ",WorkupHeart w" +
            " LEFT JOIN PreTxHeartClinical pt ON w.ReferralID = pt.ReferralID" +
            " LEFT JOIN HeartPRA p ON w.ReferralID = p.ReferralID AND p.PRADate = (SELECT MAX(p1.PRADate) FROM HeartPRA p1 WHERE p.ReferralID = p1.ReferralID)" +
            " LEFT JOIN HeartPraOrders r ON w.PatientID = r.PatientID AND (p.PRAID = r.PRAID OR (r.PRAID = 0 AND NOT EXISTS (SELECT * FROM HeartPRA p2 WHERE w.ReferralID = p2.ReferralID)))" +
            " WHERE d.HeartPatient = 1" +
            " AND d.HeartPatientStatus in ('New Referral','Active - Heart List','Status 7','Workup in Progress','Post Heart Transplant/Workup in Progress','Congenital/Workup in Progress','Destination Therapy/Workup in Progress')" +
            " AND d.PatientID = w.PatientID"+
            " AND w.ReferralDate = (SELECT MAX(w1.ReferralDate) FROM WorkupHeart w1 WHERE w.PatientID = w1.PatientID)"+            
            " ORDER BY " + sortBy;
            if (userJob == "Nurse") Response.Write("<input type=submit value=Save>&nbsp;&nbsp;&nbsp;&nbsp;");
            Response.Write("<TABLE BORDER=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n"+
            "<TR bgcolor=lightyellow valign=bottom><TD><B><a href='praOrders.aspx?process=1&sortBy=Name,d.PatientID,PRAID desc'>Name</a></TD>" +
            "<TD ALIGN=CENTER><B>MRN</TD><TD><B><a href='praOrders.aspx?process=1&sortBy=d.HeartPatientStatus,Name,d.PatientID,PRAID desc'>Patient Status<a></TD>"+
            "<TD ALIGN=CENTER NOWRAP><B>Last PRA</TD><TD ALIGN=CENTER NOWRAP><B>Next Appt</TD><TD ALIGN=CENTER NOWRAP><B>MCS</TD><TD ALIGN=CENTER NOWRAP><B>Inotropic</TD><TD ALIGN=CENTER><B>PRA Ordered</TD><TD nowrap><B>Order in EPIC</TD></TR>\n");
            if (Request["update"] == "1")
            {
                sql = new SqlCommand(mySql,conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    patientId = (int)rs["PatientID"];
                    if (Request["PRAID" + patientId] != null)
                    {
                        if (Request["orderEpic" + patientId] == "on") orderEpic = 1;
                        else orderEpic = 0;
                        sqli = "INSERT INTO HeartPraOrders (PatientID,PRAID,OrderDate,OrderEpic) VALUES (" + patientId + "," + Request["PRAID" + patientId] + "," +
                        function.sqlDt(Request["orderDate" + patientId]) + "," + orderEpic + ")";
                        sql1 = new SqlCommand("DELETE FROM HeartPraOrders WHERE PatientID = " + patientId, conn_max1);
                        sql1.ExecuteNonQuery();
                        sql1 = new SqlCommand(sqli, conn_max1);
                        sql1.ExecuteNonQuery();
                    }
                }
                rs.Close();
                Response.Redirect("praOrders.aspx?process=1&sortBy=" + sortBy);
            }
            sql = new SqlCommand(mySql,conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                MRN = (String)rs["MRN"];
                patientId = (int)rs["PatientID"];
                sqlm = new SqlCommand("SELECT min(appt_start_dttm)" +
                " FROM appt_sch a,dd_code d" +
                " WHERE a.pat_no = '" + MRN + "'" +
                " AND a.appt_start_dttm > getdate()" +
                " AND a.rev_status = 'A'" +
                " AND a.appt_status = 'SCH'" +
                " AND a.appt_poc = d.code_value" +
                " AND d.attr_name = 'CAD-PV1-3.1'" +
                " AND upper(d.code_descr) like 'UWMC CARDI%'", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read()) nextAppt = rsm[0].ToString();
                else nextAppt = "";
                rsm.Close();
                Response.Write("<TR VALIGN=TOP bgcolor=" + bgColor + "><TD>" + rs["Name"] + "</TD>" +
                "<TD><a target=_blank href=default.aspx?tab=demog&page=vbs/heart/patient/demographic.asp&ID=" + patientId + "&MRN=" + MRN + ">" + MRN + "</a></TD>" +
                "<TD>" + rs["HeartPatientStatus"] + "</TD><TD>" + function.trim12AM(rs["PRADate"].ToString()) + "<input type=hidden name=PRAID" + patientId + " value=" + rs["PRAID"] + "></TD>" +
                "<TD>" + nextAppt + "</TD><TD>" + rs["MechSptDevice"] + "</TD><TD>" + rs["InotropicSupport"] + "</TD>" +
                "<TD><input type=text style='font:8pt Arial' name=orderDate" + patientId + " size=8 onBlur=\"validate_date(this,'Order Date')\" value=" + rs["OrderDate"].ToString() + "></TD>" +
                "<TD ALIGN=CENTER><input type=checkbox name=orderEpic" + patientId);
                if ((bool)rs["OrderEpic"]) Response.Write(" checked");
                Response.Write("></TD></TR>\n");
                if (bgColor == oddColor) bgColor = evnColor;
                else bgColor = oddColor;
            }
            rs.Close();
            Response.Write("</table>\n");
            if (userJob == "Nurse") Response.Write("<input type=submit value=Save>&nbsp;&nbsp;&nbsp;&nbsp;");
            Response.Write("</form></body></html>");
            conn_max.Close();
            conn_max1.Close();
            conn_mindU.Close();
        }
    }
}