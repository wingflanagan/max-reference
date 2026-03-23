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
    public partial class patTestSchedule : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String patientId=Request["ID"],sqlh="",sqlr,sqls="",nSource,dSource,htm,chk=" checked";
            String conn_maxStr=(String)Session["conn_max"],user_id=(String)Session["user_id"],userJob,oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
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
                if (nSource == "E") sqlh = " AND nSource != 'I'";
                else sqlh = " AND nSource = '" + nSource + "'";
            }
            if (Request["due"] == "F") sqlh = sqlh + " AND nLabDt > '" + function.trimTime(DateTime.Now.ToString()) + "' AND isnull(nDone,0) = 0";
            else if (Request["due"] == "D") sqlh = sqlh + " AND isnull(nDone,0) = 1";
            else sqlh = sqlh + " AND nLabDt <= '" + function.trimTime(DateTime.Now.ToString()) + "' AND isnull(nDone,0) = 0";
            
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX Lung Test Schedule</title></head>\n" + function.GetPatHdr(patientId,conn_maxStr) +
            "<form action=patTestSchedule.aspx?ID="+patientId+" method=post>" +
            "<table border=0 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td>Tests Due <SELECT name=due>" +
            "<OPTION>Past/Present</OPTION>" +
            "<OPTION VALUE=F");
            if (Request["due"] == "F") Response.Write(" selected");
            Response.Write(">Future</OPTION>" +
            "<OPTION VALUE=D");
            if (Request["due"] == "D") Response.Write(" selected");
            Response.Write(">Done</OPTION></SELECT>&nbsp;&nbsp;" +
            "Source <SELECT name=nSource>" +
            "<OPTION VALUE=A>All</OPTION><OPTION VALUE=E");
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
            "<input type=submit value=Submit></td></tr></table></form>\n" +
            "<form action=patTestSchedule.aspx?ID="+patientId+"&update=1 method=post>\n" +
            "<input type=hidden name=due value=" + Request["due"] + ">\n" +
            "<input type=hidden name=nSource value=" + nSource + ">\n");
            if (userJob == "Nurse" || userJob == "PCC") Response.Write("<input type=submit value=Save>");
            Response.Write("<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>" +
            "<tr bgcolor=lightyellow valign=bottom>" +
            "<td align=center><b>Next Lab Date</td>" +
            "<td align=center><b>Source</td>" +
            "<td align=center><b>Labs</td>");
            if (nSource.Substring(0,1) != "E") Response.Write("<td align=center><b>Orders<br>Entered</td>");
            Response.Write("<td align=center><b>Comments</td>" +
            "<td align=center><b>Done</td></tr>\n");

            sqlr = "SELECT ReviewID,nLabDt,nSource,nTAC=isnull(nTAC,0),nCSA=isnull(nCSA,0),nSIRO=isnull(nSIRO,0),nBMP=isnull(nBMP,0),nCBD=isnull(nCBD,0),nLFT=isnull(nLFT,0),nCMV=isnull(nCMV,0)," +
            " nEBV=isnull(nEBV,0),nPOSA=isnull(nPOSA,0),nVORI=isnull(nVORI,0),nOther,nOrdEnt=isnull(nOrdEnt,0),nComment,nDone=isnull(nDone,0)" +
            " FROM ImmunoReview" +
            " WHERE PatientID = " + patientId + sqlh +
            " ORDER BY nLabDt";
            
            if (Request["update"] == "1")
            {
                sql = new SqlCommand(sqlr,conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    reviewId = (int)rs["ReviewID"];
                    if (Request["nLabDt"+reviewId].Length == 0)
                    {
                        Response.Write("<font color=red>Next Lab Date must not be blank.");
                        return;
                    }
                    sqls = "nLabDt = '" + Request["nLabDt"+reviewId] + "'" +
                    ",nSource = '" + Request["nSource"+reviewId] + "'" +
                    ",nOther = '" + Request["nOther"+reviewId] + "'" +
                    ",nComment = '" + function.sqlStr(Request["nComment"+reviewId]) + "'";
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

                    sql1 = new SqlCommand("UPDATE ImmunoReview SET " + sqls + " WHERE PatientID = "+patientId+" AND ReviewID = "+rs["ReviewID"],conn_max1);
                    sql1.ExecuteNonQuery();
                }
                rs.Close();
                
                if (Request["nLabDt"].Length > 0)
                {
                    sqls = "INSERT INTO ImmunoReview (PatientID,LabDate,Removed,RemovedLiver,RemovedKP,RemovedLung,RemovedHeart,nLabDt,nSource,nTAC,nCSA,nSIRO,nBMP,nCBD,nLFT,nCMV,nEBV,nPOSA,nVORI,nOrdEnt,nOther,nComment) VALUES(" +
                    patientId + ",'" +
                    DateTime.Now + "',1,1,1,1,1,'" +
                    Request["nLabDt"] + "','" +
                    Request["nrSource"] + "',";
                    if (Request["nTAC"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nCSA"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nSIRO"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nBMP"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nCBD"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nLFT"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nCMV"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nEBV"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nPOSA"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nVORI"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nOrdEnt"] == "on") sqls = sqls + "1,'";
                    else sqls = sqls + "0,'";
                    sqls = sqls + Request["nOther"] + "','" +
                    function.sqlStr(Request["nComment"]) + "')";
                    sql = new SqlCommand(sqls, conn_max);
                    sql.ExecuteNonQuery();
                }
            }
            Response.Write("<tr><td align=center><input type=text name=nLabDt size=8 style='font:8pt Arial' onBlur=\"validate_date(this,'Date')\"></td>" +
            "<td align=center><SELECT style='font:8pt Arial' name=nrSource>" +
            "<OPTION VALUE=E></OPTION>" +
            "<OPTION VALUE=E>External</OPTION>" +
            "<OPTION VALUE=EE>External (EPIC)</OPTION>" +
            "<OPTION VALUE=EI>External (Interpath)</OPTION>" +
            "<OPTION VALUE=EL>External (LabCorp)</OPTION>" +
            "<OPTION VALUE=EQ>External (Quest)</OPTION>" +
            "<OPTION VALUE=I>Internal</OPTION>" +
            "</SELECT></td>" +
            "<td>TAC<input type=checkbox name=nTAC> CSA<input type=checkbox name=nCSA> SIRO<input type=checkbox name=nSIRO> BMP<input type=checkbox name=nBMP> CBD<input type=checkbox name=nCBD> " +
            "LFT<input type=checkbox name=nLFT> <br>CMV<input type=checkbox name=nCMV> EBV<input type=checkbox name=nEBV> POSA<input type=checkbox name=nPOSA> VORI<input type=checkbox name=nVORI>" +
            "Other <input type=text style='font:8pt Arial' name=nOther size=7 maxlength=50></td>");
            if (nSource.Substring(0,1) != "E") Response.Write("<td align=center><input type=checkbox name=nOrdEnt></td>");
            Response.Write("<td><textarea style='font:8pt Arial' rows=3 cols=50 name=nComment></textarea></td><td>&nbsp;</td></tr>\n");

            sql = new SqlCommand(sqlr,conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                reviewId = (int)rs["ReviewID"];
                Response.Write("<tr bgcolor=" + bgColor + ">" +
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
                
                Response.Write("<td>" + htm + "> Other <input type=text style='font:8pt Arial' name=nOther" + reviewId + " value='" + rs["nOther"] + "' size=7 maxlength=50></td>");
                if (nSource.Substring(0,1) != "E")
                {
                    Response.Write("<td align=center>");
                    if (dSource == "I")
                    {
                        Response.Write("<input type=checkbox name=nOrdEnt" + reviewId);
                        if ((bool)rs["nOrdEnt"]) Response.Write(chk);
                        Response.Write("></td>");
                    }
                    else Response.Write("&nbsp;</td>");
                }
                Response.Write("<td><textarea style='font:8pt Arial' rows=3 cols=50 name=nComment" + reviewId + ">" + rs["nComment"].ToString() + "</textarea></td>" +
                "<td align=center><input type=checkbox name=nDone" + reviewId);
                if ((bool)rs["nDone"]) Response.Write(chk);
                Response.Write("></td></tr>\n");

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