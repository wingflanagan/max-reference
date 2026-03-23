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
    public partial class recReqs : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String sqld = "", sqlr, sqls = "", reqBegDt = "", reqEndDt = "", ordBy, oddColor = "#E0FFFF", evnColor = "white", app = Request["app"], bgColor = oddColor;
            String conn_maxStr = (String)Session["conn_max"], userId = (String)Session["user_id"], userJob = function.GetEmployeeInfo("Job", userId, app, conn_maxStr);
            int done, patientId, reqId;
            SqlCommand sql, sql1;
            SqlDataReader rs = null, rs1 = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            
           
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
            "<form action=recReqs.aspx method=post>\n" +
            "<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td width=175><font size=3><b>Liver Pre-Tx Records Requests</td>" +
            "<td bgcolor=lightblue>Requested <input style='font:10pt Arial' type=text name=reqBegDt size=8 onBlur=\"validate_date(this,'Start Date')\" value=" + reqBegDt + "> " +
            "to <input style='font:10pt Arial' type=text name=reqEndDt size=8 onBlur=\"validate_date(this,'End Date')\" value=" + reqEndDt + ">&nbsp;&nbsp;");
            
            Response.Write("</select>&nbsp;&nbsp;Requests <select name=done><option value=0>In Process<option value=1");
            if (done == 1) Response.Write(" selected");
            Response.Write(">Done</select>&nbsp;&nbsp;<input type=submit value=Submit></td>" +
            "<td width=150 align=right><input type=button value=Print onclick='window.print();'></input></td></tr></table></form>\n" +
            "<form action=\"recReqs.aspx?update=1&done=" + done + "&ordBy=" + ordBy + "\" method=post>\n");
            if ((userJob == "Nurse") || (userJob == "PCC")) 
            {
                Response.Write("<input type=submit value=Save>");
                if (Request["update"] == "1") Response.Write(" <font color=purple><b>Save Successful!</b></font>");
            }
            Response.Write("<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr bgcolor=lightyellow>" +
            "<td align=center><b>Name</td>" +
            "<td align=center><b>MRN</td>" +
            "<td align=center><b><a href=\"recReqs.aspx?done=" + done + "&ordBy=ReqDt,PatientName,DocType,DocSrc,addDt desc\"><font color=purple>Requested</a></td>" +
            "<td align=center><b><a href=\"recReqs.aspx?done=" + done + "&ordBy=DocType,DocSrc,ReqDt,PatientName,addDt desc\"><font color=purple>Type</a></td>" +
            "<td align=center><b><a href=\"recReqs.aspx?done=" + done + "&ordBy=DocSrc,DocType,ReqDt,PatientName,addDt desc\"><font color=purple>At/Source</a></td>" +
            "<td align=center><b>From/Date Range</td>" +
            "<td align=center><b><a href=\"recReqs.aspx?done=" + done + "&ordBy=CoordName,PatientName,ReqDt,addDt desc\"><font color=purple>Coordinator</a></td>" +
            "<td align=center><b>Coord. Request Date</td>" +
            "<td align=center><b>Received Date</td>" +
            "<td align=center><b>Comments</td>" +
            "<td align=center><b>Unavail</td>" +
            "<td align=center><b>Done</td>");
            if (done == 1) Response.Write("<td align=center><b>Delete</td>");
            Response.Write("</tr>\n");

            sqlr = "SELECT r.*,MRN='U'+Replace(d.HospitalNum,'-',''),PatientName=d.LastName+', '+d.FirstName+' '+d.MiddleName" +
            " FROM max_adm.recordRequest r,PatientDemographic d" +
            " WHERE r.PatientID = d.PatientID" +
            " AND r.Done = " + done +
            " AND r.CoordName IS NOT NULL " + sqld +
            " ORDER BY " + ordBy;
            if (Request["update"] == "1")
            {
                sql = new SqlCommand(sqlr, conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    reqId = (int)rs["ReqID"];
                    if (Request["purge" + reqId] == "on") sqls = "DELETE FROM max_adm.recordRequest";
                    else
                    {
                        sqls = "UPDATE max_adm.recordRequest SET PSSReqDt = " + function.sqlDt(Request["PSSReqDt" + reqId]) +
                        ",RecDt = " + function.sqlDt(Request["recDt" + reqId]) +
                        ",Comment = '" + function.sqlStr(Request["comment" + reqId]) + "'";
                        if (Request["unavail" + reqId] == "on") sqls = sqls + ",Unavail = 1";
                        else sqls = sqls + ",Unavail = 0";
                        if (Request["done" + reqId] == "on") sqls = sqls + ",Done = 1";
                        else sqls = sqls + ",Done = 0";
                    }
                    sql1 = new SqlCommand(sqls + " WHERE PatientID = " + rs["PatientID"] + " AND ReqID = " + reqId, conn_max1);
                    sql1.ExecuteNonQuery();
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
                "<td align=center><a target=_top href=default.aspx?tab=reqs&page=patRecReqs.aspx&ID=" + patientId + "&MRN=" + rs["MRN"] + ">" + rs["MRN"] + "</a></td>" +
                "<td align=center>" + function.trim12AM(rs["ReqDt"].ToString()) + "<br><font size=-2>" + rs["AddBy"] + "</td><td>");

                
                Response.Write(rs["DocType"].ToString());
                Response.Write("</td><td>");
                Response.Write(rs["DocSrc"].ToString());
                Response.Write("</td><td align=center>" + rs["DateRange"] + "&nbsp;</td><td align=center>" + rs["CoordName"].ToString() + "&nbsp;</td>");


              
                Response.Write("<td><input type=text name=PSSReqDt" + reqId + " size=8 onBlur=\"validate_date(this,'Request Date')\" maxlength=10 value=" + function.trim12AM(rs["PSSReqDt"].ToString()) + "></td>" +
                "<td><input type=text name=recDt" + reqId + " size=8 onBlur=\"validate_date(this,'Received Date')\" maxlength=10 value=" + function.trim12AM(rs["RecDt"].ToString()) + "></td>" +
                "<td><textarea style='font:8pt Arial' rows=3 cols=50 name=comment" + reqId + ">" + rs["Comment"].ToString() + "</textarea></td>");
                
                Response.Write("<td align=center><input type=checkbox name=unavail" + reqId);
                if ((bool)rs["Unavail"]) Response.Write(" checked");
                Response.Write("></td><td align=center><input type=checkbox name=done" + reqId);
                if ((bool)rs["Done"]) Response.Write(" checked");
                Response.Write("></td>");
                if (done == 1) Response.Write("<td align=center><input type=checkbox name=purge" + reqId + "></td>");
                Response.Write("</tr>\n");
                if (bgColor == oddColor) bgColor = evnColor;
                else bgColor = oddColor;
            }
            rs.Close();
            conn_max.Close();
            conn_max1.Close();
            Response.Write("</table>");
            if ((userJob == "Nurse") || (userJob == "PCC")) Response.Write("<input type=submit value=Save>");
            Response.Write("</form></body></html>");
        }
    }
}
