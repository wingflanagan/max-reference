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

namespace TxEpic.max
{
    public partial class employees : System.Web.UI.Page
    {
        public string name { get; set; }
        public string id { get; set; }
        
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!(bool)Session["Admin"]) return;
            string app=Request["app"],act=Request["act"],EmployeeLogin=Request["EmployeeLogin"],UserName,fName,lName,userId,organ,employeeSelected="",mySql;
            int loc;
            SqlCommand sql;
            SqlDataReader rs = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = (string)Session["conn_max"];
            conn_max.Open();
            SqlCommand sqlm;
            SqlDataReader rsm = null;
            SqlConnection conn_mind = new SqlConnection();
            conn_mind.ConnectionString = (string)Session["conn_mindU"];
            conn_mind.Open();
            List<employees> userList = new List<employees>();
            
            if (act == null) act = "";
            if (EmployeeLogin == null) EmployeeLogin = "";
            
            if (app == "heart") organ = "Heart";
            else if (app == "lung") organ = "Lung";
            else if (app == "vca") organ = "VCA";
            else organ = "KPL";
            
            if (Request["act"] == "S")
            {
                sql = new SqlCommand("SELECT EmployeeLogin FROM "+app+"Employees WHERE EmployeeLogin = '" + EmployeeLogin + "'", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    rs.Close();
                    mySql = "UPDATE "+app+"Employees SET " +
                    "Inactive = " + isChecked(Request["Inactive"]) +
                    ",EmployFName = '" + Request["EmployFName"].Replace("'","''") +
                    "',EmployLName = '" + Request["EmployLName"].Replace("'","''") +
                    "',EmployMInitial = '" + Request["EmployMInitial"].Replace("'","''") +
                    "',Prefixe = '" + Request["Prefixe"].Replace("'","''") +
                    "',Title = '" + Request["Title"].Replace("'","''") +
                    "',Job = '" + Request["Job"].Replace("'","''") +
                    "',Phone = '" + Request["Phone"].Replace("'","''") +
                    "',Fax = '" + Request["Fax"].Replace("'","''") +
                    "',Email = '" + Request["Email"].Replace("'","''") +
                    "',ReferralVia = " + isChecked(Request["ReferralVia"]) +
                    ",SSNAccess = " + isChecked(Request["SSNAccess"]) +
                    ",LabChange = " + isChecked(Request["LabChange"]) +
                    ",PicUpload = " + isChecked(Request["PicUpload"]);
                    if (organ == "KPL") mySql = mySql + ",Admin = " + isChecked(Request["Admin"]);
                    mySql = mySql + " WHERE EmployeeLogin = '" + EmployeeLogin + "'";
                }
                else
                {
                    rs.Close();
                    mySql = "INSERT INTO "+app+"Employees (Inactive,EmployFName,EmployLName,EmployMInitial,Prefixe,Title,Job,Phone,Fax,Email,ReferralVia,EmployeeLogin,SSNAccess,LabChange,PicUpload";
                    if (organ == "KPL") mySql = mySql + ",Admin";
                    mySql = mySql + ") values (" + isChecked(Request["Inactive"]) + ",'" + Request["EmployFName"].Replace("'","''") + "','" + Request["EmployLName"].Replace("'","''") + "','" +
                    Request["EmployMInitial"].Replace("'","''") + "','" + Request["Prefixe"].Replace("'","''") + "','" + Request["Title"].Replace("'","''") + "','" +
                    Request["Job"].Replace("'","''") + "','" + Request["Phone"].Replace("'","''") + "','" + Request["Fax"].Replace("'","''") + "','" + Request["Email"].Replace("'","''") + "'," +
                    isChecked(Request["ReferralVia"]) + ",'" + EmployeeLogin + "'," + isChecked(Request["SSNAccess"]) + "," + isChecked(Request["LabChange"]) + "," + isChecked(Request["PicUpload"]);
                    if (organ == "KPL") mySql = mySql + "," + isChecked(Request["Admin"]);
                    mySql = mySql + ")";
                }
                sql = new SqlCommand(mySql,conn_max);
                sql.ExecuteNonQuery();
                Response.Redirect("employees.aspx?app="+app+"&EmployeeLogin=" + EmployeeLogin + "&saved=1");
            }
            else
            {
                Response.Write("<html><body bgcolor=white><center><head><title>MAX "+organ+" Employee Admin</title></head>\n" +
                "<form name=user action=employees.aspx?app="+app+" method=post>" +
                "<table border=0 style='font:10pt Arial'>\n" +
                "<tr><td align=right><b>"+organ+" Employee:</td><td><select onchange='location.href=this.options[this.selectedIndex].value;'>\n" +
                "<option value=employees.aspx?app="+app+">---- Select ----</option>\n");
                if (EmployeeLogin == "new" || act == "A") employeeSelected = "selected";

                sql = new SqlCommand("SELECT Name=EmployLName+', '+EmployFName,EmployeeLogin FROM "+app+"Employees ORDER BY EmployLName,EmployFName", conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    userId = rs["EmployeeLogin"].ToString();
                    if (userId == EmployeeLogin) employeeSelected = "selected";
                    else employeeSelected = "";
                    Response.Write("<option " + employeeSelected + " value='employees.aspx?app="+app+"&EmployeeLogin=" + userId + "'>" + rs["Name"] + " (" + userId + ")</option>\n");
                }
                rs.Close();
                Response.Write("</select></td></tr>\n");

                if (EmployeeLogin.Length == 0)
                    Response.Write("<tr><td colspan=2 align=center><a href=employees.aspx?app="+app+"&EmployeeLogin=new><font color=purple>Add "+organ+" Employee</a></td></tr>\n");
                else
                {
                    if (act == "A")
                    {
                        sqlm = new SqlCommand("SELECT trim(fname),trim(lname),trim(email_addr) FROM users WHERE user_id = '" + EmployeeLogin + "'", conn_mind);
                        rsm = sqlm.ExecuteReader();
                        if (!rsm.Read())
                    	{
                    	    Response.Write("<tr><td align=center colspan=2><font color=red><b>UW NetID " + EmployeeLogin + " not in MIND!</td></tr>\n");
                    	    return;
                    	}
                    	sql = new SqlCommand("SELECT EmployeeLogin FROM "+app+"Employees WHERE EmployeeLogin = '" + EmployeeLogin + "'", conn_max);
                    	rs = sql.ExecuteReader();
                    	if (rs.Read())
                    	{
                    	    Response.Redirect("employees.aspx?app="+app+"&EmployeeLogin=" + EmployeeLogin);
                    	    return;
                    	}
                    	rs.Close();
                        Response.Write("<input type=hidden name=act value=S>" +
                        "<input type=hidden name=EmployeeLogin value=" + EmployeeLogin + ">" +
                        "<tr><td align=right><b>User Id:</td><td><a target=_blank href=users.aspx?UserLogin=" + EmployeeLogin + ">" + EmployeeLogin + "</a></td></tr>\n" +
                        "<tr><td align=right><b>Last Name:</td><td><input type=text size=30 maxlength=50 name=EmployLName value=\""+rsm[1]+"\"></td></tr>\n" +
                        "<tr><td align=right><b>First Name:</td><td><input type=text size=30 maxlength=50 name=EmployFName value=\""+rsm[0]+"\"></td></tr>\n" +
                        "<tr><td align=right><b>Middle Initial:</td><td><input type=text size=1 maxlength=1 name=EmployMInitial></td></tr>\n" +
                        "<tr><td align=right><b>Prefix:</td><td><input type=text size=10 maxlength=50 name=Prefixe></td></tr>\n" +
                        "<tr><td align=right><b>Title:</td><td><input type=text size=40 maxlength=100 name=Title></td></tr>\n" +
                        "<tr><td align=right><b>Job:</td><td><input type=text size=30 maxlength=50 name=Job></td></tr>\n" +
                        "<tr><td align=right><b>Phone:</td><td><input type=text size=15 maxlength=50 name=Phone></td></tr>\n" +
                        "<tr><td align=right><b>Fax:</td><td><input type=text size=15 maxlength=50 name=Fax></td></tr>\n" +
                        "<tr><td align=right><b>Email:</td><td><input type=text size=30 maxlength=50 name=Email value=\""+rsm[2]+"\"></td></tr>\n" +
                        dispFlag("Inactive") +
                        dispFlag("ReferralVia") +
                        dispFlag("SSNAccess") +
                        dispFlag("LabChange") +
                        dispFlag("PicUpload"));
                        if (organ == "KPL") Response.Write(dispFlag("Admin"));
                        Response.Write("<tr><td align=center colspan=2><input style=width:50px type=submit value=Save> " +
                        "<input style=width:50px type=button value=Cancel OnClick=\"location.href='employees.aspx?app="+app+"&EmployeeLogin=new'\"></td></tr>\n");
                        rsm.Close();
                        conn_mind.Close();
                    }
                    else
                    {
                    	sql = new SqlCommand("SELECT * FROM "+app+"Employees WHERE EmployeeLogin = '" + EmployeeLogin + "'", conn_max);
                    	rs = sql.ExecuteReader();
                    	if (rs.Read())
                    	{
                            Response.Write("<input type=hidden name=act value=S>" +
                            "<input type=hidden name=EmployeeLogin value=" + EmployeeLogin + ">" +
                            "<tr><td align=right><b>Last Name:</td><td><input type=text size=30 maxlength=50 name=EmployLName value=\""+rs["EmployLName"]+"\"></td></tr>\n" +
                            "<tr><td align=right><b>First Name:</td><td><input type=text size=30 maxlength=50 name=EmployFName value=\""+rs["EmployFName"]+"\"></td></tr>\n" +
                            "<tr><td align=right><b>Middle Initial:</td><td><input type=text size=1 maxlength=1 name=EmployMInitial value=\""+rs["EmployMInitial"]+"\"></td></tr>\n" +
                            "<tr><td align=right><b>Prefix:</td><td><input type=text size=10 maxlength=50 name=Prefixe value=\""+rs["Prefixe"]+"\"></td></tr>\n" +
                            "<tr><td align=right><b>Title:</td><td><input type=text size=40 maxlength=100 name=Title value=\""+rs["Title"]+"\"></td></tr>\n" +
                            "<tr><td align=right><b>Job:</td><td><input type=text size=30 maxlength=50 name=Job value=\""+rs["Job"]+"\"></td></tr>\n" +
                            "<tr><td align=right><b>Phone:</td><td><input type=text size=15 maxlength=50 name=Phone value=\""+rs["Phone"]+"\"></td></tr>\n" +
                            "<tr><td align=right><b>Fax:</td><td><input type=text size=15 maxlength=50 name=Fax value=\""+rs["Fax"]+"\"></td></tr>\n" +
                            "<tr><td align=right><b>Email:</td><td><input type=text size=30 maxlength=50 name=Email value=\""+rs["Email"]+"\"></td></tr>\n" +
                            getFlag("Inactive",rs) +
                            getFlag("ReferralVia",rs) +
                            getFlag("SSNAccess",rs) +
                            getFlag("LabChange",rs) +
                            getFlag("PicUpload",rs));
                            if (organ == "KPL") Response.Write(getFlag("Admin",rs));
                            Response.Write("<tr><td align=center colspan=2><input type=submit value=Save></td></tr>\n");
                            if (Request["saved"] == "1") Response.Write("<tr><td align=center colspan=2><font color=purple><b>Save Successful!</td></tr>\n");
                        }
                        else if (EmployeeLogin == "new")
                        {
                            rs.Close();
                            Response.Write("<tr><td align=right><b>User:</td><td><select onchange='location.href=this.options[this.selectedIndex].value;'>\n" +
                            "<option value=employees.aspx?app="+app+"&EmployeeLogin=new>---- Select ----</option>\n");
                            
                            sql = new SqlCommand("SELECT UserName,UserLogin FROM Users", conn_max);
                            rs = sql.ExecuteReader();
                            while (rs.Read())
                            {
                                UserName = rs["UserName"].ToString();
                                loc = UserName.IndexOf(" ");
                                if (loc > -1)
                                {
                                    fName = UserName.Substring(0, loc);
                                    lName = UserName.Substring(loc + 1);
                                }
                                else
                                {
                                    fName = "";
                                    lName = UserName;
                                }
                                userList.Add(new employees { name = lName + ", " + fName, id = (String)rs["UserLogin"] });
                            }
                            userList.Sort(delegate(employees p1, employees p2) { return p1.name.CompareTo(p2.name); });

                            foreach (var userRow in userList)
                            {
                                Response.Write("<option value='employees.aspx?app="+app+"&act=A&EmployeeLogin=" + userRow.id + "'>" + userRow.name + " (" + userRow.id + ")</option>\n");
                            }
                            Response.Write("</select></td></tr>\n");
                        }
                        rs.Close();
                    }                    
                }
                Response.Write("</table></form></center></body></html>");
            }
            conn_max.Close();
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