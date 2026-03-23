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
    public partial class heartMMRVZV : System.Web.UI.Page
    {
        protected String MRN,patientId;
        protected SqlConnection conn_max1;
        protected SqlConnection conn_mindU;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request["process"] == "1")
            {
            	Response.Write("<script language=javascript>\n" +
            	"function doProcess(){\nlocation.replace('heartMMRVZV.aspx?Status=" + Request["Status"] + "');\n}\n" +
            	"</script>\n" +
            	"<body onLoad='javascript:doProcess();return false'>\n" +
            	"<p align=center><font face=arial size=2 color=purple><b>Please wait...</b></font><br><br>\n" +
            	"<img src=/wait.gif></p>\n" +
            	"</body>");
            	return;
            }
            String conn_maxStr=(String)Session["conn_max"],userId=(String)Session["user_id"],maxUrl="https://"+HttpContext.Current.Request.Url.Host.ToString();
            String userJob,maxSql,sqlw="",Status=Request["Status"],pStatus="",mmrvzv,mmrbst,unit,attending,oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            int done;
            SqlConnection conn_max;
            SqlCommand sql,sql1;
            SqlDataReader rs=null,rs1=null;            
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
            
            sql = new SqlCommand("SELECT d.PatientID" +
            " FROM PatientDemographic d" +
            " WHERE d.HeartPatient = 1" +
            " AND Len(d.HeartPatientStatus) > 0 AND d.HeartPatientStatus not like '%Died%' AND d.HeartPatientStatus not like '%Post%' AND d.HeartPatientStatus not like '%Withdrew%'" +
            " AND NOT EXISTS (SELECT * FROM listMMRVZV r WHERE d.PatientID = r.PatientID)",conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                sql1 = new SqlCommand("INSERT INTO listMMRVZV VALUES (" + rs["PatientID"] + ",null,0)",conn_max1);
                sql1.ExecuteNonQuery();
            }
            rs.Close();
            Response.Write("<html><body bgcolor=white><head><title>Heart MMR VZV Report</title></head>\n"+
            "<form action=heartMMRVZV.aspx?process=1 method=post>\n" +
            "<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td><b>Patients with Negative MMR VZV as of " + DateTime.Now + "</td>" +
            "<td width=30></td><td bgcolor=lightblue>Status:<select name=Status><option value=''></option><option");
            if (Status == "Workup") Response.Write(" selected");
            Response.Write(" value=Workup>Workup<option");
            if (Status == "Active") Response.Write(" selected");
            Response.Write(" value=Active>Active<option");
            if (Status == "DT") Response.Write(" selected");
            Response.Write(" value=DT>DT<option");
            if (Status == "Done") Response.Write(" selected");
            Response.Write(" value=Done>Done</select>" +
            "<input type=submit value=Submit></td><td width=50></td><td><input type=button value=Print onclick='window.print();'></input></td></tr></table></form>\n");

            if (Status == "Active") sqlw = " AND d.HeartPatientStatus in ('Active - Heart List','Status 7') AND r.Done = 0";
            else if (Status == "Workup") sqlw = " AND d.HeartPatientStatus like '%Workup in%' AND r.Done = 0";
            else if (Status == "DT") sqlw = " AND d.HeartPatientStatus like '%Destination Therapy%' AND r.Done = 0";
            else if (Status == "Done") sqlw = " AND Len(d.HeartPatientStatus) > 0 AND d.HeartPatientStatus not like '%Died%' AND d.HeartPatientStatus not like '%Post%' AND d.HeartPatientStatus not like '%Withdrew%' AND r.Done = 1";
            else sqlw = " AND Len(d.HeartPatientStatus) > 0 AND d.HeartPatientStatus not like '%Died%' AND d.HeartPatientStatus not like '%Post%' AND d.HeartPatientStatus not like '%Withdrew%' AND r.Done = 0";
            
            Response.Write("<form action='heartMMRVZV.aspx?update=1&Status=" + Status + "' method=post>\n");
            if (userJob == "Nurse") Response.Write("<input type=submit value=Save>");
            Response.Write("<TABLE BORDER=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n"+
            "<TR bgcolor=lightyellow><TD ALIGN=CENTER><B>Name</TD><TD ALIGN=CENTER><B>MRN</TD><TD ALIGN=CENTER><B>Status</TD><TD ALIGN=CENTER><B>Unit</TD><TD ALIGN=CENTER><B>Attending</TD><TD ALIGN=CENTER><B>MMR VZV</TD>" +
            "<TD ALIGN=CENTER><B>MMR Booster</TD><TD ALIGN=CENTER><B>Next RHC Appt</TD><TD ALIGN=CENTER><B>Next ID Appt</TD><TD ALIGN=CENTER><B>Comment</TD><TD ALIGN=CENTER><B>Done</TD></TR>\n");

            maxSql = "SELECT distinct Name=d.LastName + ', ' + d.FirstName + ' ' + isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,d.HeartPatientStatus,r.Comment,r.Done" +
            " FROM PatientDemographic d,listMMRVZV r" +
            " WHERE d.HeartPatient = 1" +
            " AND d.PatientID = r.PatientID " + sqlw +
            " ORDER BY d.HeartPatientStatus desc,Name";
            if (Request["update"] == "1")
            {
                sql = new SqlCommand(maxSql,conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    patientId = rs["PatientID"].ToString();
                    if (Request["comment"+patientId] != null || Request["done"+patientId] != null)
                    {
                        sql1 = new SqlCommand("DELETE FROM listMMRVZV WHERE PatientID = " + patientId,conn_max1);
                        sql1.ExecuteNonQuery();
                        if (Request["done"+patientId] == "on") done = 1;
                        else done = 0;
                        sql1 = new SqlCommand("INSERT INTO listMMRVZV VALUES (" + patientId + ",'" + function.sqlStr(Request["comment"+patientId]) + "'," + done + ")",conn_max1);
                        sql1.ExecuteNonQuery();
                    }
                }
                rs.Close();
                Response.Redirect("heartMMRVZV.aspx?process=1&Status=" + Status);
            }
            sql = new SqlCommand(maxSql,conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                MRN = (String)rs["MRN"];
                patientId = rs["PatientID"].ToString();
                mmrvzv = getLabs();
                if (mmrvzv.Length > 0)
                {
                    sqlm = new SqlCommand("SELECT trim(t.unit_cd)" +
                    " FROM sv_ip i,sv s,transfer t" +
                    " WHERE i.pat_no = '" + MRN + "'" +
                    " AND isnull(i.disch_dt,'') = ''" +
                    " AND i.pat_no = s.pat_no" +
                    " AND i.sv_seq = s.sv_seq" +
                    " AND s.pat_no = t.pat_no" +
                    " AND s.sv_seq = t.sv_seq" +
                    " AND isnull(t.eff_thru_dttm,'') = ''" +
                    " AND t.last_trans = 'y'", conn_mindU);
                    rsm = sqlm.ExecuteReader();
                    if (rsm.Read()) unit = (String)rsm[0];
                    else unit = "&nbsp;";
                    rsm.Close();
                    sql1 = new SqlCommand("SELECT ph.LName" +
                    " FROM Providers pr,Physicians ph" +
                    " WHERE pr.PatientID = " + patientId +
                    " AND pr.Attending = 1" +
                    " AND pr.Inactive = 0" +
                    " AND pr.PhysicianID = ph.PhysicianID" +
                    " ORDER BY ph.LName", conn_max1);
                    rs1 = sql1.ExecuteReader();
                    if (rs1.Read()) attending = (String)rs1[0];
                    else attending = "&nbsp;";
                    rs1.Close();
                    sql1 = new SqlCommand("SELECT ImmunizDt,ImmunizDose" +
                    " FROM Immuniz" +
                    " WHERE MRN = '" + MRN + "'" +
                    " AND (Immuniz like '%MMR%' Or Immuniz like '%measles/mumps/rubella%')" +
                    " ORDER BY ImmunizDt desc,ImmunizDose desc", conn_max1);
                    rs1 = sql1.ExecuteReader();
                    if (rs1.Read())
                    {
                        mmrbst = function.trimTime(rs1[0].ToString());
                        if (rs1[1].ToString().Length > 0) mmrbst = mmrbst + ": " + rs1[1];
                    }
                    else mmrbst = "&nbsp;";
                    rs1.Close();
                    if (pStatus != "Active - Heart List" && (String)rs["HeartPatientStatus"] == "Active - Heart List") Response.Write("<TR bgcolor=lightyellow><TD ALIGN=CENTER colspan=11><B>Active</TD></TR>\n");
                    Response.Write("<TR VALIGN=TOP bgcolor="+bgColor+"><TD>" + rs["Name"] + "</TD>"+
                    "<TD><a target=_blank href="+maxUrl+"/heart/default.aspx?tab=demog&page=vbs/heart/patient/demographic.asp&ID="+patientId+"&MRN="+MRN+">"+MRN+"</a></TD>"+
                    "<TD>" + rs["HeartPatientStatus"] + "</TD>"+
                    "<TD>" + unit + "</TD>"+
                    "<TD>" + attending + "</TD>"+
                    "<TD>" + mmrvzv + "</TD>"+
                    "<TD>" + mmrbst + "</TD>"+
                    "<TD>" + getAppt("UWMC CARDI%") + "</TD>"+
                    "<TD>" + getAppt("UWMC INFECTIOUS DISEASE") + "</TD>"+
                    "<TD><textarea style='font:8pt Arial' rows=3 cols=50 name=comment" + patientId + ">" + rs["Comment"].ToString() + "</textarea></TD>"+
                    "<TD ALIGN=CENTER><input type=checkbox name=Done" + patientId);
                    if ((bool)rs["Done"]) Response.Write(" checked");
                    Response.Write("></TD></TR>\n");
            	    if (bgColor == oddColor) bgColor = evnColor;
            	    else bgColor = oddColor;
            	    pStatus = (String)rs["HeartPatientStatus"];
            	}
            }
            rs.Close();
            Response.Write("</table>\n");
            if (userJob == "Nurse") Response.Write("<input type=submit value=Save>\n");
            Response.Write("</form></body></html>");
            conn_max.Close();
            conn_max1.Close();
            conn_mindU.Close();
        }
        
        protected String getLabs()
        {
            String labs,lab;
            labs = getLab("MPISR");
            if (labs.Length > 0) labs = labs + "<br>";
            lab = getLab("RBISR");
            if (lab.Length > 0) labs = labs + lab + "<br>";
            lab = getLab("RUAS");
            if (lab.Length > 0) labs = labs + lab + "<br>";
            labs = labs + getLab("VZS");
            return labs;
        }

        protected String getLab(String mcode)
        {
            String result="";
            SqlCommand sql1 = new SqlCommand("SELECT *"+
            " FROM heartCE"+
            " WHERE PatientID = "+patientId+
            " AND Event = '"+mcode+"'"+
            " ORDER BY EventDt desc", conn_max1);
            SqlDataReader rs1 = sql1.ExecuteReader();
            if (rs1.Read())
            {
                if (rs1["EventVal"].ToString().ToLower().IndexOf("negative") > -1 || rs1["EventVal"].ToString().ToLower().IndexOf("nonreactive") > -1)
                {
                    result = "<b>" + rs1["EventDt"] + ": " + rs1["EventDesc"] + " -</b> " + rs1["EventVal"];
                }
            }
            rs1.Close();
            return result;
        }
        
        protected String getAppt(String dept)
        {
            String appt="&nbsp;";
            SqlCommand sqlm = new SqlCommand("SELECT a.appt_start_dttm" +
            " FROM appt_sch a,dd_code d" +
            " WHERE a.pat_no = '" + MRN + "'" +
            " AND a.appt_start_dttm > getdate()" +
            " AND a.rev_status = 'A'" +
            " AND a.appt_status = 'SCH'" +
            " AND a.appt_poc = d.code_value" +
            " AND d.attr_name = 'CAD-PV1-3.1'" +
            " AND upper(d.code_descr) like '" + dept + "'" +
            " ORDER BY a.appt_start_dttm", conn_mindU);
            SqlDataReader rsm = sqlm.ExecuteReader();
            if (rsm.Read()) appt = rsm[0].ToString();
            rsm.Close();
            return appt;
        }
    }
}