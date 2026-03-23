using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.Odbc;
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
    public partial class onCallReporting : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String sqld = "", sqlr, sqls = "", begDt = "", endDt = "", htm, app = Request["app"], chk = " checked";
            String max1Url = (String)Session["max1Url"], conn_maxStr = (String)Session["conn_max"], user_id = (String)Session["user_id"], userJob,userTitle, userName, NCInitial, oddColor = "#E0FFFF", evnColor = "white", bgColor = oddColor;
            int callId;
            SqlConnection conn_max, conn_max1, conn_max2;
            SqlCommand sql, sql1, sqlNC;
            SqlDataReader rs = null, rsNC = null;
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            conn_max2 = new SqlConnection();
            conn_max2.ConnectionString = conn_maxStr;
            conn_max2.Open();
            userJob = function.GetEmployeeInfo("Job", user_id, app, conn_maxStr);
            userTitle = function.GetEmployeeInfo("Title", user_id, app, conn_maxStr);
            userName = function.GetUserInfo("UserName", user_id, conn_maxStr);

            if (Request["begDt"] == null)
            {
                begDt = "6/1/2016";
                //begDt = function.trimTime(DateTime.Now.AddMonths(-1).ToString());
                endDt = function.trimTime(DateTime.Now.AddDays(1).ToString());
            }
            else
            {
                begDt = Request["begDt"];
                endDt = Request["endDt"];
            }

            sqlr = "SELECT t.*" +
            " FROM OnCallReporting t" +
            " WHERE CallDate between '" + begDt + " 00:00:00' and '" + endDt + " 23:59:59'" +
            " ORDER BY DoneDate desc" ;

            if (Request["update"] == "0")
            {
                if (userTitle == "Buckeye Call Coordinator")
                {
                    sql = new SqlCommand("INSERT INTO OnCallReporting (CallDate,Ready,ReportType,DoneDate, DoneBy,ReportSent)" +
                    "VALUES ('" + function.trimTime(DateTime.Now.ToString()) + "',0,'Buckeye','" + DateTime.Now + "','" + userName + "',0)", conn_max);
                    sql.ExecuteNonQuery();
                }
                else
                {
                    sql = new SqlCommand("INSERT INTO OnCallReporting (CallDate,Ready,ReportType,DoneDate, DoneBy,ReportSent)" +
                    "VALUES ('" + function.trimTime(DateTime.Now.ToString()) + "',0,'PA-Inpatient','" + DateTime.Now + "','" + userName + "',0)", conn_max);
                    sql.ExecuteNonQuery();
                }

             }
             
            if (Request["update"] == "1")
            {
                sql = new SqlCommand(sqlr, conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    if (!(bool)rs["Ready"])
                    {
                        callId = (int)rs["CallID"];
                        sqls = "CallDate = '" + Request["txtCallDate" + callId] + "'" +
                        ",ReportType = '" + Request["txtReportType" + callId] + "'" +
                        ",CallComment = '" + function.sqlStr(Request["txtCallComment" + callId]) + "'" +
                        ",DoneBy = '" + userName + "', DoneDate = '" + DateTime.Now + "'";
                        if (Request["txtReady" + callId] == "on") sqls = sqls + ",Ready = 1 ";

                        sql1 = new SqlCommand("UPDATE OnCallReporting SET " + sqls + " WHERE CallID = " + rs["CallID"], conn_max1);
                        sql1.ExecuteNonQuery();
                    }
               
                }
                rs.Close();
            }
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX On Call Reporting</title></head>\n" +
            "<form action=onCallReporting.aspx method=post>\n" +
            "<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td width=250><font size=3><b>MAX On Call Reporting</td><td width=425>");
            Response.Write("&nbsp;&nbsp;" +
            "From <input style='font:10pt Arial' type=text name=begDt size=8 onBlur=\"validate_date(this,'Start Date')\" value=" + begDt + "> " +
            "to <input style='font:10pt Arial' type=text name=endDt size=8 onBlur=\"validate_date(this,'End Date')\" value=" + endDt + ">&nbsp;&nbsp;" +
            "<input type=submit value=Submit></td></tr></table></form>\n");

            Response.Write("<form action=onCallReporting.aspx?update=0 method=post>\n" +
              "<input type=hidden name=begDt value=" + begDt + "><input type=hidden name=endDt value=" + endDt + ">");
            if (userJob == "MD" || userTitle == "Buckeye Call Coordinator") Response.Write("<input type=submit value='Add New'></form>");

            Response.Write("<form action=onCallReporting.aspx?update=1 method=post>\n" +
            "<input type=hidden name=begDt value=" + begDt + "><input type=hidden name=endDt value=" + endDt + ">");
            
            if (Request["update"] == "1") Response.Write("&nbsp;&nbsp;&nbsp;<font color=purple><b>Save Successful!</b></font>");
            Response.Write("<br><br><table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>" +
            "<tr bgcolor=lightyellow valign=bottom>");
            Response.Write("<td align=center><b>Type</td>" +
            "<td align=center><b>On Call Date</td>");
            Response.Write("<td align=center><b>Call Comments</td>" +
            "<td align=center><b>Done/Check-Out</td><td>&nbsp;</td></tr>\n");


            sql = new SqlCommand(sqlr, conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                
                callId = (int)rs["CallID"];
                Response.Write("<tr bgcolor=" + bgColor + ">");
                if ((bool)rs["Ready"])
                {
                    Response.Write("<td align=center>" + rs["ReportType"] + "</td>" +
                    "<td align=center>" + function.trim12AM(rs["CallDate"].ToString()) + "</td>");
                    Response.Write("<td>" + rs["CallComment"].ToString().Replace("\n", "<br>") + "</td>" +
                    "<td align=center>by " + rs["DoneBy"] + "<br>" + rs["DoneDate"] + "</td><td>&nbsp;</td></tr>\n");
                }
                else
                {
                    Response.Write("<td align=center><select name=txtReportType" + callId + " ><option value='Buckeye'");
                    if (rs["ReportType"].ToString() == "Buckeye") Response.Write(" selected");
                    Response.Write(">Buckeye</option>\n");
                    Response.Write("<option value='PA-Inpatient'");
                    if (rs["ReportType"].ToString() == "PA-Inpatient") Response.Write(" selected");
                    Response.Write(">PA-Inpatient</option>\n");
          
                   Response.Write("<td align=center><input type=text name=txtCallDate" + callId + " value='" + function.trim12AM(rs["CallDate"].ToString()) + "' size=8 style='font:8pt Arial' onBlur=\"validate_date(this,'Date')\"></td>");

                   Response.Write("<td><textarea style='font:9pt Arial' rows=12 cols=80 name=txtCallComment" + callId + ">" + rs["CallComment"].ToString()+ "</textarea></td>" +
                    "<td align=center><input type=checkbox name=txtReady" + callId + "></td>\n");
                   if (userJob == "MD" || userTitle == "Buckeye Call Coordinator")
                   {
                       Response.Write("<td><input type=submit value=Save></td></tr>\n");
                   }
                   else 
                   {
                       Response.Write("<td>&nbsp;</td></tr>\n");
                   }
                }                

                if (bgColor == oddColor) bgColor = evnColor;
                else bgColor = oddColor;
            }
            rs.Close();
            Response.Write("</table>");
           
            Response.Write("</form></body></html>");
            conn_max.Close();
            conn_max1.Close();
            conn_max2.Close();
        }
    }
}