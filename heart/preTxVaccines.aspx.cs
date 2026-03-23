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
    public partial class preTxVaccines : System.Web.UI.Page
    {
        protected SqlConnection conn_max1;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request["process"] == "1")
            {
            	Response.Write("<script language=javascript>\n" +
            	"function doProcess(){\nlocation.replace('preTxVaccines.aspx?Status=" + Request["Status"] + "&sortBy=" + Request["sortBy"] + "');\n}\n" +
            	"</script>\n" +
            	"<body onLoad='javascript:doProcess();return false'>\n" +
            	"<p align=center><font face=arial size=2><b>Please wait...</b></font><br><br>\n" +
            	"<img src=/wait.gif></p>\n" +
            	"</body>");
            	return;
            }
            else if (Request["ex"] == "1") Response.ContentType = "application/vnd.ms-excel";
            String conn_maxStr=(String)Session["conn_max"],userId=(String)Session["user_id"],userJob,Status=Request["Status"],sortBy=Request["sortBy"];
            String mySql,sqlf="",sqlw="",sqli,MRN,status,oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            String rptTable = "##rpt_"+Session["user_id"]+"_"+DateTime.Now.Hour+"_"+DateTime.Now.Minute+"_"+DateTime.Now.Second+"_"+DateTime.Now.Millisecond;
            int patientId,cnt=0;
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
            
            Response.Write("<html><body bgcolor=white style='font:10pt Arial'><head><title>Heart Pre-Tx Vaccines</title></head>" +
            "<form action=preTxVaccines.aspx?process=1&sortBy=" + sortBy + " method=post>\n" +
            "<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td><b>Heart Pre-Tx Vaccines as of " + DateTime.Now + "</td>" +
            "<td width=30></td><td bgcolor=lightblue>Status:<select name=Status><option");
            if (Status == "Incomplete") Response.Write(" selected");
            Response.Write(" value=Incomplete>Incomplete<option");
            if (Status == "Complete") Response.Write(" selected");
            Response.Write(" value=Complete>Complete<option");
            if (Status == "Done") Response.Write(" selected");
            Response.Write(" value=Done>Done<option");
            if (Status == "All") Response.Write(" selected");
            Response.Write(" value=All>All</select>" +
            "<input type=submit value=Submit></td><td width=20</td><td><input type=button value=Print onclick='window.print();'></input></td>");
            if (Request["ex"] != "1") Response.Write("<td width=20></td><td><a href='preTxVaccines.aspx?Status=" + Request["Status"] + "&sortBy=" + Request["sortBy"] + "&ex=1'><font size=1 color=blue>Export to Excel</font></a></td>");
            
            Response.Write("</tr></table></form>\n");
            if (Status == "Incomplete")
            {
                sqlf = " LEFT JOIN HeartPreTxVaccines r ON d.PatientID = r.PatientID AND r.Status != 'Complete' AND r.Done = 0";
                sqlw = " AND NOT EXISTS (SELECT * FROM HeartPreTxVaccines r1 WHERE d.PatientID = r1.PatientID AND (r1.Status = 'Complete' OR r1.Done = 1))";
            }
            else if (Status == "Complete")
            {
                sqlf = " INNER JOIN HeartPreTxVaccines r ON d.PatientID = r.PatientID AND r.Status = 'Complete' AND r.Done = 0";
            }
            else if (Status == "Done")
            {
                sqlf = " INNER JOIN HeartPreTxVaccines r ON d.PatientID = r.PatientID AND r.Done = 1";
            }
            else if (Status == "All")
            {
                sqlf = " LEFT JOIN HeartPreTxVaccines r ON d.PatientID = r.PatientID";
            }
            sql = new SqlCommand("SELECT Name=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,d.HeartPatientStatus" +
            ",LastIDAppt=Cast('12/31/9999' as datetime),LastIDProv=Cast(null as varchar(50)),NextAppt=Cast('12/31/9999' as datetime),TDAP=isnull(r.TDAP,0),PCV13=isnull(r.PCV13,0),PPSV23=isnull(r.PPSV23,0)" +
            ",SHINGRIX1=isnull(r.SHINGRIX1,0),SHINGRIX2=isnull(r.SHINGRIX2,0),HAV1=isnull(r.HAV1,0),HAV2=isnull(r.HAV2,0),DDTW1=isnull(r.DDTW1,0),DDTW2=isnull(r.DDTW2,0),DDTW3=isnull(r.DDTW3,0)" +
            ",MMR1=isnull(r.MMR1,0),MMR2=isnull(r.MMR2,0),Heplisav1=isnull(r.Heplisav1,0),Heplisav2=isnull(r.Heplisav2,0),HPV1=isnull(r.HPV1,0),HPV2=isnull(r.HPV2,0),HPV3=isnull(r.HPV3,0),Done=isnull(r.Done,0),r.Status,r.Comment,r.Orders" +
            " INTO " + rptTable +
            " FROM PatientDemographic d" + sqlf +
            " WHERE d.HeartPatient = 1" + sqlw +
            " AND d.HeartPatientStatus in ('Active - Heart List','Status 7','Workup in Progress','Congenital/Workup in Progress','Destination Therapy/Workup in Progress')",conn_max);
            sql.ExecuteNonQuery();
            sql = new SqlCommand("SELECT * FROM " + rptTable,conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                sqlm = new SqlCommand("SELECT TOP 1 a.appt_start_dttm,pm.lname"+
                " FROM appt_sch a,dd_code d,appt_res ar,prov_alias_id pa,provider_master pm"+
                " WHERE a.pat_no = '" + rs["MRN"] + "'"+
                " AND a.rev_status = 'A'"+
                " AND a.appt_status in ('AR','COM')"+
                " AND a.appt_poc = d.code_value"+
                " AND d.attr_name = 'CAD-PV1-3.1'"+
                " AND upper(d.code_descr) = 'UWMC INFECTIOUS DISEASE'"+
                " AND a.appt_sch_seq = ar.appt_sch_seq"+
                " AND ar.res_seg_type = 'AIP'"+
                " AND ar.res_id = pa.id_value"+
                " AND pa.id_cd = 'EPIC_ID'"+
                " AND isnull(pa.deleted_flag,'N') = 'N'"+
                " AND pa.prov_cd = pm.prov_cd"+
                " ORDER BY a.appt_start_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read())
                {
                    sql = new SqlCommand("UPDATE " + rptTable + " SET LastIDAppt = '" + rsm[0] + "',LastIDProv = '" + function.sqlStr(rsm[1].ToString()) + "' WHERE PatientID = " + rs["PatientID"],conn_max1);
                    sql.ExecuteNonQuery();
                }
                rsm.Close();
                sqlm = new SqlCommand("SELECT TOP 1 a.appt_start_dttm" +
                " FROM appt_sch a,dd_code d" +
                " WHERE a.pat_no = '" + rs["MRN"] + "'" +
                " AND a.appt_start_dttm > getdate()" +
                " AND a.rev_status = 'A'" +
                " AND a.appt_status = 'SCH'" +
                " AND a.appt_poc = d.code_value" +
                " AND d.attr_name = 'CAD-PV1-3.1'" +
                " AND upper(d.code_descr) like 'UWMC CARDI%'" +
                " ORDER BY a.appt_start_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read())
                {
                    sql = new SqlCommand("UPDATE " + rptTable + " SET NextAppt = '" + rsm[0] + "' WHERE PatientID = " + rs["PatientID"],conn_max1);
                    sql.ExecuteNonQuery();
                }
                rsm.Close();
            }
            rs.Close();
            Response.Write("<form action=preTxVaccines.aspx?update=1&Status=" + Status + "&sortBy=" + sortBy + " method=post>\n");
            if (userJob == "Nurse") Response.Write("<input type=submit value=Save>&nbsp;&nbsp;&nbsp;&nbsp;");
            Response.Write("<TABLE BORDER=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n"+
            "<TR bgcolor=lightyellow valign=bottom><TD></TD><TD><B><a href='preTxVaccines.aspx?process=1&Status=" + Status + "&sortBy=Name'>Name</a></TD>" +
            "<TD ALIGN=CENTER><B>MRN</TD><TD><B><a href='preTxVaccines.aspx?process=1&Status=" + Status + "&sortBy=HeartPatientStatus,Name'>Patient Status<a></TD>"+
            "<TD ALIGN=CENTER NOWRAP><B><a href='preTxVaccines.aspx?process=1&Status=" + Status + "&sortBy=LastIDAppt'>Last ID Appt</a></TD><TD ALIGN=CENTER><B>Done</TD></TR>\n");
            if (Request["update"] == "1")
            {
                sql = new SqlCommand("SELECT * FROM " + rptTable + " ORDER BY " + sortBy,conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    patientId = (int)rs["PatientID"];
                    sqli = "INSERT INTO HeartPreTxVaccines (PatientID,TDAP,PCV13,PPSV23,SHINGRIX1,SHINGRIX2,HAV1,HAV2,DDTW1,DDTW2,DDTW3,MMR1,MMR2,Heplisav1,Heplisav2,HPV1,HPV2,HPV3,Done,Status,Comment,Orders) VALUES (" + patientId;
                    if (Request["TDAP" + patientId] == "on") sqli = sqli + ",1";
                    else sqli = sqli + ",0";
                    if (Request["PCV13" + patientId] == "on") sqli = sqli + ",1";
                    else sqli = sqli + ",0";
                    if (Request["PPSV23" + patientId] == "on") sqli = sqli + ",1";
                    else sqli = sqli + ",0";
                    if (Request["SHINGRIX1" + patientId] == "on") sqli = sqli + ",1";
                    else sqli = sqli + ",0";
                    if (Request["SHINGRIX2" + patientId] == "on") sqli = sqli + ",1";
                    else sqli = sqli + ",0";
                    if (Request["HAV1" + patientId] == "on") sqli = sqli + ",1";
                    else sqli = sqli + ",0";
                    if (Request["HAV2" + patientId] == "on") sqli = sqli + ",1";
                    else sqli = sqli + ",0";
                    if (Request["DDTW1" + patientId] == "on") sqli = sqli + ",1";
                    else sqli = sqli + ",0";
                    if (Request["DDTW2" + patientId] == "on") sqli = sqli + ",1";
                    else sqli = sqli + ",0";
                    if (Request["DDTW3" + patientId] == "on") sqli = sqli + ",1";
                    else sqli = sqli + ",0";
                    if (Request["MMR1" + patientId] == "on") sqli = sqli + ",1";
                    else sqli = sqli + ",0";
                    if (Request["MMR2" + patientId] == "on") sqli = sqli + ",1";
                    else sqli = sqli + ",0";
                    if (Request["Heplisav1" + patientId] == "on") sqli = sqli + ",1";
                    else sqli = sqli + ",0";
                    if (Request["Heplisav2" + patientId] == "on") sqli = sqli + ",1";
                    else sqli = sqli + ",0";
                    if (Request["HPV1" + patientId] == "on") sqli = sqli + ",1";
                    else sqli = sqli + ",0";
                    if (Request["HPV2" + patientId] == "on") sqli = sqli + ",1";
                    else sqli = sqli + ",0";
                    if (Request["HPV3" + patientId] == "on") sqli = sqli + ",1";
                    else sqli = sqli + ",0";
                    if (Request["done" + patientId] == "on") sqli = sqli + ",1";
                    else sqli = sqli + ",0";
                    sqli = sqli + ",'" + Request["status" + patientId] + "','','" + function.sqlStr(Request["order" + patientId]) + "')";
                    sql1 = new SqlCommand("DELETE FROM HeartPreTxVaccines WHERE PatientID = " + patientId, conn_max1);
                    sql1.ExecuteNonQuery();
                    sql1 = new SqlCommand(sqli, conn_max1);
                    sql1.ExecuteNonQuery();
                }
                rs.Close();
                Response.Redirect("preTxVaccines.aspx?process=1&Status=" + Status + "&sortBy=" + sortBy);
            }
            sql = new SqlCommand("SELECT * FROM " + rptTable + " ORDER BY " + sortBy,conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                MRN = (String)rs["MRN"];
                patientId = (int)rs["PatientID"];
                status = rs["Status"].ToString();
                ++cnt;
                Response.Write("<TR VALIGN=TOP bgcolor=" + bgColor + "><TD align=center>" + cnt + "</TD><TD>" + rs["Name"] + "</TD>" +
                "<TD><a target=_blank href=default.aspx?tab=infp&page=vbs/heart/ID/InfectiousDisease.asp&ID=" + patientId + "&MRN=" + MRN + ">" + MRN + "</a></TD>" +
                "<TD>" + rs["HeartPatientStatus"] + "</TD><TD nowrap align=center>");
                if (rs["LastIDAppt"].ToString() != "12/31/9999 12:00:00 AM") Response.Write(function.trimTime(rs["LastIDAppt"].ToString()) + " with " + rs["LastIDProv"] + "<BR>");
                Response.Write("<textarea style='font:8pt Arial' rows=3 cols=25 name=order" + patientId + ">" + rs["Orders"].ToString() + "</textarea></TD>" +
                "<TD ALIGN=CENTER><input type=checkbox name=Done" + patientId);
                if ((bool)rs["Done"]) Response.Write(" checked");
                Response.Write("></TD></TR>\n");
                if (bgColor == oddColor) bgColor = evnColor;
                else bgColor = oddColor;
            }
            rs.Close();
            Response.Write("</table>\n");
            if (userJob == "Nurse") Response.Write("<input type=submit value=Save>&nbsp;&nbsp;&nbsp;&nbsp;");
            Response.Write("</form></body></html>");
            sql = new SqlCommand("DROP TABLE " + rptTable,conn_max);
            sql.ExecuteNonQuery();
            conn_max.Close();
            conn_max1.Close();
            conn_mindU.Close();
        }
    }
}