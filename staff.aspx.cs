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

namespace TxEpic.max
{
    public partial class staff : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!(bool)Session["Admin"])
            {
                Response.Write("<p><font color=red>NOT AUTHORIZED</p>");
                return;
            }
            String act=Request["act"],StaffID=Request["StaffID"],staffSupervisor,TBDue,TBCompliant,userId=(String)Session["user_id"],conn_maxStr=(String)Session["conn_max"],mySql,sqls="",oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            SqlCommand sql,sql1;
            SqlDataReader rs = null,rs1 = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            
            if (Request["staffSupervisor"] == null)
            {
                sql = new SqlCommand("SELECT staffSupervisor FROM UserConfig WHERE UserLogin = '"+userId+"'",conn_max);
                rs = sql.ExecuteReader();
                rs.Read();
                staffSupervisor = rs[0].ToString();
                rs.Close();
            }
            else
            {
                staffSupervisor = Request["staffSupervisor"]; 
                sql = new SqlCommand("UPDATE UserConfig SET staffSupervisor = '" + staffSupervisor + "' WHERE UserLogin = '"+userId+"'",conn_max);
                sql.ExecuteNonQuery();
            }
            if (staffSupervisor.Length > 0) sqls = " AND Supervisor = '" + staffSupervisor + "'";
            if (act == null) act = "";
            if (StaffID == null) StaffID = "";
            
            if (Request["act"] == "S")
            {
                if (Request["LastName"].Length == 0 || Request["FirstName"].Length == 0)
                {
                    Response.Write("<p><font color=red>Must enter Last and First Names.</p>");
                    return;
                }
                if (Request["Department"].Length == 0)
                {
                    Response.Write("<p><font color=red>Must select a Department.</p>");
                    return;
                }
                else if (Request["Supervisor"].Length == 0)
                {
                    Response.Write("<p><font color=red>Must select a Supervisor.</p>");
                    return;
                }
                if (Request["newStaffID"] != null)
                {
                    if (Request["newStaffID"].Trim().Length == 0)
                    {
                        Response.Write("<p><font color=red>Must enter a Staff ID.</p>");
                        return;
                    }
                    mySql = "UPDATE Staff SET " +
                    "StaffID = '" + Request["newStaffID"] +
                    "',LastName = '" + function.sqlStr(Request["LastName"]) +
                    "',FirstName = '" + function.sqlStr(Request["FirstName"]) +
                    "',Email = '" + Request["Email"] +
                    "',Department = '" + Request["Department"] +
                    "',Supervisor = '" + Request["Supervisor"] +
                    "',TBLast = " + function.sqlDt(Request["TBLast"]) +
                    ",FitTestDate = " + function.sqlDt(Request["FitTestDate"]) +
                    ",Inactive = " + isChecked(Request["Inactive"]) +
                    " WHERE StaffID = '" + StaffID + "'";
                }
                else
                {
                    if (StaffID.Trim().Length == 0)
                    {
                        Response.Write("<p><font color=red>Must enter a Staff ID.</p>");
                        return;
                    }
                    sql = new SqlCommand("DELETE FROM Staff WHERE StaffID = '" + StaffID + "'",conn_max);
                    sql.ExecuteNonQuery();
                    mySql = "INSERT INTO Staff (StaffID,LastName,FirstName,Email,Department,Supervisor,TBLast,FitTestDate,Inactive) VALUES ('" +
                    StaffID + "','" + function.sqlStr(Request["LastName"]) + "','" + function.sqlStr(Request["FirstName"]) + "','" + Request["Email"] + "','" +
                    Request["Department"] + "','" + Request["Supervisor"] + "'," + function.sqlDt(Request["TBLast"]) + "," + function.sqlDt(Request["FitTestDate"]) + ",0)";
                }
                sql = new SqlCommand(mySql,conn_max);
                sql.ExecuteNonQuery();
                Response.Redirect("staff.aspx");
            }
            else
            {
                Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
                "<html><body><head><title>Staff</title></head>\n");                
                if (act == "" && StaffID == "")
                {
                    Response.Write("<form action=staff.aspx method=post>\n" +
                    "<table border=0 style='font:10pt Arial'>\n" +
                    "<tr valign=baseline><td align=right><b>Supervisor:</td><td><select name=staffSupervisor>\n" +
                    "<option></option>\n");
                    sql = new SqlCommand("SELECT distinct Supervisor FROM Staff ORDER BY Supervisor", conn_max);
                    rs = sql.ExecuteReader();
                    while (rs.Read())
                    {
                        Response.Write("<option value=\"" + rs["Supervisor"] + "\"");
                        if ((String)rs["Supervisor"] == staffSupervisor) Response.Write(" selected");
                        Response.Write(">" + rs["Supervisor"] + "</option>\n");
                    }
                    rs.Close();
                    Response.Write("</select>&nbsp;<input type=submit value=Submit></form></td>" +
                    "<td width=25></td><td><form action='staff.aspx?act=A' method=post><input type=submit value='Add Staff'></form></td>" +
                    "<td width=25></td><td><form action='rpt/staffTBDue.aspx' target=_blank method=post><input type=submit value='TB Due Report'></form></td>" +
                    "<td width=25></td><td><input type=button value=Print onclick='window.print();'></input></td></tr></table>\n" +
                    "<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
                    "<tr bgcolor=lightyellow>" +
                    "<td align=center><b>Name</td>" +
                    "<td align=center><b>ID</td>" +
                    "<td align=center><b>Email</td>" +
                    "<td align=center><b>Supervisor</td>" +
                    "<td align=center><b>Department</td>" +
                    "<td align=center><b>Last TB Test</td>" +
                    "<td align=center><b>TB Test Due</td>" +
                    "<td align=center><b>TB Compliant</td>" +
                    "<td align=center><b>Fit Test</td></tr>\n");
                    sql = new SqlCommand("SELECT StaffID,LastName,FirstName,Email,Department,Supervisor,TBLast,TBDue=DateAdd(yy,1,TBLast),days=DateDiff(dd,getdate(),DateAdd(yy,1,TBLast)),FitTestDate" +
                    " FROM Staff WHERE Inactive = 0 " + sqls + " ORDER BY LastName,FirstName",conn_max);
                    rs = sql.ExecuteReader();
                    while (rs.Read())
                    {
                        if (rs["TBLast"].ToString().Length > 0)
                        {
                            TBDue = function.trimTime(rs["TBDue"].ToString());
                            if ((int)rs["days"] < 0) TBCompliant = "<font color=red><b>No";
                            else TBCompliant = "Yes";
                        }
                        else
                        {
                            TBDue = "&nbsp;";
                            TBCompliant = "&nbsp;";
                        }
                        Response.Write("<tr bgcolor=" + bgColor + ">" +
                        "<td>" + rs["LastName"] + ", " + rs["FirstName"] + "</td>" +
                        "<td><a href=staff.aspx?StaffID=" + rs["StaffID"] + ">" + rs["StaffID"] + "</a></td>" +
                        "<td>" + rs["Email"] + "&nbsp;</td>" +
                        "<td>" + rs["Supervisor"] + "</td>" +
                        "<td>" + rs["Department"] + "</td>" +
                        "<td align=center>" + function.trimTime(rs["TBLast"].ToString()) + "&nbsp;</td>" +
                        "<td align=center>" + TBDue + "</td>" +
                        "<td align=center>" + TBCompliant + "</td>" +
                        "<td align=center>" + function.trimTime(rs["FitTestDate"].ToString()) + "&nbsp;</td></tr>\n");
            	        if (bgColor == oddColor) bgColor = evnColor;
            	        else bgColor = oddColor;
                    }
                    Response.Write("</table>");
                }
                else
                {
                    Response.Write("<form name=user action=staff.aspx method=post>\n" +
                    "<table border=0 style='font:10pt Arial'>\n" +
                    "<input type=hidden name=act value=S>\n");
                    if (act == "A")
                    {
                        Response.Write("<tr><td align=right><b>Staff Id:</td><td><input type=text size=10 maxlength=50 name=StaffID></td></tr>\n" +
                        "<tr><td align=right><b>Last Name:</td><td><input type=text size=30 maxlength=50 name=LastName></td></tr>\n" +
                        "<tr><td align=right><b>First Name:</td><td><input type=text size=20 maxlength=50 name=FirstName></td></tr>\n" +
                        "<tr><td align=right><b>Email:</td><td><input type=text size=30 maxlength=50 name=Email></td></tr>\n" +
                        "<tr><td align=right><b>Department:</td><td><select name=Department>\n" +
                        "<option value=''>---- Select ----</option>\n");
                        sql1 = new SqlCommand("SELECT * FROM StaffDepartment", conn_max1);
                        rs1 = sql1.ExecuteReader();
                        while (rs1.Read()) Response.Write("<option value=\"" + rs1["Department"] + "\">" + rs1["Department"] + "</option>\n");
                        rs1.Close();
                        Response.Write("</select></td></tr>\n" +
                        "<tr><td align=right><b>Supervisor:</td><td><select name=Supervisor>\n" +
                        "<option value=''>---- Select ----</option>\n");
                        sql1 = new SqlCommand("SELECT * FROM StaffSupervisor", conn_max1);
                        rs1 = sql1.ExecuteReader();
                        while (rs1.Read()) Response.Write("<option value=\"" + rs1["Supervisor"] + "\">" + rs1["Supervisor"] + "</option>\n");
                        rs1.Close();
                        Response.Write("</select></td></tr>\n" +
                        "<tr><td align=right><b>Last TB Test:</td><td><input type=text size=10 maxlength=10 name=TBLast onBlur=\"validate_date(this,'Last TB Test')\"></td></tr>\n" +
                        "<tr><td align=right><b>Fit Test Date:</td><td><input type=text size=10 maxlength=10 name=FitTestDate onBlur=\"validate_date(this,'Fit Test Date')\"></td></tr>\n");
                    }
                    else
                    {
                    	sql = new SqlCommand("SELECT StaffID,LastName,FirstName,Email,Department,Supervisor,TBLast,TBDue=DateAdd(yy,1,TBLast),days=DateDiff(dd,getdate(),DateAdd(yy,1,TBLast)),FitTestDate,Inactive" +
                    	" FROM Staff WHERE StaffID = '" + StaffID + "'", conn_max);
                    	rs = sql.ExecuteReader();
                    	if (rs.Read())
                    	{
                            if (rs["TBLast"].ToString().Length > 0)
                            {
                                TBDue = function.trimTime(rs["TBDue"].ToString());
                                if ((int)rs["days"] < 0) TBCompliant = "<font color=red><b>No";
                                else TBCompliant = "Yes";
                            }
                            else
                            {
                                TBDue = "&nbsp;";
                                TBCompliant = "&nbsp;";
                            }
                            Response.Write("<tr><td align=right><b>Staff Id:</td><td><input type=text size=10 maxlength=50 name=newStaffID value=\""+rs["StaffID"]+"\"><input type=hidden name=StaffID value=\""+rs["StaffID"]+"\"></td></tr>\n" +
                            "<tr><td align=right><b>Last Name:</td><td><input type=text size=30 maxlength=50 name=LastName value=\""+rs["LastName"]+"\"></td></tr>\n" +
                            "<tr><td align=right><b>First Name:</td><td><input type=text size=20 maxlength=50 name=FirstName value=\""+rs["FirstName"]+"\"></td></tr>\n" +
                            "<tr><td align=right><b>Email:</td><td><input type=text size=30 maxlength=50 name=Email value=\""+rs["Email"]+"\"></td></tr>\n" +
                            "<tr><td align=right><b>Department:</td><td><select name=Department>\n" +
                            "<option value=''>---- Select ----</option>\n");
                            sql1 = new SqlCommand("SELECT * FROM StaffDepartment", conn_max1);
                            rs1 = sql1.ExecuteReader();
                            while (rs1.Read())
                            {
                                Response.Write("<option value=\"" + rs1["Department"] + "\"");
                                if ((String)rs1["Department"] == (String)rs["Department"]) Response.Write(" selected");
                                Response.Write(">" + rs1["Department"] + "</option>\n");
                            }
                            rs1.Close();
                            Response.Write("</select></td></tr>\n" +
                            "<tr><td align=right><b>Supervisor:</td><td><select name=Supervisor>\n" +
                            "<option value=''>---- Select ----</option>\n");
                            sql1 = new SqlCommand("SELECT * FROM StaffSupervisor", conn_max1);
                            rs1 = sql1.ExecuteReader();
                            while (rs1.Read())
                            {
                                Response.Write("<option value=\"" + rs1["Supervisor"] + "\"");
                                if ((String)rs1["Supervisor"] == (String)rs["Supervisor"]) Response.Write(" selected");
                                Response.Write(">" + rs1["Supervisor"] + "</option>\n");
                            }
                            rs1.Close();
                            Response.Write("</select></td></tr>\n" +
                            "<tr><td align=right><b>Last TB Test:</td><td><input type=text size=10 maxlength=10 name=TBLast value='" + function.trimTime(rs["TBLast"].ToString()) + "' onBlur=\"validate_date(this,'Last TB Test')\"></td></tr>\n" +
                            "<tr><td align=right><b>TB Test Due:</td><td>" + TBDue + "</td></tr>\n" +
                            "<tr><td align=right><b>TB Compliant:</td><td>" + TBCompliant + "</td></tr>\n" +
                            "<tr><td align=right><b>Fit Test Date:</td><td><input type=text size=10 maxlength=10 name=FitTestDate value='" + function.trimTime(rs["FitTestDate"].ToString()) + "' onBlur=\"validate_date(this,'Fit Test Date')\"></td></tr>\n" +
                            getFlag("Inactive",rs));
                        }
                        rs.Close();
                    }
                    Response.Write("<tr><td></td><td><input type=submit value=Save></td></tr></table></form>\n");
                }
                Response.Write("</body></html>");
            }
            conn_max.Close();
            conn_max1.Close();
        }
        
        // getFlag
        protected String getFlag(String flag,SqlDataReader rs)
        {
            string chk = "";
            if (rs[flag].ToString().Length > 0 && (bool)rs[flag]) chk = "checked";
            return "<tr><td></td><td><input type=checkbox "+chk+" name="+flag+" value=1> <b>"+flag+"</td></tr>\n";
        }
        
        // dispFlag
        protected String dispFlag(String flag)
        {
            return "<tr><td></td><td><input type=checkbox name="+flag+" value=1> <b>"+flag+"</td></tr>\n";
        }
        
        // isChecked
        protected String isChecked(String val)
        {
            if (val == "1") return val;
            else return "0";
        }
    }
}