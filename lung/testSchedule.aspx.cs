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
    public partial class testSchedule : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request["ex"] == "1") Response.ContentType = "application/vnd.ms-excel";
            String sqld="",sqlr,sqls="",labBegDt="",labEndDt="",nSource,dSource,htm,chk=" checked";
            String max1Url=(String)Session["max1Url"],conn_maxStr=(String)Session["conn_max"],user_id=(String)Session["user_id"],userJob,oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            int reviewId;
            SqlConnection conn_max,conn_max1;
            SqlCommand sql,sql1;
            SqlDataReader rs=null;
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            userJob=function.GetEmployeeInfo("Job",user_id,"lung",conn_maxStr);
            
            if (Request["nSource"] == null)
            {
                sql = new SqlCommand("SELECT testSchSource FROM UserConfig WHERE UserLogin = '"+user_id+"'",conn_max);
                rs = sql.ExecuteReader();
                rs.Read();
                nSource = rs["testSchSource"].ToString();
                rs.Close();
            }
            else
            {
                nSource = Request["nSource"]; 
                sql = new SqlCommand("UPDATE UserConfig SET testSchSource = '" + nSource + "' WHERE UserLogin = '"+user_id+"'",conn_max);
                sql.ExecuteNonQuery();
            }
            if (nSource.Length > 0 && nSource != "A")
            {
                if (nSource == "E") sqld = " AND nSource != 'I'";
                else sqld = " AND nSource = '" + nSource + "'";
            }
            if (Request["labBegDt"] == null)
            {
                labBegDt = function.trimTime(DateTime.Now.AddMonths(-2).ToString());
                labEndDt = function.trimTime(DateTime.Now.ToString());
            }
            else
            {
                labBegDt = Request["labBegDt"];
                labEndDt = Request["labEndDt"];
            }
            sqlr = "SELECT ReviewID,i.PatientID,nLabDt,nSource,nTAC=isnull(nTAC,0),nCSA=isnull(nCSA,0),nSIRO=isnull(nSIRO,0),nBMP=isnull(nBMP,0),nCBD=isnull(nCBD,0),nLFT=isnull(nLFT,0),nCMV=isnull(nCMV,0)," +
            " nEBV=isnull(nEBV,0),nPOSA=isnull(nPOSA,0),nVORI=isnull(nVORI,0),nOther,nOrdEnt=isnull(nOrdEnt,0),nComment,MRN='U'+Replace(d.HospitalNum,'-',''),PatientName=LastName+', '+FirstName+' '+MiddleName" +
            " FROM ImmunoReview i,PatientDemographic d" +
            " WHERE isnull(nDone,0) = 0" + sqld +
            " AND nLabDt between '" + labBegDt + " 00:00:00' and '" + labEndDt + " 23:59:59'" +
            " AND i.PatientID = d.PatientID" +
            " AND LungPatient = 1" +
            " ORDER BY nLabDt,PatientName,LabDate";
            
            if (Request["update"] == "1")
            {
                sql = new SqlCommand(sqlr,conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    reviewId = (int)rs["ReviewID"];
                    if (Request["nLabDt"+reviewId].Length == 0)
                    {
                        Response.Write("<font color=red>Next Lab Date on "+rs["MRN"]+" must not be blank.");
                        return;
                    }
                    sqls = "nLabDt = '" + Request["nLabDt"+reviewId] + "'" +
                    ",nSource = '" + Request["nSource"+reviewId] + "'" +
                    ",nOther = '" + Request["nOther"+reviewId] + "'";
                    if (Request["nComment"+reviewId] != Request["oComment"+reviewId]) sqls = sqls + ",nComment = '" + function.sqlStr(Request["nComment"+reviewId]) + "'";
                    if (Request["nTAC"+reviewId] == "on") sqls = sqls + ",nTAC = 1";
                    else sqls = sqls + ",nTAC = 0";
                    if (Request["nCSA"+reviewId] == "on") sqls = sqls + ",nCSA = 1";
                    else sqls = sqls + ",nCSA = 0";
                    if (Request["nSIRO"+reviewId] == "on") sqls = sqls + ",nSIRO = 1";
                    else sqls = sqls + ",nSIRO = 0";
                    if (Request["nBMP"+reviewId] == "on") sqls = sqls + ",nBMP = 1";
                    else sqls = sqls + ",nBMP = 0";
                    if (Request["nCBD"+reviewId] == "on") sqls = sqls + ",nCBD = 1";
                    else sqls = sqls + ",nCBD = 0";
                    if (Request["nLFT"+reviewId] == "on") sqls = sqls + ",nLFT = 1";
                    else sqls = sqls + ",nLFT = 0";
                    if (Request["nCMV"+reviewId] == "on") sqls = sqls + ",nCMV = 1";
                    else sqls = sqls + ",nCMV = 0";
                    if (Request["nEBV"+reviewId] == "on") sqls = sqls + ",nEBV = 1";
                    else sqls = sqls + ",nEBV = 0";
                    if (Request["nPOSA"+reviewId] == "on") sqls = sqls + ",nPOSA = 1";
                    else sqls = sqls + ",nPOSA = 0";
                    if (Request["nVORI"+reviewId] == "on") sqls = sqls + ",nVORI = 1";
                    else sqls = sqls + ",nVORI = 0";
                    if (Request["nOrdEnt"+reviewId] == "on") sqls = sqls + ",nOrdEnt = 1";
                    else sqls = sqls + ",nOrdEnt = 0";
                    if (Request["nDone"+reviewId] == "on") sqls = sqls + ",nDone = 1";
                    else sqls = sqls + ",nDone = 0";

                    sql1 = new SqlCommand("UPDATE ImmunoReview SET " + sqls + " WHERE ReviewID = "+rs["ReviewID"],conn_max1);
                    sql1.ExecuteNonQuery();
                }
                rs.Close();
            }
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX Lung Post-Tx Test Schedule</title></head>\n");
            if (Request["ex"] != "1") Response.Write("<br><a href='testSchedule.aspx?ex=1'><font size=1 color=blue>Export to Excel</font></a>\n");
            Response.Write("<form action=testSchedule.aspx method=post>\n" +
            "<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td width=250><font size=3><b>Lung Post-Tx Test Schedule</td>" +
            "<td width=500>Source <SELECT name=nSource>" +
            "<OPTION VALUE=A></OPTION><OPTION VALUE=E");
            if (nSource == "E") Response.Write(" selected");
            Response.Write(">External</OPTION><OPTION VALUE=EE");
            if (nSource == "EE") Response.Write(" selected");
            Response.Write(">External (EPIC)</OPTION><OPTION VALUE=EI");
            if (nSource == "EI") Response.Write(" selected");
            Response.Write(">External (Interpath)</OPTION><OPTION VALUE=EL");
            if (nSource == "EL") Response.Write(" selected");
            Response.Write(">External (LabCorp)</OPTION><OPTION VALUE=EQ");
            if (nSource == "EQ") Response.Write(" selected");           
            Response.Write(">External (Quest)</OPTION><OPTION VALUE=I");
            if (nSource == "I") Response.Write(" selected");
            Response.Write(">Internal</OPTION></SELECT>&nbsp;&nbsp;" +
            "Due <input style='font:10pt Arial' type=text name=labBegDt size=8 onBlur=\"validate_date(this,'Start Date')\" value=" + labBegDt + "> " +
            "to <input style='font:10pt Arial' type=text name=labEndDt size=8 onBlur=\"validate_date(this,'End Date')\" value=" + labEndDt + ">&nbsp;&nbsp;" +
            "<input type=submit value=Submit></td>" +
            "<td width=100 align=right><input type=button value=Print onclick='window.print();'></input></td></tr></table></form>\n" +
            "<form action=testSchedule.aspx?update=1 method=post>\n" +
            "<input type=hidden name=labBegDt value=" + labBegDt + "><input type=hidden name=labEndDt value=" + labEndDt + ">" +
            "<input type=hidden name=nSource value=" + nSource + ">\n");
            if (userJob == "Nurse" || userJob == "PCC") Response.Write("<input type=submit value=Save>");
            if (Request["update"] == "1") Response.Write("&nbsp;&nbsp;&nbsp;<font color=purple><b>Save Successful!</b></font>");
            Response.Write("<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>" +
            "<tr bgcolor=lightyellow valign=bottom>" +
            "<td align=center><b>Name</td>" +
            "<td align=center><b>MRN</td>" +
            "<td align=center><b>Next Lab Date</td>" +
            "<td align=center><b>Source</td>" +
            "<td align=center><b>Labs</td>" +
            "<td align=center><b>Orders<br>Entered</td>" +
            "<td align=center><b>Comments</td>" +
            "<td align=center><b>Done</td></tr>\n");

            sql = new SqlCommand(sqlr,conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                reviewId = (int)rs["ReviewID"];
                Response.Write("<tr bgcolor=" + bgColor + ">" +
                "<td align=center>" + rs["PatientName"] + "</td>" +
                "<td align=center><a target=_blank href=default.aspx?tab=demog&page=vbs/lung/patient/summary.asp&ID=" + rs["PatientID"] + "&MRN=" + rs["MRN"] + ">" + rs["MRN"] + "</a></td>" +
                "<td align=center><input type=text name=nLabDt" + reviewId + " value='" + function.trim12AM(rs["nLabDt"].ToString()) + "' size=8 style='font:8pt Arial' onBlur=\"validate_date(this,'Date')\"></td>" +
                "<td align=center><SELECT style='font:8pt Arial' name=nSource" + reviewId + "><OPTION VALUE=E");
                dSource = (String)rs["nSource"];
                if (dSource == "E") Response.Write(" selected");
                Response.Write(">External</OPTION><OPTION VALUE=EE");
                if (dSource == "EE") Response.Write(" selected");
                Response.Write(">External (EPIC)</OPTION><OPTION VALUE=EI");
                if (dSource == "EI") Response.Write(" selected");
                Response.Write(">External (Interpath)</OPTION><OPTION VALUE=EL");
                if (dSource == "EL") Response.Write(" selected");
                Response.Write(">External (LabCorp)</OPTION><OPTION VALUE=EQ");
                if (dSource == "EQ") Response.Write(" selected");           
                Response.Write(">External (Quest)</OPTION><OPTION VALUE=I");
                if (dSource == "I") Response.Write(" selected");
                Response.Write(">Internal</OPTION></SELECT></td>");
                
                htm = "TAC<input type=checkbox name=nTAC" + reviewId;
                if ((bool)rs["nTAC"]) htm = htm + chk;
                htm = htm + "> CSA<input type=checkbox name=nCSA" + reviewId;
                if ((bool)rs["nCSA"]) htm = htm + chk;
                htm = htm + "> SIRO<input type=checkbox name=nSIRO" + reviewId;
                if ((bool)rs["nSIRO"]) htm = htm + chk;
                htm = htm + "> BMP<input type=checkbox name=nBMP" + reviewId;
                if ((bool)rs["nBMP"]) htm = htm + chk;
                htm = htm + "> CBD<input type=checkbox name=nCBD" + reviewId;
                if ((bool)rs["nCBD"]) htm = htm + chk;
                htm = htm + "> LFT<input type=checkbox name=nLFT" + reviewId;
                if ((bool)rs["nLFT"]) htm = htm + chk;
                htm = htm + "> <br>CMV<input type=checkbox name=nCMV" + reviewId;
                if ((bool)rs["nCMV"]) htm = htm + chk;
                htm = htm + "> EBV<input type=checkbox name=nEBV" + reviewId;
                if ((bool)rs["nEBV"]) htm = htm + chk;
                htm = htm + "> POSA<input type=checkbox name=nPOSA" + reviewId;
                if ((bool)rs["nPOSA"]) htm = htm + chk;
                htm = htm + "> VORI<input type=checkbox name=nVORI" + reviewId;
                if ((bool)rs["nVORI"]) htm = htm + chk;
                
                Response.Write("<td>" + htm + "> Other <input type=text style='font:8pt Arial' name=nOther" + reviewId + " value='" + rs["nOther"] + "' size=7 maxlength=50></td><td align=center>");
                if (dSource == "I")
                {
                    Response.Write("<input type=checkbox name=nOrdEnt" + reviewId);
                    if ((bool)rs["nOrdEnt"]) Response.Write(chk);
                    Response.Write("></td>");
                }
                else Response.Write("&nbsp;</td>");
                Response.Write("<td><textarea style='font:8pt Arial' rows=3 cols=50 name=nComment" + reviewId + ">" + rs["nComment"].ToString() + "</textarea>" +
                "<input type=hidden name=oComment" + reviewId + " value=\"" + rs["nComment"].ToString() + "\"></td>" +
                "<td align=center><input type=checkbox name=nDone" + reviewId + "></td></tr>\n");

                if (bgColor == oddColor) bgColor = evnColor;
                else bgColor = oddColor;
            }
            rs.Close();
            Response.Write("</table>");
            if (userJob == "Nurse" || userJob == "PCC") Response.Write("<input type=submit value=Save>");
            Response.Write("</form></body></html>");
            conn_max.Close();
            conn_max1.Close();
        }
    }
}