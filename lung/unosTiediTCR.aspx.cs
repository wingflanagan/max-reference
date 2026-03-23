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
    public partial class unosTiediTCR : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String MRN = Request["MRN"], patientId = Request["ID"], referralId = Request["Referral"],ssn, dx, working, medCondition,pasys="",padia="",pamean="",pcwmean="",co="";
            String lifeSupport, functionStatus, cmHeight, kgWeight, bmi="", ABO, primPayor = "", diabetes, malignancy, listDt = "",smoked,prevCardSurg,nbsp5="&nbsp;&nbsp;&nbsp;&nbsp;&nbsp";
            String htm,conn_maxStr = (String)Session["conn_max"],mscapej="https://" + Session["msc"] + ".mcis.washington.edu/" + Session["msc"] + "/java/mscape.htm?menu=true&page=", max1Url = (String)Session["max1Url"];
            bool ssnAccess = function.GetEmployeeFlag("SSNAccess", (String)Session["user_id"], "lung", conn_maxStr);
            SqlCommand sql, sql1;
            SqlDataReader rs = null, rs1 = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();

            // get demog and pre-tx info
            sql = new SqlCommand("SELECT d.*,w.*,p.*" +
            " FROM PatientDemographic d" +
            ",WorkupLung w" +
            ",PreTxLungClinical p" +
            " WHERE d.PatientID = " + patientId +
            " AND d.PatientID = w.PatientID" +
            " AND w.ReferralID = " + referralId +
            " AND w.ReferralID = p.ReferralID", conn_max);
            rs = sql.ExecuteReader();
            rs.Read();
            ssn = rs["SSN"].ToString();
            if (!ssnAccess & ssn.Length > 8) ssn = "###-##-" + ssn.Substring(ssn.Length - 4);
            malignancy = rs["Malignancy"].ToString();
            if (malignancy == "Yes" && rs["TypeMalignancy"].ToString().Length > 0) malignancy = (String)rs["TypeMalignancy"];
            else if (malignancy.Length == 0) malignancy = "?";
            medCondition = rs["MedCondition"].ToString();
            diabetes = rs["Diabetes"].ToString();
            lifeSupport = rs["LifeSupport"].ToString();
            functionStatus = rs["FunctionStatus"].ToString();
            cmHeight = rs["cmHeight"].ToString();
            kgWeight = rs["kgWeight"].ToString();
            ABO = rs["ABO"].ToString();
            working = rs["Working"].ToString();
            if (working == "Yes" && rs["EmploymentStatus"].ToString().Length > 0) working = (String)rs["EmploymentStatus"];
            if (rs["BMI"].ToString().Length > 0) bmi = Math.Round(Convert.ToSingle(rs["BMI"]),2).ToString();
            smoked = rs["Smoked"].ToString();
            if (smoked == "Yes" && rs["SmokingQuit"].ToString().Length > 0) smoked = smoked + " / Abstinence: " + rs["SmokingQuit"];
            else if (smoked.Length == 0) smoked = "Blank";
            dx = function.getDx(rs["PrimDx"].ToString(),rs["PrimDxSpecify"].ToString(),(bool)rs["iipAIP"],(bool)rs["iipBOOP"],(bool)rs["iipDIP"],(bool)rs["iipIPF"],(bool)rs["iipNIP"],(bool)rs["iipLIP"],(bool)rs["iipRB"]);

            // get prev card surg
            prevCardSurg = rs["PrevCardiacSurg"].ToString();
            if (prevCardSurg == "Yes")
            {
                htm = "";
                if ((bool)rs["PrevCABG"]) htm = ", CABG";
                if ((bool)rs["PrevValveRep"]) htm = htm + ", Valve Replacement/Repair";
                if ((bool)rs["PrevCongenital"]) htm = htm + ", Congenital";
                if ((bool)rs["PrevLVentRemodel"]) htm = htm + ", Left Ventricular Remodeling";
                if (rs["PrevCardiacSurgSpec"].ToString().Length > 0) htm = htm + ", " + rs["PrevCardiacSurgSpec"];
                if (htm.Length > 0) prevCardSurg = htm.Substring(2);
            }
            else if (prevCardSurg.Length == 0) prevCardSurg = "?";
            
            // get listing date
            sql1 = new SqlCommand("SELECT StartDate FROM LungWaitList WHERE ReferralID = " + referralId + " ORDER BY StartDate", conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read()) listDt = function.trimTime(rs1["StartDate"].ToString());
            rs1.Close();
            // get primary payor
            sql1 = new SqlCommand("SELECT GroupName,Type FROM Insurance WHERE PatientID = " + patientId + " AND OrderNum = 1 AND Inactive = 0 ORDER BY InsID desc", conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read())
            {
                if (rs1["GroupName"].ToString().Length > 0) primPayor = (String)rs1["GroupName"];
                else primPayor = rs1["Type"].ToString();
            }
            rs1.Close();
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX UNOS Tiedi TCR</title></head>\n" +
            "<table width=100% border=0 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n" +
            "<tr><td colspan=2 style='font:10pt Arial'><b>Adult Lung Transplant Candidate Registration (TCR)</td><td><input type=button value=Print onclick='window.print();'></input></td></tr>\n" +
            "<tr valign=center><td colspan=3 style='font:10pt Arial'>Use this screen as a reference for completing the UNOS Tiedi TCR form in <a href=https://portal.unos.org target=_blank>UNet</a>.</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Provider Information</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Recipient Center:</td><td>500008 - WAWU - Univ of Washington Med Ctr</td><td>&nbsp</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Candidate Information</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td colspan=3><table width=100% border=0 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n" +
            "<tr valign=center><td width=20%><font color=purple><b>Name:</td><td width=25%>" + rs["LastName"].ToString() + ", " + rs["FirstName"].ToString() + " " + rs["MiddleName"].ToString() + "</td>" +
            "<td width=15%><font color=purple><b>DOB:</td><td width=20%>" + function.trim12AM(rs["DOB"].ToString()) + "</td><td width=20%><a target=_blank href=default.aspx?tab=demog&MRN="+MRN+"&page=vbs/lung/patient/demographic.asp&ID="+patientId+">Demographics/Detail</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>SSN:</td><td>" + ssn + "</td><td><font color=purple><b>Gender:</td><td>" + rs["Gender"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Listing Date:</td><td>" + listDt + "</td><td colspan=2></td><td><a target=_blank href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/unosActiv.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/UNOS Activation</a></td></tr></table></td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td width=45%><font color=purple><b>State of Permanent Residence:</td><td width=35%>" + rs["State"].ToString() + "</td><td width=20%><a target=_blank href=default.aspx?tab=demog&MRN="+MRN+"&page=vbs/lung/patient/demographic.asp&ID="+patientId+">Demographics/Detail</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Permanent Zip:</td><td>" + rs["Zip"].ToString() + "</td><td>''</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Ethnicity/Race:</td><td>" + rs["Race"].ToString() + " / " + rs["Ethnicity"].ToString() + "</td><td>''</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Citizenship:</td><td>" + rs["Citizenship"].ToString() + "</td><td>''</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Highest Education Level:</td><td>?</td><td>Data entry person will need to check SW note.</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Patient on Life Support:</td><td>?</td><td>RN will need to enter.</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Functional Status:</td><td>?</td><td>Found on paper chart - Pre-Tx LAS & UNOS Data Form.</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Working for Income:</td><td>?</td><td>Data entry person will need to check SW note.</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n");
            
            // get previous transplants
            htm = "";
            sql1 = new SqlCommand("SELECT w.Organ,t.TxDate,t.Failure" +
            " FROM WorkupLung w,LungTransplants t" +
            " WHERE w.PatientID = " + patientId +
            " AND w.ReferralID < " + referralId +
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
            Response.Write("<tr valign=center><td><font color=purple><b>Previous Transplants:</td><td>" + htm + "</td><td><a target=_blank href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/lung/transplant/transplant.asp&ID=" + patientId + ">Transplant/Transplant Dates</a>" +
            "<br><a target=_blank href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/txHistory.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Transplant History</a></td></tr>\n" +            
            "<tr valign=center><td colspan=3><hr></td></tr><tr valign=center><td colspan=3><b>Source of Payment:</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Primary:</td><td>" + primPayor + "</td><td><a target=_blank href=default.aspx?tab=insur&MRN=" + MRN + "&page=vbs/lung/patient/insurance1.asp&ID=" + patientId + ">Insurance/Primary</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Clinical Information: AT LISTING</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Height:</td><td>" + cmHeight + " cm</td><td><a target=_blank href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/medHx.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Medical History</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Weight:</td><td>?</td><td>Data entry person will need to obtain from UNOS LAS printout.</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>BMI:</td><td>?</td><td>kgWeight / cmHeight / cmHeight * 10000</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr><tr valign=center><td><font color=purple><b>ABO Blood Group:</td><td>" + ABO + "</td><td><a target=_blank href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/organMatch.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Organ Matching</a></td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Primary Diagnosis:</td><td>" + dx + "</td><td><a target=_blank href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/medHx.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Medical History</a></td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr><tr valign=center><td colspan=3><b>General Medical Factors:</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Diabetes:</td><td>?</td><td>Data entry person will need to obtain from UNOS LAS printout.</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Any previous Malignancy:</td><td>" + malignancy + "</td><td><a target=_blank href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/medHx.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Medical History</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Lung Medical Factors</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td colspan=3><b>Pulmonary Status:</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Pan-Resistant Bacterial Lung Infection:</td><td>?</td><td>Found on paper chart - Pre-Tx LAS & UNOS Data Form.</td></tr><tr><td>&nbsp</td></tr>\n");
            
            // get rcath info
            sql1 = new SqlCommand("SELECT * FROM LungRcath WHERE ReferralID = " + referralId + " ORDER BY RCathDate desc",conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read())
            {
                pasys = rs1["PASys"].ToString();
                padia = rs1["PADia"].ToString();
                pamean = rs1["PAMean"].ToString();
                pcwmean = rs1["PCWMean"].ToString();
                co = rs1["CO"].ToString();
            }
            rs1.Close();            
            Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Heart/Lung Medical Factors</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=top><td><b>Most Recent Hemodynamics:</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>PA(sys):</td><td>" + pasys + "</td><td rowspan=2><a target=_blank href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/studies.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Diagnostic Studies</a>" +
            "<br>RN will need to answer Y/N section regarding Inotropes/Vasodilators.</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>PA(dia):</td><td>" + padia + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>PA(mean):</td><td>" + pamean + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>PCW(mean):</td><td>" + pcwmean + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>CO L/min:</td><td>" + co + "</td><td>''</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>History of Cigarette Use:</td><td>" + smoked + "</td><td><a target=_blank href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/medHx.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Medical History</a></td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Prior Cardiac Surgery (non-transplant):</td><td>" + prevCardSurg + "</td><td><a target=_blank href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/txHistory.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Transplant History</a></td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n");
            conn_max.Close();
            conn_max1.Close();
        }
    }
}