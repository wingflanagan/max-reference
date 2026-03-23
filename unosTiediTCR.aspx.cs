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
    public partial class unosTiediTCR : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String MRN = Request["MRN"], patientId = Request["ID"], referralId = Request["Referral"], txId = Request["Tx"], app = Request["app"], organ, organ1, ssn, tPreTxClinical,  diagnosis, secDiagnosis="",HadHCC = "", medCondition;
            String lifeSupport, functionStatus, cmHeight, kgWeight, bmi, ABO, copd, pvd, prevAbdSurg, ageOnset = "", bactPeritonitis = "", tipss = "",VaricealBleed="",RecSepsis="",fungalSepsis="",ElectrolyteLoss="",NoGITract="", portalVein = "", primPayor = "", diabetes, malignancy;
            String status, patientStatus, exhVAccess = "", exhPAccess = "", listingDate = "", liverFunctionStatus="";
            String htm, conn_maxStr = (String)Session["conn_max"], mscapej = "https://" + Session["msc"] + ".mcis.washington.edu/" + Session["msc"] + "/java/mscape.htm?page=", max1Url = (String)Session["max1Url"], nbsp5 = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp";
            bool ssnAccess = function.GetEmployeeFlag("SSNAccess", (String)Session["user_id"], app, conn_maxStr);
            SqlCommand sqlm;
            SqlDataReader rsm = null;
            SqlConnection conn_mindU = new SqlConnection();
            conn_mindU.ConnectionString = (string)Session["conn_mindU"];
            conn_mindU.Open();
            SqlCommand sql, sql1;
            SqlDataReader rs = null, rs1 = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();

            // get workup info
            sql = new SqlCommand("SELECT Status,Organ FROM Workup" + app + " WHERE ReferralID = " + referralId, conn_max);
            rs = sql.ExecuteReader();
            rs.Read();
            status = rs[0].ToString();
            organ = rs[1].ToString();
            rs.Close();

            if ((organ.IndexOf("Kidney") > -1)||(organ.IndexOf("Pancreas") > -1))
            {
                
                tPreTxClinical = "PreTxKPClinical";
               
            }
            else if (organ == "Liver")
            {
                tPreTxClinical = "PreTxLClinical";
                
            }
            else if (organ == "Intestine")
            {
                tPreTxClinical = "max_adm.PreTxIntestineClinical";

            }
            else
            {
                Response.Write("There's no " + organ + " Tiedi TCR form reference.");
                return;

            }
            organ1 = organ.Substring(0, 1);

            // get demog and post-tx info
            sql = new SqlCommand("SELECT d.*, w.*" +
            " FROM PatientDemographic d," +
            " Workup" + app + " w " +
            " WHERE d.PatientID = " + patientId +
            " AND d.PatientID = w.PatientID" +
            " AND w.ReferralID = " + referralId , conn_max);
            rs = sql.ExecuteReader();
            rs.Read();
            patientStatus = rs["PatientStatus"].ToString();
           

            ssn = rs["SSN"].ToString();
            if (!ssnAccess & ssn.Length > 8) ssn = "###-##-" + ssn.Substring(ssn.Length - 4);

            

            // get pre-tx info
            sql1 = new SqlCommand("SELECT * FROM PreTx" + app + "Clinical WHERE ReferralID = " + referralId, conn_max1);
            rs1 = sql1.ExecuteReader();
            rs1.Read();
            malignancy = rs1["Malignancy"].ToString() + " " + rs1["TypeMalignancy"].ToString();
            medCondition = rs1["MedCondition"].ToString();
            diabetes = rs1["Diabetes"].ToString();
            lifeSupport = rs1["LifeSupport"].ToString();
            functionStatus = rs1["FunctionStatus"].ToString();
            cmHeight = rs1["cmHeight"].ToString();
            kgWeight = rs1["kgWeight"].ToString();
            ABO = rs1["ABO"].ToString();
            pvd = rs1["PVD"].ToString();
            copd = rs1["COPD"].ToString();
            bmi = rs1["BMI"].ToString();
            prevAbdSurg = rs1["PrevAbdSurg"].ToString();
            rs1.Close();
            sql1 = new SqlCommand("SELECT * FROM " + tPreTxClinical + " WHERE ReferralID = " + referralId, conn_max1);
            rs1 = sql1.ExecuteReader();
            rs1.Read();
            if ((organ.IndexOf("Kidney") > -1) || (organ.IndexOf("Pancreas") > -1))
            {
                ageOnset = function.trim12AM(rs1["AgeOnset"].ToString());
                exhVAccess = rs1["ExhVAccess"].ToString();
                exhPAccess = rs1["ExhPAccess"].ToString();
            }
            if (organ == "Kidney") diagnosis = rs1["KPrimDx"].ToString() + " " + rs1["KPrimDxSpecify"].ToString();
            else if (organ == "Kidney&Pancreas")
            {
                diagnosis = "Kidney: " + rs1["KPrimDx"].ToString() + " " + rs1["KPrimDxSpecify"].ToString() + "<br>Pancreas: " + rs1["PPrimDx"].ToString() + " " + rs1["PPrimDxSpecify"].ToString();
               
            }
            else if (organ == "Pancreas") diagnosis = rs1["PPrimDx"].ToString();
            else if (organ == "Liver")
            {
                diagnosis = rs1["PrimDx"].ToString() + "<br>Specify: " + rs1["PrimDxSpecify"].ToString();
                tipss = rs1["TIPSS"].ToString();
                bactPeritonitis = rs1["BactPeritonitis"].ToString();
                portalVein = rs1["PortalVein"].ToString();
                secDiagnosis = rs1["SecDx"].ToString();
                if ((rs1["PrimDx"].ToString().IndexOf("4400") > -1) || (rs1["PrimDx"].ToString().IndexOf("4401") > -1) || (rs1["PrimDx"].ToString().IndexOf("4403") > -1) || (rs1["SecDx"].ToString().IndexOf("4400") > -1) || (rs1["SecDx"].ToString().IndexOf("4401") > -1) || (rs1["SecDx"].ToString().IndexOf("4403") > -1)) HadHCC = "Yes";
                else HadHCC = "No";
            }
            else
            {
                diagnosis = rs1["PrimDx"].ToString() + "<br>Specify: " + rs1["PrimDxSpecify"].ToString();
                VaricealBleed = rs1["VaricealBleed"].ToString();
                RecSepsis = rs1["RecSepsis"].ToString();
                fungalSepsis = rs1["fungalSepsis"].ToString();
                ElectrolyteLoss = rs1["ElectrolyteLoss"].ToString();
                NoGITract = rs1["NoGITract"].ToString();
            }
            rs1.Close();


            // get listing date
            sql1 = new SqlCommand("SELECT StartDate FROM WaitList WHERE ReferralID = " + referralId + " ORDER BY StartDate", conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read()) listingDate = function.trimTime(rs1["StartDate"].ToString());
            rs1.Close();
            

            // get primary payor
            sql1 = new SqlCommand("SELECT Type FROM Insurance WHERE PatientID = " + patientId + " AND OrderNum = 1 AND Inactive = 0 ORDER BY InsID desc", conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read()) primPayor = rs1[0].ToString();
            rs1.Close();

            

            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX UNOS Tiedi TCR</title></head>\n" +
            "<table width=100% border=0 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr><td colspan=2 style='font:12pt Arial'><b>" + organ + " Transplant Candidate Registration (TCR)</td><td><input type=button value=Print onclick='window.print();'></input></td></tr>\n" +
            "<tr valign=center><td colspan=3 style='font:11pt Arial'>Use this screen as a reference for completing the UNOS Tiedi TCR form in <a href=https://portal.unos.org target=_blank>UNet</a>.</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Candidate Information</td></tr>\n" +
            "<tr valign=center><td colspan=3><table width=100% border=0 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=center><td width=20%><font color=purple><b>Name:" + nbsp5 +  rs["LastName"].ToString() + ", " + rs["FirstName"].ToString() + " " + rs["MiddleName"].ToString() + "</td>" +
            "<td width=15%><font color=purple><b>DOB:" + nbsp5 + function.trim12AM(rs["DOB"].ToString()) + "</td><td width=20%><a target=_blank href=" + app + "/default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/" + app + "/patient/demographic.asp&ID=" + patientId + ">Demographics/Detail</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>SSN:" + nbsp5 + ssn + "</td><td><font color=purple><b>Gender:" + nbsp5 + rs["Gender"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td width=45%><font color=purple><b>State of Permanent Residence:</td><td width=35%>" + rs["State"].ToString() + "</td><td width=20%><a target=_blank href=" + app + "/default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/" + app + "/patient/demographic.asp&ID=" + patientId + ">Demographics/Detail</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Permanent Zip:</td><td>" + rs["Zip"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Ethnicity/Race:</td><td>" + rs["Race"].ToString() + " / " + rs["Ethnicity"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Citizenship:</td><td>" + rs["Citizenship"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Country of Residency:</td><td>" + rs["HomeCountry"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td>" + nbsp5 + "<font color=purple>Year of Entry to the U.S.:</td><td>" + rs["YearEntrytoUS"].ToString() + "</td><td>''</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Highest Education Level:</td><td>" + rs["Education"].ToString() + "</td><td>''</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" );

            if ((organ == "Liver") || (organ == "Intestine")) Response.Write("<tr valign=center><td><font color=purple><b>Patient on Life Support:</td><td>" + lifeSupport + "</td><td>''</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" );

            if ((organ == "Liver"))
            {
                sql1 = new SqlCommand("SELECT FunctionStatus FROM max_adm.PreTxFunctStatusReview WHERE PatientID = " + patientId + " ORDER BY reviewDate desc", conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read())
                {
                    liverFunctionStatus = rs1[0].ToString();
                    Response.Write("<tr valign=center><td><font color=purple><b>Functional Status:</td><td>" + liverFunctionStatus + "</td><td>''</td></tr>\n");
                }
                else
                {
                    Response.Write("<tr valign=center><td><font color=purple><b>Functional Status:</td><td>" + functionStatus + "</td><td>''</td></tr>\n");
                }

                rs1.Close();
            }
            else
            {
                Response.Write("<tr valign=center><td><font color=purple><b>Functional Status:</td><td>" + functionStatus + "</td><td>''</td></tr>\n");
            }
            Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Working for income:</td><td>" + rs["Working"].ToString() + " / " + rs["EmploymentStatus"].ToString()+ "</td><td>''</td></tr>\n" );
            
            // get previous transplants
            htm = "";
            sql1 = new SqlCommand("SELECT w.Organ,t.TxDate,t.Failure" +
            " FROM Workup" + app + " w," + app + "Transplants t" +
            " WHERE w.PatientID = " + patientId +
            " AND w.ReferralID = t.ReferralID" +
            " ORDER BY t.TxDate desc", conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.HasRows) 
            
            {
                while (rs1.Read()) htm = htm + rs1["Organ"].ToString() + nbsp5 + function.trim12AM(rs1["TxDate"].ToString()) + nbsp5 + "Graft Fail Date: " + function.trim12AM(rs1["Failure"].ToString()) + "<br>\n";
            }
            rs1.Close();

            sql1 = new SqlCommand("SELECT t.*" +
            " FROM PreviousTx t" +
            " WHERE t.PatientID = " + patientId +
            " ORDER BY t.TxDate desc", conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.HasRows) 
           
            {
                while (rs1.Read()) htm = htm + rs1["Organ"].ToString() + nbsp5 + function.trim12AM(rs1["TxDate"].ToString()) + nbsp5 + "Graft Fail Date: " + function.trim12AM(rs1["GfailureDate"].ToString()) + "<br>\n";
            }
            rs1.Close();

            Response.Write("<tr valign=center><td><font color=purple><b>Previous Transplants:</td><td>" + htm + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/transplant.asp&ID=" + patientId + ">Transplant/Transplant Dates</a></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Previous Pancreas Islet Infusion:</td><td>" + rs["PreviousPIInfusion"].ToString() + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/txHistory.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Transplant History</a></td></tr>\n");
            
            Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr><tr valign=center><td colspan=3><b>Source of Payment:</td></tr>\n" +
            "<tr valign=center><td>" + nbsp5 + "<font color=purple><b>Primary:</td><td>" + primPayor + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=insur&MRN=" + MRN + "&page=vbs/" + app + "/patient/insurance1.asp&ID=" + patientId + ">Insurance/Primary</a></td></tr>\n");

             
            
           Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Clinical Information : AT LISTING</td></tr>\n");

            Response.Write("<tr valign=center><td><font color=purple><b>Height:</td><td>" + cmHeight + " cm</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/riskFactors.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Nursing Assessment</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Weight:</td><td>" + kgWeight + " kg</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>BMI:</td><td>" + bmi + " kg/m<sup>2</sup></td><td>''");
            Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr><tr valign=center><td><font color=purple><b>ABO Blood Group:</td><td>" + ABO + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/organMatch.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Organ Matching</a></td></tr>\n");

            if (organ == "Liver")
            {
                Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                 "<tr valign=center><td><font color=purple><b>Primary Diagnosis:</td><td>" + diagnosis + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/currentMed.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Medical History</a></td></tr>\n" +
                 "<tr valign=center><td><font color=purple><b>Secondary Diagnosis:</td><td>" + secDiagnosis + "</td><td>''</td></tr>\n");
            }
             

            else
            {
                Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                 "<tr valign=center><td><font color=purple><b>Primary Diagnosis:</td><td>" + diagnosis + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/currentMed.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Medical History</a></td></tr>\n" );
            }
            Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr><tr valign=center><td colspan=3><b>General Medical Factors:</td></tr>\n" +
           "<tr valign=center><td><font color=purple><b>Diabetes:</td><td>" + diabetes + "</td><td>''</td></tr>\n");
            Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");

            if ((organ.IndexOf("Kidney") > -1) || (organ.IndexOf("Pancreas") > -1))
            {
                Response.Write("<tr valign=center><td><font color=purple><b>Symptomatic Peripheral Vascular Disease:</td><td>" + pvd + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n");
               
            }

            if (organ == "Pancreas")
            {
                Response.Write("<tr valign=center><td><font color=purple><b>Drug Treated COPD:</td><td>" + copd + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n");

            }
            
            Response.Write("<tr valign=center><td><font color=purple><b>Any previous Malignancy:</td><td>" + malignancy + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n");


            if (organ == "Liver")
            {
                Response.Write("<tr valign=center><td><font color=purple><b>Has the recipient ever had a diagnosis of HCC:</td><td>" + HadHCC + "</td><td>''</td></tr>\n");

                Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Liver Medical Factors</td></tr>\n");
                 Response.Write("<tr valign=center><td><font color=purple><b>Previous Abdominal Surgery:</td><td>" + prevAbdSurg + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/currentMed.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Medical History</a></td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Spontaneous Bacterial Peritonitis:</td><td>" + bactPeritonitis + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/riskFactors.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Nursing Assessment</a></td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>History of Portal Vein Thrombosis:</td><td>" + portalVein + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Transjugular Intrahepatic Portosystemic Shunt:</td><td>" + tipss + "</td><td>''</td></tr>\n" +
                    "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
            }
            else if (organ == "Intestine")
            {
                Response.Write("<tr valign=center><td><font color=purple><b>Total Bilirubin:</td><td>");

                // get bilirubin result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'BIL'" +
                " AND l.result > -1" +
                " AND l.collect_dttm < '" + listingDate + " 23:59:59'" +
                " ORDER BY l.collect_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (!rsm.HasRows)
                {
                    sql1 = new SqlCommand("SELECT LabValue,LabDate" +
                    " FROM LabValues" +
                    " WHERE PatientID = " + patientId +
                    " AND LabNum = 22" +
                    " AND LabDate < '" + listingDate + "'" +
                    " ORDER BY LabDate desc", conn_max1);
                    rs1 = sql1.ExecuteReader();
                    if (!rs1.HasRows) Response.Write("None");
                    else
                    {
                        if (rs1.Read()) Response.Write(rs1["LabValue"] + " mg/dl" + nbsp5 + rs1["LabDate"] + "<br>\n");
                    }
                    rs1.Close();
                }
                else
                {
                    if (rsm.Read()) Response.Write(rsm["result"] + " mg/dl" + nbsp5 + rsm["collect_dttm"] + "<br>\n");
                }
                rsm.Close();
                Response.Write("</td><td><a target=_blank href=labs.aspx?process=1&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + ">Labs/Tx</a></td></tr>\n");

                Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Intestine Medical Factors</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Variceal Bleeding within Last Two Weeks:</td><td>" + VaricealBleed + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/currentMed.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Medical History</a></td></tr><tr><td>&nbsp</td></tr>\n" +
                   "<tr valign=center><td><font color=purple><b>Recurrent sepsis:</td><td>" + RecSepsis + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                   "<tr valign=center><td><font color=purple><b>Fungal sepsis:</td><td>" + fungalSepsis + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                   "<tr valign=center><td><font color=purple><b>Unmanageable fluid-electrolyte losses:</td><td>" + ElectrolyteLoss + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                   "<tr valign=center><td><font color=purple><b>Non-Reconstructible GI tract:</td><td>" + NoGITract + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                   "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
            }
            else if (organ == "Kidney")
            {
                Response.Write("<tr valign=center><td><font color=purple><b>Total Serum Albumin:</td><td>");

                // get albumin result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'ALB'" +
                " AND l.result > -1" +
                " AND l.collect_dttm < '" + listingDate + " 23:59:59'" +
                " ORDER BY l.collect_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (!rsm.HasRows)
                {
                    sql1 = new SqlCommand("SELECT LabValue,LabDate" +
                    " FROM LabValues" +
                    " WHERE PatientID = " + patientId +
                    " AND LabNum = 27" +
                    " AND LabDate < '" + listingDate + "'" +
                    " ORDER BY LabDate desc", conn_max1);
                    rs1 = sql1.ExecuteReader();
                    if (!rs1.HasRows) Response.Write("None");
                    else
                    {
                        if (rs1.Read()) Response.Write(rs1["LabValue"] + " g/dl" + nbsp5 + rs1["LabDate"] + "<br>\n");
                    }
                    rs1.Close();
                }
                else
                {
                    if (rsm.Read()) Response.Write(rsm["result"] + " g/dl" + nbsp5 + rsm["collect_dttm"] + "<br>\n");
                }
                rsm.Close();
                Response.Write("</td><td><a target=_blank href=labs.aspx?process=1&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + ">Labs/Tx</a></td></tr>\n");
               
                Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Kidney Medical Factors</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Exhausted Vascular Access:</td><td>" + exhVAccess + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/riskFactors.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Nursing Assessment</a></td></tr><tr><td>&nbsp</td></tr>\n" +
                   "<tr valign=center><td><font color=purple><b>Exhausted Peritoneal Access:</td><td>" + exhPAccess + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                   "<tr valign=center><td><font color=purple><b>Age of Diabetes Onset:</td><td>" + ageOnset + " yrs</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/currentMed.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Medical History</a></td></tr>\n" +
                   "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
            }

            else if (organ.IndexOf("Pancreas") > -1)
            {
                Response.Write("<tr valign=center><td><font color=purple><b>Total Serum Albumin:</td><td>");

                // get albumin result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'ALB'" +
                " AND l.result > -1" +
                " AND l.collect_dttm < '" + listingDate + " 23:59:59'" +
                " ORDER BY l.collect_dttm desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (!rsm.HasRows)
                {
                    sql1 = new SqlCommand("SELECT LabValue,LabDate" +
                    " FROM LabValues" +
                    " WHERE PatientID = " + patientId +
                    " AND LabNum = 27" +
                    " AND LabDate < '" + listingDate + "'" +
                    " ORDER BY LabDate desc", conn_max1);
                    rs1 = sql1.ExecuteReader();
                    if (!rs1.HasRows) Response.Write("None");
                    else
                    {
                        if (rs1.Read()) Response.Write(rs1["LabValue"] + " g/dl" + nbsp5 + rs1["LabDate"] + "<br>\n");
                    }
                    rs1.Close();
                }
                else
                {
                    if (rsm.Read()) Response.Write(rsm["result"] + " g/dl" + nbsp5 + rsm["collect_dttm"] + "<br>\n");
                }
                rsm.Close();
                Response.Write("</td><td><a target=_blank href=labs.aspx?process=1&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + ">Labs/Tx</a></td></tr>\n");

                Response.Write("<tr><td>&nbsp</td></tr><tr valign=center><td><font color=purple><b>C-peptide Value:</td><td>");

                // get c-pep result
           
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
              " AND m.mcode = 'CPEP'" +
              " AND b.pat_no = r.pat_no" +
              " AND b.lab_batt_seq = r.lab_batt_seq" +
              " AND b.collect_dttm < '" + listingDate + " 23:59:59'" +
              " AND r.test_mcode_seq = m.mcode_seq" +
              " ORDER BY b.collect_dttm desc", conn_mindU);

                rsm = sqlm.ExecuteReader();
                if (!rsm.HasRows)
                {
                    sql1 = new SqlCommand("SELECT LabValue,LabDate" +
                    " FROM LabValues" +
                    " WHERE PatientID = " + patientId +
                    " AND LabNum = 34" +
                    " AND LabDate < '" + listingDate + "'" +
                    " ORDER BY LabDate desc", conn_max1);
                    rs1 = sql1.ExecuteReader();
                    if (!rs1.HasRows) Response.Write("None");
                    else
                    {
                        if (rs1.Read()) Response.Write(rs1["LabValue"] + " ng/mL" + nbsp5 + rs1["LabDate"] + "<br>\n");
                    }
                    rs1.Close();
                }
                else
                {
                    if (rsm.Read()) Response.Write(rsm["result_txt"] + " ng/mL" + nbsp5 + rsm["collect_dttm"] + "<br>\n");
                }
                rsm.Close();
                Response.Write("</td><td><a target=_blank href=labs.aspx?process=1&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + ">Labs/Tx</a></td></tr>\n");


                Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Kidney/Pancreas Medical Factors</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Exhausted Vascular Access:</td><td>" + exhVAccess + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/riskFactors.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Nursing Assessment</a></td></tr><tr><td>&nbsp</td></tr>\n" +
                   "<tr valign=center><td><font color=purple><b>Exhausted Peritoneal Access:</td><td>" + exhPAccess + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                   "<tr valign=center><td><font color=purple><b>Age of Diabetes Onset:</td><td>" + ageOnset + " yrs</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/currentMed.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Medical History</a></td></tr>\n" +
                   "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
            }
            
            conn_max.Close();
            conn_max1.Close();
            conn_mindU.Close();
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

    }
}