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
    public partial class appts : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request["process"] == "1")
            {
            	Response.Write("<script language=javascript>\n" +
            	"function doProcess(){\nlocation.replace('appts.aspx?dueBegDt=" + Request["dueBegDt"] + "&dueEndDt=" + Request["dueEndDt"] + "&page=" + Request["page"] + "&apptType=" + Request["apptType"] + "&sortBy=" + Request["sortBy"] + "');\n}\n" +
            	"</script>\n" +
            	"<body onLoad='javascript:doProcess();return false'>\n" +
            	"<p align=center><font face=arial size=2><b>Please wait...</b></font><br><br>\n" +
            	"<img src=/wait.gif></p>\n" +
            	"</body>");
            	return;
            }
            DateTime minDt=DateTime.Now,maxDt=DateTime.Now,apptDttm=DateTime.Now,oldApptDttm=DateTime.Now,begDt=DateTime.Now;
            String mySql,sqls,begMD=begDt.Month.ToString()+"/"+begDt.Day.ToString(),dueBegDt="",dueEndDt="",sortBy=Request["sortBy"],apptType=Request["apptType"],apptDate,apptTime,MRN,lastVisitDt,htm="",selected;
            String max1Url=(String)Session["max1Url"],conn_maxStr=(String)Session["conn_max"],user_id=(String)Session["user_id"],userJob,sqlt="",oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            int apptId,rows=200,recs=0,page,nextPage,prevPage,rowBeg,rowEnd,cnt=0;
            SqlConnection conn_max,conn_max1;
            SqlCommand sql,sql1;
            SqlDataReader rs=null,rs1=null;
            SqlConnection conn_mind;
            SqlCommand sqlm;
            SqlDataReader rsm = null;            
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            conn_mind = new SqlConnection();
            conn_mind.ConnectionString = (String)Session["conn_mindU"];
            conn_mind.Open();
            userJob=function.GetEmployeeInfo("Job",user_id,"lung",conn_maxStr);
            if (sortBy == "") sortBy = "a.DueDate,d.LastName,d.FirstName";
            if (apptType == "telemed") sqlt = " AND a.telemed = 1";
            else if (apptType == "inperson") sqlt = " AND isnull(a.telemed,0) = 0";
            if (begMD == "2/29") begMD = "2/28";
            
            if (Request["dueBegDt"].Length == 0)
            {
                // get min & max due dates
                sql = new SqlCommand("SELECT isnull(min(DueDate),getdate()),isnull(max(DueDate),getdate())" +
                " FROM LungAppt" +
                " WHERE Done = 0" +
                " AND DueDate is not null", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    minDt = (DateTime)rs[0];
                    maxDt = (DateTime)rs[1];
                }
                rs.Close();
                dueBegDt = function.trimTime(minDt.ToString());
                dueEndDt = function.trimTime(maxDt.ToString());
            }
            else
            {
                dueBegDt = Request["dueBegDt"].Trim();
                dueEndDt = Request["dueEndDt"].Trim();
            }
            if (Request["page"].Length == 0) page = 0;
            else page = Convert.ToInt32(Request["page"]);            
            nextPage = page + 1;
            prevPage = page - 1;
            rowBeg = page * rows + 1;
            rowEnd = rowBeg + rows - 1;
            mySql = "WITH rows AS " +
            "(SELECT row=Row_Number() Over(Order By " + sortBy + "),a.*,Name=isnull(la.Name,'TX MD'),MRN='U'+Replace(d.HospitalNum,'-',''),PatientName=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,''),t.TxID,t.TxDate,days=DateDiff(dd,'" + begMD + "/'+cast(datepart(yy,t.TxDate) as char(4)),t.TxDate)" +
            " FROM LungAppt a left join LungAttendings la ON a.ApptMD = la.UPIN,PatientDemographic d,WorkupLung w,LungTransplants t" +
            " WHERE a.Done = 0" +
            " AND a.DueDate between '" + dueBegDt + " 00:00:00' and '" + dueEndDt + " 23:59:59'" + sqlt +
            " AND a.PatientID = d.PatientID" +
            " AND d.LungPatientStatus not like '%Died%'" +
            " AND d.PatientID = w.PatientID" +
            " AND a.ReferralID = w.ReferralID" +
            " AND w.ReferralID = t.ReferralID" +
            " AND t.TxDate = (SELECT MAX(t1.TxDate) FROM LungTransplants t1 WHERE t.ReferralID = t1.ReferralID))" +
            " SELECT * FROM rows" +
            " WHERE row between " + rowBeg + " and " + rowEnd;
            sql = new SqlCommand(mySql+"+1",conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read()) ++recs;
            rs.Close();            
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX Lung Post-Tx Appointments</title></head>\n" +
            "<form action=appts.aspx?process=1 method=post>\n" +
            "<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td width=250><font size=3><b>Lung Post-Tx Appointments</td>" +
            "<td bgcolor=lightblue>Due to Return:<input type=text name=dueBegDt size=8 onBlur=\"validate_date(this,'Start Date')\" value=" + dueBegDt + "> " +
            "to <input type=text name=dueEndDt size=8 onBlur=\"validate_date(this,'End Date')\" value=" + dueEndDt + ">&nbsp;&nbsp;" +
            "Type:<select name=apptType><option value=>All</option>");
            if (apptType == "telemed") selected = "selected";
            else selected = "";
            Response.Write("<option " + selected + " value='telemed'>TELEMED</option>");
            if (apptType == "inperson") selected = "selected";
            else selected = "";
            Response.Write("<option " + selected + " value='inperson'>In Person</option></select>" +
            "<input type=submit value=Submit></td>" +
            "<td width=40></td><td><input type=button value=Print onclick='window.print();'></input></td></tr></table></form>\n" +
            "<form action=apptsUpd.aspx?apptType="+apptType+"&sortBy="+sortBy+" method=post>\n" +
            "<input type=hidden name=dueBegDt value=" + dueBegDt + "><input type=hidden name=dueEndDt value=" + dueEndDt + ">\n" +
            "<input type=hidden name=page value=" + page + ">\n");
            if (userJob == "Nurse") Response.Write("<input type=submit value=Save>&nbsp;&nbsp;&nbsp;&nbsp;");
            if (page > 0) Response.Write(" <a href='appts.aspx?process=1&dueBegDt=" + dueBegDt + "&dueEndDt=" + dueEndDt + "&page=" + prevPage + "&sortBy=" + sortBy + "'><< Prev Page</a>&nbsp;&nbsp;&nbsp;");
            if (recs > rows) Response.Write("<a href='appts.aspx?process=1&dueBegDt=" + dueBegDt + "&dueEndDt=" + dueEndDt + "&page=" + nextPage + "&sortBy=" + sortBy + "'>Next Page >></a>\n");
            Response.Write("<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>" +
            "<tr bgcolor=lightyellow valign=bottom>" +
            "<td align=center><b><a href='appts.aspx?process=1&dueBegDt=" + dueBegDt + "&dueEndDt=" + dueEndDt + "&page=" + page + "&sortBy=d.LastName,d.FirstName,a.DueDate'><u>Name</a></td>" +
            "<td align=center><b>MRN</td>" +
            "<td align=center><b>Anniversary</td>" +
            "<td align=center><b>Last Seen</td>" +
            "<td align=center><b><a href='appts.aspx?process=1&dueBegDt=" + dueBegDt + "&dueEndDt=" + dueEndDt + "&page=" + page + "&sortBy=a.DueDate,d.LastName,d.FirstName'><u>Due to Return</a></td>" +
            "<td align=center><b>Canceled Appt</td>" +
            "<td align=center><b><a href='appts.aspx?process=1&dueBegDt=" + dueBegDt + "&dueEndDt=" + dueEndDt + "&page=" + page + "&sortBy=isnull(a.ApptDate,dateadd(year,100,getdate())),d.LastName,d.FirstName'><u>Appointment</a></td>" +
            "<td align=center><b>TELEMED</td>" +
            "<td align=center><b>MD</td>" +
            "<td align=center><b>Labs</td>" +
            "<td align=center><b>Comments</td>" +
            "<td align=center><b>Done</td>" +
            "<td align=center><b>Letter</td></tr>\n");            
            sql = new SqlCommand(mySql,conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                apptId = (int)rs["ApptID"];
                apptDate = function.trimTime(rs["ApptDate"].ToString());
                apptTime = function.getTime(rs["ApptDate"].ToString());
                MRN = (String)rs["MRN"];
                // get last visit date
                sql1 = new SqlCommand("SELECT w.PatientID" +
                " FROM WorkupLung w,LungAttendings a" +
                " WHERE w.PatientID = " + rs["PatientID"] +
                " AND w.ReferralID = " + rs["ReferralID"] +
                " AND w.SurgeonUPIN = a.UPIN" +
                " AND a.Name = 'Raghu'", conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read()) sqls = " AND c.code_descr in ('LUNG POST TRANSPLANT','SCCA-IDS-INPATIENT PHARMACY SE')";
                else sqls = " AND c.code_descr = 'LUNG POST TRANSPLANT'";
                rs1.Close();
                sqlm = new SqlCommand("SELECT sv_dt" +
                " FROM sv s,dd_code c" +
                " WHERE s.pat_no = '" + MRN + "'" +
                " AND s.clinic_cd = c.code_value" +
                " AND c.attr_name = 'CAD-PV1-3.1'" + sqls +
                " ORDER BY s.sv_dt desc", conn_mind);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read()) lastVisitDt = function.trimTime(rsm["sv_dt"].ToString());
                else lastVisitDt = "";
                rsm.Close();
                Response.Write("<tr bgcolor=" + bgColor + "><td align=center>" + rs["PatientName"] + "</td>" +
                "<td align=center><a target=_blank href=default.aspx?tab=immunp&page=immunosup.aspx&ID=" + rs["PatientID"] + "&MRN=" + MRN + "&app=lung>" + MRN + "</a></td>" +
                "<td align=center>" + function.trim12AM(rs["TxDate"].ToString()) + "</td>" +
                "<td align=center>" + lastVisitDt + "</td>" +
                "<td align=center>" + function.trim12AM(rs["DueDate"].ToString()) + "</td>" +
                "<td align=center><input type=text name=cancelDate" + apptId + " value='" + function.trimTime(rs["CancelDate"].ToString()) + "' size=8 style='font:8pt Arial' onBlur=\"validate_date(this,'Cancel Date')\"></td>" +
                "<td align=right>Date:<input type=text name=apptDate" + apptId + " value='" + apptDate + "' size=8 style='font:8pt Arial' onBlur=\"validate_date(this,'Appt Date')\"><br>" +
                "Time:<input type=text name=apptTime" + apptId + " value='" + apptTime + "' size=8 style='font:8pt Arial'>" +
                "<input type=hidden name=oldApptDate" + apptId + " value='" + rs["ApptDate"].ToString() + "'></td><td align=center");
                if (rs["telemed"].ToString() == "True") Response.Write(" bgcolor=yellow");
                Response.Write("><input type=checkbox name=telemed" + apptId);
                if (rs["telemed"].ToString() == "True") Response.Write(" checked");
                Response.Write("></td><td align=center>" + rs["Name"].ToString() + "&nbsp;</td>");
                htm = "";
                if ((bool)rs["TAC"]) htm = ", TAC";
                if ((bool)rs["CSA"]) htm = htm + ", CSA";
                if ((bool)rs["SIRO"]) htm = htm + ", SIRO";
                if ((bool)rs["BMP"]) htm = htm + ", BMP";
                if ((bool)rs["CBD"]) htm = htm + ", CBD";
                if ((bool)rs["LFT"]) htm = htm + ", LFT";
                if ((bool)rs["CMV"]) htm = htm + ", CMV";
                if ((bool)rs["EBV"]) htm = htm + ", EBV";
                if ((bool)rs["POSA"]) htm = htm + ", POSA";
                if ((bool)rs["VORI"]) htm = htm + ", VORI";
                if (rs["Other"].ToString().Length > 0) htm = htm + ", " + rs["Other"];
                if (htm.Length > 0) htm = htm.Substring(2);
                Response.Write("<td>" + htm + "</td><td><textarea style='font:8pt Arial' rows=2 cols=50 name=comment" + apptId + ">" + rs["Comment"].ToString() + "</textarea></td>" +
                "<td align=center><input type=checkbox name=done" + apptId + "></td>");
                if (apptDate.Length > 0) Response.Write("<td align=center><a target=_blank href=" + max1Url + "/vbs/lung/reports/patSelect.asp?ID=" + rs["PatientID"] + "&apptId=" + apptId + ">View</a></td></tr>\n");
                else Response.Write("<td>&nbsp;</td></tr>\n");
                if (bgColor == oddColor) bgColor = evnColor;
                else bgColor = oddColor;
                ++cnt;
            }
            rs.Close();
            if (cnt == 0) Response.Write("<tr><td align=center colspan=13><font color=purple><b>No Records</td></tr>\n");
            Response.Write("</table>");
            if (userJob == "Nurse") Response.Write("<input type=submit value=Save>&nbsp;&nbsp;&nbsp;&nbsp;");
            if (page > 0) Response.Write(" <a href='appts.aspx?process=1&dueBegDt=" + dueBegDt + "&dueEndDt=" + dueEndDt + "&page=" + prevPage + "&sortBy=" + sortBy + "'><< Prev Page</a>&nbsp;&nbsp;&nbsp;");
            if (recs > rows) Response.Write("<a href='appts.aspx?process=1&dueBegDt=" + dueBegDt + "&dueEndDt=" + dueEndDt + "&page=" + nextPage + "&sortBy=" + sortBy + "'>Next Page >></a>\n");
            Response.Write("</form></body></html>");
            conn_max.Close();
            conn_max1.Close();
            conn_mind.Close();
        }
    }
}