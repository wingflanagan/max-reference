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
    public partial class patLTFUKidney : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String patientId = Request["ID"], MRN = Request["MRN"], sqlr, sqls = "", htm, app = Request["app"], chk = " checked", patName = "", patHPhone = "", patCPhone = "", apptLoc, nextAppt = "", patWPhone = "";
            String conn_maxStr = (String)Session["conn_max"], user_id = (String)Session["user_id"], userJob, userEmail, userName, oddColor = "#E0FFFF", evnColor = "white", NCInitial = "", bgColor = oddColor;
            int dueId;
            SqlConnection conn_max, conn_max1, conn_max2;
            SqlCommand sql, sql1, sqlNC;
            SqlDataReader rs = null, rsNC = null;
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            OdbcConnection conn_mindU;
            OdbcCommand sqlm;
            OdbcDataReader rsm = null;
            conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            conn_max2 = new SqlConnection();
            conn_max2.ConnectionString = conn_maxStr;
            conn_max2.Open();
            conn_mindU = new OdbcConnection();
            conn_mindU.ConnectionString = (string)Session["conn_mindU"];
            conn_mindU.Open();
            userJob = function.GetEmployeeInfo("Job", user_id, app, conn_maxStr);
            userEmail = function.GetEmployeeInfo("Email", user_id, app, conn_maxStr);
            userName = function.GetUserInfo("UserName", user_id, conn_maxStr);

            sql = new SqlCommand("EXEC  qpagePatientInfo  @ID = " + patientId, conn_max);
            rs = sql.ExecuteReader();
            if (rs.Read())
            {
                patHPhone = rs["HomePhone"].ToString();
                patWPhone = rs["WorkPhone"].ToString();
                patCPhone = rs["CellPhone"].ToString();
                patName = rs["LastName"] + ", " + rs["FirstName"] + " U" + rs["HospitalNum"];

                sqlNC = new SqlCommand("SELECT Nurse from qNurseEmail WHERE PatientID = " + rs["PatientID"] + " and Status<>'Inactive'", conn_max2);
                rsNC = sqlNC.ExecuteReader();
                while (rsNC.Read())
                {
                    NCInitial = NCInitial + " " + rsNC["Nurse"].ToString();
                }
                rsNC.Close();



            }
            rs.Close();

            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX Kidney/Pancreas Lab Due</title></head>\n" + function.GetPatHdr(patientId, conn_maxStr) +
            "<font size=-1><b>Home Phone " + patHPhone + "&nbsp;&nbsp;<font size=-1><b>Work Phone " + patWPhone + "&nbsp;&nbsp;<font size=-1><b> Cell Phone " + patCPhone +
            "<form action=patLTFUKidney.aspx?ID=" + patientId + "&MRN=" + MRN + "&update=1 method=post>\n");
            Response.Write("<font size=3><b>MAX Kidney/Pancreas Post-Tx <br>Long Term Follow Up<br><br>");

           
            if (Request["update"] == "1") Response.Write("&nbsp;&nbsp;&nbsp;<font color=purple><b>Entry Successful!</b></font>");
            Response.Write("<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>" +
            "<tr bgcolor=lightyellow valign=bottom>");
            Response.Write("<td align=center><b>Priority</td>");
            Response.Write("<td align=center><b>Due Date*</td>" +
            "<td align=center><b>Next Clinic Date</td>" +
            "<td align=center><b>Plan*</td>" +
            "<td align=center><b>Pan_Details/RN_Comments</td>");
            Response.Write("<td align=center><b>Action</td>" +
            "<td align=center><b>Done</td>" +
            "<td align=center><b>Delete</td>");
            Response.Write("</tr>\n");

            sqlr = "SELECT DueID,nLabDt,nScheduledDt,nTAC=isnull(nTAC,0),nCSA=isnull(nCSA,0),nSIRO=isnull(nSIRO,0),nStanding=isnull(nStanding,0),nStand=isnull(nStand,0),nLefluno=isnull(nLefluno,0),nUA=isnull(nUA,0),nUAReflex=isnull(nUAReflex,0),nCMV=isnull(nCMV,0)," +
            " nAmylase=isnull(nAmylase,0),nLypase=isnull(nLypase,0),nEverol=isnull(nEverol,0),nMPA=isnull(nMPA,0),nBKSe=isnull(nBKSe,0),nBKUr=isnull(nBKUr,0),nStandKP=isnull(nStandKP,0),nUCX=isnull(nUCX,0),nLTFU=isnull(nLTFU,0),nDSA=isnull(nDSA,0),nUCulture=isnull(nUCulture,0),nOther,nPlan,nWhere=isnull(nWhere,0),nPriority=isnull(nPriority,0), nWhereComment, nRNComment,nAssistComment,nDone=isnull(nDone,0),nReviewed=isnull(nReviewed,0),DoneBy" +
            " FROM LabDue" +
            " WHERE isnull(nDone,0) = 0 AND isnull(nReviewed,0) = 0" + 
            " AND PatientID = " + patientId + 
            " ORDER BY nPriority desc,nLabDt desc";

            if (Request["update"] == "1")
            {
                // Insert new plan
                if (Request["nLabDt"].Length > 0)
                {
                    sqls = "INSERT INTO LabDue (PatientID,nLabDt,nPriority,nPlan) VALUES(" +
                    patientId + ",'" +
                    Request["nLabDt"] + "',";
                                       
                    if (Request["nPriority"] == "on") sqls = sqls + "1,'";
                    else sqls = sqls + "0,'";

                    sqls = sqls + Request["nPlan"] + "')";
                    

                    sql = new SqlCommand(sqls, conn_max);
                    sql.ExecuteNonQuery();
                }

                sql = new SqlCommand(sqlr, conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    dueId = (int)rs["DueID"];

                    
                    if (Request["btnSubmit" + dueId] == "Save")
                    {

                        if (Request["nMessage" + dueId].Length > 0)
                        {
                            sql1 = new SqlCommand("INSERT INTO LabDueAction (DueID, Message, CreationDate, CreationUserName) VALUES(" + dueId + ",'" + function.sqlStr(Request["nMessage" + dueId]) + "','" + DateTime.Now + "','" + userName + "')", conn_max1);
                            sql1.ExecuteNonQuery();

                        }

                        if (Request["nLabDt" + dueId] != null)
                        {

                            sqls = "nLabDt = '" + Request["nLabDt" + dueId] + "'" +
                            ",nOther = '" + Request["nOther" + dueId] + "'" +
                            ",nRNComment = '" + function.sqlStr(Request["nRNComment" + dueId]) + "'";
                            if (Request["nWhereUW" + dueId] == "on") sqls = sqls + ",nWhere = 'UW'";
                            else if (Request["nWhereLocal" + dueId] == "on") sqls = sqls + ",nWhere = 'Local'";
                            else sqls = sqls + ",nWhere = ''";
                            if (Request["nTAC" + dueId] == "on") sqls = sqls + ",nTAC = 1";
                            else sqls = sqls + ",nTAC = 0";
                            if (Request["nCSA" + dueId] == "on") sqls = sqls + ",nCSA = 1";
                            else sqls = sqls + ",nCSA = 0";
                            if (Request["nSIRO" + dueId] == "on") sqls = sqls + ",nSIRO = 1";
                            else sqls = sqls + ",nSIRO = 0";
                            if (Request["nStand" + dueId] == "on") sqls = sqls + ",nStand = 1";
                            else sqls = sqls + ",nStand = 0";
                            if (Request["nLefluno" + dueId] == "on") sqls = sqls + ",nLefluno = 1";
                            else sqls = sqls + ",nLefluno = 0";
                            if (Request["nUAReflex" + dueId] == "on") sqls = sqls + ",nUAReflex = 1";
                            else sqls = sqls + ",nUAReflex = 0";
                            if (Request["nUA" + dueId] == "on") sqls = sqls + ",nUA = 1";
                            else sqls = sqls + ",nUA = 0";
                            if (Request["nCMV" + dueId] == "on") sqls = sqls + ",nCMV = 1";
                            else sqls = sqls + ",nCMV = 0";
                            if (Request["nEverol" + dueId] == "on") sqls = sqls + ",nEverol = 1";
                            else sqls = sqls + ",nEverol = 0";
                            if (Request["nAmylase" + dueId] == "on") sqls = sqls + ",nAmylase = 1";
                            else sqls = sqls + ",nAmylase = 0";
                            if (Request["nLypase" + dueId] == "on") sqls = sqls + ",nLypase = 1";
                            else sqls = sqls + ",nLypase = 0";
                            if (Request["nMPA" + dueId] == "on") sqls = sqls + ",nMPA = 1";
                            else sqls = sqls + ",nMPA = 0";
                            if (Request["nBKSe" + dueId] == "on") sqls = sqls + ",nBKSe = 1";
                            else sqls = sqls + ",nBKSe = 0";
                            if (Request["nBKUr" + dueId] == "on") sqls = sqls + ",nBKUr = 1";
                            else sqls = sqls + ",nBKUr = 0";
                            if (Request["nStandKP" + dueId] == "on") sqls = sqls + ",nStandKP = 1";
                            else sqls = sqls + ",nStandKP = 0";
                            if (Request["nUCX" + dueId] == "on") sqls = sqls + ",nUCX = 1";
                            else sqls = sqls + ",nUCX = 0";
                            if (Request["nLTFU" + dueId] == "on") sqls = sqls + ",nLTFU = 1";
                            else sqls = sqls + ",nLTFU = 0";
                            if (Request["nDSA" + dueId] == "on") sqls = sqls + ",nDSA = 1";
                            else sqls = sqls + ",nDSA = 0";
                            if (Request["nUCulture" + dueId] == "on") sqls = sqls + ",nUCulture = 1";
                            else sqls = sqls + ",nUCulture = 0";
                            if (Request["nPriority" + dueId] == "on") sqls = sqls + ",nPriority = 1";
                            else sqls = sqls + ",nPriority = 0";
                            if ((Request["nDone" + dueId] == "on") && rs["DoneBy"].ToString().Length > 0) sqls = sqls + ",nDone = 1,nReviewed = 1";
                            else if (Request["nDone" + dueId] == "on") sqls = sqls + ",nDone = 1,nReviewed = 1,DoneBy = '" + userName + " " + DateTime.Now + "'";
                            

                            sql1 = new SqlCommand("UPDATE LabDue SET " + sqls + " WHERE PatientID = " + patientId + " AND DueID = " + rs["DueID"], conn_max1);
                            sql1.ExecuteNonQuery();
                        }

                        if (Request["nDelete" + dueId] == "on")
                        {
                            sql1 = new SqlCommand("DELETE FROM LabDue" +
                            " WHERE DueID = " + rs["DueID"], conn_max1);
                            sql1.ExecuteNonQuery();
                        }
                    }


                    if (Request["btnSubmit" + dueId] == "Email to Scheduler")
                    {
                        function.SendMail(userEmail, "mkr9@uw.edu", userEmail, "You have a message in MAX", "Patient: " + patName + " needs scheduling. " + function.sqlStr(Request["nMessage" + dueId]));
                        Response.Write("&nbsp;&nbsp;&nbsp;<font color=purple><b>And Email Sent!</b></font>");


                        sql1 = new SqlCommand("INSERT INTO LabDueAction (DueID, Message, CreationDate, CreationUserName) VALUES(" + dueId + ",'" + function.sqlStr(Request["nMessage" + dueId]) + " - Emailed to scheduler','" + DateTime.Now + "','" + userName + "')", conn_max1);
                        sql1.ExecuteNonQuery();

                        if (Request["nLabDt" + dueId] != null)
                        {
                            sql1 = new SqlCommand("UPDATE LabDue SET nLabDt = '" + Convert.ToDateTime(Request["nLabDt" + dueId]).AddMonths(1) + "' WHERE PatientID = " + patientId + " AND DueID = " + rs["DueID"], conn_max1);
                            sql1.ExecuteNonQuery();
                        }

                    }


                    if (Request["btnSubmit" + dueId] == "Scheduled")
                    {
                       
                        if (Request["nScheduledDt" + dueId] != null)
                        {
                            sql1 = new SqlCommand("UPDATE LabDue SET nLabDt = '" + Request["nScheduledDt" + dueId] + "', nScheduledDt = '" + Request["nScheduledDt" + dueId] + "' WHERE PatientID = " + patientId + " AND DueID = " + rs["DueID"], conn_max1);
                            sql1.ExecuteNonQuery();
                        }

                    }


                }
                rs.Close();

               
            }


            // get scheduled appt date
            apptLoc = "'046','079','536','538','535','545','564','565','534','544','537'";
            sqlm = new OdbcCommand("SELECT min(appt_start_dttm) FROM appt_sch" +
            " WHERE pat_no = '" + MRN + "'" +
            " AND appt_poc in (" + apptLoc + ")" +
            " AND appt_start_dttm > date('now')" +
            " AND rev_status = 'A'" +
            " AND appt_status = 'SCH'", conn_mindU);
            rsm = sqlm.ExecuteReader();
            if (rsm.Read() && rsm[0].ToString().Length > 0) nextAppt = rsm[0].ToString();
            rsm.Close();


            Response.Write("<tr>");
            Response.Write("<td align=center><input type=checkbox name=nPriority></td>");
            Response.Write("<td align=center><input type=text name=nLabDt size=8 style='font:8pt Arial' onBlur=\"validate_date(this,'Date')\"></td><td align=center>" + nextAppt + "&nbsp</td>" +
            "<td align=center><select name=nPlan style='font:8pt Arial'><option value='Labs'>Labs</option><option value='Scheduling'>Scheduling</option><option value='Other'>Other</option></select><br><input type=submit style=width:85px name='btnSubmit' value='Next'></td>");
            Response.Write("<td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td></tr>\n");
         
          
            sql = new SqlCommand(sqlr, conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                dueId = (int)rs["DueID"];
                Response.Write("<tr bgcolor=" + bgColor + ">");

                Response.Write("<td align=center><input type=checkbox name=nPriority" + dueId + "  ");
                if ((bool)rs["nPriority"]) Response.Write(" checked");
                Response.Write(" ></td><td align=center><input type=text name=nLabDt" + dueId + " size=8 onBlur=\"validate_date(this,'Date')\" maxlength=10 style='font:8pt Arial'  value=" + function.trim12AM(rs["nLabDt"].ToString()) + "></td>");
                Response.Write("<td align=center>" + nextAppt + "&nbsp</td><td align=center><b>" + rs["nPlan"] + "</b></td>");

                if ((String)rs["nPlan"] == "Labs")
                {
                    htm = "Standard<input type=checkbox name=nStand" + dueId;
                    if ((bool)rs["nStand"]) htm = htm + chk;
                    htm = htm + "> LTFU<input type=checkbox name=nLTFU" + dueId;
                    if ((bool)rs["nLTFU"]) htm = htm + chk;
                    htm = htm + "> Standard KP<input type=checkbox name=nStandKP" + dueId;
                    if ((bool)rs["nStandKP"]) htm = htm + chk;
                    htm = htm + "> TAC<input type=checkbox name=nTAC" + dueId;
                    if ((bool)rs["nTAC"]) htm = htm + chk;
                    htm = htm + "> <br>MPA<input type=checkbox name=nMPA" + dueId;
                    if ((bool)rs["nMPA"]) htm = htm + chk;
                    htm = htm + "> Leflunomide<input type=checkbox name=nLefluno" + dueId;
                    if ((bool)rs["nLefluno"]) htm = htm + chk;
                    htm = htm + "> CSA<input type=checkbox name=nCSA" + dueId;
                    if ((bool)rs["nCSA"]) htm = htm + chk;
                    htm = htm + "> Sirolimus<input type=checkbox name=nSIRO" + dueId;
                    if ((bool)rs["nSIRO"]) htm = htm + chk;
                    htm = htm + "> <br>Everolimus<input type=checkbox name=nEverol" + dueId;
                    if ((bool)rs["nEverol"]) htm = htm + chk;
                    htm = htm + "> Amylase<input type=checkbox name=nAmylase" + dueId;
                    if ((bool)rs["nAmylase"]) htm = htm + chk;
                    htm = htm + "> Lipase<input type=checkbox name=nLypase" + dueId;
                    if ((bool)rs["nLypase"]) htm = htm + chk;
                    htm = htm + "> UA Pr/Cr (reflex UCX)<input type=checkbox name=nUAReflex" + dueId;
                    if ((bool)rs["nUAReflex"]) htm = htm + chk;
                    htm = htm + "> UA Pr/Cr<input type=checkbox name=nUA" + dueId;
                    if ((bool)rs["nUA"]) htm = htm + chk;
                    htm = htm + "> U Culture<input type=checkbox name=nUCulture" + dueId;
                    if ((bool)rs["nUCulture"]) htm = htm + chk;
                    htm = htm + "> UCX<input type=checkbox name=nUCX" + dueId;
                    if ((bool)rs["nUCX"]) htm = htm + chk;
                    htm = htm + "> BK Urine<input type=checkbox name=nBKUr" + dueId;
                    if ((bool)rs["nBKUr"]) htm = htm + chk;
                    htm = htm + "> <br>BK Serum<input type=checkbox name=nBKSe" + dueId;
                    if ((bool)rs["nBKSe"]) htm = htm + chk;
                    htm = htm + "> CMV<input type=checkbox name=nCMV" + dueId;
                    if ((bool)rs["nCMV"]) htm = htm + chk;

                    htm = htm + "> DSA<input type=checkbox name=nDSA" + dueId;
                    if ((bool)rs["nDSA"]) htm = htm + chk;

                    Response.Write("<td>" + htm + "> <input type=text style='font:8pt Arial' name=nOther" + dueId + " value='" + rs["nOther"] + "' size=5 maxlength=50>");
                    Response.Write("<br>Where: UW<input type=checkbox name=nWhereUW" + dueId + " ");
                    if ((String)rs["nWhere"] == "UW") Response.Write(" checked");
                    Response.Write("> Local<input type=checkbox name=nWhereLocal" + dueId + "  ");
                    if ((String)rs["nWhere"] == "Local") Response.Write(" checked");
                    Response.Write("><br>RN Comments:<br><textarea style='font:8pt Arial' rows=4 cols=50 name=nRNComment" + dueId + ">" + rs["nRNComment"].ToString() + "</textarea></td><td>" + rs["nAssistComment"].ToString().Replace("\r\n", "<br>"));

                    sqlNC = new SqlCommand("SELECT * from LabDueAction WHERE DueID = " + dueId + " order by CreationDate", conn_max2);
                    rsNC = sqlNC.ExecuteReader();
                    while (rsNC.Read())
                    {
                        Response.Write("<br>" + Convert.ToDateTime(rsNC["CreationDate"]).ToString("MM/dd/yyyy") + ": " + rsNC["Message"].ToString() + " <i>by " + rsNC["CreationUserName"].ToString() + "</i>");

                    }
                    rsNC.Close();
                    if (userJob == "Nurse" || userJob == "PCC") Response.Write("<br><textarea style='font:8pt Arial' rows=2 cols=50 name=nMessage" + dueId + "></textarea><table style='font:8pt Arial' width=100%><tr><td align=right><input type=submit style=width:85px name='btnSubmit" + dueId + "' value='Save'></td></tr></table>");
                    Response.Write("</td><td align=center><input type=checkbox name=nDone" + dueId + "></td><td align=center><input type=checkbox name=nDelete" + dueId + "></td>");
                }
                else if ((String)rs["nPlan"] == "Scheduling")
                {
                    Response.Write("<td><textarea style='font:8pt Arial' rows=5 cols=50 name=nRNComment" + dueId + ">" + rs["nRNComment"].ToString() + "</textarea></td><td>");
                    sqlNC = new SqlCommand("SELECT * from LabDueAction WHERE DueID = " + dueId + " order by CreationDate", conn_max2);
                    rsNC = sqlNC.ExecuteReader();
                    while (rsNC.Read())
                    {
                        Response.Write("<br>" + Convert.ToDateTime(rsNC["CreationDate"]).ToString("MM/dd/yyyy") + ": " + rsNC["Message"].ToString() + " <i>by " + rsNC["CreationUserName"].ToString() + "</i>");

                    }
                    rsNC.Close();
                    if (userJob == "Nurse" || userJob == "PCC")
                    {
                        if (rs["nScheduledDt"].ToString().Length > 0) Response.Write("<br><textarea style='font:8pt Arial' rows=2 cols=50 name=nMessage" + dueId + "></textarea><table style='font:8pt Arial' width=100%><tr><td align=right><input type=submit style=width:85px name='btnSubmit" + dueId + "' value='Save'></tr></td><tr><td><input type=submit style=width:120px name='btnSubmit" + dueId + "' value='Email to Scheduler'><i>(adds 1 month to due date)</i></tr></td><tr><td><font color=red>SCHEDULED for " + String.Format("{0:MM/dd/yyyy}",rs["nScheduledDt"]) + "</font></tr></td></table>");
                        else Response.Write("<br><textarea style='font:8pt Arial' rows=2 cols=50 name=nMessage" + dueId + "></textarea><table style='font:8pt Arial' width=100%><tr><td align=right><input type=submit style=width:85px name='btnSubmit" + dueId + "' value='Save'></tr></td><tr><td><input type=submit style=width:120px name='btnSubmit" + dueId + "' value='Email to Scheduler'><i>(adds 1 month to due date)</i></tr></td><tr><td><input type=submit style=width:85px name='btnSubmit" + dueId + "' value='Scheduled'>for <input type=text name=nScheduledDt" + dueId + " size=7 style='font:7pt Arial' onBlur=\"validate_date(this,'Scheduled Date')\"><i>(changes due date)</i></tr></td></table>");
                        

                    }
                        Response.Write("</td><td align=center><input type=checkbox name=nDone" + dueId + "></td><td align=center><input type=checkbox name=nDelete" + dueId + "></td>");
                }
                else if ((String)rs["nPlan"] == "Other")
                {
                    Response.Write("<td><textarea style='font:8pt Arial' rows=5 cols=50 name=nRNComment" + dueId + ">" + rs["nRNComment"].ToString() + "</textarea></td><td>");
                    sqlNC = new SqlCommand("SELECT * from LabDueAction WHERE DueID = " + dueId + " order by CreationDate", conn_max2);
                    rsNC = sqlNC.ExecuteReader();
                    while (rsNC.Read())
                    {
                        Response.Write("<br>" + Convert.ToDateTime(rsNC["CreationDate"]).ToString("MM/dd/yyyy") + ": " + rsNC["Message"].ToString() + " <i>by " + rsNC["CreationUserName"].ToString() + "</i>");

                    }
                    rsNC.Close();
                    if (userJob == "Nurse" || userJob == "PCC") Response.Write("<br><textarea style='font:8pt Arial' rows=2 cols=50 name=nMessage" + dueId + "></textarea><table style='font:8pt Arial' width=100%><tr><td align=right><input type=submit style=width:85px name='btnSubmit" + dueId + "' value='Save'></td></tr></table>");
                    Response.Write("</td><td align=center><input type=checkbox name=nDone" + dueId + "></td><td align=center><input type=checkbox name=nDelete" + dueId + "></td>");
                }
                Response.Write("</tr>\n");
                if (bgColor == oddColor) bgColor = evnColor;
                else bgColor = oddColor;
            }
            rs.Close();
            Response.Write("</table>");

            Response.Write("</form>");


            Response.Write("<hr><b>Past Done Plans</b><br><br><table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>" +
       "<tr bgcolor=lightyellow valign=bottom>");
            Response.Write("<td align=center><b>Priority</td>");
            Response.Write("<td align=center><b>Due Date</td>" +
            "<td align=center><b>Plan</td>" +
            "<td align=center><b>Plan Details/RN Comments</td>");
            Response.Write("<td align=center><b>Action</td>" );
    

            Response.Write("</tr>\n");

            sqlr = "SELECT DueID,nLabDt,nTAC=isnull(nTAC,0),nCSA=isnull(nCSA,0),nSIRO=isnull(nSIRO,0),nPriority=isnull(nPriority,0),nStand=isnull(nStand,0),nLefluno=isnull(nLefluno,0),nUAReflex=isnull(nUAReflex,0),nUA=isnull(nUA,0),nCMV=isnull(nCMV,0)," +
                " nAmylase=isnull(nAmylase,0),nLypase=isnull(nLypase,0),nEverol=isnull(nEverol,0),nMPA=isnull(nMPA,0),nBKSe=isnull(nBKSe,0),nBKUr=isnull(nBKUr,0),nStandKP=isnull(nStandKP,0),nUCX=isnull(nUCX,0),nLTFU=isnull(nLTFU,0),nDSA=isnull(nDSA,0),nUCulture=isnull(nUCulture,0),nOther,nWhere,nPlan, nWhereComment, nRNComment,nAssistComment,nDone=isnull(nDone,0),nReviewed=isnull(nReviewed,0),DoneBy" +
                " FROM LabDue" +
                " WHERE (isnull(nReviewed,0) = 1 OR isnull(nDone,0) = 1) AND PatientID = " + patientId +
                " ORDER BY nLabDt desc";

            sql = new SqlCommand(sqlr, conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {

                dueId = (int)rs["DueID"];
                Response.Write("<tr bgcolor=" + bgColor + ">");

                Response.Write("<td align=center><input type=checkbox  ");
                if ((bool)rs["nPriority"]) Response.Write(" checked");


                Response.Write(" ></td><td align=center><input type=text name=nLabDt" + dueId + " value='" + function.trim12AM(rs["nLabDt"].ToString()) + "' size=8 style='font:8pt Arial' onBlur=\"validate_date(this,'Date')\"></td>");
                Response.Write("<td align=center>" + rs["nPlan"] + "</td>");
                Response.Write("<td>");
                if ((bool)rs["nStand"]) Response.Write("Standard K, ");
                if ((bool)rs["nLTFU"]) Response.Write("LTFU, ");
                if ((bool)rs["nStandKP"]) Response.Write("Standard KP, ");
                if ((bool)rs["nTAC"]) Response.Write("TAC, ");
                if ((bool)rs["nMPA"]) Response.Write("MPA, ");
                if ((bool)rs["nLefluno"]) Response.Write("Leflunomide, ");
                if ((bool)rs["nCSA"]) Response.Write("CSA, ");
                if ((bool)rs["nSIRO"]) Response.Write("Sirolimus, ");
                if ((bool)rs["nEverol"]) Response.Write("Everolimus, ");
                if ((bool)rs["nUAReflex"]) Response.Write("UA Pr/Cr (reflex UCX), ");
                if ((bool)rs["nUA"]) Response.Write("UA Pr/Cr, ");
                if ((bool)rs["nUCX"]) Response.Write("UCX, ");
                if ((bool)rs["nBKUr"]) Response.Write("BK Urine, ");
                if ((bool)rs["nBKSe"]) Response.Write("BK Serum, ");
                if ((bool)rs["nCMV"]) Response.Write("CMV, ");
                if ((bool)rs["nAmylase"]) Response.Write("Amylase, ");
                if ((bool)rs["nLypase"]) Response.Write("Lipase, ");
                if ((bool)rs["nUCulture"]) Response.Write("U Culture, ");
                if ((bool)rs["nDSA"]) Response.Write("DSA, ");
                Response.Write("<br>" + rs["nOther"] );


                Response.Write( rs["nRNComment"].ToString().Replace("\r\n", "<br>") + "</td>" +
                "<td>" + rs["nAssistComment"].ToString().Replace("\r\n", "<br>") );

                sqlNC = new SqlCommand("SELECT * from LabDueAction WHERE DueID = " + dueId + " order by CreationDate", conn_max2);
                rsNC = sqlNC.ExecuteReader();
                while (rsNC.Read())
                {
                    Response.Write("<br>" + Convert.ToDateTime(rsNC["CreationDate"]).ToString("MM/dd/yyyy") + ": " + rsNC["Message"].ToString() + " <i>by " + rsNC["CreationUserName"].ToString() + "</i>");

                }
                rsNC.Close();

                Response.Write("</td></tr>\n");

                if (bgColor == oddColor) bgColor = evnColor;
                else bgColor = oddColor;

            }

            rs.Close();
            Response.Write("</table>");




            Response.Write("</body></html>");
            conn_max.Close();
            conn_max1.Close();
            conn_max2.Close();
            conn_mindU.Close();
        }
    }
}
