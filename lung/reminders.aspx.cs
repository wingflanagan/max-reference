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

namespace TxEpic.max.lung
{
    public partial class reminders : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String remindId=Request["remindId"],begDt=Request["begDt"],endDt=Request["endDt"],remindRN,userId=(String)Session["user_id"],conn_maxStr=(String)Session["conn_max"],userJob=function.GetEmployeeInfo("Job",userId,"lung",conn_maxStr);
            String sqld="",oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            SqlCommand sql;
            SqlDataReader rs = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            if (Request["remindRN"] == null)
            {
                sql = new SqlCommand("SELECT remindRN FROM UserConfig WHERE UserLogin = '"+userId+"'",conn_max);
                rs = sql.ExecuteReader();
                rs.Read();
                remindRN = rs[0].ToString();
                rs.Close();
            }
            else
            {
                remindRN = Request["remindRN"]; 
                sql = new SqlCommand("UPDATE UserConfig SET remindRN = '" + remindRN + "' WHERE UserLogin = '"+userId+"'",conn_max);
                sql.ExecuteNonQuery();
            }
            if (remindRN.Length > 0) sqld = " AND UpdBy = '" + remindRN + "'";
            if (remindId == null) remindId = "";            
            if (begDt == null || endDt == null || begDt.Length == 0 || endDt.Length == 0)
            {
                endDt = function.trimTime(DateTime.Now.ToString());
                sql = new SqlCommand("SELECT min(RemindDate) FROM RNReminders WHERE 1=1" + sqld,conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) begDt = function.trimTime(rs[0].ToString());
                else begDt = endDt;
                rs.Close();
            }            
            if (Request["btnSubmit"] == "Save")
            {
                if (Request["reminder"].Trim().Length == 0)
                {
                    Response.Write("<p><font color=red>Must enter a Reminder.</p>");
                    return;
                }
                if (Request["newRemindDate"] != null)
                {
                    if (Request["newRemindDate"].Length == 0)
                    {
                        Response.Write("<p><font color=red>Must enter a Reminder Date.</p>");
                        return;
                    }
                    sql = new SqlCommand("UPDATE RNReminders SET" +
                    " RemindDate = '" + Request["newRemindDate"] +
                    "',Reminder = '" + function.sqlStr(Request["reminder"]) +
                    "',UpdBy = '" + userId +
                    "',UpdDate = '" + DateTime.Now +
                    "' WHERE RemindID = '" + remindId + "'",conn_max);
                    sql.ExecuteNonQuery();
                    Response.Redirect("reminders.aspx?begDt=" + begDt + "&endDt=" + Request["newRemindDate"]);
                }
                else
                {
                    if (Request["remindDate"].Length == 0)
                    {
                        Response.Write("<p><font color=red>Must enter a Reminder Date.</p>");
                        return;
                    }
                    sql = new SqlCommand("INSERT INTO RNReminders (RemindDate,Reminder,UpdBy,UpdDate) VALUES ('" +
                    Request["remindDate"] + "','" + function.sqlStr(Request["reminder"]) + "','" + userId + "','" + DateTime.Now + "')",conn_max);
                    sql.ExecuteNonQuery();
                    Response.Redirect("reminders.aspx?begDt=" + begDt + "&endDt=" + Request["remindDate"]);
                }
            }
            else if (Request["btnSubmit"] == "Delete")
            {
                sql = new SqlCommand("DELETE FROM RNReminders WHERE RemindID = '" + remindId + "'",conn_max);
                sql.ExecuteNonQuery();
                Response.Redirect("reminders.aspx?begDt=" + begDt + "&endDt=" + endDt);
            }
            else
            {
                Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
                "<html><body><head><title>RN Reminders</title></head>\n");                
                if (Request["btnSubmit"] == null && remindId.Length == 0)
                {
                    Response.Write("<form action=reminders.aspx method=post>\n" +
                    "<table cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
                    "<tr valign=baseline><td>RN <select name=remindRN>\n" +
                    "<option value=''>All</option>\n");
                    sql = new SqlCommand("SELECT distinct UpdBy FROM RNReminders ORDER BY UpdBy", conn_max);
                    rs = sql.ExecuteReader();
                    while (rs.Read())
                    {
                        Response.Write("<option value=\"" + rs["UpdBy"] + "\"");
                        if ((String)rs["UpdBy"] == remindRN) Response.Write(" selected");
                        Response.Write(">" + rs["UpdBy"] + "</option>\n");
                    }
                    rs.Close();
                    Response.Write("</select>&nbsp;From <input style='font:10pt Arial' type=text name=begDt size=8 onBlur=\"validate_date(this,'Start Date')\" value=" + begDt + "> to " +
                    "<input style='font:10pt Arial' type=text name=endDt size=8 onBlur=\"validate_date(this,'End Date')\" value=" + endDt + ">&nbsp;" +
                    "<input type=submit value=Submit></form></td>" +
                    "<td width=25></td><td><form action=reminders.aspx?begDt=" + begDt + "&endDt=" + endDt + " method=post><input type=submit name=btnSubmit value='Add Reminder'></form></td>" +
                    "<td width=25></td><td><input type=button value=Print onclick='window.print();'></input></td></tr></table>\n" +
                    "<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
                    "<tr bgcolor=lightyellow>" +
                    "<td align=center><b>Date</td>" +
                    "<td align=center><b>Reminder</td>" +
                    "<td align=center><b>RN</td>" +
                    "<td>&nbsp;</td></tr>\n");
                    sql = new SqlCommand("SELECT * FROM RNReminders" +
                    " WHERE RemindDate between '" + begDt + "' and '" + endDt + "'" + sqld +
                    " ORDER BY RemindDate,RemindID",conn_max);
                    rs = sql.ExecuteReader();
                    while (rs.Read())
                    {
                        Response.Write("<tr valign=top bgcolor=" + bgColor + ">" +
                        "<td>" + function.trimTime(rs["RemindDate"].ToString()) + "</td>" +
                        "<td>" + rs["Reminder"].ToString().Replace("\n","<br>") + "</td>" +
                        "<td>" + rs["UpdBy"] + "</td><td>");
                        if (userJob == "Nurse") Response.Write("<a href=reminders.aspx?remindId=" + rs["RemindID"] + "><font color=purple>Edit</a>");
                        else Response.Write("&nbsp;");
                        Response.Write("</td></tr>\n");
            	        if (bgColor == oddColor) bgColor = evnColor;
            	        else bgColor = oddColor;
                    }
                    Response.Write("</table>");
                }
                else
                {
                    Response.Write("<form action=reminders.aspx?begDt=" + begDt + "&endDt=" + endDt + " method=post>\n" +
                    "<table border=0 style='font:10pt Arial'>\n");
                    if (Request["btnSubmit"] == "Add Reminder")
                    {
                        Response.Write("<tr><td align=right><b>Date:</td><td><input type=text size=10 maxlength=10 name=remindDate onBlur=\"validate_date(this,'Reminder Date')\"></td></tr>\n" +
                        "<tr valign=top><td align=right><b>Reminder:</td><td><textarea style='font:10pt Arial' rows=4 cols=50 name=reminder></textarea></td></tr>\n" +
                        "<tr><td></td><td><input type=submit name=btnSubmit value=Save></td></tr>\n");
                    }
                    else
                    {
                    	sql = new SqlCommand("SELECT * FROM RNReminders WHERE RemindID = '" + remindId + "'", conn_max);
                    	rs = sql.ExecuteReader();
                    	if (rs.Read())
                    	{
                            Response.Write("<tr><td align=right><b>Date:</td><td><input type=hidden name=remindId value=" + rs["RemindID"] + "><input type=text size=10 maxlength=10 name=newRemindDate value='" + function.trimTime(rs["RemindDate"].ToString()) + "' onBlur=\"validate_date(this,'Reminder Date')\"></td></tr>\n" +
                            "<tr valign=top><td align=right><b>Reminder:</td><td><textarea style='font:10pt Arial' rows=4 cols=50 name=reminder>" + rs["Reminder"] + "</textarea></td></tr>\n" +
                            "<tr><td></td><td><input type=submit name=btnSubmit value=Save> <input type=submit name=btnSubmit value=Delete></td></tr>\n");
                        }
                        rs.Close();
                    }
                    Response.Write("</table></form>\n");
                }
                Response.Write("</body></html>");
            }
            conn_max.Close();
        }
    }
}