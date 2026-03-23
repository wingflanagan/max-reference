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
    public partial class trfList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String sqld="",sqlr,sqls,ordBy,lastVisit,nextAppt,oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            String conn_maxStr=(String)Session["conn_max"],userJob=function.GetEmployeeInfo("Job",(String)Session["user_id"],"lung",conn_maxStr);
            bool dones=false,readyHdr=false,notReadyHdr=false;
            int patientId,tiediId,formYr;
            SqlCommand sql,sql1;
            SqlDataReader rs=null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            SqlCommand sqlm;
            SqlDataReader rsm = null;
            SqlConnection conn_mind = new SqlConnection();
            conn_mind.ConnectionString = (String)Session["conn_mindU"];
            conn_mind.Open();
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>Tiedi Transplant Recipient Follow-up</title></head>\n" +
            "<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td nowrap><b>Tiedi Transplant Recipient Follow-up</td><td width=40></td><td>");
            if (Request["dones"] == null)
            {
                Response.Write("<form action=trfList.aspx?dones=1 method=post><input type=submit value='Show Dones' style='font:8pt Arial'></form>");
                sqld = " AND l.Done = 0";
            }
            else
            {
                Response.Write("<form action=trfList.aspx method=post><input type=submit value='Hide Dones' style='font:8pt Arial'></form>");
                dones = true;
            }
            Response.Write("</td><td width=40></td><td><input type=button value=Print onclick='window.print();' style='font:8pt Arial'></input></td></tr></table>\n" +
            "<form action=trfList.aspx?update=1");
            if (dones) Response.Write("&dones=1");
            Response.Write(" method=post>\n");
            if (userJob == "Nurse") Response.Write("<input type=submit value=Save style='font:8pt Arial'>\n");
            Response.Write("<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n");
            if (Request["ordBy"] == null) ordBy = "Ready desc,DeadlineDt,PatientName,TiediID";
            else ordBy = Request["ordBy"];
            
            sqlr = "SELECT l.*,t.ReferralID,MRN='U'+Replace(d.HospitalNum,'-',''),PatientName=d.LastName+', '+d.FirstName+' '+d.MiddleName" +
            " FROM LungTiediList l,LungTransplants t,PatientDemographic d" +
            " WHERE l.PatientID = t.PatientID" + sqld +
            " AND l.TxDate = t.TxDate" +
            " AND t.PatientID = d.PatientID" +
            " ORDER BY " + ordBy;
            if (Request["update"] == "1")
            {
                sql = new SqlCommand(sqlr,conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    tiediId = (int)rs["TiediID"];
                    sqls = "Comment = '" + function.sqlStr(Request["comment"+tiediId]) + "'";
                    if (Request["ready"+tiediId] == "on") sqls = sqls + ",Ready = 1";
                    else sqls = sqls + ",Ready = 0";
                    if (Request["mdReady"+tiediId] == "on") sqls = sqls + ",MDReady = 1";
                    else sqls = sqls + ",MDReady = 0";
                    if (Request["done"+tiediId] == "on") sqls = sqls + ",Done = 1";
                    else sqls = sqls + ",Done = 0";

                    sql1 = new SqlCommand("UPDATE LungTiediList SET " + sqls + " WHERE TiediID = " + tiediId,conn_max1);
                    sql1.ExecuteNonQuery();
                    if (dones && Request["purge"+tiediId] == "on")
                    {
                        sql1 = new SqlCommand("DELETE FROM LungTiediList WHERE TiediID = " + tiediId,conn_max1);
                        sql1.ExecuteNonQuery();
                    }
                }
                rs.Close();
            }            
            sql = new SqlCommand(sqlr,conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                tiediId = (int)rs["TiediID"];
                patientId = (int)rs["PatientID"];
                formYr = Convert.ToDateTime(rs["DeadlineDt"].ToString()).AddMonths(-1).Year;
                if ((bool)rs["Ready"] && !readyHdr)
                {
                    Response.Write("<tr bgcolor=yellow>");
                    hdr(dones);
                    readyHdr = true;
                }
                else if (!(bool)rs["Ready"] && !notReadyHdr)
                {
                    Response.Write("<tr bgcolor=lightgrey>");
                    hdr(dones);
                    notReadyHdr = true;
                }
                sqlm = new SqlCommand("SELECT max(sv_dt)" +
                " FROM sv" +
                " WHERE pat_no = '" + rs["MRN"] + "'" +
                " AND clinic_cd in ('034','041','406','554','555')", conn_mind);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read()) lastVisit = String.Format("{0:MM/dd/yyyy}",rsm[0]);
                else lastVisit = "";
                rsm.Close();
                sqlm = new SqlCommand("SELECT min(appt_start_dttm)" +
                " FROM appt_sch" +
                " WHERE pat_no = '" + rs["MRN"] + "'" +
                " AND rev_status = 'A'" +
                " AND appt_status = 'SCH'" +
                " AND appt_start_dttm > getdate()" +
                " AND appt_poc in ('034','041','406','554','555')", conn_mind);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read()) nextAppt = String.Format("{0:MM/dd/yyyy}",rsm[0]);
                else nextAppt = "";
                rsm.Close();
                Response.Write("<tr bgcolor=" + bgColor + " valign=top>" +
                "<td align=center>" + rs["PatientName"] + "<input type=hidden name=patientId" + tiediId + " value=" + patientId + "></td>" +
                "<td align=center><a target=_blank href=/lung/default.aspx?tab=tieforms&MRN=" + rs["MRN"] + "&page=vbs/lung/patient/unosTiedi.asp&ID=" + patientId + ">" + rs["MRN"] + "</a></td>" +
                "<td align=center>" + String.Format("{0:MM/dd/yyyy}",rs["TxDate"]) + "</td>" +
                "<td align=center><font color=red>" + String.Format("{0:MM/dd/yyyy}",rs["DeadlineDt"]) + "</td>" +
                "<td align=center><input type=checkbox name=ready" + tiediId);
                if ((bool)rs["Ready"]) Response.Write(" checked");
                Response.Write("></td><td align=center><input type=checkbox name=mdReady" + tiediId);
                if ((bool)rs["MDReady"]) Response.Write(" checked");
                Response.Write("></td><td align=center>" + lastVisit + "</td>" +
                "<td align=center>" + nextAppt + "</td>" +
                "<td><textarea style='font:8pt Arial' rows=3 cols=50 name=comment" + tiediId + ">" + rs["Comment"].ToString() + "</textarea></td>" +
                "<td align=center><input type=checkbox name=done" + tiediId);
                if ((bool)rs["Done"])
                {
                    Response.Write(" checked></td>");
                    if (dones) Response.Write("<td align=center><input type=checkbox name=purge" + tiediId + "></td>");
                }
                else
                {
                    Response.Write("></td>");
                    if (dones) Response.Write("<td>&nbsp;</td>");
                }
                Response.Write("</tr>\n");
            	if (bgColor == oddColor) bgColor = evnColor;
            	else bgColor = oddColor;
            }
            rs.Close();
            conn_max.Close();
            conn_max1.Close();
            conn_mind.Close();
            Response.Write("</table>");
            if (userJob == "Nurse") Response.Write("<input type=submit value=Save style='font:8pt Arial'>");
            Response.Write("</form></body></html>");
        }
        
        // hdr
        protected void hdr(bool dones)
        {
            Response.Write("<td align=center><b><a href=\"trfList.aspx?ordBy=Ready desc,PatientName,DeadlineDt,TiediID\"><font color=purple>Name</a></td>" +
            "<td align=center><b>MRN</td>" +
            "<td align=center><b>Tx</td>" +
            "<td align=center><b><a href=trfList.aspx><font color=purple>Deadline</a></td>" +
            "<td align=center><b>RN Ready</td>" +
            "<td align=center><b>MD Ready</td>" +
            "<td align=center><b>Last Visit</td>" +
            "<td align=center><b>Next Appt</td>" +
            "<td align=center><b>Comments</td>" +
            "<td align=center><b>Done</td>");
            if (dones) Response.Write("<td align=center><b>Purge</td>");
            Response.Write("</tr>\n");
        }
    }
}
