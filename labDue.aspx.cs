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
    public partial class labDue : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request["process"] == "1")
            {
                Response.Write("<script language=javascript>\n" +
                "function doProcess(){\nlocation.replace('labDue.aspx?nc=" + Request["nc"] + "');\n}" +
                "</script>\n" +
                "<body onLoad='javascript:doProcess();return false'>\n" +
                "<p align=center><font face=arial size=2><b>Please wait...</b></font><br><br>\n" +
                "<img src=wait.gif></p>\n" +
                "</body>");
                return;
            }

            String sqlr, sqls = "", labBegDt = Request["labBegDt"], labEndDt = Request["labEndDt"], htm, app = Request["app"], chk = " checked", nc = Request["nc"], apptLoc, nextAppt = "";
            String max1Url = (String)Session["max1Url"], conn_maxStr = (String)Session["conn_max"], user_id = (String)Session["user_id"], userJob, userName,reminderName = "", NCInitial, txDate = "", oddColor = "#E0FFFF", evnColor = "white", bgColor = oddColor;
            int dueId,reminderId;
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
            
            if (Request["nc"] == null) nc = "CL";

            if ((Request["nc"] == null) && (userName == "Jennifer Baily")) nc = "JB";

            if ((Request["nc"] == null)&&(userName == "Colette Kaimakis")) nc = "CK";

            if ((Request["nc"] == null) && (userName == "Lauren Stapleton")) nc = "LS";

            if ((Request["nc"] == null) && (userName == "Chris Lee")) nc = "CL";

            if ((Request["nc"] == null) && (userName == "Janette Morantes")) nc = "JM";

            if ((Request["nc"] == null) && (userName == "Huimin Chen")) nc = "HC";

            if (Request["labBegDt"] == null)
            {
                labBegDt = "6/1/2019";
                //labBegDt = function.trimTime(DateTime.Now.AddMonths(-1).ToString());
                if (nc == "CL")
                {
                    labEndDt = function.trimTime(DateTime.Now.AddDays(1).ToString());

                }
                else
                {
                    labEndDt = function.trimTime(DateTime.Now.AddDays(2).ToString());

                }
            }
            else
            {
                labBegDt = Request["labBegDt"];
                labEndDt = Request["labEndDt"];
            }



            if (((nc == "CK") || (nc == "LS") || (nc == "CKLS") || (nc == "HC") || (nc == "CKLSHC")) && userJob == "Nurse")
            {
                if (nc == "LS") reminderName = "= 'Lauren Stapleton'";
                if (nc == "CK") reminderName = "= 'Colette Kaimakis'";
                if (nc == "HC") reminderName = "= 'Huimin Chen'";
                if (nc == "CKLS") reminderName = "in ('Lauren Stapleton','Colette Kaimakis')";
                if (nc == "CKLSHC") reminderName = "in ('Lauren Stapleton','Colette Kaimakis','Huimin Chen')";
                sqlr = "SELECT nPlan,DueID,ReminderID=0,i.PatientID,nLabDt,nTAC=isnull(nTAC,0),nCSA=isnull(nCSA,0),nSIRO=isnull(nSIRO,0),nStanding=isnull(nStanding,0),nStand=isnull(nStand,0),nLefluno=isnull(nLefluno,0),nUA=isnull(nUA,0),nUAReflex=isnull(nUAReflex,0),nCMV=isnull(nCMV,0)," +
            " nAmylase=isnull(nAmylase,0),nLypase=isnull(nLypase,0),nEverol=isnull(nEverol,0),nMPA=isnull(nMPA,0),nBKSe=isnull(nBKSe,0),nBKUr=isnull(nBKUr,0),nStandKP=isnull(nStandKP,0),nUCX=isnull(nUCX,0),nLTFU=isnull(nLTFU,0),nTelemedicine=isnull(nTelemedicine,0),nDSA=isnull(nDSA,0),nAlloSure=isnull(nAlloSure,0),nProspera=isnull(nProspera,0),nUCulture=isnull(nUCulture,0),nDone=isnull(nDone,0),DoneBy,nOther,nWhere,nNeph=isnull(nNeph,0), nWhereComment,nRNComment,nAssistComment,MRN='U'+Replace(d.HospitalNum,'-',''),PatientName=LastName+', '+FirstName+' '+MiddleName" +
            " FROM LabDue i,PatientDemographic d" +
            " WHERE isnull(nReviewed,0) = 0" + 
            " AND nLabDt between '" + labBegDt + " 00:00:00' and '" + labEndDt + " 23:59:59'" +
            " AND i.PatientID = d.PatientID" +
            " AND KPLPatient = 1" +
            " UNION " +
            " SELECT nPlan='Task',DueID=0,ReminderID,i.PatientID,nLabDt=ReminderDate,nTAC='0',nCSA='0',nSIRO='0',nStanding='0',nStand='0',nLefluno='0',nUA='0',nUAReflex='0',nCMV='0'," +
            " nAmylase='0',nLypase='0',nEverol='0',nMPA='0',nBKSe='0',nBKUr='0',nStandKP='0',nUCX='0',nLTFU='0',nTelemedicine='0',nDSA='0',nAlloSure='0',nProspera='0',nUCulture='0',nDone='0',DoneBy='',nOther='',nWhere='',nNeph='0', nWhereComment='',nRNComment=Reminder,nAssistComment=ReminderFor,MRN='U'+Replace(d.HospitalNum,'-',''),PatientName=LastName+', '+FirstName+' '+MiddleName" +
            " FROM Reminder i,PatientDemographic d" +
            " WHERE ReminderFor " + reminderName +
            " AND i.ReminderDate between '" + labBegDt + " 00:00:00' and '" + labEndDt + " 23:59:59'" +
            " AND i.PatientID = d.PatientID" +
            " AND KPLPatient = 1" +
            " ORDER BY nLabDt,PatientName";

            }
            else
            {

                sqlr = "SELECT nPlan,DueID,ReminderID=0,i.PatientID,nLabDt,nTAC=isnull(nTAC,0),nCSA=isnull(nCSA,0),nSIRO=isnull(nSIRO,0),nStanding=isnull(nStanding,0),nStand=isnull(nStand,0),nLefluno=isnull(nLefluno,0),nUA=isnull(nUA,0),nUAReflex=isnull(nUAReflex,0),nCMV=isnull(nCMV,0)," +
            " nAmylase=isnull(nAmylase,0),nLypase=isnull(nLypase,0),nEverol=isnull(nEverol,0),nMPA=isnull(nMPA,0),nBKSe=isnull(nBKSe,0),nBKUr=isnull(nBKUr,0),nStandKP=isnull(nStandKP,0),nUCX=isnull(nUCX,0),nLTFU=isnull(nLTFU,0),nTelemedicine=isnull(nTelemedicine,0),nDSA=isnull(nDSA,0),nAlloSure=isnull(nAlloSure,0),nProspera=isnull(nProspera,0),nUCulture=isnull(nUCulture,0),nDone=isnull(nDone,0),DoneBy,nOther,nWhere,nNeph=isnull(nNeph,0), nWhereComment,nRNComment,nAssistComment,MRN='U'+Replace(d.HospitalNum,'-',''),PatientName=LastName+', '+FirstName+' '+MiddleName" +
            " FROM LabDue i,PatientDemographic d" +
            " WHERE isnull(nDone,0) = 0 AND isnull(nReviewed,0) = 0" + 
            " AND nLabDt between '" + labBegDt + " 00:00:00' and '" + labEndDt + " 23:59:59'" +
            " AND i.PatientID = d.PatientID" +
            " AND KPLPatient = 1" +
            " ORDER BY nLabDt,PatientName";
            }



            if (Request["update"] == "1")
            {
                sql = new SqlCommand(sqlr, conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    dueId = (int)rs["DueID"];
                    reminderId = (int)rs["ReminderID"];
                    if (Request["btnSubmitLab" + dueId] == "Save")
                    {
                        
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
                        if (Request["nStanding" + dueId] == "on") sqls = sqls + ",nStanding = 1";
                        else sqls = sqls + ",nStanding = 0";
                        if (Request["nNeph" + dueId] == "on") sqls = sqls + ",nNeph = 1";
                        else sqls = sqls + ",nNeph = 0";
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
                        if (Request["nTelemedicine" + dueId] == "on") sqls = sqls + ",nTelemedicine = 1";
                        else sqls = sqls + ",nTelemedicine = 0";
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
                        sql1 = new SqlCommand("UPDATE LabDue SET " + sqls + " WHERE DueID = " + rs["DueID"], conn_max1);
                        sql1.ExecuteNonQuery();

                        if (Request["nDelete" + dueId] == "on")
                        {
                            sql1 = new SqlCommand("DELETE FROM LabDue" +
                            " WHERE DueID = " + rs["DueID"], conn_max1);
                            sql1.ExecuteNonQuery();
                        }
                    }
                    if (Request["btnSubmitTask" + reminderId] == "Save")
                    {

                        sql1 = new SqlCommand("UPDATE Reminder SET ReminderDate = '" + Request["nReminderDt" + reminderId] + "' , ReminderFor = '" + Request["nReminderFor" + reminderId] + "'" +
                          ",Reminder = '" + function.sqlStr(Request["nReminder" + reminderId]) + "' WHERE  ReminderID = " + rs["ReminderID"], conn_max1);
                        sql1.ExecuteNonQuery();

                        if (Request["nDelete" + reminderId] == "on")
                        {
                            sql1 = new SqlCommand("DELETE FROM Reminder" +
                              " WHERE ReminderID = " + rs["ReminderID"], conn_max1);
                            sql1.ExecuteNonQuery();

                        }
                    }

                }
                rs.Close();
            }
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX Kidney/Pancreas Post-Tx Lab Due</title></head>\n" +
            "<form action=labDue.aspx?nc=" + nc + " method=post>\n" +
            "<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td width=250><font size=3><b>MAX Kidney/Pancreas Post-Tx Lab Due List</td><td width=425>");
            Response.Write("&nbsp;&nbsp;" +
            "Due <input style='font:10pt Arial' type=text name=labBegDt size=8 onBlur=\"validate_date(this,'Start Date')\" value=" + labBegDt + "> " +
            "to <input style='font:10pt Arial' type=text name=labEndDt size=8 onBlur=\"validate_date(this,'End Date')\" value=" + labEndDt + ">&nbsp;&nbsp;" +
            "<input type=submit value=Submit></td>" +
            "<td width=100 align=right><input type=button value=Print onclick='window.print();'></input></td></tr></table></form>\n");
           
            Response.Write("Nurse Coord:<SELECT onchange='location.href=this.options[this.selectedIndex].value;'>\n" );
         
            Response.Write("<OPTION ");
            if (nc == "JB") Response.Write("SELECTED ");
            Response.Write("VALUE=labDue.aspx?process=1&nc=JB>Jennifer</OPTION>\n");
             
             Response.Write("<OPTION ");
            if (nc == "CK") Response.Write("SELECTED ");
            Response.Write("VALUE=labDue.aspx?process=1&nc=CK>Colette</OPTION>\n");
             Response.Write("<OPTION ");
            if (nc == "LS") Response.Write("SELECTED ");
            Response.Write("VALUE=labDue.aspx?process=1&nc=LS>Lauren</OPTION>\n");
            Response.Write("<OPTION ");
            if (nc == "HC") Response.Write("SELECTED ");
            Response.Write("VALUE=labDue.aspx?process=1&nc=HC>Huimin</OPTION>\n");
            Response.Write("<OPTION ");
            if (nc == "JM") Response.Write("SELECTED ");
            Response.Write("VALUE=labDue.aspx?process=1&nc=JM>Janette</OPTION>\n");
            Response.Write("<OPTION ");
            if (nc == "CL") Response.Write("SELECTED ");
            Response.Write("VALUE=labDue.aspx?process=1&nc=CL>Chris</OPTION>\n");
            Response.Write("<OPTION ");
            if (nc == "CKLS") Response.Write("SELECTED ");
            Response.Write("VALUE=labDue.aspx?process=1&nc=CKLS>Colette&Lauren</OPTION>\n");
            Response.Write("<OPTION ");
            if (nc == "CKLSHC") Response.Write("SELECTED ");
            Response.Write("VALUE=labDue.aspx?process=1&nc=CKLSHC>Colette&Lauren&Huimin</OPTION>\n");
            Response.Write("</SELECT>\n");
            
            Response.Write("<form action=labDue.aspx?update=1&nc=" + nc + " method=post>\n" +
            "<input type=hidden name=labBegDt value=" + labBegDt + "><input type=hidden name=labEndDt value=" + labEndDt + "><input type=hidden name=nc value=" + nc + ">");
            
            if (Request["update"] == "1") Response.Write("&nbsp;&nbsp;&nbsp;<font color=purple><b>Save Successful!</b></font>");
            Response.Write("<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>" +
                             "<tr bgcolor=lightyellow valign=bottom>");
            Response.Write("<td align=center><b>Reviewed</td>");
           
            Response.Write("<td align=center><b>NC</td>" +
            "<td align=center><b>Name</td>" +
            "<td align=center><b>MRN</td>" +
            "<td align=center><b>Next Due Date</td>" +
            "<td align=center><b>Telemedicine Visit Labs</td>" +  
            "<td align=center><b>Next Clinic Date</td>" +
            "<td align=center><b>Labs</td>" +
            "<td align=center><b>Where</td>");
            Response.Write("<td align=center><b>RN Comments</td>" +
            "<td align=center><b>Assistant Comments</td>" +
            "<td align=center><b>All Labs Received</td>");

           Response.Write("<td align=center><b>Delete</td>");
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

                if ((nc == "CKLS") && (((NCInitial.Contains("CK")) || (NCInitial.Contains("LS")))))
                {
                    if (rs["nPlan"].ToString() == "Task")
                    {
                        reminderId = (int)rs["ReminderID"];
                        Response.Write("<tr bgcolor=" + bgColor + ">");
                        Response.Write("<td align=center><input type=checkbox name=nDelete" + reminderId + ">");
                        if (userJob == "Nurse" || userJob == "PCC") Response.Write("<br><input type=hidden name=nReminderFor" + reminderId + " value='" + rs["nAssistComment"].ToString() + "'><input type=submit name=btnSubmitTask" + reminderId + " value=Save>");
                        Response.Write("</td>");

                        Response.Write("<td align=center>" + NCInitial + "&nbsp</td>" +
                        "<td align=center>" + rs["PatientName"] + "<br>Tx: " + txDate + "</td>" +
                        "<td align=center><a target=report href=" + app + "/default.aspx?tab=immunp&page=immunosup.aspx&app=" + app + "&list=kp&sort=&ID=" + rs["PatientID"] + "&MRN=" + rs["MRN"] + ">" + rs["MRN"] + "</a></td>" +
                        "<td align=center><input type=text name=nReminderDt" + reminderId + " value='" + function.trim12AM(rs["nLabDt"].ToString()) + "' size=8 style='font:8pt Arial' onBlur=\"validate_date(this,'Date')\"></td>");
                        Response.Write("<td></td>"); 
                        Response.Write("<td align=center>" + nextAppt + "&nbsp</td>");

                        Response.Write("<td></td>");
                        Response.Write("<td></td>");

                        Response.Write("<td><textarea style='font:8pt Arial' rows=7 cols=30 name=nReminder" + reminderId + ">" + rs["nRNComment"].ToString() + "</textarea></td><td></td>" +
                        "<td></td>");
                        Response.Write("<td></td>");
                        Response.Write("</tr>\n");

                        if (bgColor == oddColor) bgColor = evnColor;
                        else bgColor = oddColor;
                    }
                    else
                    {
                        dueId = (int)rs["DueID"];
                        Response.Write("<tr bgcolor=" + bgColor + ">");
                        Response.Write("<td align=center><input type=checkbox name=nReviewed" + dueId + ">");
                        if (userJob == "Nurse" || userJob == "PCC") Response.Write("<br><input type=submit name=btnSubmitLab" + dueId + " value=Save>");
                        Response.Write("</td>");

                        Response.Write("<td align=center>" + NCInitial + "&nbsp</td>" +
                        "<td align=center>" + rs["PatientName"] + "<br>Tx: " + txDate + "</td>" +
                        "<td align=center><a target=report href=" + app + "/default.aspx?tab=immunp&page=immunosup.aspx&app=" + app + "&list=kp&sort=&ID=" + rs["PatientID"] + "&MRN=" + rs["MRN"] + ">" + rs["MRN"] + "</a></td>" +
                        "<td align=center><input type=text name=nLabDt" + dueId + " value='" + function.trim12AM(rs["nLabDt"].ToString()) + "' size=8 style='font:8pt Arial' onBlur=\"validate_date(this,'Date')\"></td>");
                        Response.Write("<td align=center><input type=checkbox name=nTelemedicine" + dueId + "  ");
                        if ((bool)rs["nTelemedicine"]) Response.Write(" checked");

                        Response.Write(" ></td><td align=center>" + nextAppt + "&nbsp</td>");
                        htm = "Standard K<input type=checkbox name=nStand" + dueId;
                        if ((bool)rs["nStand"]) htm = htm + chk;
                        htm = htm + "> LTFU<input type=checkbox name=nLTFU" + dueId;
                        if ((bool)rs["nLTFU"]) htm = htm + chk;
                        htm = htm + "> Standard KP<input type=checkbox name=nStandKP" + dueId;
                        if ((bool)rs["nStandKP"]) htm = htm + chk;
                        htm = htm + "> TAC<input type=checkbox name=nTAC" + dueId;
                        if ((bool)rs["nTAC"]) htm = htm + chk;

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

                        htm = htm + "> DSA<input type=checkbox name=nDSA" + dueId;
                        if ((bool)rs["nDSA"]) htm = htm + chk;
                        htm = htm + "> AlloSure<input type=checkbox name=nAlloSure" + dueId;
                        if ((bool)rs["nAlloSure"]) htm = htm + chk;
                        htm = htm + "> Prospera<input type=checkbox name=nProspera" + dueId;
                        if ((bool)rs["nProspera"]) htm = htm + chk;

                        Response.Write("<td>" + htm + "><br> <input type=text style='font:8pt Arial' name=nOther" + dueId + " value='" + rs["nOther"] + "' size=15 maxlength=50></td>");
                        Response.Write("<td align=center>UW<input type=checkbox name=nWhereUW" + dueId + " ");
                        if ((String)rs["nWhere"] == "UW") Response.Write(" checked");
                        Response.Write("> Local<input type=checkbox name=nWhereLocal" + dueId + "  ");
                        if ((String)rs["nWhere"] == "Local") Response.Write(" checked");
                        Response.Write("><br>Standing<input type=checkbox name=nStanding" + dueId + "  ");
                        if ((bool)rs["nStanding"]) Response.Write(" checked");
                        Response.Write("><br>Local Neph<input type=checkbox name=nNeph" + dueId + "  ");
                        if ((bool)rs["nNeph"]) Response.Write(" checked");
                        Response.Write("><br><input type=text style='font:8pt Arial' name=nWhereComment" + dueId + " value='" + rs["nWhereComment"] + "' size=12 maxlength=500></td>");

                        Response.Write("<td><textarea style='font:8pt Arial' rows=7 cols=30 name=nRNComment" + dueId + ">" + rs["nRNComment"].ToString() + "</textarea></td><td><textarea style='font:8pt Arial' rows=7 cols=60 name=nAssistComment" + dueId + ">" + rs["nAssistComment"].ToString() + "</textarea></td>" +
                        "<td align=center><input type=checkbox name=nDone" + dueId + " ");
                        if ((bool)rs["nDone"]) Response.Write(" checked");
                        Response.Write("></td>");

                        Response.Write("<td align=center><input type=checkbox name=nDelete" + dueId + "></td>");
                        Response.Write("</tr>\n");

                        if (bgColor == oddColor) bgColor = evnColor;
                        else bgColor = oddColor;
                    }
                }

                if ((nc == "CKLSHC") && (((NCInitial.Contains("CK")) || (NCInitial.Contains("LS")) || (NCInitial.Contains("HC")))))
                {
                    if (rs["nPlan"].ToString() == "Task")
                    {
                        reminderId = (int)rs["ReminderID"];
                        Response.Write("<tr bgcolor=" + bgColor + ">");
                        Response.Write("<td align=center><input type=checkbox name=nDelete" + reminderId + ">");
                        if (userJob == "Nurse" || userJob == "PCC") Response.Write("<br><input type=hidden name=nReminderFor" + reminderId + " value='" + rs["nAssistComment"].ToString() + "'><input type=submit name=btnSubmitTask" + reminderId + " value=Save>");
                        Response.Write("</td>");

                        Response.Write("<td align=center>" + NCInitial + "&nbsp</td>" +
                        "<td align=center>" + rs["PatientName"] + "<br>Tx: " + txDate + "</td>" +
                        "<td align=center><a target=report href=" + app + "/default.aspx?tab=immunp&page=immunosup.aspx&app=" + app + "&list=kp&sort=&ID=" + rs["PatientID"] + "&MRN=" + rs["MRN"] + ">" + rs["MRN"] + "</a></td>" +
                        "<td align=center><input type=text name=nReminderDt" + reminderId + " value='" + function.trim12AM(rs["nLabDt"].ToString()) + "' size=8 style='font:8pt Arial' onBlur=\"validate_date(this,'Date')\"></td>");
                        Response.Write("<td></td>");
                        Response.Write("<td align=center>" + nextAppt + "&nbsp</td>");
                        
                        Response.Write("<td></td>");
                        Response.Write("<td></td>");

                        Response.Write("<td><textarea style='font:8pt Arial' rows=7 cols=30 name=nReminder" + reminderId + ">" + rs["nRNComment"].ToString() + "</textarea></td><td></td>" +
                        "<td></td>");
                        Response.Write("<td></td>");
                        Response.Write("</tr>\n");

                        if (bgColor == oddColor) bgColor = evnColor;
                        else bgColor = oddColor;
                    }
                    else
                    {
                        dueId = (int)rs["DueID"];
                        Response.Write("<tr bgcolor=" + bgColor + ">");
                        Response.Write("<td align=center><input type=checkbox name=nReviewed" + dueId + ">");
                        if (userJob == "Nurse" || userJob == "PCC") Response.Write("<br><input type=submit name=btnSubmitLab" + dueId + " value=Save>");
                        Response.Write("</td>");

                        Response.Write("<td align=center>" + NCInitial + "&nbsp</td>" +
                        "<td align=center>" + rs["PatientName"] + "<br>Tx: " + txDate + "</td>" +
                        "<td align=center><a target=report href=" + app + "/default.aspx?tab=immunp&page=immunosup.aspx&app=" + app + "&list=kp&sort=&ID=" + rs["PatientID"] + "&MRN=" + rs["MRN"] + ">" + rs["MRN"] + "</a></td>" +
                        "<td align=center><input type=text name=nLabDt" + dueId + " value='" + function.trim12AM(rs["nLabDt"].ToString()) + "' size=8 style='font:8pt Arial' onBlur=\"validate_date(this,'Date')\"></td>");
                        Response.Write("<td align=center><input type=checkbox name=nTelemedicine" + dueId + "  ");
                        if ((bool)rs["nTelemedicine"]) Response.Write(" checked");

                        Response.Write(" ></td><td align=center>" + nextAppt + "&nbsp</td>");
                        
                        htm = "Standard K<input type=checkbox name=nStand" + dueId;
                        if ((bool)rs["nStand"]) htm = htm + chk;
                        htm = htm + "> LTFU<input type=checkbox name=nLTFU" + dueId;
                        if ((bool)rs["nLTFU"]) htm = htm + chk;
                        htm = htm + "> Standard KP<input type=checkbox name=nStandKP" + dueId;
                        if ((bool)rs["nStandKP"]) htm = htm + chk;
                        htm = htm + "> TAC<input type=checkbox name=nTAC" + dueId;
                        if ((bool)rs["nTAC"]) htm = htm + chk;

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

                        htm = htm + "> DSA<input type=checkbox name=nDSA" + dueId;
                        if ((bool)rs["nDSA"]) htm = htm + chk;
                        htm = htm + "> AlloSure<input type=checkbox name=nAlloSure" + dueId;
                        if ((bool)rs["nAlloSure"]) htm = htm + chk;
                        htm = htm + "> Prospera<input type=checkbox name=nProspera" + dueId;
                        if ((bool)rs["nProspera"]) htm = htm + chk;

                        Response.Write("<td>" + htm + "><br> <input type=text style='font:8pt Arial' name=nOther" + dueId + " value='" + rs["nOther"] + "' size=15 maxlength=50></td>");
                        Response.Write("<td align=center>UW<input type=checkbox name=nWhereUW" + dueId + " ");
                        if ((String)rs["nWhere"] == "UW") Response.Write(" checked");
                        Response.Write("> Local<input type=checkbox name=nWhereLocal" + dueId + "  ");
                        if ((String)rs["nWhere"] == "Local") Response.Write(" checked");
                        Response.Write("><br>Standing<input type=checkbox name=nStanding" + dueId + "  ");
                        if ((bool)rs["nStanding"]) Response.Write(" checked");
                        Response.Write("><br>Local Neph<input type=checkbox name=nNeph" + dueId + "  ");
                        if ((bool)rs["nNeph"]) Response.Write(" checked");
                        Response.Write("><br><input type=text style='font:8pt Arial' name=nWhereComment" + dueId + " value='" + rs["nWhereComment"] + "' size=12 maxlength=500></td>");

                        Response.Write("<td><textarea style='font:8pt Arial' rows=7 cols=30 name=nRNComment" + dueId + ">" + rs["nRNComment"].ToString() + "</textarea></td><td><textarea style='font:8pt Arial' rows=7 cols=60 name=nAssistComment" + dueId + ">" + rs["nAssistComment"].ToString() + "</textarea></td>" +
                        "<td align=center><input type=checkbox name=nDone" + dueId + " ");
                        if ((bool)rs["nDone"]) Response.Write(" checked");
                        Response.Write("></td>");

                        Response.Write("<td align=center><input type=checkbox name=nDelete" + dueId + "></td>");
                        Response.Write("</tr>\n");

                        if (bgColor == oddColor) bgColor = evnColor;
                        else bgColor = oddColor;
                    }
                }

                if ((nc == "CLEH") && (((NCInitial.Contains("CL")) || (NCInitial.Contains("JM")))))
                {


                    dueId = (int)rs["DueID"];
                    Response.Write("<tr bgcolor=" + bgColor + ">");
                    Response.Write("<td align=center><input type=checkbox name=nReviewed" + dueId + ">");
                    if (userJob == "Nurse" || userJob == "PCC") Response.Write("<br><input type=submit name=btnSubmitLab" + dueId + " value=Save>");
                    Response.Write("</td>");

                    Response.Write("<td align=center>" + NCInitial + "&nbsp</td>" +
                    "<td align=center>" + rs["PatientName"] + "<br>Tx: " + txDate + "</td>" +
                    "<td align=center><a target=report href=" + app + "/default.aspx?tab=immunp&page=immunosup.aspx&app=" + app + "&list=kp&sort=&ID=" + rs["PatientID"] + "&MRN=" + rs["MRN"] + ">" + rs["MRN"] + "</a></td>" +
                    "<td align=center><input type=text name=nLabDt" + dueId + " value='" + function.trim12AM(rs["nLabDt"].ToString()) + "' size=8 style='font:8pt Arial' onBlur=\"validate_date(this,'Date')\"></td>");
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
                    htm = htm + "> AlloSure<input type=checkbox name=nAlloSure" + dueId;
                    if ((bool)rs["nAlloSure"]) htm = htm + chk;
                    htm = htm + "> Prospera<input type=checkbox name=nProspera" + dueId;
                    if ((bool)rs["nProspera"]) htm = htm + chk;

                    Response.Write("<td>" + htm + "> <input type=text style='font:8pt Arial' name=nOther" + dueId + " value='" + rs["nOther"] + "' size=5 maxlength=50></td>");
                    Response.Write("<td align=center>UW<input type=checkbox name=nWhereUW" + dueId + " ");
                    if ((String)rs["nWhere"] == "UW") Response.Write(" checked");
                    Response.Write("> Local<input type=checkbox name=nWhereLocal" + dueId + "  ");
                    if ((String)rs["nWhere"] == "Local") Response.Write(" checked");
                    Response.Write("><br>Standing<input type=checkbox name=nStanding" + dueId + "  ");
                    if ((bool)rs["nStanding"]) Response.Write(" checked");
                    Response.Write("><br>Local Neph<input type=checkbox name=nNeph" + dueId + "  ");
                    if ((bool)rs["nNeph"]) Response.Write(" checked");
                    Response.Write("><br><input type=text style='font:8pt Arial' name=nWhereComment" + dueId + " value='" + rs["nWhereComment"] + "' size=12 maxlength=500></td>");

                    Response.Write("<td><textarea style='font:8pt Arial' rows=7 cols=30 name=nRNComment" + dueId + ">" + rs["nRNComment"].ToString() + "</textarea></td><td><textarea style='font:8pt Arial' rows=7 cols=70 name=nAssistComment" + dueId + ">" + rs["nAssistComment"].ToString() + "</textarea></td>" +
                    "<td align=center><input type=checkbox name=nDone" + dueId + "></td>");
                    Response.Write("<td align=center><input type=checkbox name=nDelete" + dueId + "></td>");
                    Response.Write("</tr>\n");

                    if (bgColor == oddColor) bgColor = evnColor;
                    else bgColor = oddColor;

                }

                

                if (NCInitial.Contains(nc))
                {
                    if ((NCInitial.Contains("CL")) || (NCInitial.Contains("JB")) || (NCInitial.Contains("JM")))
                    {
                        

                        dueId = (int)rs["DueID"];
                        Response.Write("<tr bgcolor=" + bgColor + ">");
                        Response.Write("<td align=center><input type=checkbox name=nReviewed" + dueId + ">");
                        if (userJob == "Nurse" || userJob == "PCC") Response.Write("<br><input type=submit name=btnSubmitLab" + dueId + " value=Save>");
                        Response.Write("</td>");
                        Response.Write("<td align=center>" + NCInitial + "&nbsp</td>" +
                        "<td align=center>" + rs["PatientName"] + "<br>Tx: " + txDate + "</td>" +
                        "<td align=center><a target=report href=" + app + "/default.aspx?tab=immunp&page=immunosup.aspx&app=" + app + "&list=kp&sort=&ID=" + rs["PatientID"] + "&MRN=" + rs["MRN"] + ">" + rs["MRN"] + "</a></td>" +
                        "<td align=center><input type=text name=nLabDt" + dueId + " value='" + function.trim12AM(rs["nLabDt"].ToString()) + "' size=8 style='font:8pt Arial' onBlur=\"validate_date(this,'Date')\"></td>");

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
                        htm = htm + "> AlloSure<input type=checkbox name=nAlloSure" + dueId;
                        if ((bool)rs["nAlloSure"]) htm = htm + chk;
                        htm = htm + "> Prospera<input type=checkbox name=nProspera" + dueId;
                        if ((bool)rs["nProspera"]) htm = htm + chk;

                        Response.Write("<td>" + htm + "> <input type=text style='font:8pt Arial' name=nOther" + dueId + " value='" + rs["nOther"] + "' size=5 maxlength=50></td>");
                        Response.Write("<td align=center>UW<input type=checkbox name=nWhereUW" + dueId + " ");
                        if ((String)rs["nWhere"] == "UW") Response.Write(" checked");
                        Response.Write("> Local<input type=checkbox name=nWhereLocal" + dueId + "  ");
                        if ((String)rs["nWhere"] == "Local") Response.Write(" checked");
                        Response.Write("><br>Standing<input type=checkbox name=nStanding" + dueId + "  ");
                        if ((bool)rs["nStanding"]) Response.Write(" checked");
                        Response.Write("><br>Local Neph<input type=checkbox name=nNeph" + dueId + "  ");
                        if ((bool)rs["nNeph"]) Response.Write(" checked");
                        Response.Write("><br><input type=text style='font:8pt Arial' name=nWhereComment" + dueId + " value='" + rs["nWhereComment"] + "' size=12 maxlength=500></td>");
                
                        Response.Write("<td><textarea style='font:8pt Arial' rows=7 cols=30 name=nRNComment" + dueId + ">" + rs["nRNComment"].ToString() + "</textarea></td><td><textarea style='font:8pt Arial' rows=7 cols=70 name=nAssistComment" + dueId + ">" + rs["nAssistComment"].ToString() + "</textarea></td>" +
                        "<td align=center><input type=checkbox name=nDone" + dueId + "></td>");
                        Response.Write("<td align=center><input type=checkbox name=nDelete" + dueId + "></td>");
                        Response.Write("</tr>\n");

                        if (bgColor == oddColor) bgColor = evnColor;
                        else bgColor = oddColor;

                    }
                    else
                    {
                        if (rs["nPlan"].ToString() == "Task")
                        {
                            reminderId = (int)rs["ReminderID"];
                            Response.Write("<tr bgcolor=" + bgColor + ">");
                            Response.Write("<td align=center><input type=checkbox name=nDelete" + reminderId + ">");
                            if (userJob == "Nurse" || userJob == "PCC") Response.Write("<br><input type=hidden name=nReminderFor" + reminderId + " value='" + rs["nAssistComment"].ToString() + "'><input type=submit name=btnSubmitTask" + reminderId + " value=Save>");
                            Response.Write("</td>");

                            Response.Write("<td align=center>" + NCInitial + "&nbsp</td>" +
                            "<td align=center>" + rs["PatientName"] + "<br>Tx: " + txDate + "</td>" +
                            "<td align=center><a target=report href=" + app + "/default.aspx?tab=immunp&page=immunosup.aspx&app=" + app + "&list=kp&sort=&ID=" + rs["PatientID"] + "&MRN=" + rs["MRN"] + ">" + rs["MRN"] + "</a></td>" +
                            "<td align=center><input type=text name=nReminderDt" + reminderId + " value='" + function.trim12AM(rs["nLabDt"].ToString()) + "' size=8 style='font:8pt Arial' onBlur=\"validate_date(this,'Date')\"></td>");
                            Response.Write("<td></td>");
                            Response.Write("<td align=center>" + nextAppt + "&nbsp</td>");

                            Response.Write("<td></td>");
                            Response.Write("<td></td>");

                            Response.Write("<td><textarea style='font:8pt Arial' rows=7 cols=30 name=nReminder" + reminderId + ">" + rs["nRNComment"].ToString() + "</textarea></td><td></td>" +
                            "<td></td>");
                            Response.Write("<td></td>");
                            Response.Write("</tr>\n");

                            if (bgColor == oddColor) bgColor = evnColor;
                            else bgColor = oddColor;
                        }
                        else
                        {
                            dueId = (int)rs["DueID"];
                            Response.Write("<tr bgcolor=" + bgColor + ">");
                            Response.Write("<td align=center><input type=checkbox name=nReviewed" + dueId + ">");
                            if (userJob == "Nurse" || userJob == "PCC") Response.Write("<br><input type=submit name=btnSubmitLab" + dueId + " value=Save>");
                            Response.Write("</td>");
                            Response.Write("<td align=center>" + NCInitial + "&nbsp</td>" +
                            "<td align=center>" + rs["PatientName"] + "<br>Tx: " + txDate + "</td>" +
                            "<td align=center><a target=report href=" + app + "/default.aspx?tab=immunp&page=immunosup.aspx&app=" + app + "&list=kp&sort=&ID=" + rs["PatientID"] + "&MRN=" + rs["MRN"] + ">" + rs["MRN"] + "</a></td>" +
                            "<td align=center><input type=text name=nLabDt" + dueId + " value='" + function.trim12AM(rs["nLabDt"].ToString()) + "' size=8 style='font:8pt Arial' onBlur=\"validate_date(this,'Date')\"></td>");

                            Response.Write("<td align=center><input type=checkbox name=nTelemedicine" + dueId + "  ");
                            if ((bool)rs["nTelemedicine"]) Response.Write(" checked");

                            Response.Write(" ></td><td align=center>" + nextAppt + "&nbsp</td>");
                           
                            htm = "Standard K<input type=checkbox name=nStand" + dueId;
                            if ((bool)rs["nStand"]) htm = htm + chk;
                            htm = htm + "> LTFU<input type=checkbox name=nLTFU" + dueId;
                            if ((bool)rs["nLTFU"]) htm = htm + chk;
                            htm = htm + "> Standard KP<input type=checkbox name=nStandKP" + dueId;
                            if ((bool)rs["nStandKP"]) htm = htm + chk;
                            htm = htm + "> TAC<input type=checkbox name=nTAC" + dueId;
                            if ((bool)rs["nTAC"]) htm = htm + chk;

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

                            htm = htm + "> DSA<input type=checkbox name=nDSA" + dueId;
                            if ((bool)rs["nDSA"]) htm = htm + chk;
                            htm = htm + "> AlloSure<input type=checkbox name=nAlloSure" + dueId;
                            if ((bool)rs["nAlloSure"]) htm = htm + chk;
                            htm = htm + "> Prospera<input type=checkbox name=nProspera" + dueId;
                            if ((bool)rs["nProspera"]) htm = htm + chk;

                            Response.Write("<td>" + htm + "><br> <input type=text style='font:8pt Arial' name=nOther" + dueId + " value='" + rs["nOther"] + "' size=15 maxlength=50></td>");
                            Response.Write("<td align=center>UW<input type=checkbox name=nWhereUW" + dueId + " ");
                            if ((String)rs["nWhere"] == "UW") Response.Write(" checked");
                            Response.Write("> Local<input type=checkbox name=nWhereLocal" + dueId + "  ");
                            if ((String)rs["nWhere"] == "Local") Response.Write(" checked");
                            Response.Write("><br>Standing<input type=checkbox name=nStanding" + dueId + "  ");
                            if ((bool)rs["nStanding"]) Response.Write(" checked");
                            Response.Write("><br>Local Neph<input type=checkbox name=nNeph" + dueId + "  ");
                            if ((bool)rs["nNeph"]) Response.Write(" checked");
                            Response.Write("><br><input type=text style='font:8pt Arial' name=nWhereComment" + dueId + " value='" + rs["nWhereComment"] + "' size=12 maxlength=500></td>");

                            Response.Write("<td><textarea style='font:8pt Arial' rows=7 cols=30 name=nRNComment" + dueId + ">" + rs["nRNComment"].ToString() + "</textarea></td><td><textarea style='font:8pt Arial' rows=7 cols=60 name=nAssistComment" + dueId + ">" + rs["nAssistComment"].ToString() + "</textarea></td>" +
                            "<td align=center><input type=checkbox name=nDone" + dueId + " ");
                            if ((bool)rs["nDone"]) Response.Write(" checked");
                            Response.Write("></td>");

                            Response.Write("<td align=center><input type=checkbox name=nDelete" + dueId + "></td>");
                            Response.Write("</tr>\n");

                            if (bgColor == oddColor) bgColor = evnColor;
                            else bgColor = oddColor;
                        }
                    }
                }

               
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