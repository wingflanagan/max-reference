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
    public partial class patLabDue : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String patientId = Request["ID"], MRN = Request["MRN"], sqlh = "", sqlr, sqls = "", htm, app = Request["app"], chk = " checked", patHPhone = "", patCPhone = "", apptLoc, nextAppt ="", patWPhone = "";
            String conn_maxStr = (String)Session["conn_max"], user_id = (String)Session["user_id"], userJob, userName, oddColor = "#E0FFFF", evnColor = "white", NCInitial = "", bgColor = oddColor;
            int dueId;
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

            sql = new SqlCommand("EXEC  qpagePatientInfo  @ID = " + patientId, conn_max);
            rs = sql.ExecuteReader();
            if (rs.Read())
            {
                patHPhone = rs["HomePhone"].ToString();
                patWPhone = rs["WorkPhone"].ToString();
                patCPhone = rs["CellPhone"].ToString();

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
            "<form action=patLabDue.aspx?ID=" + patientId + "&MRN=" + MRN + "&update=1 method=post>\n");
            Response.Write("<font size=3><b>MAX Kidney/Pancreas Post-Tx Lab Due <br><br>");

            if (userJob == "Nurse" || userJob == "PCC") Response.Write("<input type=submit value=Save>");
            if (Request["update"] == "1") Response.Write("&nbsp;&nbsp;&nbsp;<font color=purple><b>Save Successful!</b></font>");
            Response.Write("<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>" +
            "<tr bgcolor=lightyellow valign=bottom>");
            Response.Write("<td align=center><b>Reviewed</td>");
            Response.Write("<td align=center><b>Next Lab Due</td>" +
            "<td align=center><b>Telemedicine Visit Labs</td>" +  
            "<td align=center><b>Next Clinic Date</td>" +  
            "<td align=center><b>Labs</td>" +
            "<td align=center><b>Where</td>");
            Response.Write("<td align=center><b>RN Comments</td>" +
            "<td align=center><b>Assistant Comments</td>" +
            "<td align=center><b>All Labs Received</td>");
            if (userJob == "Nurse") Response.Write("<td align=center><b>Delete</td>");
            Response.Write("</tr>\n");

            sqlr = "SELECT DueID,nLabDt,nTAC=isnull(nTAC,0),nCSA=isnull(nCSA,0),nSIRO=isnull(nSIRO,0),nStanding=isnull(nStanding,0),nStand=isnull(nStand,0),nLefluno=isnull(nLefluno,0),nUA=isnull(nUA,0),nUAReflex=isnull(nUAReflex,0),nCMV=isnull(nCMV,0)," +
            " nAmylase=isnull(nAmylase,0),nLypase=isnull(nLypase,0),nEverol=isnull(nEverol,0),nMPA=isnull(nMPA,0),nBKSe=isnull(nBKSe,0),nBKUr=isnull(nBKUr,0),nStandKP=isnull(nStandKP,0),nUCX=isnull(nUCX,0),nLTFU=isnull(nLTFU,0),nDSA=isnull(nDSA,0),nAlloSure=isnull(nAlloSure,0),nProspera=isnull(nProspera,0),nUCulture=isnull(nUCulture,0),nOther,nWhere,nNeph=isnull(nNeph,0), nWhereComment, nRNComment,nAssistComment,nTelemedicine=isnull(nTelemedicine,0),nDone=isnull(nDone,0),nReviewed=isnull(nReviewed,0),DoneBy" +
            " FROM LabDue" +
            " WHERE isnull(nReviewed,0) = 0 AND PatientID = " + patientId + sqlh +
            " ORDER BY nLabDt desc";

            if (Request["update"] == "1")
            {
                sql = new SqlCommand(sqlr, conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    dueId = (int)rs["DueID"];
                    sqls = "nLabDt = '" + Request["nLabDt" + dueId] + "'" +
                    ",nOther = '" + Request["nOther" + dueId] + "'" +
                    ",nWhereComment = '" + function.sqlStr(Request["nWhereComment" + dueId]) + "'" +
                    ",nAssistComment = '" + function.sqlStr(Request["nAssistComment" + dueId]) + "'" +
                    ",nRNComment = '" + function.sqlStr(Request["nRNComment" + dueId]) + "'";
                    if (Request["nWhereUW" + dueId] == "on") sqls = sqls + ",nWhere = 'UW'";
                    else if (Request["nWhereLocal" + dueId] == "on") sqls = sqls + ",nWhere = 'Local'";
                    else if (Request["nWhereLocalNeph" + dueId] == "on") sqls = sqls + ",nWhere = 'Local Neph'";
                    else sqls = sqls + ",nWhere = ''";
                    if (Request["nTAC" + dueId] == "on") sqls = sqls + ",nTAC = 1";
                    else sqls = sqls + ",nTAC = 0";
                    if (Request["nCSA" + dueId] == "on") sqls = sqls + ",nCSA = 1";
                    else sqls = sqls + ",nCSA = 0";
                    if (Request["nSIRO" + dueId] == "on") sqls = sqls + ",nSIRO = 1";
                    else sqls = sqls + ",nSIRO = 0";
                    if (Request["nStand" + dueId] == "on") sqls = sqls + ",nStand = 1";
                    else sqls = sqls + ",nStand = 0";
                    if (Request["nStanding" + dueId] == "on") sqls = sqls + ",nStanding = 1";
                    else sqls = sqls + ",nStanding = 0";
                    if (Request["nTelemedicine" + dueId] == "on") sqls = sqls + ",nTelemedicine = 1";
                    else sqls = sqls + ",nTelemedicine = 0";
                    if (Request["nNeph" + dueId] == "on") sqls = sqls + ",nNeph = 1";
                    else sqls = sqls + ",nNeph = 0";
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
                    if (Request["nAlloSure" + dueId] == "on") sqls = sqls + ",nAlloSure = 1";
                    else sqls = sqls + ",nAlloSure = 0";
                    if (Request["nProspera" + dueId] == "on") sqls = sqls + ",nProspera = 1";
                    else sqls = sqls + ",nProspera = 0";
                    if (Request["nUCulture" + dueId] == "on") sqls = sqls + ",nUCulture = 1";
                    else sqls = sqls + ",nUCulture = 0";
                    if ((Request["nDone" + dueId] == "on") && rs["DoneBy"].ToString().Length > 0) sqls = sqls + ",nDone = 1";
                    else if (Request["nDone" + dueId] == "on") sqls = sqls + ",nDone = 1,DoneBy = '" + userName + " " + DateTime.Now + "'";
                    if (Request["nReviewed" + dueId] == "on") sqls = sqls + ",nReviewed = 1";
                    else sqls = sqls + ",nReviewed = 0";

                    sql1 = new SqlCommand("UPDATE LabDue SET " + sqls + " WHERE PatientID = " + patientId + " AND DueID = " + rs["DueID"], conn_max1);
                    sql1.ExecuteNonQuery();

                    if (Request["nDelete" + dueId] == "on")
                    {
                        sql1 = new SqlCommand("DELETE FROM LabDue" +
                        " WHERE DueID = " + rs["DueID"], conn_max1);
                        sql1.ExecuteNonQuery();
                    }
                }
                rs.Close();

                if (Request["nLabDt"].Length > 0)
                {
                    sqls = "INSERT INTO LabDue (PatientID,nLabDt,nTAC,nCSA,nSIRO,nStand,nStanding,nTelemedicine,nNeph,nLefluno,nUAReflex,nUA,nCMV,nEverol,nAmylase,nLypase,nMPA,nBKSe,nBKUr,nStandKP,nUCX,nLTFU,nDSA,nAlloSure,nProspera,nUCulture,nWhere,nOther,nWhereComment,nRNComment,nAssistComment) VALUES(" +
                    patientId + ",'" +
                    Request["nLabDt"] + "',";
                    if (Request["nTAC"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nCSA"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nSIRO"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nStand"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nStanding"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nTelemedicine"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nNeph"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nLefluno"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nUAReflex"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nUA"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nCMV"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nEverol"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nAmylase"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nLypase"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nMPA"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nBKSe"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nBKUr"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nStandKP"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nUCX"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nLTFU"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nDSA"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nAlloSure"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nProspera"] == "on") sqls = sqls + "1,";
                    else sqls = sqls + "0,";
                    if (Request["nUCulture"] == "on") sqls = sqls + "1,'";
                    else sqls = sqls + "0,'";
                    if (Request["nWhereUW"] == "on") sqls = sqls + "UW" + "','";
                    else if (Request["nWhereLocal"] == "on") sqls = sqls + "Local" + "','";
                    else if (Request["nWhereLocalNeph"] == "on") sqls = sqls + "Local Neph" + "','";
                    else sqls = sqls + "' ,'";
                    sqls = sqls + Request["nOther"] + "','" +
                    function.sqlStr(Request["nWhereComment"]) + "','" +
                    function.sqlStr(Request["nRNComment"]) + "','" +

                    function.sqlStr(Request["nAssistComment"]) + "')";

                    sql = new SqlCommand(sqls, conn_max);
                    sql.ExecuteNonQuery();
                }
            }


            // get scheduled appt date
            apptLoc = "'046','079','536','538','535','545','564','565','534','544','537'";
            sqlm = new SqlCommand("SELECT min(appt_start_dttm) FROM appt_sch" +
            " WHERE pat_no = '" + MRN + "'" +
            " AND appt_poc in (" + apptLoc + ")" +
            " AND appt_start_dttm > getdate()" +
            " AND rev_status = 'A'" +
            " AND appt_status = 'SCH'", conn_mindU);
            rsm = sqlm.ExecuteReader();
            if (rsm.Read() && rsm[0].ToString().Length > 0) nextAppt = rsm[0].ToString();
            rsm.Close();
            

            Response.Write("<tr>");
            Response.Write("<td>&nbsp;</td>");
            Response.Write("<td align=center><input type=text name=nLabDt size=8 style='font:8pt Arial' onBlur=\"validate_date(this,'Date')\"></td><td align=center><input type=checkbox name=nTelemedicine></td><td align=center>" + nextAppt + "&nbsp</td>" +
            "<td>Standard<input type=checkbox name=nStand> LTFU<input type=checkbox name=nLTFU> Standard KP<input type=checkbox name=nStandKP> TAC<input type=checkbox name=nTAC>\n");

            if ((NCInitial.Contains("JB")) || (NCInitial.Contains("CL")) || (NCInitial.Contains("JM")))
            {
                Response.Write("<br>MPA<input type=checkbox name=nMPA> Leflunomide<input type=checkbox name=nLefluno> CSA<input type=checkbox name=nCSA> Sirolimus<input type=checkbox name=nSIRO>" +
                "<br>Everolimus<input type=checkbox name=nEverol> Amylase<input type=checkbox name=nAmylase> Lipase<input type=checkbox name=nLypase> UA Pr/Cr (reflex UCX)<input type=checkbox name=nUAReflex> UA Pr/Cr<input type=checkbox name=nUA> U Culture<input type=checkbox name=nUCulture> UCX<input type=checkbox name=nUCX> BK Urine<input type=checkbox name=nBKUr>" +
                "<br>BK Serum<input type=checkbox name=nBKSe> CMV<input type=checkbox name=nCMV>");
            }
            else
            {
                Response.Write("Amylase<input type=checkbox name=nAmylase> Lipase<input type=checkbox name=nLypase> UA Pr/Cr (reflex UCX)<input type=checkbox name=nUAReflex> UA Pr/Cr<input type=checkbox name=nUA> U Culture<input type=checkbox name=nUCulture>");
            }

            Response.Write("DSA<input type=checkbox name=nDSA> AlloSure<input type=checkbox name=nAlloSure> Prospera<input type=checkbox name=nProspera> <br> <input type=text style='font:8pt Arial' name=nOther size=15 maxlength=50></td>");
            Response.Write("<td align=center>UW<input type=checkbox name=nWhereUW> Local<input type=checkbox name=nWhereLocal><br>Standing<input type=checkbox name=nStanding><br>Local Neph<input type=checkbox name=nNeph><br><input type=text style='font:8pt Arial' name=nWhereComment size=12 maxlength=500></td>");
            Response.Write("<td><textarea style='font:8pt Arial' rows=7 cols=50 name=nRNComment></textarea></td>");
            Response.Write("<td><textarea style='font:8pt Arial' rows=7 cols=70 name=nAssistComment></textarea></td><td>&nbsp;</td>");
            if (userJob == "Nurse") Response.Write("<td>&nbsp;</td>");
            Response.Write("</tr>\n");

            sql = new SqlCommand(sqlr, conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                dueId = (int)rs["DueID"];
                Response.Write("<tr bgcolor=" + bgColor + ">");

                Response.Write("<td align=center><input type=checkbox name=nReviewed" + dueId + "  ");
                if ((bool)rs["nReviewed"]) Response.Write(" checked");


                Response.Write(" ></td><td align=center><input type=text name=nLabDt" + dueId + " size=8 onBlur=\"validate_date(this,'Date')\" maxlength=10 style='font:8pt Arial'  value=" + function.trim12AM(rs["nLabDt"].ToString()) + "></td>");

                Response.Write("<td align=center><input type=checkbox name=nTelemedicine" + dueId + "  ");
                if ((bool)rs["nTelemedicine"]) Response.Write(" checked");

                Response.Write(" ></td><td align=center>" + nextAppt + "&nbsp</td>");
                htm = "Standard<input type=checkbox name=nStand" + dueId;
                if ((bool)rs["nStand"]) htm = htm + chk;
                htm = htm + "> LTFU<input type=checkbox name=nLTFU" + dueId;
                if ((bool)rs["nLTFU"]) htm = htm + chk;
                htm = htm + "> Standard KP<input type=checkbox name=nStandKP" + dueId;
                if ((bool)rs["nStandKP"]) htm = htm + chk;
                htm = htm + "> TAC<input type=checkbox name=nTAC" + dueId;
                if ((bool)rs["nTAC"]) htm = htm + chk;

                if ((NCInitial.Contains("JB")) || (NCInitial.Contains("CL")) || (NCInitial.Contains("JM")))
                {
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
                }
                else
                {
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
                }


                htm = htm + "> DSA<input type=checkbox name=nDSA" + dueId;
                if ((bool)rs["nDSA"]) htm = htm + chk;
                htm = htm + "> AlloSure<input type=checkbox name=nAlloSure" + dueId;
                if ((bool)rs["nAlloSure"]) htm = htm + chk;
                htm = htm + "> Prospera<input type=checkbox name=nProspera" + dueId;
                if ((bool)rs["nProspera"]) htm = htm + chk;

                Response.Write("<td>" + htm + "> <input type=text style='font:8pt Arial' name=nOther" + dueId + " value='" + rs["nOther"] + "' size=15 maxlength=50></td>");
                Response.Write("<td align=center>UW<input type=checkbox name=nWhereUW" + dueId + " ");
                if ((String)rs["nWhere"] == "UW") Response.Write(" checked");
                Response.Write("> Local<input type=checkbox name=nWhereLocal" + dueId + "  ");
                if ((String)rs["nWhere"] == "Local") Response.Write(" checked");
                Response.Write("><br>Standing<input type=checkbox name=nStanding" + dueId + "  ");
                if ((bool)rs["nStanding"]) Response.Write(" checked");
                Response.Write("><br>Local Neph<input type=checkbox name=nNeph" + dueId + "  ");
                if ((bool)rs["nNeph"]) Response.Write(" checked");
                Response.Write("><br><input type=text style='font:8pt Arial' name=nWhereComment" + dueId + " value='" + rs["nWhereComment"] + "' size=12 maxlength=500></td>");
                Response.Write("<td><textarea style='font:8pt Arial' rows=7 cols=50 name=nRNComment" + dueId + ">" + rs["nRNComment"].ToString() + "</textarea></td><td><textarea style='font:8pt Arial' rows=7 cols=70 name=nAssistComment" + dueId + ">" + rs["nAssistComment"].ToString() + "</textarea></td>");

                if ((bool)rs["nDone"]) Response.Write("<td align=center>by " + rs["DoneBy"] + "</td>");
                else Response.Write("<td align=center><input type=checkbox name=nDone" + dueId + "></td>");
                if (userJob == "Nurse") Response.Write("<td align=center><input type=checkbox name=nDelete" + dueId + "></td>");
                Response.Write("</tr>\n");
                if (bgColor == oddColor) bgColor = evnColor;
                else bgColor = oddColor;
            }
            rs.Close();
            Response.Write("</table>");

            Response.Write("</form>");

            if ((NCInitial.Contains("CK")) || (NCInitial.Contains("LS")) || (NCInitial.Contains("HC"))) 
            {
                Response.Write("<hr><b>Tasks Due List</b><br><form action=patLabDue.aspx?ID=" + patientId + "&MRN=" + MRN + "&update=2 method=post> ");
            if (userJob == "Nurse") Response.Write("<input type=submit value=Save>");
            if (Request["update"] == "2") Response.Write("&nbsp;&nbsp;&nbsp;<font color=purple><b>Save Successful!</b></font>");
                
            Response.Write("<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>" +
            "<tr bgcolor=lightyellow valign=bottom>");
            Response.Write("<td align=center><b>Done</td>");
            Response.Write("<td align=center><b>Task Due Date</td>" +
            "<td align=center><b>Task Description</td>" +
            "<td align=center><b>For</td>");
           
            Response.Write("</tr>\n");

            sqlr = "SELECT *  FROM Reminder" +
                " WHERE ReminderFor in ('Lauren Stapleton','Colette Kaimakis','Huimin Chen') AND PatientID = " + patientId +
                " ORDER BY ReminderDate desc";

            if (Request["update"] == "2")
            {
                sql = new SqlCommand(sqlr, conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    dueId = (int)rs["ReminderID"];
                    sql1 = new SqlCommand("UPDATE Reminder SET ReminderDate = '" + Request["nReminderDt" + dueId] + "' , ReminderFor = '" + Request["nReminderFor" + dueId] + "'" +
                    ",Reminder = '" + function.sqlStr(Request["nReminder" + dueId]) + "' WHERE PatientID = " + patientId + " AND ReminderID = " + rs["ReminderID"], conn_max1);
                    sql1.ExecuteNonQuery();

                    if (Request["nDone" + dueId] == "on")
                    {
                        sql1 = new SqlCommand("DELETE FROM Reminder" +
                        " WHERE ReminderID = " + rs["ReminderID"], conn_max1);
                        sql1.ExecuteNonQuery();
                    }
                }
                rs.Close();

                if (Request["nReminderDt"].Length > 0)
                {
                   
                    sql = new SqlCommand("INSERT INTO Reminder (PatientID,ReminderDate,Reminder,ReminderFor) VALUES("+ patientId  +",'" + Request["nReminderDt"] + "','" + function.sqlStr(Request["nReminder"]) +"','"+ Request["nReminderFor"] +"')", conn_max);
                    sql.ExecuteNonQuery();
                }
            }

            Response.Write("<tr>");
            Response.Write("<td>&nbsp;</td>");
            Response.Write("<td align=center><input type=text name=nReminderDt size=8 style='font:8pt Arial' onBlur=\"validate_date(this,'Task Date')\"></td>");
            Response.Write("<td><textarea style='font:8pt Arial' rows=2 cols=50 name=nReminder></textarea></td>");
            if ((NCInitial.Contains("LS")))
            {
                Response.Write("<td><input type=text style='font:8pt Arial' name=nReminderFor size=15 maxlength=50 value ='Lauren Stapleton'></td>");
            }
            else if ((NCInitial.Contains("CK")))
            {
                Response.Write("<td><input type=text style='font:8pt Arial' name=nReminderFor size=15 maxlength=50 value ='Colette Kaimakis'></td>");
            }
            else if ((NCInitial.Contains("HC")))
            {
                Response.Write("<td><input type=text style='font:8pt Arial' name=nReminderFor size=15 maxlength=50 value ='Huimin Chen'></td>");
            }
            Response.Write("</tr>\n");

           
            sql = new SqlCommand(sqlr, conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {

                dueId = (int)rs["ReminderID"];
                Response.Write("<tr bgcolor=" + bgColor + ">");

                Response.Write("<td align=center><input type=checkbox name=nDone" + dueId + "  ");
                Response.Write(" ></td><td align=center><input type=text name=nReminderDt" + dueId + " size=8 onBlur=\"validate_date(this,'Task Date')\" maxlength=10 style='font:8pt Arial'  value=" + function.trim12AM(rs["ReminderDate"].ToString()) + "></td>");
                Response.Write("<td><textarea style='font:8pt Arial' rows=2 cols=50 name=nReminder" + dueId + ">" + rs["Reminder"].ToString() + "</textarea></td>");
                Response.Write("<td><input type=text style='font:8pt Arial' name=nReminderFor" + dueId + " value='" + rs["ReminderFor"] + "' size=15 maxlength=50></td>");
                               

                Response.Write("</tr>\n");

                if (bgColor == oddColor) bgColor = evnColor;
                else bgColor = oddColor;

            }

            rs.Close();
            Response.Write("</table>");
            Response.Write("</form>");

        }
            
                 Response.Write("<hr><b>Past Reviewed Labs</b><br><br><table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>" +
            "<tr bgcolor=lightyellow valign=bottom>");
            Response.Write ("<td align=center><b>Reviewed</td>");
            Response.Write("<td align=center><b>Next Lab Due</td>" +
            "<td align=center><b>Labs</td>" +
            "<td align=center><b>Where</td>");
            Response.Write("<td align=center><b>RN Comments</td>" +
            "<td align=center><b>Assistant Comments</td>" +
            "<td align=center><b>All Labs Received</td>");
           
            Response.Write("</tr>\n");

            sqlr = "SELECT DueID,nLabDt,nTAC=isnull(nTAC,0),nCSA=isnull(nCSA,0),nSIRO=isnull(nSIRO,0),nStanding=isnull(nStanding,0),nStand=isnull(nStand,0),nLefluno=isnull(nLefluno,0),nUAReflex=isnull(nUAReflex,0),nUA=isnull(nUA,0),nCMV=isnull(nCMV,0)," +
                " nAmylase=isnull(nAmylase,0),nLypase=isnull(nLypase,0),nEverol=isnull(nEverol,0),nMPA=isnull(nMPA,0),nBKSe=isnull(nBKSe,0),nBKUr=isnull(nBKUr,0),nStandKP=isnull(nStandKP,0),nUCX=isnull(nUCX,0),nLTFU=isnull(nLTFU,0),nDSA=isnull(nDSA,0),nAlloSure=isnull(nAlloSure,0),nProspera=isnull(nProspera,0),nUCulture=isnull(nUCulture,0),nOther,nWhere,nNeph=isnull(nNeph,0), nWhereComment, nRNComment,nAssistComment,nDone=isnull(nDone,0),nReviewed=isnull(nReviewed,0),DoneBy" +
                " FROM LabDue" +
                " WHERE isnull(nReviewed,0) = 1 AND PatientID = " + patientId + sqlh +
                " ORDER BY nLabDt desc";

                sql = new SqlCommand(sqlr, conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {

                dueId = (int)rs["DueID"];
                Response.Write("<tr bgcolor=" + bgColor + ">");

                Response.Write("<td align=center><input type=checkbox name=nReviewed" + dueId + "  ");
                if ((bool)rs["nReviewed"]) Response.Write(" checked");


                Response.Write(" ></td><td align=center><input type=text name=nLabDt" + dueId + " value='" + function.trim12AM(rs["nLabDt"].ToString()) + "' size=8 style='font:8pt Arial' onBlur=\"validate_date(this,'Date')\"></td>");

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
                if ((bool)rs["nAlloSure"]) Response.Write("AlloSure, ");
                if ((bool)rs["nProspera"]) Response.Write("Prospera, ");
                Response.Write("<br>" + rs["nOther"] + "</td>");

                Response.Write("<td align=center>");
                if ((String)rs["nWhere"] == "UW") Response.Write(" UW -");
                if ((String)rs["nWhere"] == "Local") Response.Write(" Local -");
                if ((bool)rs["nStanding"]) Response.Write(" Standing -");
                if ((bool)rs["nNeph"]) Response.Write(" Local Neph");
                Response.Write("<br>" + rs["nWhereComment"] + "</td>");

                Response.Write("<td>" + rs["nRNComment"] + "</td><td>" + rs["nAssistComment"].ToString() + "</td>" +
                "<td align=center>"+ rs["DoneBy"] +"</td>");
             
                Response.Write("</tr>\n");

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
