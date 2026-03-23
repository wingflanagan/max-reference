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
    public partial class users : System.Web.UI.Page
    {
        public string name { get; set; }
        public string id { get; set; }
        
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!(bool)Session["Admin"]) return;
            string act=Request["act"],UserLogin=Request["UserLogin"],UserName,fName,lName,userSelected="";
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
            List<users> userList = new List<users>();
            
            if (act == null) act = "";
            if (UserLogin == null) UserLogin = "";
            
            if (Request["act"] == "S")
            {
                sql = new SqlCommand("DELETE FROM Users WHERE UserLogin = '" + UserLogin + "'", conn_max);
                sql.ExecuteNonQuery();
                String mySql = "INSERT INTO Users (UserName,UserLogin,FullAccess,FullRead,FullDental,FullBiopsy,LungFullAccess,VCAFullAccess," +
                "FullInsurance,HTNFullAccess,HeartFullAccess,ProtocolAccess,IDFullAccess,OHANAFullAccess,CardSurgAccess,DonorFullAccess,CommAccess,LiverTumorFullAccess,kcalApprove,Admin)" +
                "values ('" + Request["UserFName"].Replace("'","''") + " " + Request["UserLName"].Replace("'","''") + "','" + UserLogin + "'," + isChecked(Request["FullAccess"]) + "," + isChecked(Request["FullRead"]) + "," +
                isChecked(Request["FullDental"]) + "," + isChecked(Request["FullBiopsy"]) + "," + isChecked(Request["LungFullAccess"]) + "," + isChecked(Request["VCAFullAccess"]) + "," + isChecked(Request["FullInsurance"]) + "," +
                isChecked(Request["HTNFullAccess"]) + "," + isChecked(Request["HeartFullAccess"]) + "," + isChecked(Request["ProtocolAccess"]) + "," + isChecked(Request["IDFullAccess"]) + "," +
                isChecked(Request["OHANAFullAccess"]) + "," + isChecked(Request["CardSurgAccess"]) + "," + isChecked(Request["DonorFullAccess"]) + "," + isChecked(Request["CommAccess"]) + "," + isChecked(Request["LiverTumorFullAccess"]) + "," +
                isChecked(Request["kcalApprove"]) + "," + isChecked(Request["Admin"]) + ")";
                sql = new SqlCommand(mySql, conn_max);
                sql.ExecuteNonQuery();
                Response.Redirect("users.aspx?UserLogin=" + UserLogin + "&saved=1");
            }
            else
            {
                Response.Write("<html><body bgcolor=white><center><head><title>MAX User Admin</title></head>\n" +
                "<form name=user action=users.aspx method=post>" +
                "<table border=0 style='font:10pt Arial'>\n" +
                "<tr><td align=right><b>User:</td><td><select onchange='location.href=this.options[this.selectedIndex].value;'>\n" +
                "<option value=users.aspx>---- Select ----</option>\n");
                if (UserLogin == "new" || act == "A") userSelected = "selected";
                
                sql = new SqlCommand("SELECT UserName,UserLogin FROM Users", conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    UserName = rs["UserName"].ToString();
                    loc = UserName.IndexOf(" ");
                    if (loc > -1)
                    {
                        fName = UserName.Substring(0,loc);
                        lName = UserName.Substring(loc+1);
                    }
                    else
                    {
                        fName = "";
                        lName = UserName;
                    }
                    userList.Add(new users { name = lName+", "+fName, id = (String)rs["UserLogin"] });
                }
                rs.Close();
                userList.Sort(delegate(users p1, users p2) { return p1.name.CompareTo(p2.name); });
                
                foreach (var userRow in userList)
                {
                    if (userRow.id == UserLogin) userSelected = "selected";
                    else userSelected = "";
                    Response.Write("<option " + userSelected + " value='users.aspx?UserLogin=" + userRow.id + "'>" + userRow.name + " (" + userRow.id + ")</option>\n");
                }
                Response.Write("</select></td></tr>\n");
                
                if (UserLogin.Length == 0)
                    Response.Write("<tr><td colspan=2 align=center><a href=users.aspx?UserLogin=new><font color=purple>Add User</a></td></tr>\n");
                else
                {
                    if (act == "A")
                    {
                        sqlm = new SqlCommand("SELECT trim(lname),trim(fname) FROM users WHERE user_id = '" + UserLogin + "'", conn_mind);
                        rsm = sqlm.ExecuteReader();
                        if (!rsm.Read())
                    	{
                    	    Response.Write("<tr><td align=center colspan=2><font color=red><b>UW NetID " + UserLogin + " not in MIND!</td></tr>\n");
                    	    return;
                    	}
                    	sql = new SqlCommand("SELECT UserLogin FROM Users WHERE UserLogin = '" + UserLogin + "'", conn_max);
                    	rs = sql.ExecuteReader();
                    	if (rs.Read())
                    	{
                    	    Response.Redirect("users.aspx?UserLogin=" + UserLogin);
                    	    return;
                    	}
                    	rs.Close();
                    	
                        Response.Write("<input type=hidden name=act value=S>" +
                        "<input type=hidden name=UserLogin value=" + UserLogin + ">" +
                        "<tr><td align=right><b>User Id:</td><td>" + UserLogin + "</td></tr>\n" +
                        "<tr><td align=right><b>Last Name:</td><td><input type=text size=30 maxlength=50 name=UserLName value=\""+rsm[0]+"\"></td></tr>\n" +
                        "<tr><td align=right><b>First Name:</td><td><input type=text size=30 maxlength=50 name=UserFName value=\""+rsm[1]+"\"></td></tr>\n" +
                        dispFlag("FullAccess") +
                        dispFlag("FullRead") +
                        dispFlag("HeartFullAccess") +
                        dispFlag("LungFullAccess") +
                        dispFlag("VCAFullAccess") +
                        dispFlag("OHANAFullAccess") +
                        dispFlag("CardSurgAccess") +
                        dispFlag("DonorFullAccess") +
                        dispFlag("HTNFullAccess") +
                        dispFlag("IDFullAccess") +
                        dispFlag("FullDental") +
                        dispFlag("FullBiopsy") +
                        dispFlag("FullInsurance") +
                        dispFlag("ProtocolAccess") +
                        dispFlag("CommAccess") +
                        dispFlag("LiverTumorFullAccess") +
                        dispFlag("kcalApprove") +
                        dispFlag("Admin") +
                        "<tr><td align=center colspan=2><input style=width:50px type=submit value=Save> " +
                        "<input style=width:50px type=button value=Cancel OnClick='history.go(-1);return false;'></td></tr>\n");
                        rsm.Close();
                        conn_mind.Close();
                    }
                    else
                    {
                    	sql = new SqlCommand("SELECT * FROM Users WHERE UserLogin = '" + UserLogin + "'", conn_max);
                    	rs = sql.ExecuteReader();
                    	if (rs.Read())
                    	{
                            UserName = rs["UserName"].ToString();
                            loc = UserName.IndexOf(" ");
                            if (loc > -1)
                            {
                                fName = UserName.Substring(0,loc);
                                lName = UserName.Substring(loc+1);
                            }
                            else
                            {
                                fName = "";
                                lName = UserName;
                            }
                            Response.Write("<input type=hidden name=act value=S>" +
                            "<input type=hidden name=UserLogin value=" + UserLogin + ">" +
                            "<tr><td align=right><b>Last Name:</td><td><input type=text size=30 maxlength=50 name=UserLName value=\""+lName+"\"></td></tr>\n" +
                            "<tr><td align=right><b>First Name:</td><td><input type=text size=30 maxlength=50 name=UserFName value=\""+fName+"\"></td></tr>\n" +
                            getFlag("FullAccess",rs) +
                            getFlag("FullRead",rs) +
                            getFlag("HeartFullAccess",rs) +
                            getFlag("LungFullAccess",rs) +
                            getFlag("VCAFullAccess",rs) +
                            getFlag("OHANAFullAccess",rs) +
                            getFlag("CardSurgAccess", rs) +
                            getFlag("DonorFullAccess",rs) +
                            getFlag("HTNFullAccess",rs) +
                            getFlag("IDFullAccess",rs) +
                            getFlag("FullDental",rs) +
                            getFlag("FullBiopsy",rs) +
                            getFlag("FullInsurance",rs) +
                            getFlag("ProtocolAccess",rs) +
                            getFlag("CommAccess",rs) +
                            getFlag("LiverTumorFullAccess",rs) +
                            getFlag("kcalApprove",rs) +
                            getFlag("Admin",rs) +
                            "<tr><td align=center colspan=2><input type=submit value=Save></td></tr>\n");
                            if (Request["saved"] == "1") Response.Write("<tr><td align=center colspan=2><font color=purple><b>Save Successful!</td></tr>\n");
                        }
                        else if (UserLogin == "new")
                        {
                            Response.Write("<input type=hidden name=act value=A>" +
                            "<tr><td align=right><b>UW NetID:</td><td><input type=text size=9 maxlength=8 name=UserLogin></td></tr>\n" +
                            "<tr><td align=center colspan=2><input type=submit value=Go!></td></tr>\n");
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