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
    public partial class taskReqs : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String sqld = "", sqlr, sqls = "", reqBegDt = "", reqEndDt = "", ordBy, oddColor = "#E0FFFF", evnColor = "white", app = Request["app"], bgColor = oddColor;
            String conn_maxStr = (String)Session["conn_max"], userId = (String)Session["user_id"], userJob = function.GetEmployeeInfo("Job", userId, app, conn_maxStr);
            int done, patientId, reqId;
            DateTime updDt = DateTime.Now,upReqDt;
            SqlCommand sql, sql1, sqli;
            SqlDataReader rs = null, rs1 = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            SqlConnection conn_maxi = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            conn_maxi.ConnectionString = conn_maxStr;
            conn_maxi.Open();


            if (Request["reqBegDt"] != null && Request["reqBegDt"].Length > 0)
            {
                reqBegDt = Request["reqBegDt"];
                reqEndDt = Request["reqEndDt"];
                sqld = sqld + " AND r.ReqDt between '" + reqBegDt + " 00:00:00' and '" + reqEndDt + " 23:59:59'";
            }
            if (Request["done"] == null) done = 0;
            else done = Convert.ToInt32(Request["done"]);
            if (Request["ordBy"] == null) ordBy = "ReqDt,PatientName,DocType,DocSrc,addDt desc";
            else ordBy = Request["ordBy"];

            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>Records Requests</title></head>\n" +
            "<form action=taskReqs.aspx method=post>\n" +
            "<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td width=175><font size=3><b>KP Pre-Tx Student Task Requests</td>" +
            "<td bgcolor=lightblue>Requested <input style='font:10pt Arial' type=text name=reqBegDt size=8 onBlur=\"validate_date(this,'Start Date')\" value=" + reqBegDt + "> " +
            "to <input style='font:10pt Arial' type=text name=reqEndDt size=8 onBlur=\"validate_date(this,'End Date')\" value=" + reqEndDt + ">&nbsp;&nbsp;");

            Response.Write("</select>&nbsp;&nbsp;Requests <select name=done><option value=0>In Process<option value=1");
            if (done == 1) Response.Write(" selected");
            Response.Write(">Done</select>&nbsp;&nbsp;<input type=submit value=Submit></td>" +
            "<td width=150 align=right><input type=button value=Print onclick='window.print();'></input></td></tr></table></form>\n" +
            "<form action=\"taskReqs.aspx?update=1&done=" + done + "&ordBy=" + ordBy + "\" method=post>\n");
            if ((userJob == "Nurse") || (userJob == "PCC"))
            {
                Response.Write("<input type=submit value=Save>");
                if (Request["update"] == "1") Response.Write(" <font color=purple><b>Save Successful!</b></font>");
            }
            Response.Write("<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr bgcolor=lightyellow>" +
            "<td align=center><b>Name</td>" +
            "<td align=center><b>MRN</td>" +
            "<td align=center><b><a href=\"taskReqs.aspx?done=" + done + "&ordBy=ReqDt,PatientName,DocType \"><font color=purple>Requested</a></td>" +
            "<td align=center><b><a href=\"taskReqs.aspx?done=" + done + "&ordBy=addBy,ReqDt,PatientName \"><font color=purple>NC</a></td>" +
            "<td align=center><b><a href=\"taskReqs.aspx?done=" + done + "&ordBy=DocType,ReqDt,PatientName \"><font color=purple>Task Type</a></td>" +
            "<td align=center><b>RN Comments</td>" +
            "<td align=center><b>Student Comments</td>" +
            "<td align=center><b>Completed Date<font color=red>*</font></td>" +
            "<td align=center><b>Contact NC</td>" +
            "<td align=center><b>Remove</td>");
            if (done == 1) Response.Write("<td align=center><b>Delete</td>");
            Response.Write("</tr>\n");

            
            sqlr = "SELECT r.*,e.Email,w.ReferralID,NCName=e.EmployFName+' '+e.EmployLName ,MRN='U'+Replace(d.HospitalNum,'-',''),PatientName=d.LastName+', '+d.FirstName+' '+d.MiddleName" +
            " FROM max_adm.recordRequest r,PatientDemographic d, Workup w, Employees e" +
            " WHERE r.PatientID = d.PatientID" +
            " AND r.PatientID = w.PatientID" +
            " AND w.NurseCoordID = e.EmployeeID " +
            " AND w.NurseCoordID in ('134','842','841','588','866') " +
            " AND w.Organ <> 'Liver' " +
            " AND w.Status in ('Activated','In Workup')" +
            " AND r.Done = " + done + 
            " AND r.CoordName IS NULL "  + sqld +
            " ORDER BY " + ordBy;
            if (Request["update"] == "1")
            {
                sql = new SqlCommand(sqlr, conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    reqId = (int)rs["ReqID"];

                    if (Request["recDt" + reqId].Length > 0)
                    {
                        sqls = "UPDATE max_adm.recordRequest SET DocSrc = '" + function.sqlStr(Request["DocSrc" + reqId]) + "', Comment = '" + function.sqlStr(Request["comment" + reqId]) + "'";
                        sqls = sqls + " ,RecDt = " + function.sqlDt(Request["recDt" + reqId]);                   
                        if (Request["done" + reqId] == "on") sqls = sqls + ",Done = 1";
                        else sqls = sqls + ",Done = 0";

                        sql1 = new SqlCommand(sqls + " WHERE PatientID = " + rs["PatientID"] + " AND ReqID = " + reqId, conn_max1);
                        sql1.ExecuteNonQuery();

                        if (!(rs["RepeatMonth"] is DBNull) && (int)rs["RepeatMonth"] > 0)
                        {
                            upReqDt = (DateTime)rs["ReqDt"]; 

                            sqli = new SqlCommand("INSERT INTO max_adm.recordRequest (PatientID,ReqDt,DocType,DocSrc,RepeatMonth,addDt,addBy)" +
                            "VALUES (" + rs["PatientID"] + ",'" + upReqDt.AddMonths((int)rs["RepeatMonth"]) + "','" + rs["DocType"] + "','" + function.sqlStr(rs["DocSrc"].ToString()) + "'," + rs["RepeatMonth"] + ",'" +
                             updDt + "','" + rs["NCName"] + "')", conn_maxi);

                            sqli.ExecuteNonQuery();
                        }
                    }
                    else
                    {
                        sqls = "UPDATE max_adm.recordRequest SET DocSrc = '" + function.sqlStr(Request["DocSrc" + reqId]) + "',Comment = '" + function.sqlStr(Request["comment" + reqId]) + "'";
                        if (Request["done" + reqId] == "on") sqls = sqls + ",Done = 1";
                        else sqls = sqls + ",Done = 0";

                        sql1 = new SqlCommand(sqls + " WHERE PatientID = " + rs["PatientID"] + " AND ReqID = " + reqId, conn_max1);
                        sql1.ExecuteNonQuery();
                    }
                   
                }
                rs.Close();
            }
            sql = new SqlCommand(sqlr, conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                reqId = (int)rs["ReqID"];
                patientId = (int)rs["PatientID"];
                
                Response.Write("<tr bgcolor=" + bgColor + " valign=top>" +
                "<td align=center>" + rs["PatientName"] + "</td>" +
                "<td align=center><a target=_top href=default.aspx?tab=pretx&page=patTaskReqs.aspx&ID=" + patientId + "&MRN=" + rs["MRN"] + "&Referral=" + rs["ReferralID"] + " >" + rs["MRN"] + "</a></td>" +
                "<td align=center>" + function.trim12AM(rs["ReqDt"].ToString()) + "</td>");
                Response.Write("<td>" + rs["addBy"].ToString() + "</td><td>" + rs["DocType"].ToString());
                if (!(rs["RepeatMonth"] is DBNull)) Response.Write("<br><i><font size=-2>(repeat in " + rs["RepeatMonth"] + " mos)</font></i>");
                Response.Write("</td><td>");
                
                Response.Write("<textarea style='font:8pt Arial' rows=3 cols=25 maxlength=50 name=DocSrc" + reqId + ">" + rs["DocSrc"].ToString() + "</textarea></td>");
                
                Response.Write("<td><textarea style='font:8pt Arial' rows=3 cols=50 name=comment" + reqId + ">" + rs["Comment"].ToString() + "</textarea></td>");
                if (!(rs["RecDt"] is DBNull)) Response.Write("<input type=hidden name=recDt" + reqId + " value=''><td align=center>" + function.trim12AM(rs["RecDt"].ToString()) + "</td>");
                else Response.Write("<td align=center><input type=text name=recDt" + reqId + " size=8 onBlur=\"validate_date(this,'Completed Date')\" maxlength=10 value=" + function.trim12AM(rs["RecDt"].ToString()) + "></td>");

                Response.Write("<td align=center><a href=\"mailto:" + rs["Email"] + "?subject=Student Task Update in MAX&body=Update on the student task: " + rs["DocType"] + ", entered on " + function.trim12AM(rs["ReqDt"].ToString()) + " for patient " + rs["PatientName"] + " " + rs["MRN"] + ": " + rs["Comment"] + "\" >open email</a></td>");
				             
                Response.Write("<td align=center><input type=checkbox name=done" + reqId);

                Response.Write("></td></tr>\n");
                
                if (bgColor == oddColor) bgColor = evnColor;
                else bgColor = oddColor;
            }
            rs.Close();
            conn_max.Close();
            conn_max1.Close();
            conn_maxi.Close();
            Response.Write("</table>");
            Response.Write("<font color=red>*: if Task is set to repeat, once a Completed Date is entered, a new Task will automatically be created</font><br><br>");
            if ((userJob == "Nurse") || (userJob == "PCC")) Response.Write("<input type=submit value=Save>");
            Response.Write("</form></body></html>");
        }
    }
}
