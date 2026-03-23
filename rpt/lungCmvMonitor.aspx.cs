using System;
using System.Collections;
using System.Collections.Generic;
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

namespace TxEpic.max.rpt
{
    public partial class lungCmvMonitor : System.Web.UI.Page
    {
        public DateTime dt { get; set; }
        public String val { get; set; }
        
        protected void Page_Load(object sender, EventArgs e)
        {
            String conn_maxStr=(String)Session["conn_max"],userId=(String)Session["user_id"],userJob,begDt,endDt,mySql,MRN,patientId,oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            DateTime stopDt=DateTime.Now;
            SqlConnection conn_max,conn_max1;
            SqlCommand sql,sql1;
            SqlDataReader rs=null;
            SqlConnection conn_mindU,conn_mindH;
            
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            conn_mindU = new SqlConnection();
            conn_mindU.ConnectionString = (String)Session["conn_mindU"];
            conn_mindU.Open();
            conn_mindH = new SqlConnection();
            conn_mindH.ConnectionString = (String)Session["conn_mindH"];
            conn_mindH.Open();
            function.LogAccess(userId,"lung",Request.ServerVariables["PATH_INFO"],null,null,conn_maxStr);
            userJob = function.GetEmployeeInfo("Job",userId,"lung",conn_maxStr);
            
            if (Request["begDt"].Trim().Length == 0 || Request["endDt"].Trim().Length == 0)
            {
                Response.Write("<P><FONT COLOR=RED>Must enter Tx Date range.");
                return;
            }
            begDt = Request["begDt"];
            endDt = Request["endDt"];
            Response.Write("<html><body bgcolor=white style='font:8pt Arial'><head><title>Lung CMV Monitoring Report</title></head>"+
            "<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td width=200><b>Lung CMV Monitoring</td>" +
            "<td width=300><b>Tx Date: " + begDt + " to " + endDt + "</td>" +
            "<td><input type=button value=Print onclick='window.print();'></input></td></tr></table>\n" +
            "<form action='lungCmvMonitor.aspx?update=1&begDt=" + begDt + "&endDt=" + endDt + "' method=post>\n");
            if (userJob == "Nurse") Response.Write("<input type=submit value=Save>");
            Response.Write("<TABLE BORDER=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n"+
            "<TR bgcolor=lightyellow><TD colspan=6></TD><TD colspan=3 align=center><B>CMV Monitoring Post Cessation of Valganciclovir</TD><TD></TD></TR>\n"+
            "<TR bgcolor=lightyellow valign=bottom><TD><B>Name</TD><TD ALIGN=CENTER><B>MRN</TD><TD ALIGN=CENTER><B>Tx Date</TD><TD ALIGN=CENTER><B>CMV Donor</TD>"+
            "<TD ALIGN=CENTER><B>CMV Recipient</TD><TD ALIGN=CENTER><B>Valganciclovir<br>Stopped</TD><TD ALIGN=CENTER><B>Q wk 1st mo.</TD><TD ALIGN=CENTER><B>Q 2 wks 2nd and 3rd mos.</TD><TD ALIGN=CENTER><B>Q mo. rem. 1st yr.</TD><TD ALIGN=CENTER><B>Comments</TD></TR>\n");

            mySql = "SELECT Name=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,r.Comment,i.StopDate,w.ReferralID,t.*"+
            " FROM PatientDemographic d left join LungCmvMonitorRpt r ON d.PatientID = r.PatientID,Immunosup i,WorkupLung w,LungTransplants t"+
            " WHERE d.LungPatient = 1"+
            " AND d.LastName not in ('Doe','Zztest')"+
            " AND d.PatientID = i.PatientID"+
            " AND i.Immuno = 'Valgancyclovir'"+
            " AND i.StopDate is not null"+
            " AND i.StopDate = (SELECT MAX(i1.StopDate) FROM Immunosup i1 WHERE i.PatientID = i1.PatientID AND i.Immuno = i1.Immuno)"+
            " AND i.PatientID = w.PatientID"+
            " AND NOT EXISTS (SELECT * FROM LungAttendings a WHERE w.SurgeonUPIN = a.UPIN AND a.VA = 1 AND a.Inactive = 0)"+
            " AND w.ReferralID = t.ReferralID"+
            " AND t.TxDate between '" + begDt + " 00:00:00' and '" + endDt + " 23:59:59'"+
            " ORDER BY t.TxDate,Name";
            
            if (Request["update"] == "1")
            {
                sql = new SqlCommand(mySql,conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    patientId = rs["PatientID"].ToString();
                    sql1 = new SqlCommand("DELETE FROM LungCmvMonitorRpt WHERE PatientID = " + patientId,conn_max1);
                    sql1.ExecuteNonQuery();
                    sql1 = new SqlCommand("INSERT INTO LungCmvMonitorRpt VALUES (" + patientId + ",'" + function.sqlStr(Request["comment"+patientId]) + "')",conn_max1);
                    sql1.ExecuteNonQuery();
                }
                rs.Close();
            }
            sql = new SqlCommand(mySql,conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                MRN = (String)rs["MRN"];
                patientId = rs["PatientID"].ToString();
                stopDt = (DateTime)rs["StopDate"];
                Response.Write("<TR VALIGN=TOP bgcolor="+bgColor+"><TD>" + rs["Name"] + "</TD>"+
                "<TD ALIGN=CENTER><a target=_blank href=/lung/default.aspx?tab=labs&page=labs.aspx&ID=" + rs["PatientID"] + "&MRN=" + MRN + "&app=lung>" + MRN + "</a></TD>"+
                "<TD ALIGN=CENTER>" + function.trim12AM(rs["TxDate"].ToString()) + "</TD>"+
                "<TD ALIGN=CENTER>" + rs["LCMV"] + "&nbsp;</TD>"+
                "<TD ALIGN=CENTER>" + function.GetLabCMV(MRN,patientId,conn_mindU,conn_mindH,conn_max1) + "</TD>"+
                "<TD ALIGN=CENTER>" + function.trim12AM(stopDt.ToString()) + "</TD>"+
                "<TD ALIGN=CENTER>" + getCMVPCR(MRN,patientId,stopDt,stopDt.AddMonths(1).AddDays(-1),conn_mindU,conn_mindH,conn_max1) + "&nbsp;</TD>"+
                "<TD ALIGN=CENTER>" + getCMVPCR(MRN,patientId,stopDt.AddMonths(1),stopDt.AddMonths(3).AddDays(-1),conn_mindU,conn_mindH,conn_max1) + "&nbsp;</TD>"+
                "<TD ALIGN=CENTER>" + getCMVPCR(MRN,patientId,stopDt.AddMonths(3),stopDt.AddMonths(12).AddDays(-1),conn_mindU,conn_mindH,conn_max1) + "&nbsp;</TD>"+
                "<TD><textarea style='font:8pt Arial' rows=3 cols=25 name=comment" + patientId + ">" + rs["Comment"].ToString() + "</textarea></TD></TR>\n");
            	if (bgColor == oddColor) bgColor = evnColor;
            	else bgColor = oddColor;            
            }
            rs.Close();
            Response.Write("</table>\n");
            if (userJob == "Nurse") Response.Write("<input type=submit value=Save>");
            Response.Write("</form></body></html>");
            conn_max.Close();
            conn_max1.Close();
            conn_mindU.Close();
            conn_mindH.Close();
        }
        
        protected string getCMVPCR(String MRN, String patientId, DateTime dtBeg, DateTime dtEnd, SqlConnection conn_mindU, SqlConnection conn_mindH, SqlConnection conn_max1)
        {
            String mySql,begDt=function.trim12AM(dtBeg.ToString())+" 00:00:00",endDt=function.trim12AM(dtEnd.ToString())+" 23:59:59",result="",cmvs="";
            int cnt = 0;
            List<lungCmvMonitor> labs = new List<lungCmvMonitor>();
            
            mySql = "SELECT distinct b.collect_dttm,r.result,resultTxt=trim(isnull(t.lab_result_txt,''))"+
            " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r"+
            " LEFT JOIN lab_result_txt t"+
            " ON r.pat_no = t.pat_no"+
            " AND r.lab_result_seq = t.lab_result_seq"+
            " AND t.lab_result_txt_order = 0"+
            " AND t.note_no = 0,"+
            " mcode m"+
            " WHERE i1.id = '" + MRN + "'"+
            " AND i1.ent_id = i2.ent_id"+
            " AND i2.id = b.pat_no"+
            " AND b.result_status not in ('P','X')"+
            " AND b.collect_dttm between '" + begDt + "' and '" + endDt + "'"+
            " AND b.pat_no = r.pat_no"+
            " AND b.lab_batt_seq = r.lab_batt_seq"+
            " AND r.test_mcode_seq = m.mcode_seq"+
            " AND m.mcode in ('CMVQNR','CMQNR')"+
            " ORDER BY b.collect_dttm";
            SqlCommand sqlm = new SqlCommand(mySql, conn_mindU);
            SqlDataReader rsm = sqlm.ExecuteReader();
            while (rsm.Read())
            {
                result = "";
                if (rsm["result"].ToString().Length > 0) result = rsm["result"].ToString();
                else if (rsm["resultTxt"].ToString().Length > 0) result = (String)rsm["resultTxt"];
                if (result.Length > 0) labs.Add(new lungCmvMonitor { dt = (DateTime)rsm["collect_dttm"], val = result });
            }
            rsm.Close();
            
            sqlm = new SqlCommand(mySql, conn_mindH);
            rsm = sqlm.ExecuteReader();
            while (rsm.Read())
            {
                result = "";
                if (rsm["result"].ToString().Length > 0) result = rsm["result"].ToString();
                else if (rsm["resultTxt"].ToString().Length > 0) result = (String)rsm["resultTxt"];
                if (result.Length > 0) labs.Add(new lungCmvMonitor { dt = (DateTime)rsm["collect_dttm"], val = result });
            }
            rsm.Close();
            
            SqlCommand sql1 = new SqlCommand("SELECT DISTINCT LabDate,LabValue" +
            " FROM LabValues" +
            " WHERE PatientID = " + patientId +
            " AND LabDate between '" + begDt + "' and '" + endDt + "'" +
            " AND LabNum = '42'" +
            " AND Len(LabValue) > 0" +
            " ORDER BY LabDate", conn_max1);
            SqlDataReader rs1 = sql1.ExecuteReader();
            while (rs1.Read()) labs.Add(new lungCmvMonitor { dt = (DateTime)rs1["LabDate"], val = rs1["LabValue"].ToString().Trim() });
            rs1.Close();
            labs.Sort(delegate(lungCmvMonitor p1, lungCmvMonitor p2) { return p1.dt.CompareTo(p2.dt); });
            foreach (var lab in labs)
            {
                ++cnt;
                cmvs = cmvs + "<br>" + function.trim12AM(lab.dt.ToString()) + " (" + lab.val + ")";            
            }
            if (cmvs.Length > 0) cmvs = cnt + cmvs;
            return cmvs;
        }        
    }
}