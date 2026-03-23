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
    public partial class unosTiediLDR : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String MRN = Request["MRN"], patientId = Request["ID"], inpatientId = Request["IPID"], referralId, txId = Request["Tx"], app = Request["app"], organ, mySql, ssn, tDonorClinical, tDischargeInfo, insulin = "", txDt, HadHCC = "", medCondition;
            String kgWeight, cmHeight, diabetes, abo, packSmoked,macroVesicularFat, liverBx, microVesicularFat, smoked, abstinence, BPSystolic, BPDiastolic, HTN, controlDiuretics, controlDiet, controlMed, treatOralHypogly, treatDiet, treatInsulin, tobacco, functionStatus, phyCapacity, prevAbdSurg, firstDialysis = "", lastSeenDt = "1/1/1900", lastSeenSrc = "", admitDt = "", dischargeDt = "", primPayor = "", labDt = "", malignancy;
            String status,relationship,hasInsurance, patientStatus, pregnancies = "", graftLocation = "", graftPlacement = "", totalColdIschemia = "", proc = "";
            String dischargeKgWeight,dischargeHTN, dischargeBPSystolic, dischargeBPDiastolic, htm,  conn_maxStr = (String)Session["conn_max"], mscapej = "https://" + Session["msc"] + ".mcis.washington.edu/" + Session["msc"] + "/java/mscape.htm?page=", max1Url = (String)Session["max1Url"], nbsp5 = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp";
            bool ssnAccess = function.GetEmployeeFlag("SSNAccess", (String)Session["user_id"], app, conn_maxStr);
            double bmi;
            SqlCommand sqlm;
            SqlDataReader rsm = null;
            SqlConnection conn_mindU = new SqlConnection();
            conn_mindU.ConnectionString = (string)Session["conn_mindU"];
            conn_mindU.Open();
            SqlConnection conn_mindH = new SqlConnection();
            conn_mindH.ConnectionString = (string)Session["conn_mindH"];
            conn_mindH.Open();
            SqlCommand sql, sql1, sql2;
            SqlDataReader rs = null, rs1 = null, rs2 = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            SqlConnection conn_max2 = new SqlConnection();
            conn_max2.ConnectionString = conn_maxStr;
            conn_max2.Open();

            // get workup info
            sql = new SqlCommand("SELECT Status,Organ,ReferralID FROM Workup" + app + " WHERE Status = 'Donated' and PatientID = " + patientId, conn_max);
            rs = sql.ExecuteReader();
            rs.Read();
            status = rs[0].ToString();
            if (status == "Died")
            status = "dead";
            else
            status = "Living";

            organ = rs[1].ToString();
            referralId = rs[2].ToString();
            rs.Close();

            if (organ == "Kidney")
            {
               
                tDonorClinical = "KDonorProc";
                tDischargeInfo = "DischargeKPDonor";

            }
            else if (organ == "Liver")
            {
                tDonorClinical = "LDonorProc";
                tDischargeInfo = "DischargeLDonor";

            }
           
            else
            {
                Response.Write("There's no " + organ + " Tiedi LDR form reference.");
                return;
            }
           

            // get demog and operation info
            sql = new SqlCommand("SELECT d.*,t.*,a.FullName,a.NPI" +
            " FROM PatientDemographic d," +
            tDonorClinical +" t left join Attendings a on t.Surgeon1ID = a.UPIN" +
            " WHERE d.PatientID = " + patientId +
            " AND d.PatientID = t.PatientID", conn_max);
            rs = sql.ExecuteReader();
            rs.Read();
            patientStatus = rs["PatientStatus"].ToString();
            txDt = function.trimTime(rs["OpDate"].ToString());

            ssn = rs["SSN"].ToString();
            if (!ssnAccess & ssn.Length > 8) ssn = "###-##-" + ssn.Substring(ssn.Length - 4);

            //Proc
            if (organ == "Kidney") proc = rs["TypeOp"].ToString();
            else if (organ == "Liver") proc = rs["TypeOp"].ToString();
           

            // get pre-tx info
            sql1 = new SqlCommand("SELECT * FROM DonorClinical WHERE ReferralID = " + referralId, conn_max1);
            rs1 = sql1.ExecuteReader();
            rs1.Read();
            malignancy = rs1["PastCancer"].ToString() + " " + rs1["PastCancerSpecify"].ToString() + " " + rs1["CancerFreeYears"].ToString();
            functionStatus = rs1["FunctionStatus"].ToString();
            phyCapacity = rs1["PhyCapacity"].ToString();
            prevAbdSurg = rs1["Surgeries"].ToString();
            kgWeight = rs1["kgWeight"].ToString();
            cmHeight = rs1["cmHeight"].ToString();
            abo = rs1["ABO"].ToString();
            hasInsurance = rs1["HasInsurance"].ToString();
            diabetes = rs1["Diabetes"].ToString();
            smoked = rs1["Smoked"].ToString();
            packSmoked = rs1["PackSmoked"].ToString();
            abstinence = rs1["Abstinence"].ToString();
            tobacco = rs1["Tobacco"].ToString();
            treatInsulin = boolToYN(rs1["TreatInsulin"].ToString());
            treatOralHypogly = boolToYN(rs1["TreatOralHypogly"].ToString());
            treatDiet = boolToYN(rs1["TreatDiet"].ToString());
            HTN = rs1["PastHypertension"].ToString();
            controlDiet = boolToYN(rs1["ControlDiet"].ToString());
            controlDiuretics = boolToYN(rs1["ControlDiuretics"].ToString());
            controlMed = boolToYN(rs1["ControlMed"].ToString());
            BPSystolic = rs1["BPSystolic"].ToString();
            BPDiastolic = rs1["BPDiastolic"].ToString();
            liverBx = rs1["LiverBx"].ToString();
            macroVesicularFat = rs1["MacroVesicularFat"].ToString();
            microVesicularFat = rs1["MicroVesicularFat"].ToString();
            rs1.Close();


            // get discharge info
            sql1 = new SqlCommand("SELECT * FROM " + tDischargeInfo + " WHERE InPatientID = " + inpatientId + "  ", conn_max1);
            rs1 = sql1.ExecuteReader();
            rs1.Read();
            dischargeKgWeight = rs1["kgWeight"].ToString();
            dischargeBPSystolic = rs1["SystolicDischarge"].ToString();
            dischargeBPDiastolic = rs1["DiastolicDischarge"].ToString();
            dischargeHTN = rs1["Hypertension"].ToString();
            rs1.Close();

            // get recipient/donor relationship info
            sql1 = new SqlCommand("SELECT * FROM qRecipientDonor WHERE Eligible = 'Yes' and Donated = 'Yes' and DonorPatientID = " + patientId, conn_max1);
            rs1 = sql1.ExecuteReader();
            rs1.Read();
            relationship = rs1["ReUnrelated"].ToString() + ", " + rs1["Specify"].ToString();
            rs1.Close();
           
           

            // get last seen date
            if (rs["DeathDate"].ToString().Length > 0)
            {
                lastSeenDt = function.trim12AM(rs["DeathDate"].ToString());
                lastSeenSrc = "<a target=_blank href=" + app + "/default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/" + app + "/patient/demographic.asp&ID=" + patientId + ">Demographics/Detail</a>";
            }
            else
            {
                sql1 = new SqlCommand("SELECT UNOSLastSeen FROM " + tDischargeInfo + " WHERE InPatientID = " + inpatientId + "  ", conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read())
                {
                    lastSeenDt = function.trim12AM(rs1[0].ToString());
                    lastSeenSrc = "<a target=_blank href=" + app + "/default.aspx?tab=hosp&MRN=" + MRN + "&page=vbs/" + app + "/inPatient/donorIPData.asp&IPID=" + inpatientId + "&ID=" + patientId + ">Hospitalization/Discharge Info</a>";
                }
                rs1.Close();
                
            }
            // get Discharge date 
            sql1 = new SqlCommand("SELECT AdmitDate, DischargeDate FROM InPatients WHERE PatientID = " + patientId + " ORDER BY AdmitDate asc", conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read())
            {
                if (rs1["DischargeDate"].ToString().Length > 0) dischargeDt = function.trimTime(rs1["DischargeDate"].ToString());
                if (rs1["AdmitDate"].ToString().Length > 0) admitDt = function.trimTime(rs1["AdmitDate"].ToString());
            }

            rs1.Close();

            // get primary payor
            sql1 = new SqlCommand("SELECT Type FROM Insurance WHERE PatientID = " + patientId + " AND OrderNum = 1 AND Inactive = 0 ORDER BY InsID desc", conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read()) primPayor = rs1[0].ToString();
            rs1.Close();



            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX UNOS Tiedi LDR</title></head>\n" +
            "<table width=100% border=0 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr><td colspan=2 style='font:12pt Arial'><b>" + organ + " Living Donor Registration (LDR)</td><td><input type=button value=Print onclick='window.print();'></input></td></tr>\n" +
            "<tr valign=center><td colspan=3 style='font:11pt Arial'>Use this screen as a reference for completing the UNOS Tiedi LDR form in <a href=https://portal.unos.org target=_blank>UNet</a>.</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Donor Information</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td colspan=2><font color=purple><b>Address: </b></font>" + rs["LastName"].ToString() + ", " + rs["FirstName"].ToString() + " " + rs["MiddleName"].ToString() + "</td><td width=20%><a target=_blank href=" + app + "/default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/" + app + "/patient/demographic.asp&ID=" + patientId + ">Demographics/Detail</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td colspan=2><font color=purple><b>Address: </b></font>" + rs["Address"].ToString() + "</td><td width=20%></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>City: </b></font>" + rs["City"].ToString() + "</td><td><font color=purple><b>State: </b></font>" + rs["State"].ToString() + "</td><td><font color=purple><b>Zip: </b></font>" + rs["Zip"].ToString() + "</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Home Phone: </b></font>" + rs["CellPhone"].ToString() + "</td><td><font color=purple><b>Work Phone: </b></font>" + rs["WorkPhone"].ToString() + "</td><td><font color=purple><b>Email: </b></font>" + rs["Email"].ToString() + "</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td width=20%><font color=purple><b>SSN: </b></font>" + ssn + "</td>" +
            "<td width=15%><font color=purple><b>DOB: </b></font>" + function.trim12AM(rs["DOB"].ToString()) + "</td><td width=20%><font color=purple><b>Gender: </b></font>" + rs["Gender"].ToString() + "</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td ><font color=purple><b>Marital Status at time of Donation:</b></font></td><td>" + rs["MaritalStatus"].ToString() + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/socialWork.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Social Work</a></td></tr>" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td ><font color=purple><b>ABO Blood Group:</b></font></td><td>" + abo + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/organMatch.asp&Referral=" + referralId +"&ID=" + patientId + ">Pre-Tx/Organ Matching</a></td></tr>" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td ><font color=purple><b>Donor Type: </b></font></td><td>" + relationship + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=dr&MRN=" + MRN + "&page=vbs/" + app + "/patient/donorRecipient.asp&ID=" + patientId + ">Donors/Recipients</a></td></tr>" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Ethnicity/Race: </b></font></td><td>" + rs["Race"].ToString() + " / " + rs["Ethnicity"].ToString() + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/socialWork.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Social Work</a></td></tr>\n" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Citizenship: </b></font></td><td>" + rs["Citizenship"].ToString() + "</td><td>''</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Country of Residency:</td><td>" + rs["HomeCountry"].ToString() + "</td><td>''</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Highest Education Level: </b></font></td><td>" + rs["Education"].ToString() + "</td><td>''</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Did the donor have health insurance: </b></font></td><td>" + hasInsurance + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/currentMed.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Medical History</a></td></tr>\n" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Functional Status: </b></font></td><td>" + functionStatus + "</td><td>''</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Physical Capacity: </b></font></td><td>" + phyCapacity + "</td><td>''</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Working for income: </b></font></td><td>" + rs["Working"].ToString() + " / " + rs["EmploymentStatus"].ToString()+ "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/socialWork.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Social Work</a></td></tr>\n" );


            Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Pre-Donation Clinical Information</td></tr><tr><td>&nbsp</td></tr>\n");
            sql1 = new SqlCommand("SELECT * FROM IDClinical WHERE PatientID = " + patientId, conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read())
            {
                Response.Write("<tr valign=center><td><font color=purple><b>Viral Detection:</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>HIV Status:</td><td>" + rs1["HIVScreening"].ToString() + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=infp&MRN=" + MRN + "&page=vbs/" + app + "/ID/InfectiousDisease.asp&ID=" + patientId + ">Infectious Disease/Assessment</a></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>CMV Total:</td><td>" + rs1["CMVAb"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>CMV IgG:</td><td>" + rs1["CMVIgG"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>CMV IgM:</td><td>" + rs1["CMVIgM"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>HBV NAT:</td><td>" + rs1["HBVNAT"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>HBV Core Antibody:</td><td>" + rs1["HBcAb"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>HBV Surface Antigen:</td><td>" + rs1["HBsAg"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>HCV NAT:</td><td>" + rs1["HCVNAT"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>HCV Antibody:</td><td>" + rs1["HCAb"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>EBV Total:</td><td>Not Done</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>EBV IgG:</td><td>" + rs1["EBVIgG"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>EBV IgM:</td><td>" + rs1["EBVIgM"].ToString() + "</td><td>''</td></tr>\n");
            }
            rs1.Close();
            Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
           "<tr valign=center><td><font color=purple><b>Height:</td><td>" + cmHeight + " cm</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/currentMed.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Medical History</a></td></tr><tr><td>&nbsp</td></tr>\n" +
           "<tr valign=center><td><font color=purple><b>Weight:</td><td>" + kgWeight + " kg</td><td>''</td></tr>\n");

            Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" + 
            "<tr valign=center><td><font color=purple><b>History of Cancer:</td><td>" + malignancy + "</td><td>''</td></tr>\n");

            Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>History of Cigarette Use:</td><td>" + smoked + "</td><td>''</td></tr>\n" +
            "<tr valign=right><td>" + nbsp5 + "<font color=purple>If Yes, # pack years:</td><td>" + packSmoked + "</td><td>''</td></tr>\n" +
            "<tr valign=right><td>" + nbsp5 + "<font color=purple>Duration of Abstinence:</td><td>" + abstinence + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Other Tobacco Used:</td><td>" + tobacco + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Diabetes:</td><td>" + diabetes + "</td><td>''</td></tr>\n" +
            "<tr valign=center><td >" + nbsp5 + "<font color=purple>If Yes, Treatment:</td><td>Insulin " + treatInsulin + "</td><td>''</td></tr>\n" +
            "<tr valign=center><td >" + nbsp5 + "<font color=purple></td><td>Oral Hypoglycemic Agent " + treatOralHypogly + "</td><td>''</td></tr>\n" +
            "<tr valign=center><td >" + nbsp5 + "<font color=purple></td><td>Diet " + treatDiet + "</td><td>''</td></tr>\n");
							    

            if (organ == "Liver")
            {
                Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Pre-Donation Liver Clinical Information</td></tr><tr><td>&nbsp</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Total Bilirubin:</td><td>");

                // get Bilirubin result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'BIL'" +
                " AND l.result > -1" +
                " AND l.collect_dttm < '" + txDt + " 23:59:59'" +
                " ORDER BY l.collect_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                   if (rsm.Read()) Response.Write(rsm["result"] + " mg/dl");
                rsm.Close();
                Response.Write("</td><td><a target=_blank href=default.aspx?tab=labs&page=labs.aspx&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + ">Labs/Tx</a></td></tr>\n");

                Response.Write("<tr valign=center><td><font color=purple><b>SGOT/AST:</td><td>");

                // get AST result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'AST'" +
                " AND l.result > -1" +
                " AND l.collect_dttm < '" + txDt + " 23:59:59'" +
                " ORDER BY l.collect_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read()) Response.Write(rsm["result"] + " U/L");
                rsm.Close();
                Response.Write("</td><td>''</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>SGOT/ALT:</td><td>");

                // get ALT result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'ALT'" +
                " AND l.result > -1" +
                " AND l.collect_dttm < '" + txDt + " 23:59:59'" +
                " ORDER BY l.collect_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read()) Response.Write(rsm["result"] + " U/L" );
                rsm.Close();
                Response.Write("</td><td>''</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Alkaline Phosphatase:</td><td>");

                // get ALK result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'ALK'" +
                " AND l.result > -1" +
                " AND l.collect_dttm < '" + txDt + " 23:59:59'" +
                " ORDER BY l.collect_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read()) Response.Write(rsm["result"] + " units/L" );
                rsm.Close();
                Response.Write("</td><td>''</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Serum Albumin:</td><td>");

                // get ALB result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'ALB'" +
                " AND l.result > -1" +
                " AND l.collect_dttm < '" + txDt + " 23:59:59'" +
                " ORDER BY l.collect_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read()) Response.Write(rsm["result"] + " g/dl" );
                rsm.Close();
                Response.Write("</td><td>''</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Serum Creatinine:</td><td>");

                // get CRE result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'CRE'" +
                " AND l.result > -1" +
                " AND l.collect_dttm < '" + txDt + " 23:59:59'" +
                " ORDER BY l.collect_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read()) Response.Write(rsm["result"] + " mg/dl");
                rsm.Close();
                Response.Write("</td><td>''</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>INR:</td><td>");

                // get INR result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'PROINR'" +
                " AND l.result > -1" +
                " AND l.collect_dttm < '" + txDt + " 23:59:59'" +
                " ORDER BY l.collect_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read()) Response.Write(rsm["result"] );
                rsm.Close();
                Response.Write("</td><td>''</td></tr>\n");

                Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Liver Biopsy:</td><td>" + liverBx + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/currentMed.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Medical History</a></td></tr>\n" +
                "<tr valign=right><td>" + nbsp5 + "<font color=purple>% Macro vesicular fat:</td><td>" + macroVesicularFat + "%</td><td>''</td></tr>\n" +
                "<tr valign=right><td>" + nbsp5 + "<font color=purple>% Micro vesicular fat:</td><td>" + microVesicularFat + "%</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n");
            

                Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Liver Surgical Information</td></tr><tr><td>&nbsp</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Type of Transplant Graft:</td><td>" + rs["WhereRemoved"].ToString() + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/transplant.asp&ID=" + patientId + ">Procurement</a></td></tr>\n");
                
            }

            if (organ == "Kidney")
            {
                Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Pre-Donation Kidney Clinical Information</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>History of Hypertension:</td><td>" + HTN + "</td><td>''</td></tr>\n" +
                "<tr valign=center><td >" + nbsp5 + "<font color=purple>If Yes, Method of Control:</td><td>Diet " + controlDiet + "</td><td>''</td></tr>\n" +
                "<tr valign=center><td >" + nbsp5 + "<font color=purple></td><td>Diuretics " + controlDiuretics + "</td><td>''</td></tr>\n" +
                "<tr valign=center><td >" + nbsp5 + "<font color=purple></td><td>Other Medication " + controlMed + "</td><td>''</td></tr>\n");

                Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr><tr valign=center><td><font color=purple><b>Serum Creatinine:</td><td>");
                
                // get creatinine result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'CRE'" +
                " AND l.result > -1" +
                " AND l.collect_dttm < '" + txDt + " 23:59:59'" +
                " ORDER BY l.collect_dttm desc",conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (!rsm.HasRows)
                {
            	    sql1 = new SqlCommand("SELECT LabValue,LabDate" +
            	    " FROM LabValues" +
            	    " WHERE PatientID = " + patientId +
            	    " AND LabNum = 7" +
                    " AND LabDate < '" + txDt + "'" +
            	    " ORDER BY LabDate desc",conn_max1);
            	    rs1 = sql1.ExecuteReader();
            	    if (!rs1.HasRows) Response.Write("None");
            	    else
            	    {
                        if (rs1.Read()) Response.Write(rs1["LabValue"] + " mg/dl");
            	    }
            	    rs1.Close();
                }
                else
                {
                    if (rsm.Read()) Response.Write(rsm["result"] + " mg/dl" + nbsp5 + function.trim12AM(rsm["collect_dttm"].ToString()) + "<br>\n");
                }
                rsm.Close();
                Response.Write("</td><td><a target=_blank href=default.aspx?tab=labs&page=labs.aspx&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + ">Labs/Tx</a></td></tr>\n");

                Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Preoperative Blood Pressure Systolic:</td><td>" + BPSystolic + " mm/Hg</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/currentMed.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Medical History</a></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Preoperative Blood Pressure Diastolic:</td><td>" + BPDiastolic + " mm/Hg</td><td>''</td></tr>\n");

                Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr><tr valign=center><td><font color=purple><b>Urinalysis - Urine Protein:</td><td>");

                           
                // get Urine Protein result
                sqlm = new SqlCommand("SELECT mcode=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(isnull(t.lab_result_txt,''))" +
                " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" +
                " LEFT JOIN lab_result_txt t" +
            		" ON r.pat_no = t.pat_no" +
            		" AND r.lab_result_seq = t.lab_result_seq" +
            		" AND t.lab_result_txt_order = 0" +
            		" AND t.note_no = 0" +
                    " AND t.lab_result_txt not like '%Wrong test%'" +
            		" AND t.lab_result_txt not like '%Canceled%'" +
            		" AND t.lab_result_txt not like '%Data entry correction%'," +
                    " mcode m" +
            		" WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = b.pat_no" +
                " AND m.mcode = 'UTPQL'" +
                " AND b.pat_no = r.pat_no" +
                " AND b.lab_batt_seq = r.lab_batt_seq" +
                " AND b.collect_dttm < '" + txDt + " 23:59:59'" +
                " AND r.test_mcode_seq = m.mcode_seq" +
                " ORDER BY b.collect_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (!rsm.HasRows)
                {
                    sql1 = new SqlCommand("SELECT LabValue,LabDate" +
                    " FROM LabValues" +
                    " WHERE PatientID = " + patientId +
                    " AND LabNum = 85" +
                    " AND LabDate < '" + txDt + "'" +
                    " ORDER BY LabDate desc", conn_max1);
                    rs1 = sql1.ExecuteReader();
                    if (!rs1.HasRows) Response.Write("None");
                    else
                    {
                        if (rs1.Read()) Response.Write(rs1["LabValue"]  );
                    }
                    rs1.Close();
                }
                else
                {
                    if (rsm.Read()) Response.Write(rsm["result_txt"]);
                }
                rsm.Close();
                Response.Write("</td><td><a target=_blank href=default.aspx?tab=labs&page=labs.aspx&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + ">Labs/Tx</a></td></tr>\n");


                
                Response.Write("<tr valign=center><td><font color=purple><b>Urinalysis - Protein-Creatinine Ratio:</td><td>");

                // get Pr/Cr Ration result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'PCRAT'" +
                " AND l.result > -1" +
                " AND l.collect_dttm < '" + txDt + " 23:59:59'" +
                " ORDER BY l.collect_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (!rsm.HasRows)
                {
                    sql1 = new SqlCommand("SELECT LabValue,LabDate" +
                    " FROM LabValues" +
                    " WHERE PatientID = " + patientId +
                    " AND LabNum = 147" +
                    " AND LabDate < '" + txDt + "'" +
                    " ORDER BY LabDate desc", conn_max1);
                    rs1 = sql1.ExecuteReader();
                    if (!rs1.HasRows) Response.Write("None");
                    else
                    {
                        if (rs1.Read()) Response.Write(rs1["LabValue"]);
                    }
                    rs1.Close();
                }
                else
                {
                    if (rsm.Read()) Response.Write(rsm["result"]  );
                }
                rsm.Close();
                Response.Write("</td><td>''</td></tr>\n");

                
                Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Kidney Surgical Information</td></tr><tr><td>&nbsp</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Type of Transplant Graft:</td><td>" + rs["WhereRemoved"].ToString() + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/transplant.asp&ID=" + patientId + ">Procurement</a></td></tr><tr><td>&nbsp</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Intended Procedure Type:</td><td>" + rs["TypeOP"].ToString() + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Conversion from Laparoscopic to Open:</td><td>" + rs["Conversion"].ToString() + "</td><td></td></tr>\n");
                
            }

            Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Post-Operative Information</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Date of Discharge:</td><td>" + dischargeDt + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=vis&MRN=" + MRN + "&page=vbs/" + app + "/inPatient/hospitalization.asp&ID=" + patientId + ">Visits/Inpatient</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Donor Status:</td><td>" + status + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/" + app + "/patient/demographic.asp&ID=" + patientId + ">Demographics/Detail</a>" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                     
            Response.Write("<tr valign=center><td><font color=purple><b>Date Last Seen or Death</td><td>" + lastSeenDt.Replace("1/1/1900", "") + "</td><td>" + lastSeenSrc + "</td></tr><tr><td>&nbsp</td></tr>\n");
                            
            if (rs["CauseDeath"].ToString().Length > 0)
            {
                Response.Write("</td></tr><tr><td>&nbsp</td></tr>\n<tr valign=center><td><font color=purple><b>Cause of Death:</td><td>" + rs["CauseDeath"]);
                if (rs["DeathSpec"].ToString().Length > 0) Response.Write(", " + rs["DeathSpec"]);
                Response.Write("</td><td>''");
            }
            Response.Write("</td></tr>\n<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Non-Autologous Blood Administration:</td><td>" + rs["Transfused"].ToString() + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/transplant.asp&ID=" + patientId + "&Tx=" + txId + ">Procurement</a></td></tr>\n" +
            "<tr valign=center><td>" + nbsp5 + "<font color=purple>If Yes, Number of Units:</td><td>" + rs["PRBC"].ToString() + " PRBC</td><td>''</td></tr>\n" +
            "<tr valign=center><td>" + nbsp5 + "<font color=purple><b>" + nbsp5 + "</td><td>" + rs["Plts"].ToString() + " Platelets</td><td>''</td></tr>\n" +
            "<tr valign=center><td>" + nbsp5 + "<font color=purple><b>" + nbsp5 + "</td><td>" + rs["FFP"].ToString() + " FFP</td><td>''</td></tr>\n");

            //get post clinical events
            sql1 = new SqlCommand("SELECT * FROM " + tDischargeInfo + " WHERE InPatientID = " + inpatientId + "  ", conn_max1);
            rs1 = sql1.ExecuteReader();
            rs1.Read();
            
           
           if ((organ == "Liver") )
            {
                Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Liver Related Post-Operative Complications</td></tr>\n" );


                Response.Write("<tr valign=center><td><font color=purple><b>Bilary Complications:</td><td>" + rs1["BileLeak"].ToString() + "<br>" +rs1["BileLeakYes"].ToString() + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=hosp&MRN=" + MRN + "&page=vbs/" + app + "/inPatient/donorIPData.asp&IPID=" + inpatientId + "&ID=" + patientId + ">Hospitalization/Discharge Info</a></td></tr>\n" +
                    "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Vascular Complications Requiring Intervention:</td><td>" + rs1["HepResection"].ToString() + "<br>" + rs1["VascularYes"].ToString() + "</td><td>''</td></tr>\n" +
                    "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Other Complications Requiring Intervention:</td><td>" + rs1["OtherComplication"].ToString() + "<br>" + rs1["OtherComplicationYes"].ToString() + "</td><td>''</td></tr>\n" +
                    "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Reoperation:</td><td>" + rs1["ReturnOR"].ToString() + "<br>" + rs1["ReopReason"].ToString() + "</td><td>''</td></tr>\n" +
                    "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Any Readmission After Initial Discharge:</td><td>" + rs1["Readmit"].ToString() + "<br>" + rs1["ReadmitYes"].ToString() + "</td><td>''</td></tr>\n" +
                    "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Other Interventional Procedures:</td><td>" + rs1["OtherProcedure"].ToString() + "<br>" + rs1["OtherProcedureSpecify"].ToString() + "</td><td>''</td></tr>\n");
                

                Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Post-Operative Clinical Information</td></tr><tr><td>&nbsp</td></tr>\n");
                Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Weight:</td><td>" + dischargeKgWeight + " kg</td><td><a target=_blank href=" + app + "/default.aspx?tab=hosp&MRN=" + MRN + "&page=vbs/" + app + "/inPatient/donorIPData.asp&IPID=" + inpatientId + "&ID=" + patientId + ">Hospitalization/Discharge Info</a></td></tr><tr><td>&nbsp</td></tr>\n");
               
                // get Bilirubin result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'BIL'" +
                " AND l.result > -1" +
                " AND l.collect_dttm < '" + dischargeDt + " 23:59:59'" +
                " ORDER BY l.collect_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();

                if (rsm.Read())
                {
                    Response.Write("<tr valign=center><td><font color=purple><b>Most Recent Date of Tests:</td><td>" + function.trim12AM(rsm["collect_dttm"].ToString()) + "</td><td><a target=_blank href=default.aspx?tab=labs&page=labs.aspx&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + ">Labs/Tx</a></td></tr>\n" +
                     "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                    Response.Write("<tr valign=center><td><font color=purple><b>Total Bilirubin:</td><td>");
                    Response.Write(rsm["result"] + " mg/dl");
                    Response.Write("</td><td><a target=_blank href=default.aspx?tab=labs&page=labs.aspx&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + ">Labs/Tx</a></td></tr>\n");

                }

                rsm.Close();

                Response.Write("<tr valign=center><td><font color=purple><b>SGOT/AST:</td><td>");

                // get AST result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'AST'" +
                " AND l.result > -1" +
                " AND l.collect_dttm < '" + dischargeDt + " 23:59:59'" +
                " ORDER BY l.collect_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read()) Response.Write(rsm["result"] + " U/L");
                rsm.Close();
                Response.Write("</td><td>''</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>SGOT/ALT:</td><td>");

                // get ALT result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'ALT'" +
                " AND l.result > -1" +
                " AND l.collect_dttm < '" + dischargeDt + " 23:59:59'" +
                " ORDER BY l.collect_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read()) Response.Write(rsm["result"] + " U/L");
                rsm.Close();
                Response.Write("</td><td>''</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Alkaline Phosphatase:</td><td>");

                // get ALK result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'ALK'" +
                " AND l.result > -1" +
                " AND l.collect_dttm < '" + dischargeDt + " 23:59:59'" +
                " ORDER BY l.collect_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read()) Response.Write(rsm["result"] + " units/L");
                rsm.Close();
                Response.Write("</td><td>''</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Serum Albumin:</td><td>");

                // get ALB result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'ALB'" +
                " AND l.result > -1" +
                " AND l.collect_dttm < '" + dischargeDt + " 23:59:59'" +
                " ORDER BY l.collect_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read()) Response.Write(rsm["result"] + " g/dl");
                rsm.Close();
                Response.Write("</td><td>''</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Serum Creatinine:</td><td>");

                // get CRE result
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
                if (rsm.Read()) Response.Write(rsm["result"] + " mg/dl");
                rsm.Close();
                Response.Write("</td><td>''</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>INR:</td><td>");

                // get INR result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'PROINR'" +
                " AND l.result > -1" +
                " AND l.collect_dttm < '" + dischargeDt + " 23:59:59'" +
                " ORDER BY l.collect_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read()) Response.Write(rsm["result"]);
                rsm.Close();
                Response.Write("</td><td>''</td></tr>\n");
       
            }

            if ((organ == "Kidney"))
            {
                Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Kidney Related Post-Operative Complications</td></tr><tr><td>&nbsp</td></tr>\n");

                Response.Write("<tr valign=center><td><font color=purple><b>Vascular Complications Requiring Intervention:</td><td>" + rs1["Vascular"].ToString() + "<br>" + rs1["VascularYes"].ToString() + "</td><td>''</td></tr>\n" +
                "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Other Complications Requiring Intervention:</td><td>" + rs1["OtherComplication"].ToString() + "<br>" + rs1["OtherComplicationYes"].ToString() + "</td><td>''</td></tr>\n" +
                    "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Reoperation:</td><td>" + rs1["ReturnOR"].ToString() + "<br>" + rs1["ReopReason"].ToString() + "</td><td>''</td></tr>\n" +
                    "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Any Readmission After Initial Discharge:</td><td>" + rs1["Readmit"].ToString() + "<br>" + rs1["ReadmitYes"].ToString() + "</td><td>''</td></tr>\n" +
                    "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Other Interventional Procedures:</td><td>" + rs1["OtherProcedure"].ToString() + "<br>" + rs1["OtherProcedureSpecify"].ToString() + "</td><td>''</td></tr>\n");
                

                Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Post-Operative Clinical Information</td></tr><tr><td>&nbsp</td></tr>\n");
               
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

                if (rsm.Read())
                {
                    Response.Write("<tr valign=center><td><font color=purple><b>Most Recent Date of Tests:</td><td>" + function.trim12AM(rsm["collect_dttm"].ToString()) + "</td><td><a target=_blank href=default.aspx?tab=labs&page=labs.aspx&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + ">Labs/Tx</a></td></tr>\n" +
                     "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                    Response.Write("<tr valign=center><td><font color=purple><b>Serum Creatinine:</td><td>");
                    Response.Write(rsm["result"] + " mg/dl" );
                    Response.Write("</td><td>''</td></tr>\n");

                }

                rsm.Close();
                Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
               "<tr valign=center><td><font color=purple><b>Weight:</td><td>" + dischargeKgWeight + " kg</td><td><a target=_blank href=" + app + "/default.aspx?tab=hosp&MRN=" + MRN + "&page=vbs/" + app + "/inPatient/donorIPData.asp&IPID=" + inpatientId + "&ID=" + patientId + ">Hospitalization/Discharge Info</a></td></tr><tr><td>&nbsp</td></tr>\n");
               
                Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Post-Op Blood Pressure Systolic:</td><td>" + dischargeBPSystolic + "mm/Hg</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Post-Op Blood Pressure Diastolic:</td><td>" + dischargeBPDiastolic + "mm/Hg</td><td>''</td></tr>\n");

                Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr><tr valign=center><td><font color=purple><b>Urinalysis - Urine Protein:</td><td>");
                // get Urine Protein result

                sqlm = new SqlCommand("SELECT mcode=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(isnull(t.lab_result_txt,''))" +
               " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" +
               " LEFT JOIN lab_result_txt t" +
                   " ON r.pat_no = t.pat_no" +
                   " AND r.lab_result_seq = t.lab_result_seq" +
                   " AND t.lab_result_txt_order = 0" +
                   " AND t.note_no = 0" +
                   " AND t.lab_result_txt not like '%Wrong test%'" +
                   " AND t.lab_result_txt not like '%Canceled%'" +
                   " AND t.lab_result_txt not like '%Data entry correction%'," +
                   " mcode m" +
                   " WHERE i1.id = '" + MRN + "'" +
               " AND i1.ent_id = i2.ent_id" +
               " AND i2.id = b.pat_no" +
               " AND m.mcode = 'UTPQL'" +
               " AND b.pat_no = r.pat_no" +
               " AND b.lab_batt_seq = r.lab_batt_seq" +
               " AND b.collect_dttm < '" + dischargeDt + " 23:59:59'" +
               " AND r.test_mcode_seq = m.mcode_seq" +
               " ORDER BY b.collect_dttm desc", conn_mindU);
               
                rsm = sqlm.ExecuteReader();

                if (rsm.Read()) Response.Write(rsm["result_txt"]);
                else Response.Write("Not Done");
                
                rsm.Close();
                Response.Write("</td><td><a target=_blank href=default.aspx?tab=labs&page=labs.aspx&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + ">Labs/Tx</a></td></tr>\n");



                Response.Write("<tr valign=center><td><font color=purple><b>Urinalysis - Protein-Creatinine Ratio:</td><td>");

                // get Pr/Cr Ration result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'PCRAT'" +
                " AND l.result > -1" +
                " AND l.collect_dttm < '" + dischargeDt + " 23:59:59'" +
                " ORDER BY l.collect_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                
                    if (rsm.Read()) Response.Write(rsm["result"] );
                    else Response.Write("Not Done");
               
                rsm.Close();
                Response.Write("</td><td>''</td></tr>\n");
                Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                        "<tr valign=center><td><font color=purple><b>Donor Developed Hypertension Requiring Medication:</td><td>" + dischargeHTN +" </td><td><a target=_blank href=" + app + "/default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/" + app + "/patient/medicalEvent.asp&ID=" + patientId + ">Clinical Events</a></td></tr>\n");
                
                    
            }

            rs1.Close();

            Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Organ Recovery</td></tr><tr><td>&nbsp</td></tr>\n");
            Response.Write("<tr valign=center><td><font color=purple><b>Organ Recovery Date:</td><td>" + txDt + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/transplant.asp&ID=" + patientId + ">Procurement</a></td></tr>\n");
            Response.Write("<tr valign=center><td><font color=purple><b>Donor Recovery Facility:</td><td>WAUW-TX1 - 500008 - Univ of Washington Med Ctr</td><td></td></tr>\n");
                             
            

                      
            rs.Close();
            Response.Write("</table></body></html>");

            conn_max.Close();
            conn_max1.Close();
            conn_max2.Close();
            conn_mindU.Close();
            conn_mindH.Close();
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