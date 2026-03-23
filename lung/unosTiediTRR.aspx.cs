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
    public partial class unosTiediTRR : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String MRN=Request["MRN"],patientId=Request["ID"],referralId=Request["Referral"],txId=Request["Tx"],organ,organ1,mySql,ssn,txDt,dx,prevCardSurg,prevLungSurg,ecmo="",fvc="",fev1="",listDt="";
            String lastDt="",lastDtSrc="",dialDt,admitDt="",stroke="",dischDt="",orDt="",icuRtnDt,primPayor="",labDt="",pasys="",padia="",pamean="",pcwmean="",co="",working,death="",status,graftStatus;
            String htm,conn_maxStr=(String)Session["conn_max"],mscapej="https://"+Session["msc"]+".mcis.washington.edu/mindscape/java/mscape.htm?menu=true&page=",max1Url=(String)Session["max1Url"],nbsp5="&nbsp;&nbsp;&nbsp;&nbsp;&nbsp";
            bool ssnAccess=function.GetEmployeeFlag("SSNAccess",(String)Session["user_id"],"lung",conn_maxStr);
            DateTime begDt=DateTime.Now,endDt=DateTime.Now;
            double bmi, hourTotalColdIschemia, minTotalColdIschemia, manastomotic=0;
            int rtotalColdIschemia, htotalColdIschemia, mtotalColdIschemia;
            SqlCommand sqlm;
            SqlDataReader rsm = null;
            SqlConnection conn_mindU = new SqlConnection();
            conn_mindU.ConnectionString = (string)Session["conn_mindU"];
            conn_mindU.Open();
            SqlConnection conn_mindH = new SqlConnection();
            conn_mindH.ConnectionString = (string)Session["conn_mindH"];
            conn_mindH.Open();
            SqlCommand sql,sql1,sql2;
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
            
            // get demog and tx info
            sql = new SqlCommand("SELECT d.*,w.*,p.*,t.*,PhysName=ph.FullName,PhysNPI=ph.NPI,SurgName=sg.FullName,SurgNPI=sg.NPI,v.Vsd,v.VsdStartDate,v.VsdEndDate,VsdInPlaceTx=isnull(v.VsdInPlaceTx,0)" +
            " FROM PatientDemographic d" +
            ",WorkupLung w left join LungAttendings ph on w.SurgeonUPIN = ph.UPIN" +
            ",PreTxLungClinical p left join LungVSD v on p.ReferralID = v.ReferralID AND v.VsdStartDate = (SELECT max(v1.VsdStartDate) FROM LungVSD v1 WHERE v.ReferralID = v1.ReferralID)" +
            ",LungTransplants t left join LungAttendings sg on t.Surgeon1ID = sg.UPIN" +
            " WHERE d.PatientID = " + patientId +
            " AND d.PatientID = w.PatientID" +
            " AND w.ReferralID = " + referralId +
            " AND w.ReferralID = p.ReferralID" +
            " AND p.ReferralID = t.ReferralID",conn_max);
            rs = sql.ExecuteReader();
            rs.Read();
            if (rs["Status"].ToString() == "Died") status = "Dead";
            else status = "Living";
            if (rs["CauseDeath"].ToString().Length > 0) death = rs["CauseDeath"]+" "+rs["DeathSpec"].ToString();
            organ = rs["Organ"].ToString();
            txDt = function.trimTime(rs["TxDate"].ToString());            
            ssn = rs["SSN"].ToString();
            if (!ssnAccess & ssn.Length > 8) ssn = "###-##-" + ssn.Substring(ssn.Length - 4);
            working = rs["Working"].ToString();
            if (working == "Yes" && rs["EmploymentStatus"].ToString().Length > 0) working = (String)rs["EmploymentStatus"];
            if (status == "Graft Failure") graftStatus = "Failed";
            else if (status == "Died" && death.ToUpper().IndexOf("GRAFT FAIL") > -1) graftStatus = "Failed " + function.trim12AM(rs["DeathDate"].ToString());
            else graftStatus = "Functioning";
            dx = function.getDx(rs["PrimDx"].ToString(),rs["PrimDxSpecify"].ToString(),(bool)rs["iipAIP"],(bool)rs["iipBOOP"],(bool)rs["iipDIP"],(bool)rs["iipIPF"],(bool)rs["iipNIP"],(bool)rs["iipLIP"],(bool)rs["iipRB"]);
            
            // get listing date
            sql1 = new SqlCommand("SELECT StartDate FROM LungWaitList WHERE ReferralID = " + referralId + " ORDER BY StartDate", conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read()) listDt = function.trimTime(rs1["StartDate"].ToString());
            rs1.Close();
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
            else if (prevCardSurg.Length == 0) prevCardSurg = "Blank";
            
            // get prev lung surg
            prevLungSurg = rs["PrevLungSurg"].ToString();
            if (prevLungSurg == "Yes")
            {
                htm = "";
                if ((bool)rs["PrevPneureduction"]) htm = ", Pneumoreduction";
                if ((bool)rs["PrevPTSurgNodule"]) htm = htm + ", Pneumothorax Surgery-Nodule";
                if ((bool)rs["PrevPTDecortication"]) htm = htm + ", Pneumothorax Decortication";
                if ((bool)rs["PrevPneumonectomy"]) htm = htm + ", Pneumonectomy";
                if ((bool)rs["PrevLobectomy"]) htm = htm + ", Lobectomy";
                if ((bool)rs["PrevLThoracotomy"]) htm = htm + ", Left Thoracotomy";
                if ((bool)rs["PrevRThoracotomy"]) htm = htm + ", Right Thoracotomy";
                if ((bool)rs["PrevLThoracoscopy"]) htm = htm + ", Left Thoracoscopy";
                if ((bool)rs["PrevRThoracoscopy"]) htm = htm + ", Right Thoracoscopy";
                if (rs["PrevLungSurgSpec"].ToString().Length > 0) htm = htm + ", " + rs["PrevLungSurgSpec"];
                if (htm.Length > 0) prevLungSurg = htm.Substring(2);
            }
            else if (prevLungSurg.Length == 0) prevLungSurg = "Blank";
            
            // get ecmo
            ecmo = rs["Vsd"].ToString();
            if (ecmo.Length > 0)
            {
                if ((bool)rs["VsdInPlaceTx"]) ecmo = ecmo + " at time of tx";
                if (rs["VsdStartDate"].ToString().Length > 0) ecmo = ecmo + " from " + String.Format("{0:MM/dd/yyyy}",rs["VsdStartDate"]);
                if (rs["VsdEndDate"].ToString().Length > 0) ecmo = ecmo + " to " + String.Format("{0:MM/dd/yyyy}",rs["VsdEndDate"]);
            }
            else ecmo = "None";
            
            // get admit & discharge dates
            sqlm = new SqlCommand("SELECT sv_dt,disch_dt,sv_seq" +
            " FROM sv_ip" +
            " WHERE pat_no = '" + MRN + "'" +
            " AND convert(date,sv_dt) <= '" + txDt + "'" +
            " ORDER BY sv_dt desc", conn_mindU);
            rsm = sqlm.ExecuteReader();
            if (rsm.Read())
            {
                admitDt = rsm[0].ToString();
                dischDt = function.trim12AM(rsm[1].ToString());
            }
            rsm.Close();
            // get OR date
            sqlm = new SqlCommand("SELECT eff_from_dttm" +
            " FROM transfer" +
            " WHERE pat_no = '" + MRN + "'" +
            " AND unit_cd = 'MOR'" +
            " AND eff_from_dttm > '" + admitDt + "'" +
            " ORDER BY eff_from_dttm", conn_mindU);
            rsm = sqlm.ExecuteReader();
            if (rsm.Read()) orDt = rsm[0].ToString();
            rsm.Close();
            // get ICU return date
            sqlm = new SqlCommand("SELECT eff_from_dttm" +
            " FROM transfer" +
            " WHERE pat_no = '" + MRN + "'" +
            " AND svc_cd like '%ICU%'" +
            " AND eff_from_dttm > '" + admitDt + "'" +
            " ORDER BY eff_from_dttm", conn_mindU);
            rsm = sqlm.ExecuteReader();
            if (rsm.Read()) icuRtnDt = rsm[0].ToString();
            else icuRtnDt = txDt;
            rsm.Close();
            // get death date
            if (rs["DeathDate"].ToString().Length > 0)
            {
                lastDt = function.trim12AM(rs["DeathDate"].ToString());
                lastDtSrc = "<a target=_blank href=default.aspx?tab=demog&MRN="+MRN+"&page=vbs/lung/patient/demographic.asp&ID="+patientId+">Demographics/Detail</a>";
            }
            else if (dischDt.Length > 0)
            {
                // get last seen date
                sqlm = new SqlCommand("SELECT sv_dt,c.code_descr" +
                " FROM sv s,dd_code c" +
                " WHERE s.pat_no = '" + MRN + "'" +
                " AND s.sv_dt > '" + dischDt + "'" +
                " AND s.clinic_cd = c.code_value" +
                " AND c.attr_name = 'CAD-PV1-3.1'" +
                " ORDER BY s.sv_dt desc", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read()) lastDt = function.trimTime(rsm[0].ToString())+": "+rsm[1];
                else lastDt = dischDt;
                lastDtSrc = "<a target=_blank href=" + mscapej + "visits/visits.jsp&personMRN=" + MRN + "&hospCode=U>Visits</a>";
                rsm.Close();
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
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX UNOS Tiedi TRR</title></head>\n" +
            "<table width=100% border=0 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n" +
            "<tr><td colspan=2 style='font:10pt Arial'><b>Adult Lung Transplant Recipient Registration (TRR)</td><td><input type=button value=Print onclick='window.print();'></input></td></tr>\n" +
            "<tr valign=center><td colspan=3 style='font:10pt Arial'>Use this screen as a reference for completing the UNOS Tiedi TRR form in <a href=https://portal.unos.org target=_blank>UNet</a>.</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Recipient Information</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td colspan=3><table width=100% border=0 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n" +
            "<tr valign=center><td width=20%><font color=purple><b>Name:</td><td width=25%>" + rs["LastName"].ToString() + ", " + rs["FirstName"].ToString() + " " + rs["MiddleName"].ToString() + "</td>" +
            "<td width=15%><font color=purple><b>DOB:</td><td width=20%>" + function.trim12AM(rs["DOB"].ToString()) + "</td><td width=20%><a target=_blank href=default.aspx?tab=demog&MRN="+MRN+"&page=vbs/lung/patient/demographic.asp&ID="+patientId+">Demographics/Detail</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>SSN:</td><td>" + ssn + "</td><td><font color=purple><b>Gender:</td><td>" + rs["Gender"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Tx Date:</td><td>" + txDt + "</td><td colspan=2></td><td><a target=_blank href=default.aspx?tab=tx&MRN="+MRN+"&page=vbs/lung/transplant/logistic.asp&Referral="+referralId+"&ID="+patientId+"&Tx="+txId+">Transplant/Logistic Data</a></td></tr></table></td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td width=45%><font color=purple><b>State of Permanent Residence:</td><td width=35%>" + rs["State"].ToString() + "</td><td width=20%><a target=_blank href=default.aspx?tab=demog&MRN="+MRN+"&page=vbs/lung/patient/demographic.asp&ID="+patientId+">Demographics/Detail</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Permanent Zip:</td><td>" + rs["Zip"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Provider Information</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Recipient Center:</td><td>500008 - WAWU - Univ of Washington Med Ctr</td><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Physician Name:</td><td>Erika Lease</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Physician NPI#:</td><td>1659573343</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Surgeon Name:</td><td>" + rs["SurgName"].ToString() + "</td><td><a target=_blank href=default.aspx?tab=tx&MRN="+MRN+"&page=vbs/lung/transplant/logistic.asp&Referral="+referralId+"&ID="+patientId+"&Tx="+txId+">Transplant/Logistic Data</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Surgeon NPI#:</td><td>" + rs["SurgNPI"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Donor Information</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>UNOS Donor ID #:</td><td>" + rs["LCadaverUNOSID"].ToString() + "</td><td><a target=_blank href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/lung/transplant/donor.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Donor Data</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Recovering OPO:</td><td>" + rs["LOPO"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Donor Type:</td><td>" + rs["LungType"].ToString() + "</td><td><a target=_blank href=default.aspx?tab=tx&MRN="+MRN+"&page=vbs/lung/transplant/logistic.asp&Referral="+referralId+"&ID="+patientId+"&Tx="+txId+">Transplant/Logistic Data</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Patient Status</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Primary Diagnosis:</td><td>" + dx + "</td><td><a target=_blank href=default.aspx?tab=pretx&MRN="+MRN+"&page=vbs/lung/pre-tx/medHx.asp&Referral="+referralId+"&ID="+patientId+">Pre-Tx/Medical History</a></td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Date: Last Seen, Retransplanted or Death</td><td>" + lastDt + "</td><td>" + lastDtSrc + "</td></tr><tr><td>&nbsp</td></tr>\n" +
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
                Response.Write("Retransplanted</td><td><a target=_blank href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/lung/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + rs1["TxID"] + ">Transplant/Logistic Data</a></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Primary Cause of Death:</td><td>" + death + "</td><td><a target=_blank href=default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/lung/patient/demographic.asp&ID=" + patientId + ">Demographics/Detail</a></td></tr><tr><td>&nbsp</td></tr>\n");
            }
            else
            {
                Response.Write(status + "</td><td><a target=_blank href=default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/lung/patient/demographic.asp&ID=" + patientId + ">Demographics/Detail</a></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Primary Cause of Death:</td><td>" + death + "</td><td>''</td></tr>\n");
            }
            rs1.Close();
            Response.Write("<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td colspan=3><b>Transplant Hospitalization:</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Date of Admission to Tx Center:</td><td>" + admitDt + "</td><td><a target=_blank href=" + mscapej + "visits/visits.jsp&personMRN=" + MRN + "&hospCode=U>Visits</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Date of Discharge from Tx Center:</td><td>" + dischDt + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Clinical Information: PRETRANSPLANT</td></tr><tr><td>&nbsp</td></tr>\n" +    
            "<tr valign=center><td><font color=purple><b>Medical Condition at time of transplant:</td><td>?</td><td>Admit Note in Orca</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Patient on Life Support:</td><td>?</td><td>RN Complete</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +           
            "<tr valign=center><td><font color=purple><b>Functional Status:</td><td>?</td><td>\"Pre-Lung Tx LAS & UNOS Data\" form</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Working for income:</td><td>?</td><td>Social Work Note</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td colspan=3><b>Source of Payment:</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Primary:</td><td>" + primPayor + "</td><td><a target=_blank href=default.aspx?tab=insur&MRN="+MRN+"&page=vbs/lung/patient/insurance1.asp&ID="+patientId+">Insurance/Primary</a></td></tr>\n" +                      
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Height:</td><td>" + rs["cmHeight"].ToString() + " cm</td><td><a target=_blank href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/medHx.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Medical History/Body Habitus</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Weight:</td><td>?</td><td>\"Pre-Lung Tx LAS & UNOS Data\" form</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>BMI:</td><td>?</td><td>kgWeight / cmHeight / cmHeight * 10000</td></tr><tr><td>&nbsp</td></tr>\n");
            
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
            Response.Write("<tr valign=center><td colspan=3><hr></td></tr><tr valign=center><td><font color=purple><b>Previous Transplants:</td><td>" + htm + "</td><td><a target=_blank href=default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/lung/transplant/transplant.asp&ID=" + patientId + ">Transplant/Transplant Dates</a>" +
            "<br><a target=_blank href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/txHistory.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Transplant History</a></td></tr>\n");

            Response.Write("<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><b>Viral Detection:</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>HIV Serostatus:</td><td>" + function.GetLab(MRN,patientId,"H12ER,HAGAB","65",conn_mindU,conn_mindH,conn_max1) + "</td><td><a target=_blank href=default.aspx?tab=infp&MRN="+MRN+"&page=vbs/lung/ID/InfectiousDisease.asp&ID="+patientId+">Infectious Disease</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>CMV Antibody:</td><td>" + function.GetLab(MRN,patientId,"CMVRES","59",conn_mindU,conn_mindH,conn_max1) + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>HBV Surface Antibody:</td><td>" + function.GetLab(MRN,patientId,"BSAB","61",conn_mindU,conn_mindH,conn_max1) + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>HBV Core Antibody:</td><td>" + function.GetLab(MRN,patientId,"BCAB","62",conn_mindU,conn_mindH,conn_max1) + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>HBV Surface Antigen:</td><td>" + function.GetLab(MRN,patientId,"HBAG","60",conn_mindU,conn_mindH,conn_max1) + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>HCV Serostatus:</td><td>" + function.GetLab(MRN,patientId,"HCABR,HCABRX","63",conn_mindU,conn_mindH,conn_max1) + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>EBV Serostatus:</td><td>" + function.GetLab(MRN,patientId,"EBVIGG","71",conn_mindU,conn_mindH,conn_max1) + "</td><td>''</td></tr>\n");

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
            Response.Write("<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=top><td><b>Most Recent Hemodynamics:</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>PA(sys):</td><td>" + pasys + "</td><td><a target=_blank href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/studies.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Diagnostic Studies</a>--RN will need to answer Y/N section regarding Inotropes/Vasodilators.</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>PA(dia):</td><td>" + padia + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>PA(mean):</td><td>" + pamean + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>PCW(mean):</td><td>" + pcwmean + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>CO L/min:</td><td>" + co + "</td><td>''</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Most Recent Serum Creatinine:</td><td>" + getLabPreOR(MRN,patientId,orDt,"CRE","7",conn_mindU,conn_mindH,conn_max1) + "</td><td><a target=_blank href=" + mscapej + "lab/labList.jsp&personMRN=" + MRN + "&hospCode=U>Labs/Mscape</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Most Recent Total Bilirubin:</td><td>" + getLabPreOR(MRN,patientId,orDt,"BIL","22",conn_mindU,conn_mindH,conn_max1) + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Chronic Steroid Use:</td><td>");
            // get prednisone med
            sql1 = new SqlCommand("SELECT StartDt,Med" +
            " FROM LungTiediMed" +
            " WHERE PatientID = " + patientId +
            " AND Med like '%Prednisone%'" +
            " ORDER BY StartDt desc", conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read()) Response.Write(function.trimTime(rs1[0].ToString())+": "+rs1[1]);
            else Response.Write("No");
            rs1.Close();
            Response.Write("</td><td>Epic</td></tr>\n");
            
            // get PFT info
            sql1 = new SqlCommand("SELECT * FROM LungPostTxPFTs WHERE PatientID = " + patientId + " ORDER BY TestDate desc",conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read())
            {
                fvc = rs1["FVC"].ToString()+" / "+rs1["FVCPercent"].ToString()+"%";
                fev1 = rs1["FEV1"].ToString()+" / "+rs1["FEV1Percent"].ToString()+"%";
            }
            rs1.Close();
            
            Response.Write("<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><b>Pulmonary Status:</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>FVC:</td><td>?</td><td>UNOS LAS Data printout</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>FeV1:</td><td>?</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>pCO2:</td><td>" + getLabPreOR(MRN,patientId,orDt,"PCO2,VPCO2","96",conn_mindU,conn_mindH,conn_max1) + "</td><td><a target=_blank href=" + mscapej + "lab/labList.jsp&personMRN=" + MRN + "&hospCode=U>Labs/Mscape</a>--RN to double check against UNOS LAS data printout.</td></tr>\n");
            
            // get dialysis between listing and tx
            sqlm = new SqlCommand("SELECT begin_dt" +
            " FROM sv_proc" +
            " WHERE pat_no = '" + MRN + "'" +
            " AND mcode in ('90935','90937','90945','90947')" +
            " AND begin_dt between '" + listDt + "' and '" + txDt + " 23:59:59'" +
            " ORDER BY begin_dt desc", conn_mindU);
            rsm = sqlm.ExecuteReader();
            if (rsm.Read()) dialDt = function.trimTime(rsm[0].ToString());
            else dialDt = "None";
            rsm.Close();
            Response.Write("<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><b>Events occurring between listing and transplant:</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Transfusions:</td><td>?</td><td>RN Complete</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Infection Requiring IV Therapy within 2 wks prior to Tx:</td><td>?</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Dialysis:</td><td>?</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Prior Cardiac Surgery (non-transplant):</td><td>?</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Prior Lung Surgery (non-transplant):</td><td>?</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Episode of Ventilatory Support:</td><td>" + ecmo + "</td><td><a target=_blank href=default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/lung/pre-tx/unosActiv.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/UNOS Activation</a>--RN will need to verify.</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Tracheostomy:</td><td>?</td><td>RN Complete</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Clinical Information: TRANSPLANT PROCEDURE</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Multiple Organ Recipient</td><td>" + rs["RecipientCat"] + "</td><td><a target=_blank href=default.aspx?tab=tx&MRN="+MRN+"&page=vbs/lung/transplant/logistic.asp&Referral="+referralId+"&ID="+patientId+"&Tx="+txId+">Transplant/Logistic Data</a></td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Were extra vessels used in the transplant procedure:</td><td>No</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Vessel Donor ID:</td><td></td><td></td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Procedure Type:</td><td>" + rs["LungType"].ToString() + "</td><td><a target=_blank href=default.aspx?tab=tx&MRN="+MRN+"&page=vbs/lung/transplant/logistic.asp&Referral="+referralId+"&ID="+patientId+"&Tx="+txId+">Transplant/Logistic Data</a></td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><b>Total Organ Ischemia Time (include cold, warm and anastomotic time):</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Left Lung:</td><td>?</td><td>RN Calculate</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Right Lung (OR EN-BLOC):</td><td>?</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Clinical Information: POST TRANSPLANT</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Graft Status:</td><td>?</td><td>RN Complete</td></tr><tr><td>&nbsp</td></tr>\n");
            
            // get stroke prior to discharge
            sqlm = new SqlCommand("SELECT f.sv_dt,trim(m.mcode_label)+' ('+trim(f.mcode)+')'" +
            " FROM sv_find f,mcode m" +
            " WHERE f.pat_no = '" + MRN + "'" +
            " AND f.sv_dt < '" + dischDt + "'" +
            " AND f.mcode in ('434.91','I63.9')" +
            " AND f.mcode = m.mcode" +
            " AND f.mcode_origin = m.mcode_origin" +
            " ORDER BY f.sv_dt desc", conn_mindU);
            rsm = sqlm.ExecuteReader();
            if (rsm.Read()) stroke = function.trimTime(rsm[0].ToString())+": "+rsm[1];
            else stroke = "None";
            rsm.Close();
            
            // get dialysis prior to discharge
            sqlm = new SqlCommand("SELECT begin_dt" +
            " FROM sv_proc" +
            " WHERE pat_no = '" + MRN + "'" +
            " AND mcode in ('90935','90937','90945','90947')" +
            " AND begin_dt < '" + dischDt + "'" +
            " ORDER BY begin_dt desc", conn_mindU);
            rsm = sqlm.ExecuteReader();
            if (rsm.Read()) dialDt = function.trimTime(rsm[0].ToString());
            else dialDt = "None";
            rsm.Close();
            Response.Write("<tr valign=center><td><b>Events Prior to Discharge:</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Stroke:</td><td>?</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Dialysis:</td><td>?</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Ventilator Support:</td><td>?</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Reintubated:</td><td>?</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Permanent Pacemaker:</td><td>?</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><b>Components of ISHLT primary graft dysfunction (PGD) grade:</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>PaO2 at 72 Hours:</td><td>" + getLab72(MRN,patientId,icuRtnDt,"PO2,VPO2","97",conn_mindU,conn_mindH,conn_max1).Replace("1/1/1900: ","") + "</td><td><a target=_blank href=" + mscapej + "lab/labList.jsp&personMRN=" + MRN + "&hospCode=U>Labs/Mscape</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>FiO2 at 72 Hours:</td><td>" + getLab72(MRN,patientId,icuRtnDt,"FIO2","0",conn_mindU,conn_mindH,conn_max1).Replace("1/1/1900: ","") + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>ECMO at 72 Hours:</td><td>");
            // get ECMO Flow
            sql1 = new SqlCommand("SELECT EventDt,EventVal" +
            " FROM LungTiediEvent" +
            " WHERE PatientID = " + patientId +
            " AND Event = 'Flow'" +
            " AND EventDt between '" + icuRtnDt + "' and '" + Convert.ToDateTime(icuRtnDt).AddHours(72) + "'" +
            " ORDER BY EventDt desc", conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read()) Response.Write(rs1[0]+": "+rs1[1]);
            else Response.Write("None");
            rs1.Close();
            Response.Write("</td><td>Orca</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Inhaled NO at 72 Hours:</td><td>");
            // get Nitric Oxide
            sql1 = new SqlCommand("SELECT EventDt,EventVal" +
            " FROM LungTiediEvent" +
            " WHERE PatientID = " + patientId +
            " AND Event = 'Nitric Oxide3'" +
            " AND EventDt between '" + icuRtnDt + "' and '" + Convert.ToDateTime(icuRtnDt).AddHours(72) + "'" +
            " ORDER BY EventDt desc", conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read()) Response.Write(rs1[0]+": "+rs1[1]);
            else Response.Write("None");
            rs1.Close();
            Response.Write("</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Airway Dehiscence:</td><td>?</td><td>RN Complete</td></tr>\n" +
            "<tr valign=center><td colspan=3><hr></td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Did patient have any acute rejection episodes between transplant and discharge:</td><td>?</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Immunosuppressive Medications</td></tr>\n" +
            "<tr><td><li>Steroids" +	    
            "<br>"+nbsp5+"Check Induction - 3 days" +
            "<br>"+nbsp5+"Check Maintenance" +
            "<p/><li>Simulect" +
            "<br>"+nbsp5+"Check Induction - 2 days" +
            "<p/><li>Drugs Primarily for Maintenance" +
            "<br>"+nbsp5+"Generic MMF - check Maintenance" +
            "<br>"+nbsp5+"Generic Tacrolimus - check Maintenance" +
            "<p/><li>Other Drugs" +
            "<br>"+nbsp5+"Cyclosporine - Check Induction - 1 day</td></tr>\n" +
            "<tr valign=top><td colspan=2><table width=100% border=1 cellpadding=1 cellspacing=0 style='font:8pt Arial'>\n" +
            "<tr style='font-weight:bold;color:purple'><td>Medication</td><td>Started</td><td>Ind.</td><td>Days</td><td>Maint</td><td>AR</td></tr>\n");
            
            // get immunosup meds
            begDt = Convert.ToDateTime(txDt).AddMonths(-1);
            endDt = Convert.ToDateTime(txDt).AddMonths(1);
            
            sql1 = new SqlCommand("SELECT * FROM immunosup" +
            " WHERE PatientID = " + patientId +
            " AND StartDate between '" + begDt + "' and '" + endDt + "'" +
            " ORDER BY Immuno,StartDate",conn_max1);
            rs1 = sql1.ExecuteReader();
            while (rs1.Read())
            {
                Response.Write("<tr valign=center><td>" + rs1["Immuno"].ToString() + "</td><td>" + function.trim12AM(rs1["StartDate"].ToString()) + "</td>");
                if (boolToYN(rs1["Induction"].ToString()) == "Yes") Response.Write("<td>No</td>");
                else Response.Write("<td>Yes</td>");
                Response.Write("<td>" + rs1["Frequency"].ToString() + "</td><td>" + boolToYN(rs1["Maint"].ToString()) + "</td><td>" + boolToYN(rs1["AR"].ToString()) + "</td></tr>\n");            
            }
            rs1.Close();
            rs.Close();
            Response.Write("</table></td><td><a target=_blank href=default.aspx?tab=med&MRN="+MRN+"&page=vbs/lung/patient/medication.asp&ID="+patientId+">Medications/Tx</a></td></tr>\n" +
            "</table></body></html>");
            conn_max.Close();
            conn_max1.Close();
            conn_max2.Close();
            conn_mindU.Close();
            conn_mindH.Close();
        }

        // getLabPreOR
        protected string getLabPreOR(String MRN, String ID, String orDt, String mcode, String labnum, SqlConnection conn_mindU, SqlConnection conn_mindH, SqlConnection conn_max)
        {
            if (orDt.Length == 0) return "";
            String mySql,resultu="",resulth="",resulte="",result="";
            DateTime labuDt=Convert.ToDateTime("1/1/1900"),labhDt=labuDt,labeDt=labuDt;

            mySql = "SELECT DISTINCT b.collect_dttm,r.result,t.lab_result_txt" +
            " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r left join lab_result_txt t" +
            " ON r.pat_no = t.pat_no" +
            " AND r.lab_result_seq = t.lab_result_seq" +
            " AND t.lab_result_txt_order = 0" +
            " AND t.note_no = 0" +            
            ",mcode m" +
            " WHERE i1.id = '" + MRN + "'" +
            " AND i1.ent_id = i2.ent_id" +
            " AND i2.id = b.pat_no" +
            " AND b.collect_dttm < '" + orDt + "'" +
            " AND b.result_status = 'F'" +
            " AND b.pat_no = r.pat_no" +
            " AND b.lab_batt_seq = r.lab_batt_seq" +
            " AND r.test_mcode_seq = m.mcode_seq" +
            " AND m.mcode in ('" + mcode.Replace(",","','") + "')" +
            " ORDER BY b.collect_dttm desc";
            SqlCommand sqlm = new SqlCommand(mySql, conn_mindU);
            SqlDataReader rsm = sqlm.ExecuteReader();
            if (rsm.Read())
            {
                labuDt = (DateTime)rsm[0];
                if (rsm[1].ToString().Length > 0) resultu = rsm[1].ToString();
                else resultu = rsm[2].ToString();
            }
            rsm.Close();            
            sqlm = new SqlCommand(mySql, conn_mindH);
            rsm = sqlm.ExecuteReader();
            if (rsm.Read())
            {
                labhDt = (DateTime)rsm[0];
                if (rsm[1].ToString().Length > 0) resulth = rsm[1].ToString();
                else resulth = rsm[2].ToString();
            }
            rsm.Close();
            SqlCommand sql = new SqlCommand("SELECT DISTINCT LabDate,LabValue" +
            " FROM LabValues" +
            " WHERE PatientID = " + ID +
            " AND LabNum in (" + labnum + ")" +
            " AND Len(LabValue) > 0" +
            " AND LabDate < '" + orDt + "'" +
            " ORDER BY LabDate desc", conn_max);
            SqlDataReader rs = sql.ExecuteReader();
            if (rs.Read())
            {
                labeDt = (DateTime)rs[0];
                resulte = rs[1].ToString();
            }
            rs.Close();
            
            if (labuDt > labhDt && labuDt > labeDt) result = labuDt+": "+resultu;
            else if (labhDt > labuDt && labhDt > labeDt) result = labhDt+": "+resulth;
            else result = function.trim12AM(labeDt.ToString())+": "+resulte;
            return result;
        }
        
        // getLab72
        protected string getLab72(String MRN, String ID, String icuRtnDt, String mcode, String labnum, SqlConnection conn_mindU, SqlConnection conn_mindH, SqlConnection conn_max)
        {
            String mySql,resultu="",resulth="",resulte="",result="";
            DateTime postIcuRtn = Convert.ToDateTime(icuRtnDt).AddHours(72),labuDt=Convert.ToDateTime("1/1/1900"),labhDt=labuDt,labeDt=labuDt;
            
            mySql = "SELECT DISTINCT b.collect_dttm,r.result,t.lab_result_txt" +
            " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r left join lab_result_txt t" +
            " ON r.pat_no = t.pat_no" +
            " AND r.lab_result_seq = t.lab_result_seq" +
            " AND t.lab_result_txt_order = 0" +
            " AND t.note_no = 0" +            
            ",mcode m" +
            " WHERE i1.id = '" + MRN + "'" +
            " AND i1.ent_id = i2.ent_id" +
            " AND i2.id = b.pat_no" +
            " AND b.collect_dttm between '" + icuRtnDt + "' and '" + postIcuRtn + "'" +
            " AND b.result_status = 'F'" +
            " AND b.pat_no = r.pat_no" +
            " AND b.lab_batt_seq = r.lab_batt_seq" +
            " AND r.test_mcode_seq = m.mcode_seq" +
            " AND m.mcode in ('" + mcode.Replace(",","','") + "')" +
            " ORDER BY b.collect_dttm desc";
            SqlCommand sqlm = new SqlCommand(mySql, conn_mindU);
            SqlDataReader rsm = sqlm.ExecuteReader();
            if (rsm.Read())
            {
                labuDt = (DateTime)rsm[0];
                if (rsm[1].ToString().Length > 0) resultu = rsm[1].ToString();
                else resultu = rsm[2].ToString();
            }
            rsm.Close();            
            sqlm = new SqlCommand(mySql, conn_mindH);
            rsm = sqlm.ExecuteReader();
            if (rsm.Read())
            {
                labhDt = (DateTime)rsm[0];
                if (rsm[1].ToString().Length > 0) resulth = rsm[1].ToString();
                else resulth = rsm[2].ToString();
            }
            rsm.Close();
            SqlCommand sql = new SqlCommand("SELECT DISTINCT LabDate,LabValue" +
            " FROM LabValues" +
            " WHERE PatientID = " + ID +
            " AND LabNum in (" + labnum + ")" +
            " AND Len(LabValue) > 0" +
            " AND LabDate between '" + icuRtnDt + "' and '" + postIcuRtn + "'" +
            " ORDER BY LabDate desc", conn_max);
            SqlDataReader rs = sql.ExecuteReader();
            if (rs.Read())
            {
                labeDt = (DateTime)rs[0];
                resulte = rs[1].ToString();
            }
            rs.Close();
            
            if (labuDt > labhDt && labuDt > labeDt) result = labuDt+": "+resultu;
            else if (labhDt > labuDt && labhDt > labeDt) result = labhDt+": "+resulth;
            else result = function.trim12AM(labeDt.ToString())+": "+resulte;
            return result;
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