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
    public partial class unosTiediTRF : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String MRN = Request["MRN"], patientId = Request["ID"], visitId = Request["VID"],mySql,ssn,txDt,dischDt="",fev1="",lastDesc="",sqlc,mcodes="";
            String referralId,txId,visitType,lastFUDt="",primPayor="",status,working,death="",graftStatus="",hosp="",kidneyTx="",fnStatus;
            String conn_maxStr = (String)Session["conn_max"], mscapej = "https://" + Session["msc"] + ".mcis.washington.edu/" + Session["msc"] + "/java/mscape.htm?menu=true&page=", max1Url = (String)Session["max1Url"], nbsp5 = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp";
            bool ssnAccess = function.GetEmployeeFlag("SSNAccess", (String)Session["user_id"], "lung", conn_maxStr);
            DateTime lastDt=DateTime.Now;
            SqlCommand sqlm;
            SqlDataReader rsm = null;
            SqlConnection conn_mindU = new SqlConnection();
            conn_mindU.ConnectionString = (string)Session["conn_mindU"];
            conn_mindU.Open();
            SqlConnection conn_mindH = new SqlConnection();
            conn_mindH.ConnectionString = (string)Session["conn_mindH"];
            conn_mindH.Open();
            SqlCommand sql,sqlq,sql1;
            SqlDataReader rs=null,rsq=null,rs1=null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_maxq = new SqlConnection();
            conn_maxq.ConnectionString = conn_maxStr;
            conn_maxq.Open();            
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();            

            // get demog and post-tx info
            sql = new SqlCommand("SELECT d.*,w.*,t.*,f.*,Physician=p.FName+' '+p.LName,p.NPI" +
            " FROM PatientDemographic d" +
            ",LungFUVisits f left join Physicians p on f.PhysicianID = p.PhysicianID" +
            ",WorkupLung w" +
            ",LungTransplants t" +
            " WHERE d.PatientID = " + patientId +
            " AND d.PatientID = f.PatientID" +
            " AND f.VisitID = " + visitId +
            " AND f.PatientID = w.PatientID" +
            " AND w.ReferralID = t.ReferralID" +
            " ORDER BY t.TxDate desc", conn_max);
            rs = sql.ExecuteReader();
            rs.Read();
            // get Tiedi TRF QNR
            mySql = "SELECT * FROM LungTiediQuestionnaire"+
            " WHERE PatientID = " + patientId +
            " ORDER BY DoneDt desc";
            sqlq = new SqlCommand(mySql, conn_maxq);
            rsq = sqlq.ExecuteReader();
            if (!rsq.Read())
            {
                rsq.Close();
                sql = new SqlCommand("INSERT INTO LungTiediQuestionnaire (PatientID,ReferralID,DoneDt) VALUES (" + patientId + "," + rs["ReferralID"] + ",getdate())",conn_maxq);
                sql.ExecuteNonQuery();
                sqlq = new SqlCommand(mySql, conn_maxq);
                rsq = sqlq.ExecuteReader();
                rsq.Read();
            }
            if (rs["Status"].ToString() == "Died") status = "Dead";
            else status = "Living";
            if (rs["CauseDeath"].ToString().Length > 0) death = rs["CauseDeath"]+" "+rs["DeathSpec"].ToString();
            referralId = rs["ReferralID"].ToString();
            visitType = rs["VisitType"].ToString();
            txId = rs["TxID"].ToString();
            txDt = function.trim12AM(rs["TxDate"].ToString());
            ssn = rs["SSN"].ToString();
            if (!ssnAccess & ssn.Length > 8) ssn = "###-##-" + ssn.Substring(ssn.Length - 4);
            if (rsq["Working"].ToString() == "True") working = "Yes";
            else working = "No";
            if (status == "Graft Failure") graftStatus = "Failed";
            else if (status == "Died" && death.ToUpper().IndexOf("GRAFT FAIL") > -1) graftStatus = "Failed " + function.trim12AM(rs["DeathDate"].ToString());
            else graftStatus = "Functioning";
            
            // get previous f/u date
            if (visitType != "6 Month")
            {
                sql1 = new SqlCommand("SELECT VisitDate FROM LungFUVisits WHERE PatientID = " + patientId + " AND VisitDate < '" + rs["VisitDate"] + "' ORDER BY VisitDate desc", conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read()) lastFUDt = function.trim12AM(rs1[0].ToString());
                rs1.Close();
            }
            else lastFUDt = "Transplant Recipient Registration";
            
            if (rs["DeathDate"].ToString().Length > 0)
            {
            	lastDt = (DateTime)rs["DeathDate"];
            	lastDesc = "Died";
            }
            else
            {
                // get last visit
                sql1 = new SqlCommand("SELECT w.PatientID" +
                " FROM WorkupLung w,LungAttendings a" +
                " WHERE w.ReferralID = " + referralId +
                " AND w.SurgeonUPIN = a.UPIN" +
                " AND a.Name = 'Raghu'", conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read()) sqlc = " AND c.code_descr in ('LUNG POST TRANSPLANT','UWMC INTERSTITIAL LUNG DISEASE')";
                else sqlc = " AND c.code_descr = 'LUNG POST TRANSPLANT'";
                rs1.Close();
                sqlm = new SqlCommand("SELECT sv_dt,c.code_descr" +
                " FROM sv s,dd_code c" +
                " WHERE s.pat_no = '" + MRN + "'" +
                " AND s.clinic_cd = c.code_value" +
                " AND c.attr_name = 'CAD-PV1-3.1'" + sqlc +
                " ORDER BY s.sv_dt desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read())
                {
                    lastDt = (DateTime)rsm[0];
            	    lastDesc = (String)rsm[1];
            	}
                rsm.Close();
                if (lastDesc.Length == 0 || (lastDesc.Length > 0 && lastDt < DateTime.Now.AddYears(-1)))
                {
                    // get last lab
                    sql1 = new SqlCommand("SELECT distinct mcode FROM LungLabCode WHERE LabNum > 0", conn_max1);
                    rs1 = sql1.ExecuteReader();
                    while (rs1.Read()) mcodes = mcodes + ",'" + rs1["mcode"].ToString().Replace(",","','") + "'";
                    rs1.Close();
                    sqlm = new SqlCommand("SELECT l.collect_dttm" +
                    " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                    " WHERE i1.id = '" + MRN + "'" +
                    " AND i1.ent_id = i2.ent_id" +
                    " AND i2.id = l.pat_no" +
                    " AND l.test_mcode in (" + mcodes.Substring(1) + ")" +
                    " ORDER BY l.collect_dttm desc", conn_mindU);
                    rsm = sqlm.ExecuteReader();
                    if (rsm.Read())
                    {
                        lastDt = (DateTime)rsm[0];
            	        lastDesc = "Lab";
            	    }
                    rsm.Close();
                }
            }
            if (lastDesc.Length > 0) lastDesc = function.trim12AM(lastDt.ToString()) + ": " + lastDesc;
            
            // get discharge date
            sqlm = new SqlCommand("SELECT sv_dt,disch_dt" +
            " FROM sv_ip" +
            " WHERE pat_no = '" + MRN + "'" +
            " AND convert(date,sv_dt) <= '" + txDt + "'" +
            " ORDER BY sv_dt desc", conn_mindU);
            rsm = sqlm.ExecuteReader();
            if (rsm.Read()) dischDt = function.trimTime(rsm[1].ToString());
            rsm.Close();
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX UNOS Tiedi TRF</title></head>\n" +
            "<table width=100% border=0 cellpadding=2 cellspacing=0 style='font:9pt Arial'>\n" +
            "<tr><td style='font:10pt Arial'><b>Adult Lung Transplant Recipient " + visitType + " Follow-Up (TRF)</td><td><input type=button value=Print onclick='window.print();'></input></td></tr>\n" +
            "<tr valign=center><td style='font:10pt Arial'>Use this screen as a reference for completing the UNOS Tiedi TRF form in <a href=https://portal.unos.org target=_blank>UNet</a>.</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Recipient Information</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td colspan=3><table width=100% border=0 cellpadding=2 cellspacing=0 style='font:9pt Arial'>\n" +
            "<tr valign=center><td width=20%><font color=purple><b>Name:</td><td width=25%>" + rs["LastName"].ToString() + ", " + rs["FirstName"].ToString() + " " + rs["MiddleName"].ToString() + "</td>" +
            "<td width=15%><font color=purple><b>DOB:</td><td width=20%>" + function.trim12AM(rs["DOB"].ToString()) + "</td><td width=20%></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>SSN:</td><td>" + ssn + "</td><td><font color=purple><b>Gender:</td><td>" + rs["Gender"].ToString() + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Previous Follow-Up:</td><td>" + lastFUDt + "</td><td><font color=purple><b>Tx Date:</td><td>" + txDt + "</td><td></td></tr></table></td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Transplant Discharge Date:</td><td>" + dischDt + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td width=45%><font color=purple><b>State of Permanent Residence:</td><td width=35%>" + rs["State"].ToString() + "</td><td width=20%></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Zip Code:</td><td>" + rs["Zip"].ToString() + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Provider Information</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Recipient Center:</td><td>500008 - WAWU - Univ of Washington Med Ctr</td><td>&nbsp</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Follow-Up Center:</td><td>500008 - WAWU - Univ of Washington Med Ctr</td><td>&nbsp</td></tr>\n");
            if (visitType != "6 Month" && visitType != "Post 5 Year")
            {
                Response.Write("<tr valign=center><td colspan=3><hr></td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Physician Name:</td><td>" + rs["Physician"].ToString() + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>NPI#:</td><td>" + rs["NPI"].ToString() + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Follow-up Care Provided By:</td><td>" + rs["Center"].ToString() + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n");
            }
            else Response.Write("<tr><td>&nbsp</td></tr>\n");
            Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Donor Information</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>UNOS Donor ID #:</td><td>" + rs["LCadaverUNOSID"].ToString() + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Recovering OPO:</td><td>" + rs["LOPO"].ToString() + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Donor Type:</td><td>" + rs["LungType"].ToString() + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Patient Status</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Date: Last Seen, Retransplanted or Death</td><td>" + lastDesc + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Patient Status:</td><td>");
            
            sql1 = new SqlCommand("SELECT t.TxID" +
            " FROM WorkupLung w,LungTransplants t" +
            " WHERE w.PatientID = " + patientId +
            " AND w.ReferralID = t.ReferralID" +
            " AND t.TxDate < '" + txDt + "'" +
            " ORDER BY t.TxDate desc",conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read() && status == "Living")
            {
                Response.Write("Retransplanted</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Primary Cause of Death:</td><td>" + death + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n");
            }
            else
            {
                Response.Write(status + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Primary Cause of Death:</td><td>" + death + "</td><td></td></tr>\n");
            }
            rs1.Close();
            
            if (visitType != "6 Month" && visitType != "Post 5 Year")
            {
                // get hospitalizations
                sqlm = new SqlCommand("SELECT sv_dt,adm_dx" +
                " FROM sv_ip" +
                " WHERE pat_no = '" + MRN + "'" +
                " AND convert(date,sv_dt) > '" + lastFUDt + "'" +
                " ORDER BY sv_dt desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                while (rsm.Read())
                {
                    if (hosp.Length > 0) hosp = hosp + "<br>";
                    hosp = hosp + function.trimTime(rsm[0].ToString()) + ": " + rsm[1].ToString();
                }
                rsm.Close();
                if (hosp.Length == 0)
                {
                    if (rsq["Hosp"].ToString() == "True")
                    {
                        hosp = "Yes";
                        if (rsq["HospI"].ToString() == "True") hosp = hosp + " - Infection";
                        if (rsq["HospR"].ToString() == "True") hosp = hosp + " - Rejection";
                    }
                    else hosp = "No";
                }
                // get primary payor
                sql1 = new SqlCommand("SELECT GroupName,Type FROM Insurance WHERE PatientID = " + patientId + " AND OrderNum = 1 AND Inactive = 0 ORDER BY InsID desc", conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read())
                {
                    if (rs1["GroupName"].ToString().Length > 0) primPayor = (String)rs1["GroupName"];
                    else primPayor = rs1["Type"].ToString();
                }
                rs1.Close();
                if (rs["FunctionStatus"].ToString().Length > 0) fnStatus = (String)rs["FunctionStatus"];
                else fnStatus = rsq["fnStatus"].ToString();
                Response.Write("<tr valign=center><td colspan=3><hr></td></tr>\n" +
                "<tr valign=top><td><font color=purple><b>Has the patient been hospitalized since the last patient status date:</td><td>" + hosp + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Functional Status (YEARS 1-5 ONLY):</td><td>" + fnStatus + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Working for income:</td><td>" + working + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Primary Insurance at Follow-up:</td><td>" + primPayor + "</td><td></td></tr>\n");
            }
            Response.Write("<tr><td>&nbsp</td></tr>\n<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Clinical Information</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Graft Status:</td><td>" + graftStatus + "</td></tr><tr><td>&nbsp</td></tr>\n");
            
            if (visitType != "6 Month")
            {
                // get PFT info
                sql1 = new SqlCommand("SELECT * FROM LungPostTxPFTs WHERE PatientID = " + patientId + " ORDER BY TestDate desc",conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read())
                {
                    fev1 = rs1["FEV1"].ToString()+" / "+rs1["FEV1Percent"].ToString()+"%";
                }
                rs1.Close();
            	if (visitType != "Post 5 Year")
            	{
            	    //Response.Write("<tr valign=center><td><font color=purple><b>FeV1:</td><td>" + fev1 + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n");
                    Response.Write("<tr valign=center><td><font color=purple><b>O2 Requirement at Rest:</td><td>");
                    if (rsq["o2"].ToString() == "True") Response.Write("Yes");
                    else Response.Write("No");
            	    Response.Write("</td></tr><tr><td>&nbsp</td></tr>\n<tr valign=center><td><font color=purple><b>O2 Requirement with Exertion:</td><td>");
                    if (rsq["o2e"].ToString() == "True") Response.Write("Yes");
                    else Response.Write("No");
            	    Response.Write("</td></tr><tr><td>&nbsp</td></tr>\n");
            	    /*
                    if (lastFUDt.Length == 0) lastFUDt = txDt;
            	    Response.Write("<tr><td>&nbsp</td></tr>\n<tr valign=center><td><font color=purple><b>Bronchial Stricture (Since last follow-up):</td><td>");
                    sql1 = new SqlCommand("SELECT * FROM LungTiediEvent" +
                    " WHERE PatientID = " + patientId +
                    " AND EventVal like 'Bronchoscopy and dilation%'" +
                    " AND EventDt >= '" + lastFUDt + "'" +
                    " ORDER BY EventDt desc",conn_max1);
                    rs1 = sql1.ExecuteReader();
                    if (rs1.Read())
                    {
                        if ((String)rs1["EventVal"] == "Bronchoscopy and dilation") Response.Write(rs1["EventVal"] + " (To determine stent, see " + function.trimTime(rs1["EventDt"].ToString()) + " " + rs1["Event"] + ".)");
                        else Response.Write(rs1["EventVal"] + " (" + function.trimTime(rs1["EventDt"].ToString()) + " " + rs1["Event"] + ")");
                    }
                    else Response.Write("No");
                    rs1.Close();
                    */
                }
                Response.Write("<tr valign=center><td><b>Post Transplant Events:</td><td></td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>New diabetes onset between last follow-up to the current follow-up:</td><td>");
                if (rsq["Diabetes"].ToString() == "True") Response.Write("Yes");
                else Response.Write("No");
                Response.Write("</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Most Recent Serum Creatinine:</td><td>" + function.GetLab(MRN,patientId,"CRE","7",conn_mindU,conn_mindH,conn_max1) + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Chronic Dialysis:</td><td>");
                if (rsq["Dialysis"].ToString() == "True") Response.Write("Yes");
                else Response.Write("No");
                Response.Write("</td><td></td></tr><tr><td>&nbsp</td></tr>\n");

                sql1 = new SqlCommand("SELECT *" +
                " FROM Workup w,Transplants t" +
                " WHERE w.PatientID = " + patientId +
                " AND w.Organ like '%Kidney%'" +
                " AND w.ReferralID = t.ReferralID" +
                " AND t.TxDate > '" + txDt + "'",conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read()) kidneyTx = "Yes";
                else
                {
                    if (rsq["KidneyTx"].ToString() == "True") kidneyTx = "Yes";
                    else kidneyTx = "No";                
                }
                rs1.Close();
                Response.Write("<tr valign=center><td><font color=purple><b>Renal Tx since Thoracic Tx:</td><td>" + kidneyTx + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n");
                if (visitType != "Post 5 Year")
                {
                    Response.Write("<tr valign=center><td><font color=purple><b>Did patient have any acute rejection episodes during the follow-up period:</td><td>");
                    if (rsq["are"].ToString() == "True") Response.Write("Yes");
                    else Response.Write("No");
                }
                Response.Write("</td><td></td></tr><tr><td>&nbsp</td></tr>\n");
            }
            if (visitType != "Post 5 Year")
            {
                Response.Write("<tr valign=center><td><b>Viral Detection:</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>HIV Serology (H12ER,HAGAB):</td><td>" + isBlank(function.GetLab(MRN,patientId,"H12ER,HAGAB","65",conn_mindU,conn_mindH,conn_max1)) + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>HIV NAT (HRTABB,HIV2VL):</td><td>" + isBlank(function.GetLab(MRN,patientId,"HRTABB,HIV2VL","0",conn_mindU,conn_mindH,conn_max1)) + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>HbsAg (HBAG):</td><td>" + isBlank(function.GetLab(MRN,patientId,"HBAG","60",conn_mindU,conn_mindH,conn_max1)) + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>HBV DNA (HBVLOG):</td><td>" + isBlank(function.GetLab(MRN,patientId,"HBVLOG","0",conn_mindU,conn_mindH,conn_max1)) + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>HBV Core Antibody (BCAB):</td><td>" + isBlank(function.GetLab(MRN,patientId,"BCAB","62",conn_mindU,conn_mindH,conn_max1)) + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>HCV Serology (HCABR,HCABRX):</td><td>" + isBlank(function.GetLab(MRN,patientId,"HCABR,HCABRX","63",conn_mindU,conn_mindH,conn_max1)) + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>HCV NAT (HCVQNT):</td><td>" + isBlank(function.GetLab(MRN,patientId,"HCVQNT","0",conn_mindU,conn_mindH,conn_max1)) + "</td><td></td></tr><tr><td>&nbsp</td></tr>\n");
            }
            if (visitType != "6 Month")
            {
                Response.Write("<tr valign=center><td><b>Post Transplant Malignancy:</td><td>");
                if (rsq["Cancer"].ToString() == "True")
                {
                    if (rsq["CancerDt"].ToString().Length > 0)
                    {
                        Response.Write(function.trim12AM(rsq["CancerDt"].ToString()));
                        if (rsq["CancerType"].ToString().Length > 0) Response.Write(" - " + rsq["CancerType"]);
                    }
                    else Response.Write("Yes"); 
                }
                else Response.Write("No");
                Response.Write("</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Donor Related:</td><td>");
                if (rsq["CancerDR"].ToString() == "True") Response.Write("Yes");
                else Response.Write("No");
                Response.Write("</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Recurrence of Pre-Tx Tumor:</td><td>");
                if (rsq["CancerRT"].ToString() == "True") Response.Write("Yes");
                else Response.Write("No");
                Response.Write("</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>De Novo Solid Tumor:</td><td>");
                if (rsq["CancerST"].ToString() == "True") Response.Write("Yes");
                else Response.Write("No");
                Response.Write("</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>De Novo Lymphoproliferative disease and Lymphoma:</td><td>");
                if (rsq["CancerLD"].ToString() == "True") Response.Write("Yes");
                else Response.Write("No");
                Response.Write("</td><td></td></tr><tr><td>&nbsp</td></tr>\n");
            }
            if (visitType != "6 Month" && visitType != "Post 5 Year")
            {
                Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Immunosuppressive Medications</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=top><td><table border=1 cellpadding=1 cellspacing=0 style='font:9pt Arial'>\n" +
                "<tr style='font-weight:bold;color:purple'><td width=300>Medication</td><td>Started</td></tr>\n");
                
                sql1 = new SqlCommand("SELECT * FROM immunosup" +
                " WHERE PatientID = " + patientId +
                " AND isnull(StopDate,'12/31/9999') >= getdate()" +
                " AND Immuno in ('Pred','Methylpred','Tac','Tac XR','Abatacept','Belatacept','CSA','Everolimus','Modified CSA','Neoral','Prograf','Sirolimus','MMF','MMF Generic','Myfortic','AZA''Cytoxan','DSG','Leflunomide')" +
                " ORDER BY StartDate desc,Immuno",conn_max1);
                rs1 = sql1.ExecuteReader();
                while (rs1.Read()) Response.Write("<tr valign=center><td>" + (String)rs1["Immuno"] + "</td><td>" + function.trim12AM(rs1["StartDate"].ToString()) + "</td></tr>\n");
                rs1.Close();
                Response.Write("</table></td><td></td></tr>\n");
            }
            Response.Write("<tr valign=center><td colspan=3><hr></td></tr>\n");
            rs.Close();
            rsq.Close();
            conn_max.Close();
            conn_maxq.Close();
            conn_max1.Close();
            conn_mindU.Close();
            conn_mindH.Close();
        }
        
        // isBlank
        protected String isBlank(String val)
        {
            if (val.Length == 0) return "Not done";
            else return val;
        }
    }
}