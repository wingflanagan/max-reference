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
    public partial class unosTiediTRR : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String MRN=Request["MRN"],patientId=Request["ID"],referralId=Request["Referral"],txId=Request["Tx"],app=Request["app"],organ,organ1,mySql,ssn,tPreTxClinical,insulin="",txDt,diagnosis,HadHCC="",medCondition="";
            String lifeSupport="",phyCapacity,prevAbdSurg,firstDialysis="",donorId="",donorType="",lastSeenDt="1/1/1900",lastSeenSrc="",dischargeDt="",primPayor="",labDt="",malignancy;
            String status, patientStatus, pregnancies = "", dialysisType, graftLocation = "", functionalStatus = "", graftPlacement = "", LtotalColdIschemia = "", KtotalColdIschemia = "", totalIschemia = "", proc = "",immuno = "";
            String htm,conn_maxStr=(String)Session["conn_max"],mscapej="https://"+Session["msc"]+".mcis.washington.edu/mindscape/java/mscape.htm?page=",max1Url=(String)Session["max1Url"],nbsp5="&nbsp;&nbsp;&nbsp;&nbsp;&nbsp";
            bool ssnAccess=function.GetEmployeeFlag("SSNAccess",(String)Session["user_id"],app,conn_maxStr);
            DateTime begDt = DateTime.Now, endDt = DateTime.Now;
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

           


            // get workup info
            sql = new SqlCommand("SELECT Status,Organ FROM Workup" + app + " WHERE ReferralID = " + referralId,conn_max);
            rs = sql.ExecuteReader();
            rs.Read();
            if (rs[0].ToString() == "Died") status = "Dead";
            else status = "Living";
           
            organ = rs[1].ToString();
            rs.Close();
            
            if (organ.IndexOf("Kidney") > -1)
            {
                if (organ.IndexOf("Pancreas") > -1) organ = "Kidney/Pancreas";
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
            else if (organ == "Pancreas")
            {
                tPreTxClinical = "PreTxKPClinical";

            }
            else
            {
                Response.Write("There's no " + organ + " Tiedi TRR form reference.");
                return;
            }
            organ1 = organ.Substring(0,1);
            
            // get demog and post-tx info
            sql = new SqlCommand("SELECT d.*,t.*,a.FullName,a.NPI" +
            " FROM PatientDemographic d," +
            " Workup" + app + " w," + app + "Transplants t left join " + app + "Attendings a on t.Surgeon1ID = a.UPIN" +
            " WHERE d.PatientID = " + patientId +
            " AND d.PatientID = w.PatientID" +
            " AND w.ReferralID = " + referralId +
            " AND w.ReferralID = t.ReferralID",conn_max);
            rs = sql.ExecuteReader();
            rs.Read();
            patientStatus = rs["PatientStatus"].ToString();
            txDt = function.trimTime(rs["TxDate"].ToString());
            
            ssn = rs["SSN"].ToString();
            if (!ssnAccess & ssn.Length > 8) ssn = "###-##-" + ssn.Substring(ssn.Length - 4);

            //Proc
            if (organ == "Kidney") proc = rs["KidneyType"].ToString();
            else if (organ == "Kidney/Pancreas") proc = "Kidney: " + rs["KidneyType"].ToString() + "<br>Pancreas: " + rs["PancreasType"].ToString();
            else if (organ == "Pancreas") proc = rs["PancreasType"].ToString();
            else if (organ == "Liver") proc = rs["LiverType"].ToString() + "<br>" + rs["LiverPartialType"].ToString();
            else if (organ == "Intestine") proc = rs["IntestineType"].ToString();

            
            // get pre-tx info
            sql1 = new SqlCommand("SELECT * FROM PreTx" + app + "Clinical WHERE ReferralID = " + referralId,conn_max1);
            rs1 = sql1.ExecuteReader();
            rs1.Read();
            malignancy = rs1["Malignancy"].ToString();
            phyCapacity = rs1["PhyCapacity"].ToString();
            prevAbdSurg = rs1["PrevAbdSurg"].ToString();
            rs1.Close();
            sql1 = new SqlCommand("SELECT * FROM " + tPreTxClinical + " WHERE ReferralID = " + referralId,conn_max1);
            rs1 = sql1.ExecuteReader();
            rs1.Read();
            if (organ.IndexOf("Kidney") > -1)
            {
                firstDialysis = function.trim12AM(rs1["FirstDialysis"].ToString());
                pregnancies = rs1["Pregnancies"].ToString();
            }
            if (organ == "Kidney") diagnosis = rs1["KPrimDx"].ToString();
            else if (organ == "Kidney/Pancreas")
            {
                diagnosis = "Kidney: " + rs1["KPrimDx"].ToString() + "<br>Pancreas: " + rs1["PPrimDx"].ToString();
                insulin = rs1["Insulin"].ToString();
            }
            else if (organ == "Pancreas")
            {
                diagnosis =  rs1["PPrimDx"].ToString();
                insulin = rs1["Insulin"].ToString();
                firstDialysis = function.trim12AM(rs1["FirstDialysis"].ToString());
                pregnancies = rs1["Pregnancies"].ToString();
            }
            else
            {
                diagnosis = rs1["PrimDx"].ToString();
                if ((rs1["PrimDx"].ToString().IndexOf("4400") > -1) || (rs1["PrimDx"].ToString().IndexOf("4401") > -1) || (rs1["PrimDx"].ToString().IndexOf("4403") > -1) || (rs1["SecDx"].ToString().IndexOf("4400") > -1) || (rs1["SecDx"].ToString().IndexOf("4401") > -1) || (rs1["SecDx"].ToString().IndexOf("4403") > -1)) HadHCC = "Yes";
                else HadHCC = "No";
            }
            rs1.Close();
            
            sql1 = new SqlCommand("SELECT LivingUnosId=" + organ1 + "LivingUNOSID,CadaverUnosId=" + organ1 + "CadaverUNOSID" +
            " FROM Tx" + organ1 + "Clinical" +
            " WHERE TxId = " + txId,conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read())
            {
            	if (rs1["LivingUnosId"].ToString().Length > 0)
            	{
            	    donorId = rs1["LivingUnosId"].ToString();
            	    donorType = "Living";
            	}
            	else if (rs1["CadaverUnosId"].ToString().Length > 0)
            	{
            	    donorId = rs1["CadaverUnosId"].ToString();
            	    donorType = "Deceased";
            	}
            }
            rs1.Close();

            // get last seen date
            if (rs["DeathDate"].ToString().Length > 0)
            {
                lastSeenDt = function.trim12AM(rs["DeathDate"].ToString());
                lastSeenSrc = "<a target=_blank href="+app+"/default.aspx?tab=demog&MRN="+MRN+"&page=vbs/"+app+"/patient/demographic.asp&ID="+patientId+">Demographics/Detail</a>";
            }
            else
            {
                sql1 = new SqlCommand("SELECT AdmitDate FROM InPatients WHERE PatientID = " + patientId + " ORDER BY AdmitDate desc",conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read())
                {
                    lastSeenDt = function.trim12AM(rs1[0].ToString());
                    lastSeenSrc = "<a target=_blank href="+app+"/default.aspx?tab=vis&MRN="+MRN+"&page=vbs/"+app+"/inPatient/hospitalization.asp&ID="+patientId+">Visits/Inpatient</a>";
                }
                rs1.Close();
                sql1 = new SqlCommand("SELECT VisitDate FROM FUVisits WHERE PatientID = " + patientId + " ORDER BY VisitDate desc",conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read() && (DateTime)rs1[0] > Convert.ToDateTime(lastSeenDt))
                {
                    lastSeenDt = function.trim12AM(rs1[0].ToString());
                    lastSeenSrc = "<a target=_blank href="+app+"/default.aspx?tab=vis&MRN="+MRN+"&page=vbs/"+app+"/follow-up/followup.asp&ID="+patientId+">Visits/Follow-up</a>";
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
            // get Discharge date 
            sql1 = new SqlCommand("SELECT i.AdmitDate, i.DischargeDate FROM InPatients i left join Transplants d on i.PatientID = d.PatientID" +
            " WHERE i.PatientID = " + patientId +
            " AND i.AdmitDate = '" + rs["AdmitDate"] + "'",conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read())
            {
                if (rs1["DischargeDate"].ToString().Length > 0) dischargeDt = function.trimTime(rs1["DischargeDate"].ToString());
                             
            }
            
            rs1.Close();
            
            // get primary payor
            sql1 = new SqlCommand("SELECT Type FROM Insurance WHERE PatientID = " + patientId + " AND OrderNum = 1 AND Inactive = 0 ORDER BY InsID desc", conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read()) primPayor = rs1[0].ToString();
            rs1.Close();
            
            
            
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX UNOS Tiedi TRR</title></head>\n" +
            "<table width=100% border=0 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr><td colspan=2 style='font:12pt Arial'><b>" + organ + " Transplant Recipient Registration (TRR)</td><td><input type=button value=Print onclick='window.print();'></input></td></tr>\n" +
            "<tr valign=center><td colspan=3 style='font:11pt Arial'>Use this screen as a reference for completing the UNOS Tiedi TRR form in <a href=https://portal.unos.org target=_blank>UNet</a>.</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Recipient Information</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td colspan=3><table width=100% border=0 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=center><td width=20%><font color=purple><b>Name:</td><td width=25%>" + rs["LastName"].ToString() + ", " + rs["FirstName"].ToString() + " " + rs["MiddleName"].ToString() + "</td>" +
            "<td width=15%><font color=purple><b>DOB:</td><td width=20%>" + function.trim12AM(rs["DOB"].ToString()) + "</td><td width=20%><a target=_blank href="+app+"/default.aspx?tab=demog&MRN="+MRN+"&page=vbs/"+app+"/patient/demographic.asp&ID="+patientId+">Demographics/Detail</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>SSN:</td><td>" + ssn + "</td><td><font color=purple><b>Gender:</td><td>" + rs["Gender"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td colspan=2></td><td><font color=purple><b>Tx Date:</td><td>" + txDt + "</td><td><a target=_blank href="+app+"/default.aspx?tab=tx&MRN="+MRN+"&page=vbs/"+app+"/transplant/logistic.asp&Referral="+referralId+"&ID="+patientId+"&Tx="+txId+">Transplant/Logistic Data</a></td></tr></table></td></tr>\n" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td width=45%><font color=purple><b>State of Permanent Residence:</td><td width=35%>" + rs["State"].ToString() + "</td><td width=20%><a target=_blank href="+app+"/default.aspx?tab=demog&MRN="+MRN+"&page=vbs/"+app+"/patient/demographic.asp&ID="+patientId+">Demographics/Detail</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Permanent Zip:</td><td>" + rs["Zip"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Provider Information</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Surgeon Name:</td><td>" + rs["FullName"].ToString() + "</td><td><a target=_blank href="+app+"/default.aspx?tab=tx&MRN="+MRN+"&page=vbs/"+app+"/transplant/logistic.asp&Referral="+referralId+"&ID="+patientId+"&Tx="+txId+">Transplant/Logistic Data</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>NPI#:</td><td>" + rs["NPI"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Donor Information</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>UNOS Donor ID #:</td><td>" + donorId + "</td><td><a target=_blank href="+app+"/default.aspx?tab=tx&MRN="+MRN+"&page=vbs/"+app+"/transplant/donor.asp&Referral="+referralId+"&ID="+patientId+"&Tx="+txId+">Transplant/Donor Data</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Donor Type:</td><td>" + donorType + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Patient Status</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Primary Diagnosis:</td><td>" + diagnosis + "</td><td><a target=_blank href="+app+"/default.aspx?tab=pretx&MRN="+MRN+"&page=vbs/"+app+"/pre-tx/currentMed.asp&Referral="+referralId+"&ID="+patientId+">Pre-Tx/Medical History</a></td></tr>\n" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");

            if ((organ == "Liver")  || (organ == "Intestine"))
            {
                Response.Write("<tr valign=center><td><font color=purple><b>Date: Last Seen, Retransplanted or Death</td><td>" + lastSeenDt.Replace("1/1/1900","") + "</td><td>" + lastSeenSrc + "</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Patient Status:</td><td>" + status + "</td><td><a target=_blank href="+app+"/default.aspx?tab=demog&MRN="+MRN+"&page=vbs/"+app+"/patient/demographic.asp&ID="+patientId+">Demographics/Detail</a>");
                }
            else
            {
                Response.Write("<tr valign=center><td><font color=purple><b>Date: Last Seen, Retransplanted or Death</td><td>" + lastSeenDt.Replace("1/1/1900", "") + "</td><td>" + lastSeenSrc + "</td></tr><tr><td>&nbsp</td></tr>\n");
                
               
                sql1 = new SqlCommand("SELECT w.Organ,t.TxDate" +
                " FROM Workup" + app + " w," + app + "Transplants t" +
                " WHERE w.PatientID = " + patientId +
                " AND w.ReferralID = t.ReferralID" +
                " AND t.TxDate < '" + txDt + "'" +
                " ORDER BY t.TxDate desc",conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read()) Response.Write("<tr valign=center><td><font color=purple><b>Patient Status:</td><td>Retransplanted</td><td><a target=_blank href=" + app + "/default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/" + app + "/patient/demographic.asp&ID=" + patientId + ">Demographics/Detail</a></td></tr>\n<tr valign=center><td colspan=3><hr noshade size=1></td></tr><tr valign=center><td><font color=purple><b>Retransplanted organ:</td><td>" + rs1["Organ"] + "</td><td></td></tr>");
                else Response.Write("<tr valign=center><td><font color=purple><b>Patient Status:</td><td>" + status + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=demog&MRN=" + MRN + "&page=vbs/" + app + "/patient/demographic.asp&ID=" + patientId + ">Demographics/Detail</a>");
                
                rs1.Close();
            }
            if (rs["CauseDeath"].ToString().Length > 0)
            {
                Response.Write("</td></tr><tr><td>&nbsp</td></tr>\n<tr valign=center><td><font color=purple><b>Primary Cause of Death:</td><td>" + rs["CauseDeath"]);
                if (rs["DeathSpec"].ToString().Length > 0) Response.Write(", " + rs["DeathSpec"]);
                Response.Write("</td><td>''");
            }
            Response.Write("</td></tr>\n<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
            "<tr valign=center><td colspan=3><b>Transplant Hospitalization:</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Date of Admission to Tx Center:</td><td>" + function.trim12AM(rs["AdmitDate"].ToString()) + "</td><td><a target=_blank href="+app+"/default.aspx?tab=tx&MRN="+MRN+"&page=vbs/"+app+"/transplant/logistic.asp&Referral="+referralId+"&ID="+patientId+"&Tx="+txId+">Transplant/Logistic Data</a></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Date of Discharge from Tx Center:</td><td>" + dischargeDt + "</td><td>&nbsp</td></tr><tr><td>&nbsp</td></tr>\n");
             Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Clinical Information : PRETRANSPLANT</td></tr><tr><td>&nbsp</td></tr>\n");


             sql1 = new SqlCommand("SELECT FunctionalStatus, MedCondition FROM Transplants WHERE TxID = " + txId, conn_max1);
             rs1 = sql1.ExecuteReader();
             if (rs1.Read())
             {
                 functionalStatus = rs1["functionalStatus"].ToString();
                 medCondition = rs1["MedCondition"].ToString();
             }
             rs1.Close();

            if ((organ == "Liver")  )
            {
                sql1 = new SqlCommand("SELECT Ventilator FROM TxLClinical WHERE TxID = " + txId, conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read()) lifeSupport = rs1[0].ToString();
                rs1.Close();
            
                Response.Write("<tr valign=center><td><font color=purple><b>Medical Condition at time of transplant:</td><td>" + medCondition + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Logistic Data</a></td></tr>\n" +
                "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Patient on Life Support:</td><td>" + lifeSupport + "</td><td>''</td></tr>\n" +
                "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" );
            }

            if ( (organ == "Intestine"))
            {
                sql1 = new SqlCommand("SELECT Ventilator FROM TxIClinical WHERE TxID = " + txId, conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read()) lifeSupport = rs1[0].ToString();
                rs1.Close();
            
                Response.Write("<tr valign=center><td><font color=purple><b>Medical Condition at time of transplant:</td><td>" + medCondition + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Logistic Data</a></td></tr>\n" +
                "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Patient on Life Support:</td><td>" + lifeSupport + "</td><td>''</td></tr>\n" +
                "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
            }
            
            

            Response.Write("<tr valign=center><td><font color=purple><b>Functional Status:</td><td>" + functionalStatus + "</td><td>''</td></tr>\n" +
                "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Working for income:</td><td>" + rs["Working"].ToString());
            
                 if (rs["EmploymentStatus"].ToString().Length > 0) Response.Write(", " + rs["EmploymentStatus"].ToString());
                   
                    Response.Write("</td><td><a target=_blank href="+app+"/default.aspx?tab=demog&MRN="+MRN+"&page=vbs/"+app+"/patient/demographic.asp&ID="+patientId+">Demographics/Detail</a></td></tr>\n" +
                    "<tr valign=center><td colspan=3><b>Source of Payment:</td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td>" + nbsp5 + "<font color=purple><b>Primary:</td><td>" + primPayor + "</td><td><a target=_blank href="+app+"/default.aspx?tab=insur&MRN="+MRN+"&page=vbs/"+app+"/patient/insurance1.asp&ID="+patientId+">Insurance/Primary</a></td></tr><tr><td>&nbsp</td></tr>\n" );
                                    
                Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Height:</td><td>" + rs["TxHeight"].ToString() + " cm</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Logistic Data</a></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Weight:</td><td>" + rs["TxWeight"].ToString() + " kg</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>BMI:</td><td>");

                if (rs["TxHeight"].ToString().Length > 0 && rs["TxWeight"].ToString().Length > 0)
                {
                    bmi = Math.Round(Convert.ToDouble(rs["TxWeight"]) / Convert.ToDouble(rs["TxHeight"]) / Convert.ToDouble(rs["TxHeight"]) * 10000, 1);
                    Response.Write(bmi + " kg/m<sup>2</sup></td><td>''");
                }
            

            // get previous transplants
            htm = "";
            sql1 = new SqlCommand("SELECT w.Organ,t.TxDate" +
            " FROM Workup" + app + " w," + app + "Transplants t" +
            " WHERE w.PatientID = " + patientId +
            " AND w.ReferralID = t.ReferralID" +
            " AND t.TxDate < '" + txDt + "'" +
            " ORDER BY t.TxDate desc",conn_max1);
            rs1 = sql1.ExecuteReader();
            if (!rs1.HasRows) htm = "None";
            else
            {
                while (rs1.Read()) htm = htm + rs1["Organ"].ToString() + nbsp5 + function.trim12AM(rs1["TxDate"].ToString()) + "<br>\n";
            }
            rs1.Close();
            
            // get pre-tx info
            sql1 = new SqlCommand("SELECT * FROM PreTx" + app + "Clinical WHERE ReferralID = " + referralId,conn_max1);
            rs1 = sql1.ExecuteReader();
            rs1.Read();
            dialysisType = rs1["DialysisType"].ToString();
            
            rs1.Close();
            Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr><tr valign=center><td><font color=purple><b>Previous Transplants:</td><td>"+htm+"</td><td><a target=_blank href="+app+"/default.aspx?tab=tx&MRN="+MRN+"&page=vbs/"+app+"/transplant/transplant.asp&ID="+patientId+">Transplant/Transplant Dates</a></td></tr>\n");
            
            if (organ.IndexOf("Kidney") > -1)
            {
                Response.Write("<tr><td>&nbsp</td></tr><tr valign=center><td><font color=purple><b>Pretransplant Dialysis:</td><td>" + dialysisType + nbsp5 + firstDialysis + "</td><td><a target=_blank href="+app+"/default.aspx?tab=pretx&MRN="+MRN+"&page=vbs/"+app+"/pre-tx/currentMed.asp&Referral="+referralId+"&ID="+patientId+">Pre-Tx/Medical History</a></td></tr><tr><td>&nbsp</td></tr>\n");
                if (organ == "Kidney/Pancreas") Response.Write("<tr valign=center><td><font color=purple><b>Average Daily Insulin Units:</td><td>" + insulin + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n");
                if (organ == "Pancreas") Response.Write("<tr valign=center><td><font color=purple><b>Average Daily Insulin Units:</td><td>" + insulin + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Serum Creatinine at Time of Tx:</td><td>");
                
                // get creatinine result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'CRE'" +
                " AND l.result > -1" +
                " AND convert(date,l.collect_dttm) >= '" + rs["AdmitDate"] + "'" +
                " AND convert(date,l.collect_dttm) <= '" + txDt + "'" +
                " ORDER BY l.collect_dttm",conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (!rsm.HasRows)
                {
            	    sql1 = new SqlCommand("SELECT LabValue,LabDate" +
            	    " FROM LabValues" +
            	    " WHERE PatientID = " + patientId +
            	    " AND LabNum = 7" +
                    " AND LabDate between '" + rs["AdmitDate"] + " 00:00:00' and '" + txDt + " 23:59:59'" +
            	    " ORDER BY LabDate",conn_max1);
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
                Response.Write("</td><td><a target=_blank href=labs.aspx?process=1&action=FromTo&labBegDt="+txDt+"&labEndDt="+txDt+"&MRN="+MRN+"&ID="+patientId+"&app="+app+">Labs/Tx</a></td></tr>\n");
            }
            if (organ == "Pancreas")
            {
                Response.Write("<tr><td>&nbsp</td></tr><tr valign=center><td><font color=purple><b>Pretransplant Dialysis:</td><td>" + dialysisType + nbsp5 + firstDialysis + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/currentMed.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Medical History</a></td></tr><tr><td>&nbsp</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Average Daily Insulin Units:</td><td>" + insulin + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Serum Creatinine at Time of Tx:</td><td>");

                // get creatinine result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'CRE'" +
                " AND l.result > -1" +
                " AND convert(date,l.collect_dttm) >= '" + rs["AdmitDate"] + "'" +
                " AND convert(date,l.collect_dttm) <= '" + txDt + "'" +
                " ORDER BY l.collect_dttm", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (!rsm.HasRows)
                {
                    sql1 = new SqlCommand("SELECT LabValue,LabDate" +
                    " FROM LabValues" +
                    " WHERE PatientID = " + patientId +
                    " AND LabNum = 7" +
                    " AND LabDate between '" + rs["AdmitDate"] + " 00:00:00' and '" + txDt + " 23:59:59'" +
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
            sql1 = new SqlCommand("SELECT * FROM IDClinical WHERE PatientID = " + patientId,conn_max1);
            rs1 = sql1.ExecuteReader();
            if (rs1.Read())
            {
                Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Viral Detection:</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>HIV Serostatus:</td><td>" + rs1["HIVScreening"].ToString() + "</td><td><a target=_blank href="+app+"/default.aspx?tab=infp&MRN="+MRN+"&page=vbs/"+app+"/ID/InfectiousDisease.asp&ID="+patientId+">Infectious Disease/Assessment</a></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>CMV Antibody:</td><td>" + rs1["CMVAb"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>HBV Surface Antibody:</td><td>" + rs1["HBsAb"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>HBV Core Antibody:</td><td>" + rs1["HBcAb"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>HBV Surface Antigen:</td><td>" + rs1["HBsAg"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>HCV Serostatus:</td><td>" + rs1["HCAb"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td>" + nbsp5 + "<font color=purple>EBV Serostatus:</td><td>" + rs1["EBVIgG"].ToString() + "</td><td>''</td></tr>\n");
            }
            rs1.Close();
            Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");

            if (organ == "Intestine")
            {
                Response.Write("<tr valign=center><td><font color=purple><b>Total Bilirubin:</td><td>");

                // get creatinine result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'BIL'" +
                " AND l.result > -1" +
                " AND convert(date,l.collect_dttm) = '" + txDt + "'" +
                " ORDER BY l.collect_dttm", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (!rsm.HasRows)
                {
                    sql1 = new SqlCommand("SELECT LabValue,LabDate" +
                    " FROM LabValues" +
                    " WHERE PatientID = " + patientId +
                    " AND LabNum = 22" +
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

                Response.Write("<tr valign=center><td><font color=purple><b>Serum Albumin:</td><td>");

                // get creatinine result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'ALB'" +
                " AND l.result > -1" +
                " AND convert(date,l.collect_dttm) >= '" + rs["AdmitDate"] + "'" +
                " AND convert(date,l.collect_dttm) <= '" + txDt + "'" +
                " ORDER BY l.collect_dttm", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (!rsm.HasRows)
                {
                    sql1 = new SqlCommand("SELECT LabValue,LabDate" +
                    " FROM LabValues" +
                    " WHERE PatientID = " + patientId +
                    " AND LabNum = 27" +
                    " AND LabDate between '" + rs["AdmitDate"] + " 00:00:00' and '" + txDt + " 23:59:59'" +
                    " ORDER BY LabDate", conn_max1);
                    rs1 = sql1.ExecuteReader();
                    if (!rs1.HasRows) Response.Write("None");
                    else
                    {
                        while (rs1.Read()) Response.Write(rs1["LabValue"] + " g/dl" + nbsp5 + rs1["LabDate"] + "<br>\n");
                    }
                    rs1.Close();
                }
                else
                {
                    while (rsm.Read()) Response.Write(rsm["result"] + " g/dl" + nbsp5 + rsm["collect_dttm"] + "<br>\n");
                }
                rsm.Close();
                Response.Write("</td><td>''</td></tr>\n");

                Response.Write("<tr valign=center><td><font color=purple><b>Serum Creatinine:</td><td>");

                // get creatinine result
                sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND l.test_mcode = 'CRE'" +
                " AND l.result > -1" +
                " AND convert(date,l.collect_dttm) >= '" + rs["AdmitDate"] + "'" +
                " AND convert(date,l.collect_dttm) <= '" + txDt + "'" +
                " ORDER BY l.collect_dttm", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (!rsm.HasRows)
                {
                    sql1 = new SqlCommand("SELECT LabValue,LabDate" +
                    " FROM LabValues" +
                    " WHERE PatientID = " + patientId +
                    " AND LabNum = 7" +
                    " AND LabDate between '" + rs["AdmitDate"] + " 00:00:00' and '" + txDt + " 23:59:59'" +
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
                Response.Write("</td><td>''</td></tr>\n");
            }            

            if (organ == "Liver")
            {
                Response.Write("<tr valign=center><td><font color=purple><b>Has the recipient ever had a diagnosis of HCC:</td><td>" + HadHCC + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/currentMed.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Medical History</a></td></tr>\n" +
                "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
            }
            
            if (organ.IndexOf("Kidney") > -1)
            {
                Response.Write("<tr valign=center><td><font color=purple><b>Previous Pregnancies:</td><td>" + pregnancies + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=pretx&MRN=" + MRN + "&page=vbs/" + app + "/pre-tx/currentMed.asp&Referral=" + referralId + "&ID=" + patientId + ">Pre-Tx/Medical History</a></td></tr>\n" +
                "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Malignancies between listing and transplant:</td><td>" + rs["MalignancyListTx"].ToString() + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Logistic Data</a></td></tr>\n");
               
            }
            if (organ == "Pancreas")
            {
                Response.Write("<tr valign=center><td><font color=purple><b>Malignancies between listing and transplant:</td><td>" + rs["MalignancyListTx"].ToString() + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Logistic Data</a></td></tr>\n");

            }
            else if (organ == "Liver")
            {
            	//Response.Write("<tr valign=center><td><font color=purple><b>Pretransplant Lab Date:</td><td>");
                sqlm = new SqlCommand("SELECT l.collect_dttm" +
                " FROM pat_id i1,pat_id i2,lab_batt l" +
                " WHERE i1.id = '" + MRN + "'" +
                " AND i1.ent_id = i2.ent_id" +
                " AND i2.id = l.pat_no" +
                " AND convert(date,l.collect_dttm) <= '" + txDt + "'" +
                " ORDER BY l.collect_dttm desc",conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read()) labDt = function.trimTime(rsm["collect_dttm"].ToString());
                rsm.Close();
                
            	sql1 = new SqlCommand("SELECT LabDate" +
            	" FROM LabValues" +
            	" WHERE PatientID = " + patientId +
            	" AND LabDate <= '" + txDt + "'" +
            	" ORDER BY LabDate desc",conn_max1);
            	rs1 = sql1.ExecuteReader();
            	if (rs1.Read() && (DateTime)rs1["LabDate"] > Convert.ToDateTime(labDt)) labDt = function.trimTime(rs1["LabDate"].ToString());
            	rs1.Close();
            	
            	
            	if (labDt.Length > 0)
            	{
                    sqlm = new SqlCommand("SELECT l.result,l.collect_dttm" +
                    " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                    " WHERE i1.id = '" + MRN + "'" +
                    " AND i1.ent_id = i2.ent_id" +
                    " AND i2.id = l.pat_no" +
                    " AND l.test_mcode = 'ALT'" +
                    " AND l.result > -1" +
                    " AND convert(date,l.collect_dttm) = '" + labDt + "'" +
                    " ORDER BY l.collect_dttm",conn_mindU);
                    rsm = sqlm.ExecuteReader();
                    if (!rsm.HasRows)
                    {
            	        sql1 = new SqlCommand("SELECT LabValue,LabDate" +
            	        " FROM LabValues" +
            	        " WHERE PatientID = " + patientId +
            	        " AND LabNum = 24" +
            	        " AND LabDate between '" + labDt + " 00:00:00' and '" + labDt + " 23:59:59'" +
            	        " ORDER BY LabDate desc",conn_max1);
            	        rs1 = sql1.ExecuteReader();
            	       // if (!rs1.HasRows) Response.Write("None");
            	        //else
            	        //{
                        //    while (rs1.Read()) Response.Write(rs1["LabValue"] + " U/L" + nbsp5 + function.getTime(rs1["LabDate"].ToString()) + "<br>\n");
            	        //}
            	        rs1.Close();
                    }
                    else
                    {
                        //while (rsm.Read()) Response.Write(rsm["result"] + " U/L" + nbsp5 + function.getTime(rsm["collect_dttm"].ToString()) + "<br>\n");
                    }
                    rsm.Close();
                }
                //Response.Write("</td></tr>\n<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
            }
            Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Clinical Information : TRANSPLANT PROCEDURE</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Multiple Organ Recipient</td><td>");
            
            Response.Write(rs["RecipientCat"]);

            Response.Write("</td><td><a target=_blank href="+app+"/default.aspx?tab=tx&MRN="+MRN+"&page=vbs/"+app+"/transplant/logistic.asp&Referral="+referralId+"&ID="+patientId+"&Tx="+txId+">Transplant/Logistic Data</a></td></tr>\n" +
            "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");

            
            
            if (organ == "Kidney/Pancreas")
            {
            	sql1 = new SqlCommand("SELECT * FROM TxKClinical WHERE TxID = " + txId,conn_max1);
            	rs1 = sql1.ExecuteReader();
            	if (rs1.Read())
            	{
            	    graftLocation = rs1["KGraftLocation"].ToString();
            	    graftPlacement = rs1["KGraftPlacement"].ToString();

                    Response.Write("<tr valign=center><td><font color=purple><b>Were extra vessels used in the transplant procedure:</td><td>" + rs1["KDonorVesselUsed"] + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/donor.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Donor Data</a></td></tr>\n");
                    if (rs1["KDonorVesselUsed"].ToString() == "Yes") Response.Write("<tr valign=center><td><font color=purple><b>Vessel Donor ID:</td><td>" + rs1["KCadaverUNOSID"] + "</td><td>''</td></tr>\n");
                    Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Procedure Type:</td><td>" + proc + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Logistic Data</a></td></tr>\n");

                

                }
                rs1.Close();
            	sql1 = new SqlCommand("SELECT * FROM TxPClinical WHERE TxID = " + txId,conn_max1);
            	rs1 = sql1.ExecuteReader();
            	if (rs1.Read())
            	{

                    totalIschemia = rs1["PTotalColdIschemia"].ToString();
                    manastomotic = (int)rs1["PAnastomoticTime"];

                    Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                    Response.Write("<tr valign=center><td><b>Surgical Information:</td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Graft Placement:</td><td>" + graftPlacement + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/procedure.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Procedure Data</a></td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Operative Technique:</td><td>" + rs1["POpTechnique"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Duct Management:</td><td>" + rs1["DuctManagt"].ToString() + nbsp5 + rs1["OtherDuctManagt"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Venous Vascular Management:</td><td>" + rs1["PVenousManagt"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Arterial Reconstruction:</td><td>" + rs1["Reconstruction"].ToString() + nbsp5 + rs1["ReconstructionSpecify"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Venous Extension Graft:</td><td>" + rs1["PArterialExtensionGraft"].ToString() + "</td><td>''</td></tr>\n");
                }
                rs1.Close();
            }
           
            if (organ == "Pancreas")
            {
                
                sql1 = new SqlCommand("SELECT * FROM TxPClinical WHERE TxID = " + txId, conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read())
                {

                    totalIschemia = rs1["PTotalColdIschemia"].ToString();
                    manastomotic = (int)rs1["PAnastomoticTime"];

                    Response.Write("<tr valign=center><td><font color=purple><b>Were extra vessels used in the transplant procedure:</td><td>" + rs1["PDonorVesselUsed"] + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/donor.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Donor Data</a></td></tr>\n");
                    if (rs1["PDonorVesselUsed"].ToString() == "Yes") Response.Write("<tr valign=center><td><font color=purple><b>Vessel Donor ID:</td><td>" + rs1["PCadaverUNOSID"] + "</td><td>''</td></tr>\n");
                    Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Procedure Type:</td><td>" + proc + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Logistic Data</a></td></tr>\n");


                    Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                    Response.Write("<tr valign=center><td><b>Surgical Information:</td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Graft Placement:</td><td>" + graftPlacement + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/procedure.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Procedure Data</a></td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Operative Technique:</td><td>" + rs1["POpTechnique"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Duct Management:</td><td>" + rs1["DuctManagt"].ToString() + nbsp5 + rs1["OtherDuctManagt"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Venous Vascular Management:</td><td>" + rs1["PVenousManagt"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Arterial Reconstruction:</td><td>" + rs1["Reconstruction"].ToString() + nbsp5 + rs1["ReconstructionSpecify"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Venous Extension Graft:</td><td>" + rs1["PArterialExtensionGraft"].ToString() + "</td><td>''</td></tr>\n");

                    Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr><tr valign=center><td><b>Pancreas ");

                    KtotalColdIschemia = rs1["PTotalIschemiaTime"].ToString();
                    htotalColdIschemia = KtotalColdIschemia.IndexOf("h");
                    rtotalColdIschemia = KtotalColdIschemia.IndexOf("r");
                    mtotalColdIschemia = KtotalColdIschemia.IndexOf("m");
                    hourTotalColdIschemia = Convert.ToDouble(KtotalColdIschemia.Substring(0, htotalColdIschemia));
                    minTotalColdIschemia = Convert.ToDouble(KtotalColdIschemia.Substring(rtotalColdIschemia + 1, mtotalColdIschemia - rtotalColdIschemia - 1));
                    Response.Write("Preservation Information:</td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Total Preservation Time:</td><td> " + Math.Round((hourTotalColdIschemia + (minTotalColdIschemia / 60)), 2) + "hrs</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/organPreserv.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Organ Preservation</a></td></tr><tr><td>&nbsp</td></tr>\n");



                    Response.Write("</td></tr>\n");
                
                }
                rs1.Close();
            }
            if (organ.IndexOf("Kidney") > -1)
            {
            	sql1 = new SqlCommand("SELECT * FROM TxKClinical WHERE TxID = " + txId,conn_max1);
            	rs1 = sql1.ExecuteReader();
            	if (rs1.Read())
            	{
                    if (organ == "Kidney")
                    {
                        Response.Write("<tr valign=center><td><font color=purple><b>Were extra vessels used in the transplant procedure:</td><td>" + rs1["KDonorVesselUsed"] + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/donor.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Donor Data</a></td></tr>\n");
                        if (rs1["KDonorVesselUsed"].ToString() == "Yes") Response.Write("<tr valign=center><td><font color=purple><b>Vessel Donor ID:</td><td>" + rs1["KCadaverUNOSID"] + "</td><td>''</td></tr>\n");
                        Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                        "<tr valign=center><td><font color=purple><b>Procedure Type:</td><td>" + proc + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Logistic Data</a></td></tr>\n");
                    }
                    Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr><tr valign=center><td><b>Kidney ");
            	    if (organ == "Kidney/Pancreas") Response.Write("and Pancreas ");


                    KtotalColdIschemia = rs1["KTotalColdIschemia"].ToString();
                    htotalColdIschemia = KtotalColdIschemia.IndexOf("h");
                    rtotalColdIschemia = KtotalColdIschemia.IndexOf("r");
                    mtotalColdIschemia = KtotalColdIschemia.IndexOf("m");
                    hourTotalColdIschemia = Convert.ToDouble(KtotalColdIschemia.Substring(0, htotalColdIschemia));
                    minTotalColdIschemia = Convert.ToDouble(KtotalColdIschemia.Substring(rtotalColdIschemia + 1, mtotalColdIschemia - rtotalColdIschemia - 1));
                    Response.Write("Preservation Information:</td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Total Cold ischemia Time " + rs["KidneyType"].ToString() + " (if pumped, include pump time):</td><td>" + Math.Round((hourTotalColdIschemia + (minTotalColdIschemia / 60)), 2) + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/organPreserv.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Organ Preservation</a></td></tr><tr><td>&nbsp</td></tr>\n");


                    
                    if (organ == "Kidney/Pancreas")
                    {
                        htotalColdIschemia = totalIschemia.IndexOf("h");
                        rtotalColdIschemia = totalIschemia.IndexOf("r");
                        mtotalColdIschemia = totalIschemia.IndexOf("m");
                        
                        hourTotalColdIschemia = Convert.ToDouble(totalIschemia.Substring(0, htotalColdIschemia));
                        minTotalColdIschemia = Convert.ToDouble(totalIschemia.Substring(rtotalColdIschemia + 1, mtotalColdIschemia - rtotalColdIschemia - 1));
                        Response.Write("</td></tr><tr><td>&nbsp</td></tr>\n<tr valign=center><td><font color=purple><b>Total Pancreas Preservation Time (include Cold, Warm, Anastomotic time):</td><td>" + Math.Round((hourTotalColdIschemia + ((minTotalColdIschemia + manastomotic) / 60)), 2) + "</td><td>''");
                    }
                        Response.Write("</td></tr>\n<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n<tr valign=center><td><font color=purple><b>Kidney(s) received on:</td><td>" + rs1["Preservation"].ToString());
                    
                    if (rs1["ReceivedOnIce"].ToString().Length > 0) Response.Write("; " + rs1["ReceivedOnIce"].ToString());
                    else if (rs1["ReceivedOnPump"].ToString().Length > 0) Response.Write("; " + rs1["ReceivedOnPump"].ToString());
                    
                    Response.Write("</td><td>''</td></tr>\n");
                    
                    if (rs1["ReceivedOnIce"].ToString() == "Put on pump" || rs1["ReceivedOnPump"].ToString() == "Stayed on pump")
                    {
                        Response.Write("<tr><td>&nbsp</td></tr>\n<tr valign=center><td>" + nbsp5 + "<font color=purple>Final resistance at transplant:</td><td>" + rs1["FinalResistance"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                        "<tr><td>" + nbsp5 + "<font color=purple>Final flow rate at transplant:</td><td>" + rs1["FinalFlow"].ToString() + "</td><td>''</td></tr>\n");
                    }
                    Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                }
                rs1.Close();
            }
           
            else if (organ == "Liver")
            {
            	// get risk factors
            	sql1 = new SqlCommand("SELECT * FROM TxLClinical WHERE TxID = " + txId,conn_max1);
            	rs1 = sql1.ExecuteReader();
            	if (rs1.Read())
            	{
                    Response.Write("<tr valign=center><td><font color=purple><b>Were extra vessels used in the transplant procedure:</td><td>" + rs1["LDonorVesselUsed"] + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/donor.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Donor Data</a></td></tr>\n");
                    if (rs1["LDonorVesselUsed"].ToString() == "Yes") Response.Write("<tr valign=center><td><font color=purple><b>Vessel Donor ID:</td><td>" + rs1["LCadaverUNOSID"] + "</td><td>''</td></tr>\n");
                    Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Procedure Type:</td><td>" + proc + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Logistic Data</a></td></tr>\n");

                    LtotalColdIschemia = rs1["LTotalColdIschemia"].ToString();
                    htotalColdIschemia = LtotalColdIschemia.IndexOf("h");
                    rtotalColdIschemia = LtotalColdIschemia.IndexOf("r");
                    mtotalColdIschemia = LtotalColdIschemia.IndexOf("m");
                    hourTotalColdIschemia = Convert.ToDouble(LtotalColdIschemia.Substring(0, htotalColdIschemia));
                    minTotalColdIschemia = Convert.ToDouble(LtotalColdIschemia.Substring(rtotalColdIschemia + 1, mtotalColdIschemia - rtotalColdIschemia-1));
                    Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                    Response.Write("<tr valign=center><td><b>Preservation Information:</td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Total Cold Ischemia Time (if pumped, include pump time):</td><td>" + Math.Round((hourTotalColdIschemia + (minTotalColdIschemia / 60)), 2) + "</td><td>''</td></tr>\n" +
                    "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n<tr valign=center><td colspan=3><b>Risk Factors:</td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Previous Abdominal Surgery:</td><td>" + prevAbdSurg + "</td><td><a target=_blank href="+app+"/default.aspx?tab=pretx&MRN="+MRN+"&page=vbs/"+app+"/pre-tx/currentMed.asp&Referral="+referralId+"&ID="+patientId+">Pre-Tx/Medical History</a></td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Portal Vein Thrombosis:</td><td>" + rs1["PortalVein"].ToString() + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Logistic Data</a></td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Transjugular Intrahepatic Portacaval Stint Shunt:</td><td>" + rs1["TIPSS"].ToString() + "</td><td>''</td></tr>\n" +
                    "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                }
                rs1.Close();
            }

            else if (organ == "Intestine")
            {
                // get risk factors
                sql1 = new SqlCommand("SELECT * FROM TxIClinical WHERE TxID = " + txId, conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read())
                {

                    totalIschemia = rs1["ITotalIschemiaTime"].ToString();
                    manastomotic = (int)rs1["IAnastomoticTime"];
                    htotalColdIschemia = totalIschemia.IndexOf("h");
                    rtotalColdIschemia = totalIschemia.IndexOf("r");
                    mtotalColdIschemia = totalIschemia.IndexOf("m");

                    hourTotalColdIschemia = Convert.ToDouble(totalIschemia.Substring(0, htotalColdIschemia));
                    minTotalColdIschemia = Convert.ToDouble(totalIschemia.Substring(rtotalColdIschemia + 1, mtotalColdIschemia - rtotalColdIschemia - 1));


                    Response.Write("<tr valign=center><td><font color=purple><b>Were extra vessels used in the transplant procedure:</td><td>" + rs1["IDonorVesselUsed"] +"</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/donor.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Donor Data</a></td></tr>\n");
                    if (rs1["IDonorVesselUsed"].ToString() == "Yes") Response.Write("<tr valign=center><td><font color=purple><b>Vessel Donor ID:</td><td>" + rs1["ICadaverUNOSID"] + "</td><td>''</td></tr>\n");
                    Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                    Response.Write("<tr valign=center><td><b>Procedure Information:</td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Intestine Venous Drainage:</td><td>" + rs1["IVenousDrainage"] + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Logistic Data</a></td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Native Viscera Venous Drainage:</td><td>" + rs1["VisceraVenousDrainage"] + "</td><td>''</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Procedure Type:</td><td>" + proc + "</td><td>''</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Organ Type:</td><td>Small Intestine</td><td>''</td></tr>\n");
                                   
                    Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                    Response.Write("<tr valign=center><td><b>Preservation Information:</td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Total Ischemia Time:</td><td>" + Math.Round((hourTotalColdIschemia + ((minTotalColdIschemia + manastomotic) / 60)), 2) + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/organPreserv.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Organ Preservation</a></td></tr>\n" +
                    "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n<tr valign=center><td colspan=3><b>Risk Factors:</td></tr><tr><td>&nbsp</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Recent Septicemia:</td><td>" + rs1["Septicemia"].ToString() + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/logistic.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Logistic Data</a></td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Exhausted Vascular Access:</td><td>" + rs1["ExhaustedVA"].ToString() + "</td><td>''</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Previous Abdominal Surgery:</td><td>" + prevAbdSurg + "</td><td>''</td></tr>\n" +
                    "<tr valign=center><td><font color=purple><b>Dilated/Non-Functional Bowel Segments:</td><td>" + rs1["NoFunctBowelSeg"].ToString() + "</td><td>''</td></tr>\n" +
                    "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");

                    Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Clinical Information : POST TRANSPLANT</td></tr><tr><td>&nbsp</td></tr>\n");
                    Response.Write("<tr valign=center><td><font color=purple><b>");
                    Response.Write("Graft Status:</td><td>");
                    if ((status == "Graft Failure") || (status == "Died")) Response.Write("Failed");
                    else Response.Write("Functioning");
                    Response.Write("</td></tr><tr><td>&nbsp</td></tr><tr valign=center><td><font color=purple><b>TPN Dependent:</td><td>" + rs1["TPNDependent"].ToString() + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/surgManagt.asp&Referral=" + referralId + "&ID=" + patientId + "&Tx=" + txId + ">Transplant/Surgical Mgmt</a></td></tr>\n" +
                       "<tr valign=center><td><font color=purple><b>IV Dependent:</td><td>" + rs1["IVDependent"].ToString() + "</td><td>''</td></tr>\n" +
                       "<tr valign=center><td><font color=purple><b>Oral Feeding:</td><td>" + rs1["OralFeed"].ToString() + "</td><td>''</td></tr>\n" +
                       "<tr valign=center><td><font color=purple><b>Tube Feed:</td><td>" + rs1["TubeFeed"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n");
                    if ((status == "Graft Failure") || (status == "Died"))
                    {
                        Response.Write("<tr valign=center><td><font color=purple><b>Date of Graft Failure:</td><td>" + getEvent(patientId, "Intestine graft loss", txDt,dischargeDt, conn_max2) + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/" + app + "/patient/medicalEvent.asp&ID=" + patientId + ">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n");

                        sql2 = new SqlCommand("SELECT EventDate, Treatment,OtherTreatment" +
                        " FROM Events" +
                        " WHERE PatientID = " + patientId +
                        " AND (Area like '%Intestine graft loss%' OR Type like '%Intestine graft loss%')" +
                        " AND EventDate >= '" + txDt + "'" +
                        " ORDER BY EventDate", conn_max2);
                        rs2 = sql2.ExecuteReader();
                        if (rs2.Read()) Response.Write("<tr valign=center><td><font color=purple><b>Primary Cause of Graft Failure:</td><td>" + rs2["Treatment"].ToString() + "<br>" + rs2["OtherTreatment"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n");

                        rs2.Close();
                       

                    }

                }
                rs1.Close();
            }

            if (organ != "Intestine") Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Clinical Information : POST TRANSPLANT</td></tr><tr><td>&nbsp</td></tr>\n");
            
            if (organ == "Liver") Response.Write("<tr valign=center><td><font color=purple><b>Pathology Conf. Liver Diag. of Hospital Discharge:</td><td>" + diagnosis + "</td><td><a target=_blank href="+app+"/default.aspx?tab=pretx&MRN="+MRN+"&page=vbs/"+app+"/pre-tx/currentMed.asp&Referral="+referralId+"&ID="+patientId+">Pre-Tx/Medical History</a></td></tr><tr><td>&nbsp</td></tr>\n");

            if (organ != "Intestine") Response.Write("<tr valign=center><td><font color=purple><b>");
            if (organ == "Kidney/Pancreas") Response.Write("Kidney ");
            if (organ != "Intestine") Response.Write("Graft Status:</td><td>");
            
            if (organ == "Kidney/Pancreas")
            {
                if (patientStatus.IndexOf("Failed Kidney") > -1) Response.Write("Failed");
                else Response.Write("Functioning");
                Response.Write("</td><td><a target=_blank href="+app+"/default.aspx?tab=demog&MRN="+MRN+"&page=vbs/"+app+"/patient/demographic.asp&ID="+patientId+">Demographics/Detail</a></td></tr>\n");
            }
            else if (organ == "Kidney")
            {
                if ((status == "Graft Failure") || (status == "Died")) Response.Write("Failed");
                else Response.Write("Functioning");
                Response.Write("</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/transplant.asp&ID=" + patientId + ">Transplant</a></td></tr>\n");

            }
            
            else if (organ == "Liver")
            {
                if ((status == "Graft Failure") || (status == "Died")) Response.Write("Failed");
                else Response.Write("Functioning");
                Response.Write("</td><td><a target=_blank href=" + app + "/default.aspx?tab=tx&MRN=" + MRN + "&page=vbs/" + app + "/transplant/transplant.asp&ID=" + patientId + ">Transplant</a></td></tr>\n");

                if ((status == "Graft Failure") || (status == "Died"))
                {
                    Response.Write("<tr valign=center><td><font color=purple><b>Date of Graft Failure:</td><td>" + getEvent(patientId, "Liver graft loss", txDt,dischargeDt, conn_max2) + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/" + app + "/patient/medicalEvent.asp&ID=" + patientId + ">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n");

                    sql2 = new SqlCommand("SELECT EventDate, Treatment,OtherTreatment" +
                    " FROM Events" +
                    " WHERE PatientID = " + patientId +
                    " AND (Area like '%Liver graft loss%' OR Type like '%Liver graft loss%')" +
                    " AND EventDate >= '" + txDt + "'" +
                    " ORDER BY EventDate", conn_max2);
                    rs2 = sql2.ExecuteReader();
                    if (rs2.Read()) Response.Write("<tr valign=center><td><font color=purple><b>Primary Cause of Graft Failure:</td><td>" + rs2["Treatment"].ToString() + "<br>" + rs2["OtherTreatment"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n");

                    rs2.Close();


                }
            }

           

            if (organ.IndexOf("Kidney") > -1)
            {
                if ((status == "Graft Failure") || (status == "Died") || (patientStatus.IndexOf("Failed Kidney") > -1))
                {
                    Response.Write("<tr valign=center><td><font color=purple><b>Resumed Maintenance Dialysis:</td><td>" + getEvent(patientId, "Dialysis", txDt,dischargeDt, conn_max1) + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/" + app + "/patient/medicalEvent.asp&ID=" + patientId + ">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n");
                    Response.Write("<tr valign=center><td><font color=purple><b>Kidney Date of Graft Failure:</td><td>" + getEvent(patientId, "Kidney graft loss", txDt,dischargeDt, conn_max1) + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n");
                    sql2 = new SqlCommand("SELECT EventDate, Treatment,OtherTreatment" +
                    " FROM Events" +
                    " WHERE PatientID = " + patientId +
                    " AND (Area like '%Kidney graft loss%' OR Type like '%Kidney graft loss%')" +
                    " AND EventDate >= '" + txDt + "'" +
                    " ORDER BY EventDate", conn_max2);
                    rs2 = sql2.ExecuteReader();
                    if (rs2.Read()) Response.Write("<tr valign=center><td><font color=purple><b>Primary Cause of Graft Failure:</td><td>" + rs2["Treatment"].ToString() + "<br>" + rs2["OtherTreatment"].ToString() + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n");

                    rs2.Close();
                }
            }

            Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
            
           
            if (organ.IndexOf("Kidney") > -1)
            {
                if (organ == "Kidney/Pancreas") Response.Write("<tr valign=center><td><font color=purple><b>Did patient have any acute kidney rejection episodes between tx and discharge:</td><td>" + getEvent(patientId, "Kidney Rejection", txDt,dischargeDt, conn_max1) + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/" + app + "/patient/medicalEvent.asp&ID=" + patientId + ">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr></td></tr>\n<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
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
                " ORDER BY l.collect_dttm desc",conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (!rsm.HasRows)
                {
            	    sql1 = new SqlCommand("SELECT LabValue,LabDate" +
            	    " FROM LabValues" +
            	    " WHERE PatientID = " + patientId +
            	    " AND LabNum = 7" +
            	    " AND LabDate < '" + dischargeDt + "'" +
            	    " ORDER BY LabDate desc",conn_max1);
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
                "<tr valign=center><td><font color=purple><b>Patient Need Dialysis within First Week:</td><td>Date dialysed post tx:" + getEvent(patientId, "Dialysis", txDt,dischargeDt, conn_max1) + "</td><td><a target=_blank href="+app+"/default.aspx?tab=ce&MRN="+MRN+"&page=vbs/"+app+"/patient/medicalEvent.asp&ID="+patientId+">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n" );
                
            }
          
            
            if (organ == "Kidney/Pancreas")
            {

                if ((status == "Graft Failure") || (status == "Died") || (patientStatus.IndexOf("Failed Pancreas") > -1))
                {
                    Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr><tr valign=center><td><font color=purple><b>Pancreas Graft Status:</td><td>Failed</td><td><a target=_blank href="+app+"/default.aspx?tab=ce&MRN="+MRN+"&page=vbs/"+app+"/patient/medicalEvent.asp&ID="+patientId+">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n" );
                    Response.Write("<tr valign=center><td><font color=purple><b>Pancreas Date of Graft Failure:</td><td>" + getEvent(patientId, "Pancreas graft loss", txDt,dischargeDt, conn_max1) + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n");
                
                }
                else
                {
                    Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr><tr valign=center><td><font color=purple><b>Pancreas Graft Status:</td><td>Functioning</td><td><a target=_blank href="+app+"/default.aspx?tab=ce&MRN="+MRN+"&page=vbs/"+app+"/patient/medicalEvent.asp&ID="+patientId+">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n" );
                
                }

                Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");
                Response.Write("<tr valign=center><td><font color=purple><b>Did patient have any acute pancreas rejection episodes between tx and discharge:</td><td>" + getEvent(patientId, "Pancreas Rejection", txDt,dischargeDt, conn_max1) + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/" + app + "/patient/medicalEvent.asp&ID=" + patientId + ">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n");
                
                
                
                Response.Write("</td></tr>\n<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                "<tr valign=center><td><b>Pancreas Transplant Complications (not leading to graft failure):</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Pancreatitis:</td><td>" + getEvent(patientId,"Pancreatitis",txDt,dischargeDt,conn_max1) + "</td><td><a target=_blank href="+app+"/default.aspx?tab=ce&MRN="+MRN+"&page=vbs/"+app+"/patient/medicalEvent.asp&ID="+patientId+">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Anastomotic Leak:</td><td>" + getEvent(patientId,"Anastomotic",txDt,dischargeDt,conn_max1) + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Abscess:</td><td>" + getEvent(patientId,"Abscess",txDt,dischargeDt,conn_max1) + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Infection:</td><td>" + getEvent(patientId,"Infection",txDt,dischargeDt,conn_max1) + "</td><td>''</td></tr>\n" +
                "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Weight Post Transplant:</td><td>" + rs["TxWeight"].ToString() + " kg</td><td><a target=_blank href="+app+"/default.aspx?tab=tx&MRN="+MRN+"&page=vbs/"+app+"/transplant/logistic.asp&Referral="+referralId+"&ID="+patientId+"&Tx="+txId+">Transplant/Logistic Data</a></td></tr><tr><td>&nbsp</td></tr>\n");
            }
            else if (organ == "Pancreas")
            {

                if ((status == "Graft Failure") || (status == "Died") || (patientStatus.IndexOf("Failed Pancreas") > -1))
                {
                    Response.Write("<tr valign=center><td><font color=purple><b>Pancreas Graft Status:</td><td>Failed</td><td><a target=_blank href=" + app + "/default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/" + app + "/patient/medicalEvent.asp&ID=" + patientId + ">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n");
                    Response.Write("<tr valign=center><td><font color=purple><b>Pancreas Date of Graft Failure:</td><td>" + getEvent(patientId, "Pancreas graft loss", txDt, dischargeDt, conn_max1) + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n");

                }
                else
                {
                    Response.Write("<tr valign=center><td colspan=3><hr noshade size=1></td></tr><tr valign=center><td><font color=purple><b>Pancreas Graft Status:</td><td>Functioning</td><td><a target=_blank href=" + app + "/default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/" + app + "/patient/medicalEvent.asp&ID=" + patientId + ">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n");

                }

                              
                Response.Write("</td></tr>\n<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n" +
                "<tr valign=center><td><b>Pancreas Transplant Complications (not leading to graft failure):</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Pancreatitis:</td><td>" + getEvent(patientId, "Pancreatitis", txDt, dischargeDt, conn_max1) + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/" + app + "/patient/medicalEvent.asp&ID=" + patientId + ">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Anastomotic Leak:</td><td>" + getEvent(patientId, "Anastomotic", txDt, dischargeDt, conn_max1) + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Abscess:</td><td>" + getEvent(patientId, "Abscess", txDt, dischargeDt, conn_max1) + "</td><td>''</td></tr><tr><td>&nbsp</td></tr>\n" +
                "<tr valign=center><td><font color=purple><b>Infection:</td><td>" + getEvent(patientId, "Infection", txDt, dischargeDt, conn_max1) + "</td><td>''</td></tr>\n" +
                "<tr valign=center><td colspan=3><hr noshade size=1></td></tr>\n");

                Response.Write("<tr valign=center><td><font color=purple><b>Did patient have any acute pancreas rejection episodes between tx and discharge:</td><td>" + getEvent(patientId, "Pancreas Rejection", txDt, dischargeDt, conn_max1) + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/" + app + "/patient/medicalEvent.asp&ID=" + patientId + ">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n");

            }
            else
            {
                Response.Write("</td></tr>\n<tr valign=center><td><font color=purple><b>Did patient have any acute rejection episodes between tx and discharge:</td><td>" + getEvent(patientId, "Rejection", txDt,dischargeDt, conn_max1) + "</td><td><a target=_blank href=" + app + "/default.aspx?tab=ce&MRN=" + MRN + "&page=vbs/" + app + "/patient/medicalEvent.asp&ID=" + patientId + ">Clinical Events</a></td></tr><tr><td>&nbsp</td></tr>\n");
             }
                      
            Response.Write("<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Immunosuppressive Information</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=center><td><font color=purple><b>Are any medications given currently for maintenance or anti-rejection:</td><td>Yes</td><td></td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr bgcolor=#7C9DA1><td colspan=3><font color=white><b>Immunosuppressive Medications</td></tr><tr><td>&nbsp</td></tr>\n" +
            "<tr valign=top><td colspan=2><table width=100% border=1 cellpadding=1 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr><td><font color=purple><b>Date</td><td><font color=purple><b>Medication</td><td><font color=purple><b>Ind.</td><td><font color=purple><b>Days</td><td><font color=purple><b>Maint</td><td><font color=purple><b>AR</td></tr>\n");
            
            // get immunosup meds
            begDt = Convert.ToDateTime(txDt);
            endDt = begDt.AddMonths(1);
            begDt = begDt.AddMonths(-1);
            
            sql1 = new SqlCommand("SELECT * FROM immunosup" +
            " WHERE PatientID = " + patientId +
            " AND StartDate >= '" + begDt + "'" +
            " AND StartDate <= '" + endDt + "'" +
            " ORDER BY Immuno,StartDate",conn_max1);
            rs1 = sql1.ExecuteReader();
            while (rs1.Read())
            {
                if (rs1["Immuno"].ToString() == "ATG") immuno = "Thymoglobulin";
                else immuno = rs1["Immuno"].ToString();
                Response.Write("<tr valign=center><td>" + function.trim12AM(rs1["StartDate"].ToString()) + "</td><td>" + immuno + "</td>" +
                "<td>" + boolToYN(rs1["Induction"].ToString()) + "</td><td>" + rs1["Frequency"].ToString() + "</td>");
                if (boolToYN(rs1["Induction"].ToString()) == "Yes" )
                {
                    Response.Write("<td>No</td>");
                }
                else
                {
                    Response.Write("<td>Yes</td>");
                }
                 Response.Write("<td>" + boolToYN(rs1["AR"].ToString()) + "</td></tr>\n");            
            }
            rs1.Close();
            rs.Close();
            Response.Write("</table></td><td><a target=_blank href="+app+"/default.aspx?tab=med&MRN="+MRN+"&page=vbs/"+app+"/patient/medication.asp&ID="+patientId+">Medications/Tx</a></td></tr>\n" +
            "</table></body></html>");
            conn_max.Close();
            conn_max1.Close();
            conn_max2.Close();
            conn_mindU.Close();
            conn_mindH.Close();
        }

       
        // getEvent
        protected string getEvent(String patientId, String clinicalEvent, String txDt, String dischargeDt,SqlConnection conn_max2)
        {
            String htm = "";
           
            
            SqlCommand sql2 = new SqlCommand("SELECT EventDate" +
            " FROM Events" +
            " WHERE PatientID = " + patientId +
            " AND (Area like '%" + clinicalEvent + "%' OR Type like '%" + clinicalEvent + "%')" +
            " AND EventDate >= '" + txDt + "'" +
            " AND EventDate < '" + dischargeDt + "'" +
            " ORDER BY EventDate", conn_max2);
            SqlDataReader rs2 = sql2.ExecuteReader();
            if (rs2.Read()) htm = function.trim12AM(rs2["EventDate"].ToString());
            else htm = "No";
            rs2.Close();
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