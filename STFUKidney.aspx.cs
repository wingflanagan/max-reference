using System;
using System.Collections;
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
    public partial class STFUKidney : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request["process"] == "1")
            {
                Response.Write("<script language=javascript>\n" +
                "function doProcess(){\nlocation.replace('STFUKidney.aspx?nc=" + Request["nc"] + "');\n}" +
                "</script>\n" +
                "<body onLoad='javascript:doProcess();return false'>\n" +
                "<p align=center><font face=arial size=2><b>Please wait...</b></font><br><br>\n" +
                "<img src=wait.gif></p>\n" +
                "</body>");
                return;
            }

            String sqlr, sqls = "", labBegDt = Request["labBegDt"], labEndDt = Request["labEndDt"], htm, app = Request["app"], chk = " checked", nc = Request["nc"], apptLoc, nextAppt = "";
            String max1Url = (String)Session["max1Url"], conn_maxStr = (String)Session["conn_max"], user_id = (String)Session["user_id"], userJob, userName, NCInitial, DCTeachingDate = "", DGFDate = "", StentDate = "", CheckoutDate = "", OutEduDate = "", MDLetterDate = "", txDate = "", KType = "", oddColor = "#E0FFFF", evnColor = "white", bgColor = oddColor;
            int TxId;
            SqlConnection conn_max, conn_max1, conn_max2, conn_max3;
            SqlCommand sql, sql1, sql2, sqlNC;
            SqlDataReader rs = null, rs1 = null, rsNC = null;
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            OdbcCommand sqlm;
            OdbcDataReader rsm = null;
            conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            conn_max2 = new SqlConnection();
            conn_max2.ConnectionString = conn_maxStr;
            conn_max2.Open();
            conn_max3 = new SqlConnection();
            conn_max3.ConnectionString = conn_maxStr;
            conn_max3.Open();
            
            userJob = function.GetEmployeeInfo("Job", user_id, app, conn_maxStr);
            userName = function.GetUserInfo("UserName", user_id, conn_maxStr);

            if (Request["nc"] == null) nc = "CK";

            if ((Request["nc"] == null) && (userName == "Colette Kaimakis")) nc = "CK";

            if ((Request["nc"] == null) && (userName == "Lauren Stapleton")) nc = "LS";

            if ((Request["nc"] == null) && (userName == "Huimin Chen")) nc = "HC";

            if (Request["labBegDt"] == null)
            {
                labBegDt = "9/1/2017";
                //labBegDt = function.trimTime(DateTime.Now.AddMonths(-1).ToString());
                labEndDt = function.trimTime(DateTime.Now.AddDays(1).ToString());
            }
            else
            {
                labBegDt = Request["labBegDt"];
                labEndDt = Request["labEndDt"];
            }

           

                       
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX Kidney/Pancreas Post-Tx Short Term Follow Up Checklist</title></head>\n" +
            "<form action=STFUKidney.aspx?nc=" + nc + " method=post>\n" +
            "<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td width=250><font size=3><b>MAX Kidney/Pancreas Post-Tx Short Term Follow Up Checklist</td><td width=425>");
            Response.Write("&nbsp;&nbsp;" +
            "Due <input style='font:10pt Arial' type=text name=labBegDt size=8 onBlur=\"validate_date(this,'Start Date')\" value=" + labBegDt + "> " +
            "to <input style='font:10pt Arial' type=text name=labEndDt size=8 onBlur=\"validate_date(this,'End Date')\" value=" + labEndDt + ">&nbsp;&nbsp;" +
            "<input type=submit value=Submit></td></tr></table></form>\n");

            Response.Write("Nurse Coord:<SELECT onchange='location.href=this.options[this.selectedIndex].value;'>\n");

            Response.Write("<OPTION ");
            
            if (nc == "CK") Response.Write("SELECTED ");
            Response.Write("VALUE=STFUKidney.aspx?process=1&nc=CK>Colette</OPTION>\n");
            Response.Write("<OPTION ");
            if (nc == "LS") Response.Write("SELECTED ");
            Response.Write("VALUE=STFUKidney.aspx?process=1&nc=LS>Lauren</OPTION>\n");
            Response.Write("<OPTION ");
            if (nc == "HC") Response.Write("SELECTED ");
            Response.Write("VALUE=STFUKidney.aspx?process=1&nc=HC>Huimin</OPTION>\n");
            
            Response.Write("</SELECT>\n");

            Response.Write("<br><br><form action=STFUKidney.aspx?update=2&nc=" + nc + " method=post>\n" +
            "<input type=submit value='Add Patient to List'></td></tr></table></form>\n");


            Response.Write("<form action=STFUKidney.aspx?update=1&nc=" + nc + " method=post>\n" +
            "<input type=hidden name=labBegDt value=" + labBegDt + "><input type=hidden name=labEndDt value=" + labEndDt + "><input type=hidden name=nc value=" + nc + ">");
            if (Request["update"] == "1") Response.Write("&nbsp;&nbsp;&nbsp;<font color=purple><b>Save Successful!</b></font>");
            Response.Write("<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>" +
                             "<tr bgcolor=lightyellow valign=bottom>");
            
            Response.Write("<td align=center></td>" +
            "<td align=center><b>Done</td>" + 
            "<td align=center><b>NC</td>" + 
            "<td align=center><b>Name</td>" +
            "<td align=center><b>MRN</td>" +
            "<td align=center><b>Mates</td>" +
            "<td align=center><b>___DGF___</td>" +
            "<td align=center><b>TxDate</td>" +
            "<td align=center><b>Delisted</td>" +
            "<td align=center><b>Chart</td>" +
            "<td align=center><b>1st Clinic Labs</td>" +
            "<td align=center><b>MD Notified</td>" +
            "<td align=center><b>D/C Teaching</td>" +
            "<td align=center><b>LCNW</td>" +
            "<td align=center><b>Sonu_Stent Notified</td>" +
            "<td align=center><b>Stent Out</td>" +
            "<td align=center><b>PD Cath_Removed</td>" +
            "<td align=center><b>High Risk Donor</td>" +
            "<td align=center><b>HRD Labs (1-3mos)</td>" +
            "<td align=center><b>HRD Labs (12mos)</td>" +
            "<td align=center><b>Check Out Teaching</td>" +
            "<td align=center><b>Check Out Health Promotion</td>" +
            "<td align=center><b>Email Sonu of Check Out</td>" +
            "<td align=center><b>Check Out Letter to MD</td>" +
            "<td align=center><b>On_Coumadin</td>" +
            "<td align=center><b>Local Apppoint</td>" +
            "<td align=center><b>Appoint Comment</td>");


            Response.Write("</tr>\n");



            sqlr = "SELECT ClinicLabs=isnull(ClinicLabs,0),MDNotified=isnull(MDNotified,0),StentNotified=isnull(StentNotified,0),PDCathRemoved=isnull(PDCathRemoved,0),HRDLabs1=isnull(HRDLabs1,0),Coumadin=isnull(Coumadin,0),CoumadinNA=isnull(CoumadinNA,0),PDCathRemovedNA=isnull(PDCathRemovedNA,0),StentNotifiedNA=isnull(StentNotifiedNA,0),EmailCheckOut=isnull(EmailCheckOut,0),nDone=isnull(nDone,0),LCNW=isnull(LCNW,0),HRDLabs2=isnull(HRDLabs2,0),LocalAppoint=isnull(LocalAppoint,0),Delisted=isnull(Delisted,0),Chart=isnull(Chart,0),DGF=isnull(DGF,0),DGFNA=isnull(DGFNA,0),Mates,AppointComment, d.PatientID,t.kidneyType,t.PancreasType,t.TxID, t.TxDate,KHighRiskDonorViral=isnull(KHighRiskDonorViral,''), MRN='U'+Replace(d.HospitalNum,'-',''),PatientName=LastName+', '+FirstName+' '+MiddleName" +
                " FROM PatientDemographic d, Transplants t, STFUCheck i , TxKClinical r " +
                " WHERE isnull(nDone,0) = 0 AND KidneyType is not null " +
                " AND TxDate between '" + labBegDt + "' and '" + labEndDt + "'" +
                " AND d.PatientID = t.PatientID" +
                " AND r.TxID = t.TxID" +
                " AND i.TxID = t.TxID" +
                " ORDER BY TxDate desc,PatientName";




            if (Request["update"] == "1")
            {
                

                sql = new SqlCommand(sqlr, conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    
                    TxId = (int)rs["TxID"];
                   
                    if (Request["nDelete" + TxId] == "Save")
                    {
                       
                        sqls = "PatientID = '" + Request["nPatientID" + TxId] + "'" +
                        ",AppointComment = '" + function.sqlStr(Request["nAppointComment" + TxId]) + "'" +
                        ",Mates = '" + function.sqlStr(Request["nMates" + TxId]) + "'";

                        if (Request["nDCTeachingDate" + TxId].Length > 0) sqls = sqls + ",DCTeaching = '" + Request["nDCTeachingDate" + TxId] + "'";
                        if (Request["nStentDate" + TxId].Length > 0) sqls = sqls + ",StentOutDate = '" + Request["nStentDate" + TxId] + "'";
                        if (Request["nCheckoutDate" + TxId].Length > 0) sqls = sqls + ",CheckOutTeachingDate = '" + Request["nCheckoutDate" + TxId] + "'";
                        if (Request["nMDLetterDate" + TxId].Length > 0) sqls = sqls + ",CheckOutMDLetter = '" + Request["nMDLetterDate" + TxId] + "'";
                        if (Request["nOutEduDate" + TxId].Length > 0) sqls = sqls + ",OutEduDate = '" + Request["nOutEduDate" + TxId] + "'";
                        
                        if (Request["nClinicLabs" + TxId] == "on") sqls = sqls + ",ClinicLabs = 1";
                        else sqls = sqls + ",ClinicLabs = 0";
                        if (Request["nMDNotified" + TxId] == "on") sqls = sqls + ",MDNotified = 1";
                        else sqls = sqls + ",MDNotified = 0";
                        if (Request["nStentNotified" + TxId] == "on") sqls = sqls + ",StentNotified = 1";
                        else sqls = sqls + ",StentNotified = 0";
                        if (Request["nPDCathRemoved" + TxId] == "on") sqls = sqls + ",PDCathRemoved = 1";
                        else sqls = sqls + ",PDCathRemoved = 0";
                        if (Request["nHRDonor" + TxId] == "on") sqls = sqls + ",HRDonor = 1";
                        else sqls = sqls + ",HRDonor = 0";
                        if (Request["nHRDLabs1" + TxId] == "on") sqls = sqls + ",HRDLabs1 = 1";
                        else sqls = sqls + ",HRDLabs1 = 0";
                        if (Request["nHRDLabs2" + TxId] == "on") sqls = sqls + ",HRDLabs2 = 1";
                        else sqls = sqls + ",HRDLabs2 = 0";
                        if (Request["nEmailCheckOut" + TxId] == "on") sqls = sqls + ",EmailCheckOut = 1";
                        else sqls = sqls + ",EmailCheckOut = 0";
                        if (Request["nLocalAppoint" + TxId] == "on") sqls = sqls + ",LocalAppoint = 1";
                        else sqls = sqls + ",LocalAppoint = 0";
                        if (Request["nLCNW" + TxId] == "on") sqls = sqls + ",LCNW = 1";
                        else sqls = sqls + ",LCNW = 0";
                        if (Request["nCoumadin" + TxId] == "on") sqls = sqls + ",Coumadin = 1";
                        else sqls = sqls + ",Coumadin = 0";
                        if (Request["nCoumadinNA" + TxId] == "on") sqls = sqls + ",CoumadinNA = 1";
                        else sqls = sqls + ",CoumadinNA = 0";
                        if (Request["nPDCathRemovedNA" + TxId] == "on") sqls = sqls + ",PDCathRemovedNA = 1";
                        else sqls = sqls + ",PDCathRemovedNA = 0";
                        if (Request["nStentNotifiedNA" + TxId] == "on") sqls = sqls + ",StentNotifiedNA = 1";
                        else sqls = sqls + ",StentNotifiedNA = 0";
                        if (Request["nDelisted" + TxId] == "on") sqls = sqls + ",Delisted = 1";
                        else sqls = sqls + ",Delisted = 0";
                        if (Request["nChart" + TxId] == "on") sqls = sqls + ",Chart = 1";
                        else sqls = sqls + ",Chart = 0";
                        if (Request["nDGF" + TxId] == "on") sqls = sqls + ",DGF = 1";
                        else sqls = sqls + ",DGF = 0";
                        

                        if (Request["nDone" + TxId] == "on")  sqls = sqls + ",nDone = 1";
                        sql1 = new SqlCommand("UPDATE STFUCheck SET " + sqls + " WHERE TxID = " + rs["TxID"], conn_max1);
                        sql1.ExecuteNonQuery();

                  }                     

                }
                rs.Close();
            }

            if (Request["update"] == "2")
            {


                sqlNC = new SqlCommand("SELECT TxID, PatientID from Transplants WHERE KidneyType is not null and TxDate>'9/10/2017' order by TxDate desc", conn_max3);
                rsNC = sqlNC.ExecuteReader();
                while (rsNC.Read())
                {

                    TxId = (int)rsNC["TxID"];
                    sql1 = new SqlCommand("SELECT * FROM STFUCheck WHERE TxID = " + TxId, conn_max);
                    rs1 = sql1.ExecuteReader();

                    if (!rs1.HasRows)
                    {

                        sql2 = new SqlCommand("INSERT INTO STFUCheck (PatientID,TxID)" +
                            " VALUES (" + rsNC["PatientID"] + "," + rsNC["TxID"] + ")", conn_max1);
                        sql2.ExecuteNonQuery();

                    }
                    rs1.Close();

                }
                rsNC.Close();
            }

            sql = new SqlCommand(sqlr, conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {


                //get DGF event date
                DGFDate = "";
                sqlNC = new SqlCommand("SELECT EventDate from Events WHERE PatientID = " + rs["PatientID"] + " and Type='Delayed Graft Function' and EventDate>='" + rs["TxDate"] + "'  order by EventDate ", conn_max3);
                rsNC = sqlNC.ExecuteReader();
                if (rsNC.Read())
                {
                    DGFDate = rsNC["EventDate"].ToString();
                    DGFDate = function.trim12AM(DGFDate);
                }
                rsNC.Close();
                
                
                //get discharge teaching date
                DCTeachingDate = "";
                sqlNC = new SqlCommand("SELECT EducationDate from NursingEducation WHERE PatientID = " + rs["PatientID"] + " and EducationType='Hosp Discharge Teaching' and Program='Kidney/Pancreas' and EducationDate>='" + rs["TxDate"] + "' order by EducationDate desc", conn_max3);
                rsNC = sqlNC.ExecuteReader();
                if (rsNC.Read())
                {
                    DCTeachingDate = rsNC["EducationDate"].ToString();
                    DCTeachingDate = function.trim12AM(DCTeachingDate);
                }
                rsNC.Close();
               
                //get stent removal date
                StentDate = "";
                sqlNC = new SqlCommand("SELECT EventDate from Events WHERE PatientID = " + rs["PatientID"] + " and Type='J-stent Removed' and EventDate>'" + rs["TxDate"] + "'  order by EventDate desc", conn_max3);
                rsNC = sqlNC.ExecuteReader();
                if (rsNC.Read())
                {
                    StentDate = rsNC["EventDate"].ToString();
                    StentDate = function.trim12AM(StentDate);
                }
                rsNC.Close();

                //get checkout teaching date
                CheckoutDate = "";
                sqlNC = new SqlCommand("SELECT EducationDate from NursingEducation WHERE PatientID = " + rs["PatientID"] + " and EducationType='Post-tx Checkout Education' and Program='Kidney/Pancreas' and EducationDate>'" + rs["TxDate"] + "' order by EducationDate desc", conn_max3);
                rsNC = sqlNC.ExecuteReader();
                if (rsNC.Read())
                {
                    CheckoutDate = rsNC["EducationDate"].ToString();
                    CheckoutDate = function.trim12AM(CheckoutDate);
                }
                rsNC.Close();

                //get checkout teaching date
                OutEduDate = "";
                sqlNC = new SqlCommand("SELECT EducationDate from NursingEducation WHERE PatientID = " + rs["PatientID"] + " and EducationType='Outpatient Education' and Program='Kidney/Pancreas' and EducationDate>'" + rs["TxDate"] + "' order by EducationDate desc", conn_max3);
                rsNC = sqlNC.ExecuteReader();
                if (rsNC.Read())
                {
                    OutEduDate = rsNC["EducationDate"].ToString();
                    OutEduDate = function.trim12AM(OutEduDate);
                }
                rsNC.Close();

                //get regulation item  date
                MDLetterDate = "";
                sqlNC = new SqlCommand("SELECT RegulDate from max_adm.Regulations WHERE PatientID = " + rs["PatientID"] + " and RegulType='Tx Discharge letter' and RegulDate>'" + rs["TxDate"] + "' order by RegulDate desc", conn_max3);
                rsNC = sqlNC.ExecuteReader();
                if (rsNC.Read())
                {
                    MDLetterDate = rsNC["RegulDate"].ToString();
                    MDLetterDate = function.trim12AM(MDLetterDate);
                }
                rsNC.Close();


                

                NCInitial = "";
                sqlNC = new SqlCommand("SELECT Nurse from qNurseEmail WHERE PatientID = " + rs["PatientID"] + " and Status<>'Inactive'", conn_max3);
                rsNC = sqlNC.ExecuteReader();
                while (rsNC.Read())
                {
                    NCInitial = NCInitial + " " + rsNC["Nurse"].ToString();
                }
                rsNC.Close();

                txDate = "";
                txDate = rs["TxDate"].ToString();
                txDate = function.trim12AM(txDate);
                KType = rs["KidneyType"].ToString();

                if (NCInitial.Contains(nc))
                {


                    TxId = (int)rs["TxID"];
                    Response.Write("<input type=hidden name=nPatientID" + TxId + " value='" + rs["PatientID"] + "'>");
                    Response.Write("<input type=hidden name=nDCTeachingDate" + TxId + " value=" + DCTeachingDate + ">");
                    Response.Write("<input type=hidden name=nStentDate" + TxId + " value=" + StentDate + ">");
                    Response.Write("<input type=hidden name=nCheckoutDate" + TxId + " value=" + CheckoutDate + ">");
                    Response.Write("<input type=hidden name=nOutEduDate" + TxId + " value=" + OutEduDate + ">");
                    Response.Write("<input type=hidden name=nMDLetterDate" + TxId + " value=" + MDLetterDate + ">");

                    Response.Write("<tr bgcolor=" + bgColor + ">");

                    if (userName == "Colette Kaimakis" || userName == "Lauren Stapleton" || userName == "Huimin Chen" || userName == "Marie Lauer")
                    {
                        Response.Write("<td align=center><input type=submit value=Save name=nDelete" + TxId + "></td>");
                    }
                    else
                    {
                        Response.Write("<td align=center>&nbsp</td>");
                    }
                    Response.Write("<td align=center><input type=checkbox name=nDone" + TxId + "  ");
                    if ((bool)rs["nDone"]) Response.Write(" checked");
                    Response.Write("></td>");
                    Response.Write("<td align=center>" + NCInitial + "</td>" +
                    "<td align=center>" + rs["PatientName"] + "</td>" +
                    "<td align=center><a target=report href=" + app + "/default.aspx?tab=immunp&page=immunosup.aspx&app=" + app + "&list=kp&sort=&ID=" + rs["PatientID"] + "&MRN=" + rs["MRN"] + ">" + rs["MRN"] + "</a></td>");
                    Response.Write("<td align=center><input type=text style='font:8pt Arial' name=nMates" + TxId + " value='" + rs["Mates"] + "' size=12 ></td>");
                    Response.Write("<td align=center><input type=checkbox  disabled name=nDGF" + TxId + "  ");
                    if (DGFDate.Length > 0) Response.Write(" checked");
                    Response.Write("></td>");
                    
                   
                    Response.Write("<td align=center>" + txDate + "&nbsp</td>");
                    Response.Write("<td align=center><input type=checkbox name=nDelisted" + TxId + "  ");
                    if ((bool)rs["Delisted"]) Response.Write(" checked");
                    Response.Write("></td>");
                    Response.Write("<td align=center><input type=checkbox name=nChart" + TxId + "  ");
                    if ((bool)rs["Chart"]) Response.Write(" checked");
                    Response.Write("></td>");
                    Response.Write("<td align=center><input type=checkbox name=nClinicLabs" + TxId + "  ");
                    if ((bool)rs["ClinicLabs"]) Response.Write(" checked");
                    Response.Write("></td>");
                    Response.Write("<td align=center><input type=checkbox name=nMDNotified" + TxId + "  ");
                    if ((bool)rs["MDNotified"]) Response.Write(" checked");
                    Response.Write("></td>");
                    Response.Write("<td align=center>" + DCTeachingDate + "</td> ");
                    if (KType.IndexOf("Living") != -1)
                    {
                        Response.Write("<td align=center><input type=checkbox  disabled name=nLCNW" + TxId + "  ");
                        Response.Write("></td>");
                    }
                    else
                     {
                        Response.Write("<td align=center><input type=checkbox name=nLCNW" + TxId + "  ");
                        if ((bool)rs["LCNW"]) Response.Write(" checked");
                        Response.Write("></td>");
                     }
                   
                    Response.Write("<td align=center><input type=checkbox name=nStentNotified" + TxId + "  ");
                    if ((bool)rs["StentNotified"]) Response.Write(" checked");
                    Response.Write(">");
                    Response.Write("<input type=checkbox name=nStentNotifiedNA" + TxId + "  ");
                    if ((bool)rs["StentNotifiedNA"]) Response.Write(" checked");
                    Response.Write(">NA</td>");
                    Response.Write("<td align=center>" + StentDate + "</td> ");
                    Response.Write("<td align=center><input type=checkbox name=nPDCathRemoved" + TxId + "  ");
                    if ((bool)rs["PDCathRemoved"]) Response.Write(" checked");
                    Response.Write(">");
                    Response.Write("<input type=checkbox name=nPDCathRemovedNA" + TxId + "  ");
                    if ((bool)rs["PDCathRemovedNA"]) Response.Write(" checked");
                    Response.Write(">NA</td>");
                    Response.Write("<td align=center><input type=checkbox  disabled name=nHRDonor" + TxId + "  ");
                    if ((String)rs["KHighRiskDonorViral"] == "Yes") Response.Write(" checked");
                    Response.Write("></td>");
                    if ((String)rs["KHighRiskDonorViral"] == "Yes")
                    {
                        Response.Write("<td align=center><input type=checkbox name=nHRDLabs1" + TxId + "  ");
                        if ((bool)rs["HRDLabs1"]) Response.Write(" checked");
                        Response.Write("></td>");
                        Response.Write("<td align=center><input type=checkbox name=nHRDLabs2" + TxId + "  ");
                        if ((bool)rs["HRDLabs2"]) Response.Write(" checked");
                        Response.Write("></td>");
                    }
                    else
                    {
                        Response.Write("<td align=center></td><td></td>");
                    }
                    Response.Write("<td align=center>" + CheckoutDate + "</td> ");
                    Response.Write("<td align=center>" + OutEduDate + "</td> ");
                    Response.Write("<td align=center><input type=checkbox name=nEmailCheckOut" + TxId + "  ");
                    if ((bool)rs["EmailCheckOut"]) Response.Write(" checked");
                    Response.Write("></td>");
                    Response.Write("<td align=center>" + MDLetterDate + "</td> ");
                    Response.Write("<td align=center><input type=checkbox name=nCoumadin" + TxId + "  ");
                    if ((bool)rs["Coumadin"]) Response.Write(" checked");
                    Response.Write(">");
                    Response.Write("<input type=checkbox name=nCoumadinNA" + TxId + "  ");
                    if ((bool)rs["CoumadinNA"]) Response.Write(" checked");
                    Response.Write(">NA</td>");
                    Response.Write("<td align=center><input type=checkbox name=nLocalAppoint" + TxId + "  ");
                    if ((bool)rs["LocalAppoint"]) Response.Write(" checked");
                    Response.Write("></td>");
                    Response.Write("<td align=center><input type=text style='font:8pt Arial' name=nAppointComment" + TxId + " value='" + rs["AppointComment"] + "' size=12 ></td>");

                    Response.Write("</tr>\n");

                    if (bgColor == oddColor) bgColor = evnColor;
                    else bgColor = oddColor;

                }


            }
            rs.Close();
            Response.Write("</table>");
            Response.Write("</form>");



            Response.Write("<hr><b>Past Completed Short Term Follow-Up</b><br><br><table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>" +
            "<tr bgcolor=lightyellow valign=bottom>");
            Response.Write("<td align=center><b>Done</td>");
            Response.Write("<td align=center><b>Name</td>" + 
            "<td align=center><b>MRN</td>" +
            "<td align=center><b>TxDate</td>");
           

            Response.Write("</tr>\n");

            sqlr = "SELECT ClinicLabs=isnull(ClinicLabs,0),MDNotified=isnull(MDNotified,0),StentNotified=isnull(StentNotified,0),PDCathRemoved=isnull(PDCathRemoved,0),HRDLabs1=isnull(HRDLabs1,0),Coumadin=isnull(Coumadin,0),EmailCheckOut=isnull(EmailCheckOut,0),HRDLabs2=isnull(HRDLabs2,0),LocalAppoint=isnull(LocalAppoint,0),nDone=isnull(nDone,0),AppointComment, d.PatientID,t.kidneyType,t.TxID, t.TxDate,KHighRiskDonorViral=isnull(KHighRiskDonorViral,''), MRN='U'+Replace(d.HospitalNum,'-',''),PatientName=LastName+', '+FirstName+' '+MiddleName" +
                " FROM PatientDemographic d, Transplants t, STFUCheck i , TxKClinical r " +
                " WHERE isnull(nDone,0) = 1  AND KidneyType is not null " +
                " AND TxDate between '" + labBegDt + "' and '" + labEndDt + "'" +
                " AND d.PatientID = t.PatientID" +
                " AND r.TxID = t.TxID" +
                " AND i.TxID = t.TxID" +
                " ORDER BY TxDate desc,PatientName";
            sql = new SqlCommand(sqlr, conn_max);
            
            
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                
                txDate = "";
                txDate = rs["TxDate"].ToString();
                txDate = function.trim12AM(txDate);


                TxId = (int)rs["TxID"];
                Response.Write("<tr bgcolor=" + bgColor + ">");

                Response.Write("<td align=center><input type=checkbox name=nDone" + TxId + "  ");
                if ((bool)rs["nDone"]) Response.Write(" checked");
                Response.Write("></td>");
                Response.Write("<td align=center>" + rs["PatientName"] + "</td>" +
                "<td align=center><a target=report href=" + app + "/default.aspx?tab=immunp&page=immunosup.aspx&app=" + app + "&list=kp&sort=&ID=" + rs["PatientID"] + "&MRN=" + rs["MRN"] + ">" + rs["MRN"] + "</a></td>");
                Response.Write("<td align=center>" + txDate + "&nbsp</td>");
                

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
            conn_max3.Close();
          
        }
    }
}