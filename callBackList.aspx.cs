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
    public partial class callBackList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request["process"] == "1")
            {
                Response.Write("<script language=javascript>\n" +
                "function doProcess(){\nlocation.replace('callBackList.aspx?nc=" + Request["nc"] + "');\n}" +
                "</script>\n" +
                "<body onLoad='javascript:doProcess();return false'>\n" +
                "<p align=center><font face=arial size=2><b>Please wait...</b></font><br><br>\n" +
                "<img src=wait.gif></p>\n" +
                "</body>");
                return;
            }

            String sqlr, sqls = "",htm, app = Request["app"], chk = " checked", nc = Request["nc"], apptLoc, nextAppt = "";
            String max1Url = (String)Session["max1Url"], conn_maxStr = (String)Session["conn_max"], user_id = (String)Session["user_id"], userJob, userName, reminderName = "", NCInitial, txDate = "", oddColor = "#E0FFFF", evnColor = "white", bgColor = oddColor;
            int callId, reminderId;
            SqlConnection conn_max, conn_max1, conn_max2;
            SqlCommand sql, sql1, sqlNC;
            SqlDataReader rs = null, rsNC = null;
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_mindU;
            SqlCommand sqlm;
            SqlDataReader rsm = null;
            conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            conn_max2 = new SqlConnection();
            conn_max2.ConnectionString = conn_maxStr;
            conn_max2.Open();
            conn_mindU = new SqlConnection();
            conn_mindU.ConnectionString = (string)Session["conn_mindU"];
            conn_mindU.Open();
            userJob = function.GetEmployeeInfo("Job", user_id, app, conn_maxStr);
            userName = function.GetUserInfo("UserName", user_id, conn_maxStr);

            

            sqlr = "SELECT CallID,i.PatientID,nAddDt,nRNComment,nDone=isnull(nDone,0),nAddBy," +
            " MRN='U'+Replace(d.HospitalNum,'-',''),PatientName=LastName+', '+FirstName+' '+MiddleName" +
            " FROM CallbackDue i,PatientDemographic d" +
            " WHERE isnull(nDone,0) = 0 " +
            " AND i.PatientID = d.PatientID" +
            " ORDER BY nAddDt,PatientName";
  
            
            if (Request["update"] == "1")
            {
                sql = new SqlCommand(sqlr, conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    callId = (int)rs["CallID"];
                    if (Request["btnSubmitLab" + callId] == "Save")
                    {

                        sqls = "nAddDt = '" + Request["nAddDt" + callId] + "'" +
                        ",nRNComment = '" + function.sqlStr(Request["nRNComment" + callId]) + "'";
                        if (Request["nDone" + callId] == "on") sqls = sqls + ",nDone = 1,DoneBy = '" + userName + " " + DateTime.Now + "'";
                        
                        sql1 = new SqlCommand("UPDATE CallbackDue SET " + sqls + " WHERE CallID = " + rs["CallID"], conn_max1);
                        sql1.ExecuteNonQuery();
                        
                    }
                }
                rs.Close();
            }
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX Kidney/Pancreas Post-Tx Call-Back List</title></head>\n" +
            "<form action=callBackList.aspx?nc=" + nc + " method=post>\n" +
            "<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td width=250><font size=3><b>MAX Kidney/Pancreas Post-Tx Call-Back List</td>");
            Response.Write("<td width=100 align=right><input type=button value=Print onclick='window.print();'></input></td></tr></table></form>\n");

            
            Response.Write("<form action=callBackList.aspx?update=1&nc=" + nc + " method=post>\n");

            if (Request["update"] == "1") Response.Write("&nbsp;&nbsp;&nbsp;<font color=purple><b>Save Successful!</b></font>");
            Response.Write("<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>" +
                             "<tr bgcolor=lightyellow valign=bottom>");
            

            Response.Write("<td align=center><b>NC</td>" +
            "<td align=center><b>Name</td>" +
            "<td align=center><b>MRN</td>" +
            "<td align=center><b>Added Date</td>" +
            "<td align=center><b>Next Clinic Date</td>" +
            "<td align=center><b>Comments</td><td></td>" );
            Response.Write("<td align=center><b>Done</td>");
            Response.Write("</tr>\n");

            sql = new SqlCommand(sqlr, conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                nextAppt = "";

                // get scheduled appt date
                apptLoc = "'046','079','536','538','535','545','564','565','534','544','537'";
                sqlm = new SqlCommand("SELECT min(appt_start_dttm) FROM appt_sch" +
                " WHERE pat_no = '" + rs["MRN"] + "'" +
                " AND appt_poc in (" + apptLoc + ")" +
                " AND appt_start_dttm > getdate()" +
                " AND rev_status = 'A'" +
                " AND appt_status = 'SCH'", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read() && rsm[0].ToString().Length > 0) nextAppt = rsm[0].ToString();
                rsm.Close();


                NCInitial = "";
                sqlNC = new SqlCommand("SELECT Nurse from qNurseEmail WHERE PatientID = " + rs["PatientID"] + " and Organ<>'Liver' and  Status<>'Inactive'", conn_max2);
                rsNC = sqlNC.ExecuteReader();
                while (rsNC.Read())
                {
                    NCInitial = NCInitial + " " + rsNC["Nurse"].ToString();
                }
                rsNC.Close();

                txDate = "";
                sqlNC = new SqlCommand("SELECT TxDate from Transplants WHERE PatientID = " + rs["PatientID"] + " and LiverType is NULL order by TxDate desc", conn_max2);
                rsNC = sqlNC.ExecuteReader();
                while (rsNC.Read())
                {
                    txDate = rsNC["TxDate"].ToString();

                }
                rsNC.Close();
                txDate = function.trim12AM(txDate);

                                    
                        callId = (int)rs["CallID"];
                        Response.Write("<tr bgcolor=" + bgColor + ">");
                        
                        

                        Response.Write("<td align=center>" + NCInitial + "&nbsp</td>" +
                        "<td align=center>" + rs["PatientName"] + "<br>Tx: " + txDate + "</td>" +
                        "<td align=center><a target=report href=" + app + "/default.aspx?tab=immunp&page=immunosup.aspx&app=" + app + "&list=kp&sort=&ID=" + rs["PatientID"] + "&MRN=" + rs["MRN"] + ">" + rs["MRN"] + "</a></td>" +
                        "<td align=center><input type=text name=nAddDt" + callId + " value='" + function.trim12AM(rs["nAddDt"].ToString()) + "' size=8 style='font:8pt Arial' onBlur=\"validate_date(this,'Date')\"><br>by: " + rs["nAddBy"] +"</td>");
                        Response.Write("<td align=center>" + nextAppt + "&nbsp</td>");

                        Response.Write("<td><textarea style='font:8pt Arial' rows=7 cols=60 name=nRNComment" + callId + ">" + rs["nRNComment"].ToString() + "</textarea></td><td>");
                        if (userJob == "Nurse" || userJob == "PCC") Response.Write("<br><input type=submit name=btnSubmitLab" + callId + " value=Save>");
                        Response.Write("</td>");
                        Response.Write("<td align=center><input type=checkbox name=nDone" + callId + "></td></tr>\n");
                        if (bgColor == oddColor) bgColor = evnColor;
                        else bgColor = oddColor;
                
              
            }
            rs.Close();
            Response.Write("</table>");

            Response.Write("</form>");



            Response.Write("</body></html>");
            conn_max.Close();
            conn_max1.Close();
            conn_max2.Close();
            conn_mindU.Close();
        }
    }
}