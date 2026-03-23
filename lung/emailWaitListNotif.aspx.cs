using System;
using System.Collections;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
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
    public partial class emailWaitListNotif : System.Web.UI.Page
    {
        protected SqlConnection conn_max,conn_max1;
        protected void Page_Load(object sender, EventArgs e)
        {
            String action=Request["action"],emails="",emailMsg,max1Url=(String)Session["max1Url"],conn_maxStr=(String)Session["conn_max"];
            DateTime nowDt=DateTime.Now;
            int cnt=0;
            SqlCommand sql;
            SqlDataReader rs=null;
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>Waiting List Notification</title></head>\n");
            
            if (action == "Preview Email")
            {
                sql = new SqlCommand("SELECT * FROM LungEmailList WHERE List = 'Tx' ORDER BY Name",conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    if (Request["email"+rs["ListID"]] == "on")
                    {
                        if (emails.Length > 0) emails = emails + "; ";
                        emails = emails + (String)rs["Email"];
                    }
                }
                rs.Close();
                emailMsg = emailBody(action);
                Response.Write("<form action=emailWaitListNotif.aspx method=post>"+
                "<input type=submit name=action value='Send Email'><br><br>"+
                "<table cellpadding=2 cellspacing=0 style='font:10pt Arial'>"+
                "<tr valign=top><td><b>To:</td><td width=800>" + emails + "</td></tr>"+
                "<tr><td><b>Subject:</td><td>Updated Waiting List - " + nowDt + "</td></tr></table><br>"+
                "<input type=hidden name=emails value='" + emails + "'><input type=hidden name=emailMsg value=\"" + emailMsg.Replace("\"","'") + "\">"+
                "<input type=hidden name=att1 value="+Request["att1"]+">"+
                emailMsg.Replace("\n","<br>")+
                "<p/><hr>Attachment<p/>"+function.lungWaitList("Activated","LASScore",(String)Session["conn_mindU"],(String)Session["conn_mindH"],conn_max,conn_max1));
            }
            else if (action == "Send Email")
            {
                function.SendMailAtt((String)Session["user_id"]+"@uw.edu",Request["emails"],(String)Session["user_id"]+"@uw.edu","Updated Waiting List - " + nowDt,Request["emailMsg"],Request["att1"],"","","");
                Response.Write("<p><font color=purple><b>Email sent and you CCed!</b></font></p>");
            }
            else
            {
                Response.Write("<form action=emailWaitListNotif.aspx method=post>"+
                "<input type=submit name=action value='Preview Email'>"+
                "<table cellpadding=2 cellspacing=0 style='font:8pt Arial'>"+
                "<tr><td colspan=7 align=center>------- <a href="+max1Url+"\\vbs\\lung\\reports\\emailListUpd.asp?list=Tx target=_blank>Email List</a> -------</td></tr>");
                sql = new SqlCommand("SELECT * FROM LungEmailList WHERE List = 'Tx' ORDER BY Name",conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    if (cnt == 7)
                    {
                        Response.Write("</tr><tr>");
                        cnt = 0;
                    }
                    Response.Write("<td><input type=checkbox checked name=email" + rs["ListID"] + ">" + rs["Name"] + "</td>");
                    ++cnt;
                }
                rs.Close();
                Response.Write("</table><p/>"+emailBody(""));
            }
            conn_max.Close();
            conn_max1.Close();
            Response.Write("</form></body></html>");
        }

        // emailBody
        protected String emailBody(String action)
        {
            String timeStamp,att1,htm="",att;
            if (action == "")
            {
                DateTime nowDt=DateTime.Now;
                timeStamp = nowDt.Year + nowDt.Month.ToString("00") + nowDt.Day.ToString("00") + nowDt.Hour.ToString("00") + nowDt.Minute.ToString("00") + nowDt.Second.ToString("00");
                att1 = "C:\\temp\\WaitingList_"+timeStamp+".htm";
                
                SqlCommand sql = new SqlCommand("SELECT * FROM PatientDemographic WHERE 1=1",conn_max);
                SqlDataReader rs = sql.ExecuteReader();
                rs.Read();
                htm = "<div bgcolor=white style='font:10pt Arial'>"+
                "<textarea style='font:10pt Arial' rows=6 cols=80 name=body1>"+
                "Attached is the Lung Tx Waiting List.</textarea>"+
                "<input type=hidden name=att1 value="+att1+"></div>";
                rs.Close();
                
                att = function.lungWaitList("Activated","LASScore",(String)Session["conn_mindU"],(String)Session["conn_mindH"],conn_max,conn_max1);
                StreamWriter outHtm = new StreamWriter(att1);
                outHtm.WriteLine(att);
                outHtm.Close();
                sql = new SqlCommand("DELETE FROM LungWaitListHist WHERE ListDate = '" + String.Format("{0:MM/dd/yyyy}",nowDt) + "'",conn_max);
                sql.ExecuteNonQuery();
                sql = new SqlCommand("INSERT INTO LungWaitListHist VALUES ('" + String.Format("{0:MM/dd/yyyy}",nowDt) + "','" + function.sqlStr(att) + "')",conn_max);
                sql.ExecuteNonQuery();
                htm = htm + "<hr>Attachment<p/>"+att;
            }
            else
            {
                htm = "<div bgcolor=white style='font:10pt Arial'>"+Request["body1"]+"</div>";
            }
            return htm;
        }
    }
}