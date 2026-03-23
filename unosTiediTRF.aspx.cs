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
    public partial class unosTiediTRF : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String MRN = Request["MRN"], patientId = Request["ID"], VId = Request["VID"], txId = Request["Tx"], app = Request["app"], organ, ssn, txDt;
            String referralId, lastSeenDt = "1/1/1900", lastSeenSrc = "", dischargeDt = "", primPayor = "", labDt = "";
            String status, patientStatus, pregnancies = "", immuno = "";
            String  conn_maxStr = (String)Session["conn_max"], mscapej = "https://" + Session["msc"] + ".mcis.washington.edu/" + Session["msc"] + "/java/mscape.htm?page=", max1Url = (String)Session["max1Url"], nbsp5 = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp";
            bool ssnAccess = function.GetEmployeeFlag("SSNAccess", (String)Session["user_id"], app, conn_maxStr);
            SqlCommand sqlm;
            SqlDataReader rsm = null;
            SqlConnection conn_mindU = new SqlConnection();
            conn_mindU.ConnectionString = (string)Session["conn_mindU"];
            conn_mindU.Open();
            SqlConnection conn_mindH = new SqlConnection();
            conn_mindH.ConnectionString = (string)Session["conn_mindH"];
            conn_mindH.Open();
            SqlCommand sql, sql1;
            SqlDataReader rs = null, rs1 = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();            

            // get demog and post-tx info
            
            sql1 = new SqlCommand("SELECT f.* FROM FUVisits f WHERE f.VisitID = " + VId,conn_max1);
            rs1 = sql1.ExecuteReader();
            rs1.Read();
            
                    sql = new SqlCommand("SELECT w.*,d.*,t.*,f.*,a.FullName,a.NPI" +
                    " FROM PatientDemographic d, FUVisits f," +
                    " Workup" + app + " w," + app + "Transplants t left join " + app + "Attendings a on t.Surgeon1ID = a.UPIN" +
                    " WHERE d.PatientID = " + patientId +
                    " AND d.PatientID = t.PatientID" +
                    " AND f.VisitID = " + VId +
                    " AND w.Organ = f.Program" +
                    " AND w.ReferralID = t.ReferralID ORDER BY TxDate desc", conn_max);
                    rs = sql.ExecuteReader();
                    rs.Read();
                    patientStatus = rs["PatientStatus"].ToString();
                    status = rs["Status"].ToString();
                    organ = rs["Organ"].ToString();
                    referralId = rs["ReferralID"].ToString();
                    txDt = function.trimTime(rs["TxDate"].ToString());

                    ssn = rs["SSN"].ToString();
                    if (!ssnAccess & ssn.Length > 8) ssn = "###-##-" + ssn.Substring(ssn.Length - 4);  
                  
            
            rs1.Close();
           
            // get last seen date
            if (rs["DeathDate"].ToString().Length > 0)
            {
                lastSeenDt = function.trim12AM(rs["DeathDate"].ToString());
                lastSeenSrc = "<a target=_blank href=" + app + "/default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/" + app + "/patient/demographic.asp&ID=" + patientId + ">Demographics/Detail</a>";
            }
            else
            {
                sql1 = new SqlCommand("SELECT AdmitDate FROM InPatients WHERE PatientID = " + patientId + " ORDER BY AdmitDate desc", conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read())
                {
                    lastSeenDt = function.trim12AM(rs1[0].ToString());
                    lastSeenSrc = "<a target=_blank href=" + app + "/default.aspx?tab=vis&MRN=" + MRN + "&page=vbs/" + app + "/inPatient/hospitalization.asp&ID=" + patientId + ">Visits/Inpatient</a>";
                }
                rs1.Close();
                sql1 = new SqlCommand("SELECT VisitDate FROM FUVisits WHERE PatientID = " + patientId + " ORDER BY VisitDate desc", conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read() && (DateTime)rs1[0] > Convert.ToDateTime(lastSeenDt))
                {
                    lastSeenDt = function.trim12AM(rs1[0].ToString());
                    lastSeenSrc = "<a target=_blank href=" + app + "/default.aspx?tab=vis&MRN=" + MRN + "&page=vbs/" + app + "/follow-up/followup.asp&ID=" + patientId + ">Visits/Follow-up</a>";
                }
                rs1.Close();
                sqlm = new SqlCommand("SELECT convert(date,sv_dt) FROM sv WHERE pat_no = '" + MRN + "' AND clinic_cd in ('IP','046','536','538','535','545','564','565','534','544','537') ORDER BY sv_dt desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read() && (DateTime)rsm[0] > Convert.ToDateTime(lastSeenDt))
                {
                    lastSeenDt = function.trim12AM(rsm[0].ToString());
                    lastSeenSrc = "<a target=_blank href=" + mscapej + "visits/visits.jsp&personMRN=" + MRN + "&hospCode=U>Visits/Mscape</a>";
                }
                rsm.Close();
            }
           

            // get primary payor
            sql1 = new SqlCommand("SELECT Type FROM Insurance WHERE PatientID = " + patientId + " AND OrderNum = 1 AND Inactive = 0 ORDER BY InsID desc", conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read()) primPayor = rs1[0].ToString();
            rs1.Close();



            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX UNOS Tiedi TRF</title></head>\n" +
            "<table width=100% border=0 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr><td colspan=2 style='font:12pt Arial'><b>" + organ + " Transplant Recipient Follow-Up (TRF)</td><td><input type=button value=Print onclick='window.print();'></input></td></tr>\n" +
            "<tr valign=center><td colspan=3 style='font:11pt Arial'>Use this screen as a reference for completing the UNOS Tiedi TRF form in <a href=https://portal.unos.org target=_blank>UNet</a>.</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Recipient Information</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td colspan=3><table width=100% border=0 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=center><td width=20%><font color=purple><b>Name:</td><td width=25%>" + rs["LastName"].ToString() + ", " + rs["FirstName"].ToString() + " " + rs["MiddleName"].ToString() + "</td>" +
            "<td width=15%><font color=purple><b>DOB:</td><td width=20%>" + function.trim12AM(rs["DOB"].ToString()) + "</td><td width=20%><a target=_blank href=" + app + "/default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/" + app + "/patient/demographic.asp&ID=" + patientId + ">Demographics/Detail</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>SSN:</td><td>" + ssn + "</td><td><font color=purple><b>Gender:</td><td>" + rs["Gender"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td colspan=2></td><td><font color=purple><b>Tx Date:</td><td>" + txDt + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Logistic Data</a></td></tr></table></td></tr>\n" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Transplant Discharge Date:</td><td>" + dischargeDt + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td width=45%><font color=purple><b>State of Permanent Residence:</td><td width=35%>" + rs["State"].ToString() + "</td><td width=20%><a target=_blank href=" + app + "/default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/" + app + "/patient/demographic.asp&ID=" + patientId + ">Demographics/Detail</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Zip Code:</td><td>" + rs["Zip"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Provider Information</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Recipient Center:</td><td>500008 - WAWU - Univ of Washington Med Ctr</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Logistic Data</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Followup Center:</td><td>500008 - WAWU - Univ of Washington Med Ctr</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Logistic Data</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Physician Name:</td><td>" + rs["FullName"].ToString() + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Logistic Data</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>NPI#:</td><td>" + rs["NPI"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Follow-up Care Provided By:</td><td>Transplant Center</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Logistic Data</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Donor Information</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>UNOS Donor ID #:</td><td></td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/donor.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Donor Data</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Donor Type:</td><td></td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Patient Status</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Date: Last Seen, Retransplanted or Death</td><td>" + lastSeenDt.Replace("1/1/1900", "") + "</td><td>" + lastSeenSrc + "</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Patient Status:</td><td>" + patientStatus + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/" + app + "/patient/demographic.asp&ID=" + patientId + ">Demographics/Detail</a>");

            if (rs["CauseDeath"].ToString().Length > 0)
            {
                Response.Write("</td></tr><tr><td>&nbsp</td></tr>\n<tr valign=center><td><font color=purple><b>Primary Cause of Death:</td><td>" + rs["CauseDeath"]);
                if (rs["DeathSpec"].ToString().Length > 0) Response.Write(", " + rs["DeathSpec"]);
                Response.Write("</td><td>''");
            }
            Response.Write("</td></tr>\n<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Has the patient been hospitalized since the last patient status date:</td><td>" + getEvent(patientId, "Admission", txDt, conn_max1) + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Logistic Data</a></td></tr><tr><td>&nbsp</td></tr>\n");


            Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" + 
                "<tr valign=center><td><font color=purple><b>Functional Status:</td><td></td><td>''</td></tr>\n" +
                "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Working for income:</td><td>" + rs["Working"].ToString());

            if (rs["EmploymentStatus"].ToString().Length > 0) Response.Write(", " + rs["EmploymentStatus"].ToString());

            Response.Write("</td><td><a target=_blank href=" + app + "/default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/" + app + "/patient/demographic.asp&ID=" + patientId + ">Demographics/Detail</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Primary Insurance at Follow-up:</td><td>" + primPayor + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=insur&MRN=" + MRN + "&page=vbs/" + app + "/patient/insurance1.asp&ID=" + patientId + ">Insurance/Primary</a></td></tr><tr><td>&nbsp</td></tr>\n");
            Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Clinical Information</td></tr><tr><td>&nbsp</td></tr>\n");
            if (organ == "Liver")
            {
                Response.Write("<tr valign=center><td><font color=purple><b>Pathology confirmed liver dx at hospital discharge:</td><td>" + rs["PostPrimDx"].ToString() + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/currentMed.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Medical History</a></td></tr>\n" +
                "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
            }

            Response.Write("<tr valign=center><td><font color=purple><b>");
            if (organ == "Kidney&Pancreas") Response.Write("Kidney ");
            Response.Write("Graft Status:</td><td>");

            if (organ == "Kidney&Pancreas")
            {
                if (patientStatus.IndexOf("Failed Kidney") > -1) Response.Write("Failed");
                else Response.Write("Functioning");
                Response.Write("</td><td><a target=_blank href=" + app + "/default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/" + app + "/patient/demographic.asp&ID=" + patientId + ">Demographics/Detail</a></td></tr>\n");
            }
            else
            {
                if ((status == "Graft Failure") || (status == "Died")) Response.Write("Failed");
                else Response.Write("Functioning");
                Response.Write("</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/transplant.asp&ID=" + patientId + ">Transplant</a></td></tr>\n");
                if ((status == "Graft Failure") || (status == "Died"))
                {
                    Response.Write("<tr valign=center><td><font color=purple><b>Date of Failure:</td><td>" + getEvent(patientId, "Liver graft loss", txDt, conn_max1) + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/" + app + "/patient/medicalEvent.asp&ID=" + patientId + ">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n");

                }
            }

            if (organ.IndexOf("Kidney") > -1)
            {
                if ((status == "Graft Failure") || (status == "Died") || (patientStatus.IndexOf("Failed Kidney") > -1))
                {
                    Response.Write("<tr valign=center><td><font color=purple><b>Resumed Maintenance Dialysis:</td><td>" + getEvent(patientId, "Dialysis", txDt, conn_max1) + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/" + app + "/patient/medicalEvent.asp&ID=" + patientId + ">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n");
                    Response.Write("<tr valign=center><td><font color=purple><b>Kidney Date of Graft Failure:</td><td>" + getEvent(patientId, "Kidney graft loss", txDt, conn_max1) + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n");

                }
            }
            Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
               "<tr valign=center><td><font color=purple><b>Most Recent Lab Data:</td></tr><tr><td>&nbsp</td></tr>\n");
               
            Response.Write("<tr valign=center><td>" + nbsp5 + "<font color=purple>Lab Date:</td><td>");
            sqlm = new SqlCommand("SELECT l.collect_dttm" +
            " FROM pat_id i1,pat_id i2,lab_batt l" +
            " WHERE i1.id = '" + MRN + "'" +
            " AND i1.ent_id = i2.ent_id" +
            " AND i2.id = l.pat_no" +
            " ORDER BY l.collect_dttm desc", conn_mindU);
            rsm = sqlm.ExecuteReader();
            if (rsm.Read()) labDt = function.trimTime(rsm["collect_dttm"].ToString());
            rsm.Close();

            sql1 = new SqlCommand("SELECT LabDate" +
            " FROM LabValues" +
            " WHERE PatientID = " + patientId +
            " ORDER BY LabDate desc", conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read() && (DateTime)rs1["LabDate"] > Convert.ToDateTime(labDt)) labDt = function.trimTime(rs1["LabDate"].ToString());
            rs1.Close();
            Response.Write(labDt + "</td></tr><tr><td>&nbsp</td></tr>\n<tr valign=center><td>" + nbsp5 + "<font color=purple>Total Bilirubin:</td><td>");
            if (labDt.Length > 0)
                {
                    sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                    " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                    " WHERE i1.id = '" + MRN + "'" +
                    " AND i1.ent_id = i2.ent_id" +
                    " AND i2.id = l.pat_no" +
                    " AND l.test_mcode = 'BIL'" +
                    " AND l.result > -1" +
                    " AND convert(date,l.collect_dttm) = '" + labDt + "'" +
                    " ORDER BY l.collect_dttm", conn_mindU);
                    rsm = sqlm.ExecuteReader();
                    if (!rsm.HasRows)
                    {
                        sql1 = new SqlCommand("SELECT LabValue,LabDate" +
                        " FROM LabValues" +
                        " WHERE PatientID = " + patientId +
                        " AND LabNum = 22" +
                        " AND LabDate between '" + labDt + " 00:00:00' and '" + labDt + " 23:59:59'" +
                        " ORDER BY LabDate desc", conn_max1);
                        rs1 = sql1.ExecuteReader();
                         if (!rs1.HasRows) Response.Write("None");
                        else
                        {
                            while (rs1.Read()) Response.Write(rs1["LabValue"] + " mg/dl<br>\n");
                        }
                        rs1.Close();
                    }
                    else
                    {
                        while (rsm.Read()) Response.Write(rsm["result"] + " mg/dl<br>\n");
                    }
                    rsm.Close();
                }
            
            Response.Write("</td></tr><tr><td>&nbsp</td></tr>\n<tr valign=center><td>" + nbsp5 + "<font color=purple>Serum Creatinine:</td><td>");
            if (labDt.Length > 0)
            {
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'CRE'" +
                " AND l.result > -1" +
                " AND convert(date,l.collect_dttm) = '" + labDt + "'" +
                " ORDER BY l.collect_dttm", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (!rsm.HasRows)
                {
                    sql1 = new SqlCommand("SELECT LabValue,LabDate" +
                    " FROM LabValues" +
                    " WHERE PatientID = " + patientId +
                    " AND LabNum = 7" +
                    " AND LabDate between '" + labDt + " 00:00:00' and '" + labDt + " 23:59:59'" +
                    " ORDER BY LabDate desc", conn_max1);
                    rs1 = sql1.ExecuteReader();
                    if (!rs1.HasRows) Response.Write("None");
                    else
                    {
                        while (rs1.Read()) Response.Write(rs1["LabValue"] + " mg/dl<br>\n");
                    }
                    rs1.Close();
                }
                else
                {
                    while (rsm.Read()) Response.Write(rsm["result"] + " mg/dl<br>\n");
                }
                rsm.Close();
            }
            Response.Write("</td></tr>\n<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
            
            if (organ.IndexOf("Kidney") > -1)
            {
                Response.Write("<tr valign=center><td><font color=purple><b>Serum Creatinine at Time of Tx:</td><td>");

                // get creatinine result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'CRE'" +
                " AND l.result > -1" +
                " AND convert(date,l.collect_dttm) = '" + txDt + "'" +
                " ORDER BY l.collect_dttm", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (!rsm.HasRows)
                {
                    sql1 = new SqlCommand("SELECT LabValue,LabDate" +
                    " FROM LabValues" +
                    " WHERE PatientID = " + patientId +
                    " AND LabNum = 7" +
                    " AND LabDate between '" + txDt + " 00:00:00' and '" + txDt + " 23:59:59'" +
                    " ORDER BY LabDate", conn_max1);
                    rs1 = sql1.ExecuteReader();
                    if (!rs1.HasRows) Response.Write("None");
                    else
                    {
                        while (rs1.Read()) Response.Write(rs1["LabValue"] + " mg/dl" + nbsp5 + rs1["LabDate"] + "<br>\n");
                    }
                    rs1.Close();
                }
                else
                {
                    while (rsm.Read()) Response.Write(rsm["result"] + " mg/dl" + nbsp5 + rsm["collect_dttm"] + "<br>\n");
                }
                rsm.Close();
                Response.Write("</td><td><a target=_blank href=labs.aspx?process=1&action=FromTo&labBegDt=" + txDt + "&labEndDt=" + txDt + "&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + ">Labs/Tx</a></td></tr>\n");
            }





            sql1 = new SqlCommand("SELECT * FROM IDClinical WHERE PatientID = " + patientId, conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read())
            {
                Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Viral Detection:</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>HIV Serostatus:</td><td>" + rs1["HIVScreening"].ToString() + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=infp&MRN=" + MRN + "&page=vbs/" + app + "/ID/InfectiousDisease.asp&ID=" + patientId + ">Infectious Disease/Assessment</a></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>CMV Antibody:</td><td>" + rs1["CMVAb"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>HBV Surface Antibody:</td><td>" + rs1["HBsAb"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>HBV Core Antibody:</td><td>" + rs1["HBcAb"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>HBV Surface Antigen:</td><td>" + rs1["HBsAg"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>HCV Serostatus:</td><td>" + rs1["HCAb"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>EBV Serostatus:</td><td>" + rs1["EBVIgG"].ToString() + "</td><td>''</td></tr>\n");
            }
            rs1.Close();
            Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");


            
            if (organ.IndexOf("Kidney") > -1)
            {
                Response.Write("<tr valign=center><td><font color=purple><b>Previous Pregnancies:</td><td>" + pregnancies + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/currentMed.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Medical History</a></td></tr>\n" +
                "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Malignancies between listing and transplant:</td><td>" + rs["MalignancyListTx"].ToString() + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Logistic Data</a></td></tr>\n");

            }
           
                
            
           
            
            Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");


            if (organ.IndexOf("Kidney") > -1)
            {
                Response.Write("<tr valign=center><td><font color=purple><b>Did patient have any acute kidney rejection episodes between tx and discharge:</td><td>" + getEvent(patientId, "Kidney Rejection", txDt, conn_max1) + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/" + app + "/patient/medicalEvent.asp&ID=" + patientId + ">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n");
                Response.Write("</td></tr>\n<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Most Recent Serum Creatinine Prior to Discharge:</td><td>");

                // get creatinine result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'CRE'" +
                " AND l.result > -1" +
                " AND l.collect_dttm < '" + dischargeDt + " 23:59:59'" +
                " ORDER BY l.collect_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (!rsm.HasRows)
                {
                    sql1 = new SqlCommand("SELECT LabValue,LabDate" +
                    " FROM LabValues" +
                    " WHERE PatientID = " + patientId +
                    " AND LabNum = 7" +
                    " AND LabDate < '" + dischargeDt + "'" +
                    " ORDER BY LabDate desc", conn_max1);
                    rs1 = sql1.ExecuteReader();
                    if (!rs1.HasRows) Response.Write("None");
                    else
                    {
                        if (rs1.Read()) Response.Write(rs1["LabValue"] + " mg/dl" + nbsp5 + function.trim12AM(rs1["LabDate"].ToString()) + "<br>\n");
                    }
                    rs1.Close();
                }
                else
                {
                    if (rsm.Read()) Response.Write(rsm["result"] + " mg/dl" + nbsp5 + function.trim12AM(rsm["collect_dttm"].ToString()) + "<br>\n");
                }
                rsm.Close();
                Response.Write("</td><td><a target=_blank href=default.aspx?tab=labs&page=labs.aspx&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + ">Labs/Tx</a></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Patient Need Dialysis within First Week:</td><td>" + getEvent(patientId, "Dialysis", txDt, conn_max1) + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/" + app + "/patient/medicalEvent.asp&ID=" + patientId + ">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n");

            }
            // else
            // {
            // 	labDt = "";
            // 	Response.Write("<tr><td><font color=purple><b>Discharge Lab Date:</td><td>");
            //    sqlm = new SqlCommand("SELECT l.collect_dttm" +
            //     " FROM pat_id i1,pat_id i2,lab_batt l" +
            //     " WHERE i1.id = '" + MRN + "'" +
            //     " AND i1.ent_id = i2.ent_id" +
            //     " AND i2.id = l.pat_no" +
            //     " AND l.collect_dttm >= '" + dischargeDt + "'",conn_mindU);
            //     rsm = sqlm.ExecuteReader();
            //     if (rsm.Read()) labDt = function.trimTime(rsm["collect_dttm"].ToString());
            //     rsm.Close();

            // 	sql1 = new SqlCommand("SELECT LabDate" +
            // 	" FROM LabValues" +
            // 	" WHERE PatientID = " + patientId +
            // 	" AND LabDate >= '" + dischargeDt + "'",conn_max1);
            // 	rs1 = sql1.ExecuteReader();
            // 	if (rs1.Read() && (DateTime)rs1["LabDate"] < Convert.ToDateTime(labDt)) labDt = function.trimTime(rs1["LabDate"].ToString());
            // 	rs1.Close();            	
            // 	Response.Write(labDt + "</td><td><a target=_blank href=labs.aspx?process=1&action=FromTo&labBegDt="+dischargeDt+"&labEndDt="+dischargeDt+"&MRN="+MRN+"&ID="+patientId+"&app="+app+">Labs/Tx</a></td></tr>\n");

            // 	if (labDt.Length > 0)
            // 	{
            //         Response.Write(getLab("Total Bilirubin","BIL",22,labDt," mg/dl",MRN,patientId,conn_max1,conn_mindU));
            //         Response.Write(getLab("SGPT/ALT","ALT",24,labDt," U/L",MRN,patientId,conn_max1,conn_mindU));
            //         Response.Write(getLab("Serum Albumin","ALB",27,labDt," g/dl",MRN,patientId,conn_max1,conn_mindU));
            //         Response.Write(getLab("Serum Creatinine","CRE",7,labDt," mg/dl",MRN,patientId,conn_max1,conn_mindU));
            //         Response.Write(getLab("INR","PROINR",20,labDt,"",MRN,patientId,conn_max1,conn_mindU));
            //     }
            // }
            // Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");

            if (organ == "Kidney&Pancreas")
            {

                if ((status == "Graft Failure") || (status == "Died") || (patientStatus.IndexOf("Failed Pancreas") > -1))
                {
                    Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr><tr valign=center><td><font color=purple><b>Pancreas Graft Status:</td><td>Failed</td><td><a target=_blank href=" + app + "/default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/" + app + "/patient/medicalEvent.asp&ID=" + patientId + ">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n");
                    Response.Write("<tr valign=center><td><font color=purple><b>Pancreas Date of Graft Failure:</td><td>" + getEvent(patientId, "Pancreas graft loss", txDt, conn_max1) + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n");

                }
                else
                {
                    Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr><tr valign=center><td><font color=purple><b>Pancreas Graft Status:</td><td>Functioning</td><td><a target=_blank href=" + app + "/default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/" + app + "/patient/medicalEvent.asp&ID=" + patientId + ">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n");

                }

                Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Did patient have any acute pancreas rejection episodes between tx and discharge:</td><td>" + getEvent(patientId, "Pancreas Rejection", txDt, conn_max1) + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/" + app + "/patient/medicalEvent.asp&ID=" + patientId + ">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n");



                Response.Write("</td></tr>\n<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                "<tr valign=center><td><b>Pancreas Transplant Complications (not leading to graft failure):</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Pancreatitis:</td><td>" + getEvent(patientId, "Pancreatitis", txDt, conn_max1) + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/" + app + "/patient/medicalEvent.asp&ID=" + patientId + ">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Anastomotic Leak:</td><td>" + getEvent(patientId, "Anastomotic", txDt, conn_max1) + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Abscess:</td><td>" + getEvent(patientId, "Abscess", txDt, conn_max1) + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Infection:</td><td>" + getEvent(patientId, "Infection", txDt, conn_max1) + "</td><td>''</td></tr>\n" +
                "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Weight Post Transplant:</td><td>" + rs["TxWeight"].ToString() + " kg</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Logistic Data</a></td></tr><tr><td>&nbsp</td></tr>\n");
            }
            else
            {
                Response.Write("</td></tr>\n<tr valign=center><td><font color=purple><b>Did patient have any acute rejection episodes between tx and discharge:</td><td>" + getEvent(patientId, "Rejection", txDt, conn_max1) + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/" + app + "/patient/medicalEvent.asp&ID=" + patientId + ">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n");
            }

            Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Immunosuppressive Information</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Are any medications given currently for maintenance or anti-rejection:</td><td>Yes</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Immunosuppressive Medications</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=top><td colspan=2><table width=100% border=1 cellpadding=1 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr><td><font color=purple><b>Date</td><td><font color=purple><b>Medication</td><td><font color=purple><b>Dose</td><td><font color=purple><b>Ind.</td><td><font color=purple><b>Days</td><td><font color=purple><b>Maint</td><td><font color=purple><b>AR</td></tr>\n");

            // get immunosup meds
            sql1 = new SqlCommand("SELECT * FROM immunosup" +
            " WHERE PatientID = " + patientId +
            " ORDER BY Induction desc,Maint desc,StartDate,Immuno", conn_max1);
            rs1 = sql1.ExecuteReader();
            while (rs1.Read())
            {
                if (rs1["Immuno"].ToString() == "ATG") immuno = "Thymoglobulin";
                else immuno = rs1["Immuno"].ToString();
                Response.Write("<tr valign=center><td>" + function.trim12AM(rs1["StartDate"].ToString()) + "</td><td>" + immuno + "</td>" +
                "<td>" + rs1["Dose"].ToString() + "</td><td>" + boolToYN(rs1["Induction"].ToString()) + "</td><td>" + rs1["Frequency"].ToString() + "</td>" +
                "<td>" + boolToYN(rs1["Maint"].ToString()) + "</td><td>" + boolToYN(rs1["AR"].ToString()) + "</td></tr>\n");
            }
            rs1.Close();
            rs.Close();
            Response.Write("</table></td><td><a target=_blank href=" + app + "/default.aspx?tab=med&MRN=" + MRN + "&page=vbs/" + app + "/patient/medication.asp&ID=" + patientId + ">Medications/Tx</a></td></tr>\n" +
            "</table></body></html>");
            conn_max.Close();
            conn_max1.Close();
            conn_mindU.Close();
            conn_mindH.Close();
        }

        // getLab
        protected string getLab(String mcodeLabel, String mcode, int labNum, String labDt, String units, String MRN, String patientId, SqlConnection conn_max1, SqlConnection conn_mindU)
        {
            String htm = "<tr><td>&nbsp</td></tr>\n<tr><td><font color=purple><b>" + mcodeLabel + ":</td><td>";

            SqlCommand sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
            " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
            " WHERE i1.id = '" + MRN + "'" +
            " AND i1.ent_id = i2.ent_id" +
            " AND i2.id = l.pat_no" +
            " AND l.test_mcode = '" + mcode + "'" +
            " AND l.result > -1" +
            " AND convert(date,l.collect_dttm) = '" + labDt + "'" +
            " ORDER BY l.collect_dttm", conn_mindU);
            SqlDataReader rsm = sqlm.ExecuteReader();
            if (!rsm.HasRows)
            {
                SqlCommand sql1 = new SqlCommand("SELECT LabValue,LabDate" +
                " FROM LabValues" +
                " WHERE PatientID = " + patientId +
                " AND LabNum = " + labNum +
                " AND LabDate between '" + labDt + " 00:00:00' and '" + labDt + " 23:59:59'" +
                " ORDER BY LabDate", conn_max1);
                SqlDataReader rs1 = sql1.ExecuteReader();
                if (!rs1.HasRows) htm = htm + "None<br>";
                else
                {
                    while (rs1.Read()) htm = htm + rs1["LabValue"] + units + "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp" + function.getTime(rs1["LabDate"].ToString()) + "<br>\n";
                }
                rs1.Close();
            }
            else
            {
                while (rsm.Read()) htm = htm + rsm["result"] + units + "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp" + function.getTime(rsm["collect_dttm"].ToString()) + "<br>\n";
            }
            rsm.Close();
            htm = htm + "</td><td>''</td></tr>\n";
            return htm;
        }

        // getEvent
        protected string getEvent(String patientId, String clinicalEvent, String txDt, SqlConnection conn_max1)
        {
            String htm = "";


            SqlCommand sql1 = new SqlCommand("SELECT EventDate" +
            " FROM Events" +
            " WHERE PatientID = " + patientId +
            " AND (Area like '%" + clinicalEvent + "%' OR Type like '%" + clinicalEvent + "%')" +
            " AND EventDate >= '" + txDt + "'" +
            " ORDER BY EventDate desc", conn_max1);
            SqlDataReader rs1 = sql1.ExecuteReader();
            if (rs1.Read()) htm = function.trim12AM(rs1["EventDate"].ToString());
            rs1.Close();
            return htm;
        }

        // boolToYN
        protected string boolToYN(String val)
        {
            if (val == "True") val = "Yes";
            else val = "No";
            return val;
        }
    }
}