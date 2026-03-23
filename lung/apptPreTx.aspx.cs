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
    public partial class apptPreTx : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String userJob,sortBy=Request["sortBy"],apptType=Request["apptType"],patientId=Request["ID"],done=Request["done"],doneBy,tmApptDt;
            String sqlt,sqld="",sqlu,mySql,selected,study,daysDue,max1Url=(String)Session["max1Url"],maxUrl="https://"+HttpContext.Current.Request.Url.Host.ToString(),conn_maxStr=(String)Session["conn_max"];
            int fupId,apptId,pId=0,cnt=0,doned;
            SqlConnection conn_max,conn_max1,conn_mind;
            SqlCommand sql,sql1;
            SqlDataReader rs=null,rs1=null;
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            conn_mind = new SqlConnection();
            conn_mind.ConnectionString = (String)Session["conn_mindU"];
            conn_mind.Open();
            userJob=function.GetEmployeeInfo("Job",(String)Session["user_id"],"lung",conn_maxStr);
            if (done == null) done = "0";
            if (sortBy == null) sortBy = "Due,Name";
            if (apptType == null || apptType.Length == 0) sqlt = " AND a.ApptType in ('Local Studies','UW Studies')";
            else sqlt = " AND a.ApptType = '" + apptType + "'";
            if (patientId != null && patientId.Length > 0) sqld = " AND f.PatientID = " + patientId;
            else sqld = " AND a.Done = " + done;
            
            mySql = "SELECT Name=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.City,d.State,f.PatientID,f.ReferralID,a.*" +
            ",s.Study,s.Other,f.DueDate,Due=DateAdd(month,isnull(s.FUDue,0),isnull(s.StudyDate,f.DueDate)),days=DateDiff(day,getdate(),DateAdd(month,isnull(s.FUDue,0),isnull(s.StudyDate,f.DueDate)))" +
            " FROM LungPreTxFup f,LungPreTxAppt a,LungAdditionalStudies s,PatientDemographic d" +
            " WHERE f.Reviewed = 1" +
            " AND f.Done = " + done +
            " AND f.FupID = a.FupID" + sqlt + sqld +
            " AND f.ReferralID = s.ReferralID" +
            " AND a.StudyID = s.StudyID" +
            " AND f.PatientID = d.PatientID" +
            " AND d.LungPatientStatus not like '%Died%'";
            
            if (apptType == null || apptType.Length == 0 || apptType == "Next Studies/Labs")
            {
                mySql = mySql + " UNION SELECT Name=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.City,d.State,f.PatientID,f.ReferralID,a.*" +
                ",Study='',Other='',f.DueDate,Due=f.DueDate,days=DateDiff(day,getdate(),f.DueDate)" +
                " FROM LungPreTxFup f,LungPreTxAppt a,PatientDemographic d" +
                " WHERE f.Reviewed = 1" +
                " AND f.Done = " + done +
                " AND f.FupID = a.FupID" + sqld +
                " AND a.ApptType = 'Next Studies/Labs'" +
                " AND f.PatientID = d.PatientID" +
                " AND d.LungPatientStatus not like '%Died%'";
            }
            mySql = mySql + " ORDER BY " + sortBy;
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>Lung Pre-Tx Appointments</title></head>\n" +
            "<form action='apptPreTx.aspx?sortBy="+sortBy+"&ID="+patientId+"' method=post>\n" +
            "<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td width=300><font size=3><b>Lung Pre-Tx Appointments</td><td bgcolor=lightblue>");
            if (patientId != null && patientId.Length > 0)
            {
                Response.Write("Status <select name=done><option value=0>Active<option value=1");
                if (done == "1") Response.Write(" selected");
                Response.Write(">Inactive</select>");
            }
            else
            {
                Response.Write("Type <select name=apptType><option value=>All</option>");
                if (apptType == "Local Studies") selected = "selected";
                else selected = "";
                Response.Write("<option " + selected + " value='Local Studies'>Local</option>");
                if (apptType == "UW Studies") selected = "selected";
                else selected = "";
                Response.Write("<option " + selected + " value='UW Studies'>UW</option>");
                if (apptType == "Next Studies/Labs") selected = "selected";
                else selected = "";
                Response.Write("<option " + selected + " value='Next Studies/Labs'>Next Sch</option></select>");
            }
            Response.Write("<input type=submit value=Submit></td>" +
            "<td width=50></td><td><input type=button value=Print onclick='window.print();'></input></td></tr></table></form>\n" +
            "<form action='apptPreTx.aspx?update=1&apptType="+apptType+"&sortBy="+sortBy+"&done="+done+"&ID="+patientId+"' method=post>\n");
            if (userJob == "Nurse")
            {
                Response.Write("<input type=submit value=Save>");
                if (Request["update"] == "1") Response.Write(" <font color=purple><b>Save Successful!</b></font>");
            }
            Response.Write("<TABLE BORDER=1 CELLPADDING=2 CELLSPACING=0 style='font:8pt Arial'>\n" +
            "<TR BGCOLOR=lightyellow><TD ALIGN=CENTER><B><a href='apptPreTx.aspx?apptType="+apptType+"&sortBy=Name,Due&done="+done+"&ID="+patientId+"'><u>Name</a></TD><TD ALIGN=CENTER><B>MRN</TD>" +
            "<TD ALIGN=CENTER><B>Studies/Labs</TD><TD ALIGN=CENTER><B>Type</TD><TD ALIGN=CENTER><B><a href='apptPreTx.aspx?apptType="+apptType+"&sortBy=Due,Name&done="+done+"&ID="+patientId+"'><u>Due</a></TD>" +
            "<TD ALIGN=CENTER><B>Telemed</TD><TD ALIGN=CENTER><B>Days</TD><TD ALIGN=CENTER><B>Comments</TD><td align=center width=40>Done</td><td align=center width=50>Letters</td></TR>");
            if (Request["update"] == "1")
            {
                doneBy = Session["user_id"] + " " + function.trimTime(DateTime.Now.ToString());
                sql = new SqlCommand(mySql,conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    apptId = (int)rs["ApptID"];
                    sqlu = "UPDATE LungPreTxAppt SET Comment = '" + function.sqlStr(Request["comment" + apptId]) + "'";
                    if (Request["done" + apptId] == "on")
                    {
                        sqlu = sqlu + ",Done = 1";
                        if (Request["oldDone" + apptId] != "1") sqlu = sqlu + ",DoneBy = '" + doneBy + "'";
                    }
                    else sqlu = sqlu + ",Done = 0";
                    sqlu = sqlu + " WHERE ApptID = " + apptId;
                    sql1 = new SqlCommand(sqlu,conn_max1);
                    sql1.ExecuteNonQuery();
                }
                rs.Close();
                sql = new SqlCommand("UPDATE LungPreTxFup SET Done = 1 WHERE NOT EXISTS (SELECT * FROM LungPreTxAppt WHERE LungPreTxFup.FupID = LungPreTxAppt.FupID AND LungPreTxAppt.ApptType != 'Next Studies' AND LungPreTxAppt.Done = 0)",conn_max);
                sql.ExecuteNonQuery();
                sql = new SqlCommand("UPDATE LungPreTxFup SET Done = 0 WHERE EXISTS (SELECT * FROM LungPreTxAppt WHERE LungPreTxFup.FupID = LungPreTxAppt.FupID AND LungPreTxAppt.ApptType != 'Next Studies' AND LungPreTxAppt.Done = 0)",conn_max);
                sql.ExecuteNonQuery();
            }
            sql = new SqlCommand(mySql,conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                fupId = (int)rs["FupID"];
                apptId = (int)rs["ApptID"];
                if ((String)rs["ApptType"] == "Next Studies/Labs")
                {
                    study = "";
                    if ((bool)rs["n6MWT"]) study = ", 6MWT";
                    if ((bool)rs["nSpiro"]) study = study + ", Spiro";
                    if ((bool)rs["nSpiroDLCO"]) study = study + ", Spiro/DLCO";
                    if ((bool)rs["nSputumCf"]) study = study + ", Sputum - Bacterial for CF, AFB, Fungal";
                    if ((bool)rs["nSputumCx"]) study = study + ", Sputum - Bacterial Non-CF, Fungal, AFB";
                    if ((bool)rs["nHLA"]) study = study + ", HLA";
                    if ((bool)rs["nVBG"]) study = study + ", VBG";
                    if ((bool)rs["nBMP"]) study = study + ", BMP";
                    if ((bool)rs["nCMP"]) study = study + ", CMP";
                    if ((bool)rs["nCBC"]) study = study + ", CBC";
                    if ((bool)rs["nVitD"]) study = study + ", Vitamin D";
                    if ((bool)rs["nHIV"]) study = study + ", HIV";
                    if ((bool)rs["nHCV"]) study = study + ", HCV";
                    if ((bool)rs["nSyphilis"]) study = study + ", Syphilis";
                    if ((bool)rs["nUrinalysis"]) study = study + ", Urinalysis";
                    if ((bool)rs["nHBVPCR"]) study = study + ", HBV PCR";
                    if ((bool)rs["nHBVsAb"]) study = study + ", HBV sAb";
                    if ((bool)rs["nHCVPCR"]) study = study + ", HCV PCR";
                    if (study.Length > 0) study = study.Substring(2);
                    sql1 = new SqlCommand("SELECT s.Study,s.Other" +
                    " FROM LungPreTxFup f,LungPreTxAppt a,LungAdditionalStudies s" +
                    " WHERE f.FupID = " + fupId +
                    " AND f.FupID = a.FupID" + sqld +
                    " AND a.ApptType = 'Next Studies'" +
                    " AND f.ReferralID = s.ReferralID" +
                    " AND a.StudyID = s.StudyID" +
                    " ORDER BY Replace(s.Study,'Other','zzOther')",conn_max1);
                    rs1 = sql1.ExecuteReader();
                    while (rs1.Read())
                    {
                        if (study.Length > 0) study = study + ", ";
                        if ((String)rs1["Study"] == "Other") study = study + rs1["Other"].ToString();
                        else study = study + (String)rs1["Study"];
                    }
                    rs1.Close();
                    apptType = "Next Sch";
                }
                else
                {
                    if ((String)rs["Study"] == "Other") study = rs["Other"].ToString();
                    else study = (String)rs["Study"];                
                    if ((String)rs["ApptType"] == "Local Studies") apptType = "Local";
                    else apptType = "UW";
                }
                if ((int)rs["days"] < 0) daysDue = "<font color=red>" + -(int)rs["days"] + " overdue";
                else daysDue = "<font color=purple>" + rs["days"] + " due";
                Response.Write("<tr>");
                if (pId != (int)rs["PatientID"]) Response.Write("<TD ALIGN=CENTER>" + rs["Name"] + "<br>" + rs["City"] + ", " + rs["State"] + "</TD><TD><a target=_blank href=" + maxUrl + "/lung/default.aspx?tab=pretx&MRN=" + rs["MRN"] + "&page=vbs/lung/pre-tx/studies.asp&ID=" + rs["PatientID"] + "&Referral=" + rs["ReferralID"] + ">" + rs["MRN"] + "</a></TD>");
                else Response.Write("<TD colspan=2></TD>");
                tmApptDt = "";
                sql1 = new SqlCommand("SELECT convert(varchar,a.appt_start_dttm,101)" +
                " FROM appt_sch a,dd_code d" +
                " WHERE a.pat_no = '" + rs["MRN"] + "'" +
                " AND a.rev_status = 'A'" +
                " AND a.appt_status = 'SCH'" +
                " AND a.appt_start_dttm >= getdate()" +
                " AND a.appt_poc = d.code_value" +
                " AND d.attr_name = 'CAD-PV1-3.1'" +
                " AND upper(d.code_descr) = 'LUNG PRE TRANSPLANT'" +
                " AND a.appt_reason = '9020'"+
                " ORDER BY a.appt_start_dttm", conn_mind);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read()) tmApptDt = (String)rs1[0];
                else
                {
                    rs1.Close();
                    sql1 = new SqlCommand("SELECT convert(varchar,a.appt_start_dttm,101)" +
                    " FROM appt_sch a,dd_code d" +
                    " WHERE a.pat_no = '" + rs["MRN"] + "'" +
                    " AND a.rev_status = 'A'" +
                    " AND a.appt_status = 'COM'" +
                    " AND a.appt_poc = d.code_value" +
                    " AND d.attr_name = 'CAD-PV1-3.1'" +
                    " AND upper(d.code_descr) = 'LUNG PRE TRANSPLANT'" +
                    " AND a.appt_reason = '9020'"+
                    " ORDER BY a.appt_start_dttm desc", conn_mind);
                    rs1 = sql1.ExecuteReader();
                    if (rs1.Read()) tmApptDt = (String)rs1[0];
                }
                rs1.Close();
                Response.Write("<TD>" + study + "</TD><TD ALIGN=CENTER nowrap>" + apptType + "</TD><TD ALIGN=CENTER>" + String.Format("{0:MM/dd/yyyy}",rs["Due"]) + "</TD><TD ALIGN=CENTER>" + tmApptDt + "</TD><TD ALIGN=CENTER>" + daysDue + "</TD>" +
                "<TD><textarea style='font:8pt Arial' rows=2 cols=40 name=comment" + apptId + ">" + rs["Comment"].ToString() + "</textarea></TD>" +
                "<td align=center nowrap><input type=checkbox name=done" + apptId);
                doned = 0;
                doneBy = "";
                if ((bool)rs["Done"])
                {
                    Response.Write(" checked");
                    doned = 1;
                    if (rs["DoneBy"].ToString().Length > 0) doneBy = "<br>" + rs["DoneBy"];
                }
                Response.Write("><input type=hidden name=oldDone" + apptId + " value='" + doned + "'>" + doneBy + "</td>");
                if (pId != (int)rs["PatientID"]) Response.Write("<td align=center><a target=_blank style='text-decoration:none' href=" + max1Url + "/vbs/lung/reports/patSelect.asp?ID=" + rs["PatientID"] + "&fupId=" + fupId + ">Letters</a></td></tr>\n");
                else Response.Write("<td></td></tr>\n");
            	pId = (int)rs["PatientID"];
                ++cnt;
            }
            rs.Close();
            Response.Write("</table>");
            if (cnt == 0) Response.Write("<br><font color=purple><b>No Records</b></font><br>\n");
            if (userJob == "Nurse") Response.Write("<input type=submit value=Save>");
            Response.Write("</form></body></html>");
            conn_max.Close();
            conn_max1.Close();
            conn_mind.Close();
        }
    }
}