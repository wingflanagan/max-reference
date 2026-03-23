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
    public partial class HCVReview : System.Web.UI.Page
    {
        protected String patientId,app,user_job,labTable,organ,list,immunoMD,immunoType,max1Url;
        protected bool noImmunoChange;
        protected int cols;
        protected DateTime dt { get; set; }
        protected SqlConnection conn_max,conn_max1;
        protected SqlConnection conn_mindU,conn_mindH;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request["process"] == "1")
            {
                Response.Write("<script language=javascript>\n" +
                "function doProcess(){\nlocation.replace('HCVReview.aspx?action=" + Request["action"] + "&labBegDt=" + Request["labBegDt"] + "&labEndDt=" + Request["labEndDt"] + "&monthsBack=" + Request["monthsBack"] + "&oldMonthsBack=" + Request["oldMonthsBack"] + "&MRN=" + Request["MRN"] + "&ID=" + Request["ID"] + "&app=" + Request["app"] + "');\n}\n" +
                "</script>\n" +
                "<body onLoad='javascript:doProcess();return false'>\n" +
                "<p align=center><font face=arial size=2><b>Please wait...</b></font><br><br>\n" +
                "<img src=wait.gif></p>\n" +
                "</body>");
                return;
            }
            String MRN=Request["MRN"].Replace("-",""),mySel,mySql,tWorkup="",tPreTxClinical="",tPreTxHLA="",qpagePatientInfoReferral="",sTransplants="",patName="",birthDt="",patType="",referralId="",mcodes="",labBegDt="",labEndDt="",result="",immunoComment="",immunoGoal="",txId="",txDt="1/1/1900",txDtDisp="";
            String user_id=(String)Session["user_id"],conn_maxStr=(String)Session["conn_max"];
            bool immunoWeekCMV=false,txLiver=false,txKidney=false,txPancreas=false,txLung=false,txHeart=false,firstRec=true;
            DateTime minduDt=DateTime.Now,mindhDt=DateTime.Now,maxDt=DateTime.Now,bxDt=DateTime.Now,begDt=DateTime.Now.AddYears(1),endDt=DateTime.Now;
            int dcnt,monthsBack=0;
            SqlCommand sql;
            SqlDataReader rs = null;
            SqlCommand sqlm;
            SqlDataReader rsm = null;
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            conn_mindU = new SqlConnection();
            conn_mindU.ConnectionString = (String)Session["conn_mindU"];
            conn_mindU.Open();
            conn_mindH = new SqlConnection();
            conn_mindH.ConnectionString = (String)Session["conn_mindH"];
            conn_mindH.Open();
            patientId = Request["ID"];
            app = Request["app"];
            user_job = function.GetEmployeeInfo("Job",user_id,app,conn_maxStr);
            max1Url = (String)Session["max1Url"];
            noImmunoChange = true;
            cols = 1;

            if (app == "")
            {
                tWorkup = "Workup";
                qpagePatientInfoReferral = "qpagePatientInfoReferral";
            }
            else if (app == "lung")
            {
                tWorkup = "WorkupLung";
                qpagePatientInfoReferral = "qLungPagePatientInfoReferral";
            }
            else if (app == "heart")
            {
                tWorkup = "WorkupHeart";
                qpagePatientInfoReferral = "qHeartPagePatientInfoReferral";
            }
            // get referral info
            sql = new SqlCommand("SELECT ReferralID FROM " + tWorkup + " WHERE PatientID = " + patientId + " AND Status not in ('Inactive','In Workup','Activated') ORDER BY ReferralDate desc", conn_max);
            rs = sql.ExecuteReader();
            if (rs.Read()) referralId = rs["ReferralID"].ToString();
            else
            {
                rs.Close();
                sql = new SqlCommand("SELECT ReferralID FROM " + tWorkup + " WHERE PatientID = " + patientId + " ORDER BY ReferralDate desc", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) referralId = rs["ReferralID"].ToString();
                else
                {
                    Response.Write("<b>No referral found.</b>");
                    rs.Close();
                    return;
                }
            }
            rs.Close();
            sql = new SqlCommand("EXEC " + qpagePatientInfoReferral + " @IDReferral = " + referralId, conn_max);
            rs = sql.ExecuteReader();
            if (rs.Read())
            {
                patName = (String)rs["LastName"] + ", " + (String)rs["FirstName"];
                birthDt = function.trim12AM(rs["DOB"].ToString());
                patType = (String)rs["PatientType"];
                organ = (String)rs["Organ"];
                immunoMD = rs["immunoMD"].ToString();
                immunoComment = rs["ImmunoComment"].ToString();
                immunoGoal = rs["ImmunoGoal"].ToString();
                noImmunoChange = toBool(rs["NoImmunoChange"].ToString());
                immunoWeekCMV = toBool(rs["ImmunoWeekCMV"].ToString());
            }
            rs.Close();

            if (organ == "Liver")
            {
                tPreTxClinical = "PreTxLClinical";
                tPreTxHLA = "PreTxClinical";
                sTransplants = "LiverType,KidneyType,PancreasType,LungType='',HeartType='' FROM Transplants";
                list = "liver";
                immunoType = " AND HCVReview = 1";
            }
            else if (organ == "Lung")
            {
                tPreTxClinical = "PreTxLungClinical";
                tPreTxHLA = tPreTxClinical;
                sTransplants = "LiverType='',KidneyType='',PancreasType='',LungType,HeartType='' FROM LungTransplants";
                list = "lung";
            }
            else if (organ == "Heart")
            {
                tPreTxClinical = "PreTxHeartClinical";
                tPreTxHLA = tPreTxClinical;
                sTransplants = "LiverType='',KidneyType='',PancreasType='',LungType='',HeartType FROM HeartTransplants";
                list = "heart";
            }
            else
            {
                tPreTxClinical = "PreTxKPClinical";
                tPreTxHLA = "PreTxClinical";
                sTransplants = "LiverType,KidneyType,PancreasType,LungType='',HeartType='' FROM Transplants";
                list = "kp";
                immunoType = " AND KPImmuno = 1";
            }
            if (Request["list"] != null) list = Request["list"];

                       

            // get transplant info
            sql = new SqlCommand("SELECT TxID,TxDate," + sTransplants + " WHERE PatientID = " + patientId + " ORDER BY TxDate desc", conn_max);
            rs = sql.ExecuteReader();
            if (rs.Read())
            {
                txId = rs["TxID"].ToString();
                txDt = rs["TxDate"].ToString();
                txLiver = toBool(rs["LiverType"].ToString());
                txKidney = toBool(rs["KidneyType"].ToString());
                txPancreas = toBool(rs["PancreasType"].ToString());
                txLung = toBool(rs["LungType"].ToString());
                txHeart = toBool(rs["HeartType"].ToString());
            }
            else
            {
                txId = "0";
                txLiver = false;
                txKidney = false;
                txPancreas = false;
                txLung = false;
                txHeart = false;
                rs.Close();
                sql = new SqlCommand("SELECT TxDate FROM listAnniversaryOutsideTx WHERE PatientID = " + patientId, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) txDt = rs["TxDate"].ToString();
            }
            rs.Close();

            

           

            // display pat hdr
            if (txDt != "1/1/1900") txDtDisp = function.trim12AM(txDt);
            else txDtDisp = "";
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX Immunosup MD Review</title></head>\n" +
            "<table width=635 border=0 cellpadding=0 cellspacing=0 style='font:11pt Arial;color:purple'>\n" +
            "<tr><td><b>" + patName + "&nbsp;&nbsp;" + MRN + "</td><td><b>" + patType + " " + txDtDisp + "</td><td><b>DOB " + birthDt + "</td><td>" +
            "<input type=button value=Print onclick='window.print();'></input></td></tr>\n" +
            "<tr><td colspan=4><hr noshade size=1></td></tr></table>\n");

           

            // get HCV Treatment info
            sql = new SqlCommand("SELECT * FROM max_adm.qHCVTreatmtList WHERE PatientID = " + patientId + " ORDER BY InitialDate desc", conn_max);
            rs = sql.ExecuteReader();
            if (rs.Read())
            {
                if (rs["TreatmtType"].ToString().Length > 0) Response.Write("<li><b>HCV Treatment: </b>" + rs["TreatmtType"] + "</li>\n");
                if (rs["TreatmtStatus"].ToString().Length > 0) Response.Write("<li><b>Status: </b>" + rs["TreatmtStatus"] + "</li>\n");
                if (rs["Comments"].ToString().Length > 0) Response.Write("<li><b>Comment: </b>" + rs["Comments"] + "</li>\n");
                if (rs["kgWeight"].ToString().Length > 0) Response.Write("<li><b>Weight: </b>" + rs["kgWeight"] + "kg</li>\n");
                if (rs["Genotype"].ToString().Length > 0) Response.Write("<li><b>Genotype: </b>" + rs["Genotype"] + "</li>\n");
                if (rs["IL28B"].ToString().Length > 0) Response.Write("<li><b>IL28B: </b>" + rs["IL28B"] + "</li>\n");
                if (rs["PreviousTreatmt"].ToString().Length > 0) Response.Write("<li><b>Previous treatment: </b>" + rs["PreviousTreatmt"] + "</li>\n");
                if (rs["PreviousResponse"].ToString().Length > 0) Response.Write("<li><b>Response: </b>" + rs["PreviousResponse"] + "</li>\n");
                if (rs["Fibrosis"].ToString().Length > 0) Response.Write("<li><b>Fibrosis: </b>" + rs["Fibrosis"] + "</li>\n");
                if (rs["CTPScore"].ToString().Length > 0) Response.Write("<li><b>CPT: </b>" + rs["CTPScore"] + "</li>\n");
                if (rs["MELDScore"].ToString().Length > 0) Response.Write("<li><b>MELD: </b>" + rs["MELDScore"] + "</li>\n");
                if (rs["Cirrhosis"].ToString().Length > 0) Response.Write("<li><b>Cirrhosis: </b>" + rs["Cirrhosis"] + "</li>\n");
                Response.Write("<li><b>Protocol Meds: </b>" + rs["ProtocolMed1"] + " " + rs["ProtocolMed2"] + " " + rs["ProtocolMed3"] + " " + rs["ProtocolMed4"] + "</li>\n");
                Response.Write("<li><b>Start of Treatement: </b>" + ((DateTime)rs["SOTDate"]).ToString("d") + "</li>\n");
                Response.Write("<li><b>Completed weeks: </b>");
                if (rs["SVRDate"].ToString().Length > 0) Response.Write("SVR 24 weeks on " + ((DateTime)rs["SVRDate"]).ToString("d"));
                else if (rs["EOTDate"].ToString().Length > 0) Response.Write("End Of Treatment on " + ((DateTime)rs["EOTDate"]).ToString("d"));
                else if (rs["Week72"].ToString().Length > 0) Response.Write("72 weeks on " + ((DateTime)rs["Week72"]).ToString("d"));
                else if (rs["Week48"].ToString().Length > 0) Response.Write("48 weeks on " + ((DateTime)rs["Week48"]).ToString("d"));
                else if (rs["Week24"].ToString().Length > 0) Response.Write("24 weeks on " + ((DateTime)rs["Week24"]).ToString("d"));
                else if (rs["Week12"].ToString().Length > 0) Response.Write("12 weeks on " + ((DateTime)rs["Week12"]).ToString("d"));
                else if (rs["Week8"].ToString().Length > 0) Response.Write("8 weeks on " + ((DateTime)rs["Week8"]).ToString("d"));
                else if (rs["Week4"].ToString().Length > 0) Response.Write("4 weeks on " + ((DateTime)rs["Week4"]).ToString("d"));
                Response.Write("</li>\n");
            }
            rs.Close();

            
            

            // display Next Appointment
            mySql = "SELECT apptDt = min(appt_start_dttm)" +
            " FROM appt_sch" +
            " WHERE pat_no = '" + MRN + "'" +
            " AND appt_poc in ('046','032','111')" +
            " AND appt_start_dttm > '" + DateTime.Now + "'" +
            " AND rev_status = 'A'" +
            " AND appt_status = 'SCH'";
            sqlm = new SqlCommand(mySql, conn_mindU);
            rsm = sqlm.ExecuteReader();
            if (rsm.Read() && rsm["apptDt"].ToString().Length > 0) Response.Write("<li><b>Next Appointment:</b> <font color=blue>" + rsm["apptDt"].ToString() + "</font></li>\n");
            rsm.Close();

            // get mcodes
            sql = new SqlCommand("SELECT distinct mcode FROM " + app + "LabCode WHERE LabNum > 0" + immunoType, conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read()) mcodes = mcodes + ",'" + rs["mcode"].ToString().Replace(",", "','") + "'";
            rs.Close();
            mcodes = mcodes.Substring(1);

            if (Request["action"] == "FromTo")
            {
                labBegDt = Request["labBegDt"].Trim();
                labEndDt = Request["labEndDt"].Trim();
            }
            else
            {
                if (Request["action"] == "Back" || app == "") dcnt = 1;
                else dcnt = 9;

                for (int d = 0; d < dcnt; d++)
                {
                    // get max UWMC lab date
                    mySql = "SELECT isnull(max(l.collect_dttm),'1/1/1900')" +
                    " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" +
                    " WHERE i1.id = '" + MRN + "'" +
                    " AND i1.ent_id = i2.ent_id" +
                    " AND i2.id = l.pat_no" +
                    " AND l.test_mcode in (" + mcodes + ")" +
                    " AND l.result_status in ('F','P')" +
                    " AND l.collect_dttm < '" + begDt + "'";
                    sqlm = new SqlCommand(mySql, conn_mindU);
                    rsm = sqlm.ExecuteReader();
                    if (rsm.Read()) minduDt = (DateTime)rsm[0];
                    rsm.Close();

                    // get max HMC lab date
                    sqlm = new SqlCommand(mySql, conn_mindH);
                    rsm = sqlm.ExecuteReader();
                    if (rsm.Read()) mindhDt = (DateTime)rsm[0];
                    rsm.Close();

                    // get max External lab date
                    sql = new SqlCommand("SELECT isnull(max(l.LabDate),'1/1/1900')" +
                    " FROM LabValues l," + app + "LabCode c" +
                    " WHERE l.PatientID = " + patientId +
                    " AND l.LabDate < '" + begDt + "'" +
                    " AND l.LabNum = c.LabNum" + immunoType, conn_max);
                    rs = sql.ExecuteReader();
                    if (rs.Read()) maxDt = (DateTime)rs[0];
                    rs.Close();

                    if (app != "")
                    {
                        // get max Biopsy lab date
                        sql = new SqlCommand("SELECT isnull(max(BiopsyDt),'1/1/1900')" +
                        " FROM " + app + "Biopsies" +
                        " WHERE PatientID = " + patientId +
                        " AND BiopsyDt < '" + begDt + "'", conn_max);
                        rs = sql.ExecuteReader();
                        if (rs.Read()) bxDt = (DateTime)rs[0];
                        rs.Close();
                        if (bxDt > maxDt) maxDt = bxDt;
                    }
                    if (minduDt >= mindhDt && minduDt > maxDt) begDt = minduDt;
                    else if (mindhDt >= minduDt && mindhDt > maxDt) begDt = mindhDt;
                    else begDt = maxDt;
                    if (d == 0) endDt = begDt;
                }
                if (Request["action"] == "Back")
                {
                    monthsBack = Convert.ToInt32(Request["monthsBack"].Trim()) + Convert.ToInt32(Request["oldMonthsBack"]);
                    if (monthsBack > 0) begDt = endDt.AddMonths(-monthsBack);
                }
                else if (app == "")
                {
                    begDt = endDt.AddDays(-10);
                    // get latest reviewed lab date
                    sql = new SqlCommand("SELECT a.LabDate FROM ImmunoReview a" +
                    " WHERE a.PatientID = " + patientId +
                    " AND a.ReviewDate = (SELECT max(b.ReviewDate) FROM ImmunoReview b WHERE a.PatientID = b.PatientID)", conn_max);
                    rs = sql.ExecuteReader();
                    if (rs.Read())
                    {
                        if (organ == "Liver") begDt = (DateTime)rs["LabDate"];
                        else if ((DateTime)rs["LabDate"] < begDt) begDt = (DateTime)rs["LabDate"];
                    }
                    rs.Close();
                }
                labBegDt = begDt.ToString();
                labEndDt = endDt.ToString();
            }
            labBegDt = function.trimTime(labBegDt);
            labEndDt = function.trimTime(labEndDt);

            // load UWMC labs
            labTable = "#lab_"+user_id+"_"+DateTime.Now.Hour+"_"+DateTime.Now.Minute+"_"+DateTime.Now.Second;
            
            mySel = "SELECT DISTINCT mcode=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(isnull(t.lab_result_txt,'')),r.abn_flag,b.result_status,origin=cast('UWMC' as varchar(8))";
            mySql = " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" +
            " LEFT JOIN lab_result_txt t" +
            " ON r.pat_no = t.pat_no" +
            " AND r.lab_result_seq = t.lab_result_seq" +
            " AND t.lab_result_txt_order = 0" +
            " AND t.note_no = 0," +
            " mcode m" +
            " WHERE i1.id = '" + MRN + "'" +
            " AND i1.ent_id = i2.ent_id" +
            " AND i2.id = b.pat_no" +
            " AND b.collect_dttm between '" + labBegDt + " 00:00:00' and '" + labEndDt + " 23:59:59'" +
            " AND b.result_status in ('F','P')" +
            " AND b.pat_no = r.pat_no" +
            " AND b.lab_batt_seq = r.lab_batt_seq" +
            " AND r.test_mcode_seq = m.mcode_seq" +
            " AND m.mcode in (" + mcodes + ")";
            sqlm = new SqlCommand(mySel + " INTO " + labTable + mySql, conn_mindU);
            sqlm.ExecuteNonQuery();
            
            // load HMC labs
            sqlm = new SqlCommand("CREATE TABLE " + labTable + "_dt (collect_dttm datetime)", conn_mindH);
            sqlm.ExecuteNonQuery();
            sqlm = new SqlCommand("SELECT DISTINCT collect_dttm FROM " + labTable, conn_mindU);
            rsm = sqlm.ExecuteReader();
            while (rsm.Read())
            {
                sqlm = new SqlCommand("INSERT INTO " + labTable + "_dt VALUES('" + rsm["collect_dttm"] + "')", conn_mindH);
                sqlm.ExecuteNonQuery();
            }
            rsm.Close();
            sqlm = new SqlCommand(mySel + mySql + " AND EXISTS (SELECT * FROM " + labTable + "_dt d WHERE b.collect_dttm = d.collect_dttm)", conn_mindH);
            rsm = sqlm.ExecuteReader();
            while (rsm.Read())
            {
                if (rsm["result"].ToString().Length > 0) result = rsm["result"].ToString();
                else result = "null";
                sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('" + rsm["mcode"] + "','" + rsm["collect_dttm"] + "'," + result + ",'" + rsm["result_txt"].ToString().Replace("'","''") + "','" + rsm["abn_flag"] + "','" + rsm["result_status"] + "','" + rsm["origin"] + "')", conn_mindU);
                sqlm.ExecuteNonQuery();
            }
            rsm.Close();
            sqlm = new SqlCommand(mySel.Replace("UWMC","HMC") + mySql + " AND NOT EXISTS (SELECT * FROM " + labTable + "_dt d WHERE b.collect_dttm = d.collect_dttm)", conn_mindH);
            rsm = sqlm.ExecuteReader();
            while (rsm.Read())
            {
                if (rsm["result"].ToString().Length > 0) result = rsm["result"].ToString();
                else result = "null";
                sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('" + rsm["mcode"] + "','" + rsm["collect_dttm"] + "'," + result + ",'" + rsm["result_txt"].ToString().Replace("'","''") + "','" + rsm["abn_flag"] + "','" + rsm["result_status"] + "','" + rsm["origin"] + "')", conn_mindU);
                sqlm.ExecuteNonQuery();
            }
            rsm.Close();
            
            // load External labs
            sql = new SqlCommand("SELECT DISTINCT c.mcode,l.LabDate,l.LabValue" +
            " FROM LabValues l," + app + "LabCode c" +
            " WHERE l.PatientID = " + patientId +
            " AND l.LabDate between '" + labBegDt + " 00:00:00' and '" + labEndDt + " 23:59:59'" +
            " AND l.LabNum = c.LabNum" + immunoType, conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                foreach (string mcode in rs["mcode"].ToString().Split(','))
                {
                    sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('" + mcode + "','" + rs["LabDate"] + "',null,'" + rs["LabValue"] + "','','','External')", conn_mindU);
                    sqlm.ExecuteNonQuery();
                }
            }
            rs.Close();

            // load Biopsy labs
            if (app != "")
            {
                sql = new SqlCommand("SELECT * FROM " + app + "Biopsies" +
                " WHERE PatientID = " + patientId +
                " AND BiopsyDt between '" + labBegDt + " 00:00:00' and '" + labEndDt + " 23:59:59'" +
                " AND BiopsyCode not in ('Comments','Entered By')", conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('" + rs["BiopsyCode"] + "','" + rs["BiopsyDt"] + "',null,'" + rs["BiopsyValue"].ToString().Replace("'", "''") + "','','','UWMC')", conn_mindU);
                    sqlm.ExecuteNonQuery();
                }
            }
            else
            {
                sql = new SqlCommand("SELECT DISTINCT BiopsyDate,Rejection" +
                " FROM Biopsy" +
                " WHERE PatientID = " + patientId +
                " AND BiopsyDate between '" + labBegDt + " 00:00:00' and '" + labEndDt + " 23:59:59'" +
                " AND Rejection <> ''", conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('Rejection','" + rs["BiopsyDate"] + "',null,'" + rs["Rejection"] + "','','','UWMC')", conn_mindU);
                    sqlm.ExecuteNonQuery();
                }
            }
            rs.Close();
            sqlm = new SqlCommand("CREATE INDEX " + labTable + "_idx ON " + labTable + " (mcode,collect_dttm)", conn_mindU);
            sqlm.ExecuteNonQuery();
            sqlm = new SqlCommand("DROP TABLE " + labTable + "_dt", conn_mindH);
            sqlm.ExecuteNonQuery();
            sqlm = new SqlCommand("CREATE TABLE " + labTable + "_dt (collect_dttm datetime,origin varchar(8))", conn_mindH);
            sqlm.ExecuteNonQuery();
            sqlm = new SqlCommand("SELECT DISTINCT collect_dttm,origin FROM " + labTable + " ORDER BY collect_dttm desc", conn_mindU);
            rsm = sqlm.ExecuteReader();
            while (rsm.Read())
            {
                sqlm = new SqlCommand("INSERT INTO " + labTable + "_dt VALUES('" + rsm["collect_dttm"] + "','" + rsm["origin"] + "')", conn_mindH);
                sqlm.ExecuteNonQuery();
            }
            rsm.Close();

            // display lab hdr
            Response.Write("<br><br><table border=0 cellpadding=0 cellspacing=0 width=500 style='font:10pt Arial'>\n" +
            "<tr valign=top>" +
            "<td><form action=HCVReview.aspx?process=1&action=FromTo&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + " method=post name=immunosupDt>" +
            "<b>Labs from <input type=text name=labBegDt size=8 onBlur=\"validate_date(this,'Start Date')\" value=" + labBegDt + "> " +
            "to <input type=text name=labEndDt size=8 onBlur=\"validate_date(this,'End Date')\" value=" + labEndDt + "> " +
            "<input type=submit name=btnSubmit value=Submit>" +
            "</form></td>" +
            "<td><form action=HCVReview.aspx?process=1&action=Back&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + " method=post name=mthBk onSubmit='return ValidateForm(this)'>" +
            "Go <input type=text name=monthsBack size=1 value=" + Request["monthsBack"] + "> Months " +
            "<input type=submit name=btnSubmit value=Back>" +
            "<input type=hidden name=oldMonthsBack value=" + monthsBack + ">" +
            "</form></td></tr></table>\n" +
            "<form action=immunosupSave.aspx?MRN=" + MRN + "&ID=" + patientId + "&app=" + app + "&list=" + list + " method=post>\n" +
            "<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n" +
            "<tr><td align=center bgcolor=#dbdbdb>Date</td>");

            // display lab dates
            sqlm = new SqlCommand("SELECT DISTINCT collect_dttm,origin FROM " + labTable + " ORDER BY collect_dttm desc", conn_mindU);
            rsm = sqlm.ExecuteReader();
            while (rsm.Read())
            {
                Response.Write("<td align=center nowrap>" + function.trim12AM(rsm["collect_dttm"].ToString()) + "<br>" + rsm["origin"] + "</td>");
                ++cols;
            }
            rsm.Close();
            Response.Write("</tr>\n");
            if (cols > 100)
            {
                Response.Write("</table>\n<p><font color=red size=+1>Please narrow your date range, because lab dates exceed maximum of 100 per screen.</p></body></html>");
                return;
            }
            // display labs
            if (app == "lung")
            {
                Response.Write(getLabs("Immunosuppression"));
                Response.Write(getLabs("Biopsy"));
                Response.Write(getLabs("Chemistry"));
                Response.Write(getLabs("Hematology"));
                Response.Write(getLabs("Immunosuppression1"));
                Response.Write(getLabs("Liver Function"));
                Response.Write(getLabs("Lipids/Nutrition"));
                Response.Write(getLabs("Antibiotics"));
                Response.Write(getLabs("Blood Gas"));
                Response.Write(getLabs("Iron Studies"));
                Response.Write(getLabs("Coagulation"));
                Response.Write(getLabs("Urinalysis"));
                Response.Write(getLabs("Creat Clear"));
                Response.Write(getLabs("Osteoporosis"));
                Response.Write(getLabs("Thyroid"));
                Response.Write(getLabs("Rheumatology"));
                Response.Write(getLabs("Virology"));
                Response.Write(getLabs("Admin"));
            }
            else
            {
                Response.Write(getLabs("Chemistry"));
                Response.Write(getLabs("Hematology"));
                Response.Write(getLabs("Coagulation"));
                Response.Write(getLabs("Liver Function"));
                
                Response.Write(getLabs("Other Labs"));
                if (app == "") Response.Write(getLabs("Virology"));
                Response.Write(getLabs("Biopsy"));
                Response.Write(getLabs("Immunosuppression"));
            }
            Response.Write("</table></form>\n");
            sqlm = new SqlCommand("DROP TABLE " + labTable, conn_mindU);
            sqlm.ExecuteNonQuery();
            sqlm = new SqlCommand("DROP TABLE " + labTable + "_dt", conn_mindH);
            sqlm.ExecuteNonQuery();
            conn_mindU.Close();
            conn_mindH.Close();

            // display other labs
            sql = new SqlCommand("SELECT * FROM LabValueOther" +
            " WHERE PatientID = " + patientId +
            " ORDER BY LabDate desc,Type", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                if (firstRec)
                {
                    Response.Write("<br><b>Other Lab Results</b><br>\n" +
                    "<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n" +
                    "<tr bgcolor=#dbdbdb><td align=center>Date</td><td align=center>Type</td><td align=center>Result</td><td align=center>Comments</td><td align=center>Entered By</td></tr>\n");
                    firstRec = false;
                }
                Response.Write("<tr><td align=center>" + function.trim12AM(rs["LabDate"].ToString()) + "</td>" +
                "<td align=center>" + rs["Type"] + "</td>" +
                "<td align=center>" + rs["Result"] + "</td>" +
                "<td>" + rs["Comments"] + "</td>" +
                "<td align=center>" + rs["EntryBy"] + "</td></tr>\n");
            }
            rs.Close();
            Response.Write("</table></body></html>");
            conn_max.Close();
            conn_max1.Close();
        }

        // getLabs
        protected string getLabs(String labCat)
        {
            String htm, oddColor = "#E0FFFF", evnColor = "white", bgColor = oddColor, labType, collectDt;
            SqlCommand sql;
            SqlDataReader rs = null;
            SqlCommand sqlm, sqlm1;
            SqlDataReader rsm = null, rsm1 = null;
            htm = "<tr><td colspan=" + cols + "><font size=2><b>" + labCat.Replace("1", "") + "</td></tr>\n";

            sql = new SqlCommand("SELECT LabType,mcode" +
            " FROM " + app + "LabCode" +
            " WHERE LabCat = '" + labCat + "'" +
            " AND LabType not in ('MELD Score','From/Entered By')" + immunoType +
            " ORDER BY LabCatSeq", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                labType = (String)rs["LabType"];
                htm = htm + "<tr valign=middle bgcolor=" + bgColor + "><td align=center bgcolor=#dbdbdb>" + labType + "</td>";

                sqlm = new SqlCommand("SELECT * FROM " + labTable + "_dt", conn_mindH);
                rsm = sqlm.ExecuteReader();
                while (rsm.Read())
                {
                    collectDt = rsm["collect_dttm"].ToString();
                    if (labType.IndexOf(" dose") > -1)
                        htm = htm + getDose(labType,function.trimTime(collectDt));
                    else if (labType.IndexOf(" goal") > -1)
                        htm = htm + getGoal(labType,collectDt,(String)rsm["origin"]);
                    else if (labType.IndexOf(" order") > -1)
                        htm = htm + getOrder(labType,collectDt,(String)rsm["origin"]);
                    else if (app == "lung" && labType.IndexOf(" comment") > -1)
                        htm = htm + getComment(labType,collectDt,(String)rsm["origin"]);
                    else if (rs["mcode"].ToString().Length == 0)
                        htm = htm + getOther(labType,collectDt,(String)rsm["origin"]);
                    else
                    {
                        sqlm1 = new SqlCommand("SELECT result,result_txt,abn_flag,result_status FROM " + labTable +
                        " WHERE mcode in ('" + rs["mcode"].ToString().Replace(",", "','") + "')" +
                        " AND collect_dttm = '" + collectDt + "'", conn_mindU);
                        rsm1 = sqlm1.ExecuteReader();
                        if (rsm1.Read())
                        {
                            if ((String)rsm1["result_status"] == "P")
                                htm = htm + "<td align=center>Pending</td>";
                            else if (rsm1["result"].ToString().Length > 0)
                            {
                                htm = htm + "<td align=center>" + rsm1["result"] + " <font color=red>" + rsm1["abn_flag"] + "</font>";
                                if (rsm1["result_txt"].ToString().Length > 0) htm = htm + "<br>" + rsm1["result_txt"];
                                htm = htm + "</td>";
                            }
                            else if (rsm1["result_txt"].ToString().Length > 0)
                                htm = htm + "<td align=center>" + rsm1["result_txt"] + "</td>";
                            else htm = htm + "<td>&nbsp</td>";
                        }
                        else htm = htm + "<td>&nbsp</td>";
                        rsm1.Close();
                    }
                }
                rsm.Close();
                htm = htm + "</tr>\n";
                if (bgColor == oddColor) bgColor = evnColor;
                else bgColor = oddColor;
            }
            rs.Close();
            return htm;
        }

        // getDose
        protected string getDose(String labType,String collectDt)
        {
            String htm = "", immuno = "", category = "", mySql;

            if (labType == "Sirol dose") immuno = "Sirolimus";
            else if (labType == "Everol dose") immuno = "Everolimus";
            else if (labType == "CSA dose") immuno = "CSA,Neoral";
            else if (labType == "Tacro dose") immuno = "Tac,Prograf";
            else if (labType == "Antimetabolite dose") category = "Antimetabolite";
            else if (labType == "Steroid dose") category = "Steroid";
            else if (labType == "Antibody dose") category = "Antibody";
            else if (labType == "HCV Meds dose") category = "HCVTreatment";
            else if (labType == "Cytokine Inhib dose") category = "Cytokine Inhibitor";
            else if (labType == "Neupogen dose") category = "Neupogen";
            else if (labType == "Antifungal dose") category = "Antifungal";
            else if (labType == "Antiviral dose") category = "Antiviral";
            else if (labType == "Other dose") category = "Other";

            if (immuno.Length > 0)
            {
                mySql = "SELECT Dosage=isnull(Dose,'')+' '+isnull(Frequency,'')" +
                " FROM immunosup" +
                " WHERE PatientID = " + patientId +
                " AND Immuno in ('" + immuno.Replace(",", "','") + "')";
            }
            else if (category != "Other")
            {
                mySql = "SELECT Dosage=isnull(Immuno,'')+': '+isnull(Dose,'')+' '+isnull(Frequency,'')" +
                " FROM immunosup" +
                " WHERE PatientID = " + patientId +
                " AND Category = '" + category + "'";
            }
            else
            {
                mySql = "SELECT Dosage=isnull(Immuno,'')+': '+isnull(Dose,'')+' '+isnull(Frequency,'')" +
                " FROM immunosup" +
                " WHERE PatientID = " + patientId +
                " AND (Category = 'Other' OR Immuno in ('Modified CSA','Sang Cy A'))";
            }
            SqlCommand sql2 = new SqlCommand(mySql +
            " AND StartDate < '" + collectDt + "'" +
            " AND (StopDate is null OR StopDate >= '" + collectDt + "')" +
            " ORDER BY StartDate desc", conn_max1);
            SqlDataReader rs2 = sql2.ExecuteReader();
            
                htm = htm + "<td align=center>" ;
                while (rs2.Read())
                {
                    htm = htm + rs2["Dosage"] + "<br>";
                }
                htm = htm + "&nbsp</td>";
            
            rs2.Close();
            return htm;
        }

        // getGoal
        protected string getGoal(String labType,String collectDt,String origin)
        {
            String htm = "", goal = "";

            if (labType == "Sirol goal") goal = "SirolGoal";
            else if (labType == "Everol goal") goal = "EverolGoal";
            else if (labType == "CSA goal") goal = "CSAGoal";
            else if (labType == "Tacro goal") goal = "TacroGoal";

            SqlCommand sql2 = new SqlCommand("SELECT ReviewID,MDReview,Removed," + goal +
            " FROM ImmunoReview" +
            " WHERE PatientID = " + patientId +
            " AND LabDate = '" + collectDt + "'", conn_max1);
            SqlDataReader rs2 = sql2.ExecuteReader();
            if (rs2.Read())
            {
                if (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["Removed"])
                    htm = htm + "<td align=center><font color=green>" + rs2[3] + "</td>";
                else if (organ != "Liver" && (!noImmunoChange || (noImmunoChange && origin != "External")))
                    htm = htm + "<td align=center><input type=text style='font-size:8pt;color:green' name='txt" + goal + (int)rs2["ReviewID"] + "' value='" + rs2[3] + "' size=18 maxlength=50></td>";
                else htm = htm + "<td>&nbsp</td>";
            }
            else htm = htm + "<td>&nbsp</td>";
            rs2.Close();
            return htm;
        }

        // getOrder
        protected string getOrder(String labType,String collectDt,String origin)
        {
            String htm = "", order = "", chk = " checked";
            int reviewId;

            if (labType == "Sirol order") order = "SirolOrder";
            else if (labType == "Everol order") order = "EverolOrder";
            else if (labType == "CSA order") order = "CSAOrder";
            else if (labType == "Tacro order") order = "TacroOrder";
            else if (labType == "Antimetabolite order") order = "MMFOrder";
            else if (labType == "Steroid order") order = "SteroidOrder";
            else if (labType == "Antibody order") order = "AntibodyOrder";
            else if (labType == "Cytokine Inhib order") order = "CytokineInhibitorOrder";
            else if (labType == "Neupogen order") order = "NeupogenOrder";
            else if (labType == "Antifungal order") order = "AntifungalOrder";
            else if (labType == "Antiviral order") order = "AntiviralOrder";
            else if (labType == "Other order") order = "OtherOrder";
            else if (labType == "Lab order") order = "BMPFlag=isnull(BMPFlag,0),CBCFlag=isnull(CBCFlag,0),CSAFlag=isnull(CSAFlag,0),CylexFlag=isnull(CylexFlag,0),MPAFlag=isnull(MPAFlag,0),SirolFlag=isnull(SirolFlag,0),TacroFlag=isnull(TacroFlag,0)";

            SqlCommand sql2 = new SqlCommand("SELECT ReviewID,MDReview,Removed," + order +
            " FROM ImmunoReview" +
            " WHERE PatientID = " + patientId +
            " AND LabDate = '" + collectDt + "'", conn_max1);
            SqlDataReader rs2 = sql2.ExecuteReader();
            if (rs2.Read())
            {
                reviewId = (int)rs2["ReviewID"];
                if (labType == "Lab order")
                {
                    htm = htm + "<td align=center>BMP<input type=checkbox name=BMPFlag" + reviewId;
                    if ((bool)rs2["BMPFlag"]) htm = htm + chk;
                    htm = htm + "><br>CBC<input type=checkbox name=CBCFlag" + reviewId;
                    if ((bool)rs2["CBCFlag"]) htm = htm + chk;
                    htm = htm + "><br>CSA<input type=checkbox name=CSAFlag" + reviewId;
                    if ((bool)rs2["CSAFlag"]) htm = htm + chk;
                    htm = htm + "><br>Cylex<input type=checkbox name=CylexFlag" + reviewId;
                    if ((bool)rs2["CylexFlag"]) htm = htm + chk;
                    htm = htm + "><br>MPA<input type=checkbox name=MPAFlag" + reviewId;
                    if ((bool)rs2["MPAFlag"]) htm = htm + chk;
                    htm = htm + "><br>Sirol<input type=checkbox name=SirolFlag" + reviewId;
                    if ((bool)rs2["SirolFlag"]) htm = htm + chk;
                    htm = htm + "><br>Tacro<input type=checkbox name=TacroFlag" + reviewId;
                    if ((bool)rs2["TacroFlag"]) htm = htm + chk;
                    htm = htm + "></td>";
                }
                else if (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["Removed"])
                    htm = htm + "<td align=center>" + rs2[3] + "</td>";
                else if (organ == "Liver" || (organ != "Liver" && !noImmunoChange) || (organ != "Liver" && noImmunoChange && origin != "External"))
                    htm = htm + "<td align=center><input type=text style='font-size:8pt' name='txt" + order + reviewId + "' value='" + rs2[3] + "' size=18 maxlength=50></td>";
                else htm = htm + "<td>&nbsp</td>";
            }
            else htm = htm + "<td>&nbsp</td>";
            rs2.Close();
            return htm;
        }

        // getComment
        protected string getComment(String labType,String collectDt,String origin)
        {
            String htm = "", comment = "";

            if (labType == "Tacro comment") comment = "TacroComment";
            else if (labType == "CSA comment") comment = "CSAComment";
            else if (labType == "Sirol comment") comment = "SirolComment";
            else if (labType == "Antimetabolite comment") comment = "AntimetaboliteComment";
            else if (labType == "Neupogen comment") comment = "NeupogenComment";
            else if (labType == "Steroid comment") comment = "SteroidComment";
            else if (labType == "Antifungal comment") comment = "AntifungalComment";
            else if (labType == "Antibody comment") comment = "AntibodyComment";
            else if (labType == "Cytokine Inhib comment") comment = "CytokineInhibitorComment";
            else if (labType == "Antiviral comment") comment = "AntiviralComment";
            else if (labType == "Other comment") comment = "OtherComment";

            SqlCommand sql2 = new SqlCommand("SELECT ReviewID,MDReview,Removed," + comment +
            " FROM ImmunoReview" +
            " WHERE PatientID = " + patientId +
            " AND LabDate = '" + collectDt + "'", conn_max1);
            SqlDataReader rs2 = sql2.ExecuteReader();
            if (rs2.Read())
            {
                if (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["Removed"])
                    htm = htm + "<td align=center>" + rs2[3] + "</td>";
                else if (!noImmunoChange || (noImmunoChange && origin != "External"))
                    htm = htm + "<td align=center><input type=text style='font-size:8pt' name='txt" + comment + (int)rs2["ReviewID"] + "' value='" + rs2[3] + "' size=18 maxlength=50></td>";
                else htm = htm + "<td>&nbsp</td>";
            }
            else htm = htm + "<td>&nbsp</td>";
            rs2.Close();
            return htm;
        }

        // getOther
        protected string getOther(String labType,String collectDt,String origin)
        {
            String noChange, htm = "";

            SqlCommand sql2 = new SqlCommand("SELECT ReviewID,MDReview,ReviewDate,DatePtNotified,PtNotifiedBy,Addendum,AddendumBy,RNNote,RNNoteAuthenticated,Comments," +
            "NoChange,Removed=isnull(Removed,0),RemovedLiver=isnull(RemovedLiver,0),RemovedKP=isnull(RemovedKP,0),RemovedLung=isnull(RemovedLung,0),RemovedHeart=isnull(RemovedHeart,0)" +
            " FROM ImmunoReview" +
            " WHERE PatientID = " + patientId +
            " AND LabDate = '" + collectDt + "'", conn_max1);
            SqlDataReader rs2 = sql2.ExecuteReader();
            if (rs2.Read())
            {
                noChange = rs2["NoChange"].ToString();
                if (labType == "Comments")
                {
                    if (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["Removed"])
                        htm = htm + "<td align=center>" + rs2["Comments"] + "<input type=hidden name='txtComments" + rs2["ReviewID"] + "' value=\"" + rs2["Comments"] + "\"></td>";
                    else if (organ == "Liver" || (organ != "Liver" && !noImmunoChange) || (organ != "Liver" && noImmunoChange && origin != "External"))
                        htm = htm + "<td align=center><textarea style='font-size:8pt' rows=3 cols=10 name='txtComments" + rs2["ReviewID"] + "'>" + rs2["Comments"] + "</textarea></td>";
                    else htm = htm + "<td>&nbsp</td>";
                }
                else if (labType == "MD Check")
                {
                    if (list == "liver")
                    {
                        if (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["Removed"])
                        {
                            if (noChange == "True") htm = htm + "<td align=center>No Change</td>";
                            else if (noChange == "False") htm = htm + "<td align=center>Changes</td>";
                            else htm = htm + "<td>&nbsp</td>";
                        }
                        else
                        {
                            if (immunoMD.IndexOf("Nephrologist/Hepatologist") > -1) htm = htm + "<td align=center><input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=1>No Change<br>" +
                           "<input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=0>Changes" +
                           "<br><font color=red>needs nephrologist/hepatologist review</td>";
                            else if (immunoMD.IndexOf("Nephrologist/Liver Surgeon") > -1) htm = htm + "<td align=center><input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=1>No Change<br>" +
                             "<input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=0>Changes" +
                             "<br><font color=red>needs nephrologist/liver surgeon review</td>";
                            else if (immunoMD.IndexOf("Nephrologist") > -1) htm = htm + "<td align=center><font color=red>nephrologist review only</td>";
                            else htm = htm + "<td align=center><input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=1>No Change<br>" +
                            "<input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=0>Changes</td>";
                        }
                    }
                    else
                    {
                        if (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["Removed"])
                        {
                            if (noChange == "True") htm = htm + "<td align=center>No Change</td>";
                            else if (noChange == "False") htm = htm + "<td align=center>Changes</td>";
                            else htm = htm + "<td>&nbsp</td>";
                        }
                        else if (origin == "HMC")
                        {
                            htm = htm + "<td align=center><input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=1>No Change<br>" +
                            "<input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=0>Changes" +
                            "<br><font color=red>needs HMC records review</td>";
                        }
                        else if (!noImmunoChange || (noImmunoChange && origin != "External"))
                        {
                            htm = htm + "<td align=center><input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=1>No Change<br>" +
                             "<input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=0>Changes";
                            if (immunoMD.IndexOf("Nephrologist") > -1) htm = htm + "<br><font color=red>needs nephrologist/hepatologist review</td>";

                        }

                        else
                        {
                            htm = htm + "<td align=center><input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=1>No Change<br>" +
                            "<br><font color=red>local nephrologist following patient</font><br>" +
                            "Suggestion: <input type=text style='font-size:8pt' name='txtComments" + rs2["ReviewID"] + "' value=\"" + rs2["Comments"] + "\" size=18></td>";
                        }
                    }
                }
                else if (labType == "Date Stamp")
                {
                    htm = htm + "<td align=center>" + rs2["MDReview"] + "<br>" + rs2["ReviewDate"] + "</td>";
                }
                else if (labType == "Patient Notified")
                {
                    if (rs2["DatePtNotified"].ToString().Length > 0) htm = htm + "<td align=center>" + rs2["DatePtNotified"] + "</td>";
                    else htm = htm + "<td align=center><textarea style='font-size:8pt' rows=3 cols=10 name='txtDatePtNotified" + rs2["ReviewID"] + "'></textarea></td>";
                }
                else if (labType == "Pt Notified Stamp")
                {
                    htm = htm + "<td>" + rs2["PtNotifiedBy"] + "</td>";
                }
                else if (labType == "Addendum")
                {
                    if (organ == "Liver")
                    {
                        if ((bool)rs2["RemovedLiver"] || (bool)rs2["Removed"] || rs2["Addendum"].ToString().Length > 0)
                            htm = htm + "<td align=center>" + rs2["Addendum"] + "<input type=hidden name='txtAddendum" + rs2["ReviewID"] + "' value=\"" + rs2["Addendum"] + "\"></td>";
                        else
                            htm = htm + "<td align=center><textarea style='font-size:8pt' rows=3 cols=10 name='txtAddendum" + rs2["ReviewID"] + "'></textarea></td>";
                    }
                    else if (organ == "Lung")
                    {
                        if ((bool)rs2["RemovedLung"] || (bool)rs2["Removed"] || rs2["Addendum"].ToString().Length > 0)
                            htm = htm + "<td align=center>" + rs2["Addendum"] + "<input type=hidden name='txtAddendum" + rs2["ReviewID"] + "' value=\"" + rs2["Addendum"] + "\"></td>";
                        else
                            htm = htm + "<td align=center><textarea style='font-size:8pt' rows=3 cols=10 name='txtAddendum" + rs2["ReviewID"] + "'></textarea></td>";
                    }
                    else if (organ == "Heart")
                    {
                        if ((bool)rs2["RemovedHeart"] || (bool)rs2["Removed"] || rs2["Addendum"].ToString().Length > 0)
                            htm = htm + "<td align=center>" + rs2["Addendum"] + "<input type=hidden name='txtAddendum" + rs2["ReviewID"] + "' value=\"" + rs2["Addendum"] + "\"></td>";
                        else
                            htm = htm + "<td align=center><textarea style='font-size:8pt' rows=3 cols=10 name='txtAddendum" + rs2["ReviewID"] + "'></textarea></td>";
                    }
                    else
                    {
                        if (rs2["Addendum"].ToString().Length > 0)
                            htm = htm + "<td align=center>" + rs2["Addendum"] + "<input type=hidden name='txtAddendum" + rs2["ReviewID"] + "' value=\"" + rs2["Addendum"] + "\"></td>";
                        else
                            htm = htm + "<td align=center><textarea style='font-size:8pt' rows=3 cols=10 name='txtAddendum" + rs2["ReviewID"] + "'></textarea></td>";
                    }

                }
                else if (labType == "Addendum Stamp")
                {
                    htm = htm + "<td>" + rs2["AddendumBy"] + "</td>";
                }
                else if (labType == "RN Note Authentication")
                {
                    if (rs2["RNNoteAuthenticated"].ToString().Length > 0)
                    {
                        htm = htm + "<td align=center>" + rs2["RNNote"] + " by " + rs2["RNNoteAuthenticated"] + "<input type=hidden name='txtRNNote" + rs2["ReviewID"] + "' value=\"" + rs2["RNNote"] + "\">";
                        if (user_job == "Nurse")
                        {
                            if (organ == "Liver" && noChange == "True")
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterLNoImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a></td>";
                            else if (organ == "Lung" && noChange == "True")
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterLungNoImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a></td>";
                            else if (organ == "Heart" && noChange == "True")
                                htm = htm + "<br><a href=" + max1Url + "vbs/heart/reports/letterImmuno.asp?chg=0&ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a></td>";
                            else if (noChange == "True")
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterKPNoImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a></td>";
                        }
                    }
                    else
                    {
                        htm = htm + "<td align=center><textarea style='font-size:8pt' rows=3 cols=10 name='txtRNNote" + rs2["ReviewID"] + "'>" + rs2["RNNote"] + "</textarea>";
                        if (user_job == "Nurse")
                        {
                            htm = htm + "<br><input type=submit name='btnSubmit" + rs2["ReviewID"] + "' value='Send Order'>";
                            if (organ == "Liver" && noChange == "True")
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterLNoImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a></td>";
                            else if (organ == "Liver" && noChange == "False")
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterLImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a></td>";
                            else if (organ == "Lung" && noChange == "True")
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterLungNoImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a></td>";
                            else if (organ == "Lung" && noChange == "False")
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterLungImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a></td>";
                            else if (organ == "Heart" && noChange == "True")
                                htm = htm + "<br><a href=" + max1Url + "vbs/heart/reports/letterImmuno.asp?chg=0&ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a></td>";
                            else if (organ == "Heart" && noChange == "False")
                                htm = htm + "<br><a href=" + max1Url + "vbs/heart/reports/letterImmuno.asp?chg=1&ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a></td>";
                            else if (noChange == "True")
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterKPNoImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a></td>";
                            else if (noChange == "False")
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterKPImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a></td>";
                        }
                    }
                }
                else if (labType == "Remove" && user_job == "Nurse")
                {
                    if (organ == "Liver")
                    {
                        if ((bool)rs2["RemovedLiver"] || (bool)rs2["Removed"])
                            htm = htm + "<td align=center>V<input type=hidden name=txtRemovedLiver" + rs2["ReviewID"] + " value=" + Convert.ToInt32(rs2["RemovedLiver"]) + "></td>";
                        else
                            htm = htm + "<td align=center><input type=checkbox name=txtRemovedLiver" + rs2["ReviewID"] + " value=1></td>";
                    }
                    else if (organ == "Lung")
                    {
                        if ((bool)rs2["RemovedLung"] || (bool)rs2["Removed"])
                            htm = htm + "<td align=center>V<input type=hidden name=txtRemovedLung" + rs2["ReviewID"] + " value=" + Convert.ToInt32(rs2["RemovedLung"]) + "></td>";
                        else
                            htm = htm + "<td align=center><input type=checkbox name=txtRemovedLung" + rs2["ReviewID"] + " value=1></td>";
                    }
                    else if (organ == "Heart")
                    {
                        if ((bool)rs2["RemovedHeart"] || (bool)rs2["Removed"])
                            htm = htm + "<td align=center>V<input type=hidden name=txtRemovedHeart" + rs2["ReviewID"] + " value=" + Convert.ToInt32(rs2["RemovedHeart"]) + "></td>";
                        else
                            htm = htm + "<td align=center><input type=checkbox name=txtRemovedHeart" + rs2["ReviewID"] + " value=1></td>";
                    }
                    else
                    {
                        if ((bool)rs2["RemovedKP"] || (bool)rs2["Removed"])
                            htm = htm + "<td align=center>V<input type=hidden name=txtRemovedKP" + rs2["ReviewID"] + " value=" + Convert.ToInt32(rs2["RemovedKP"]) + "></td>";
                        else
                            htm = htm + "<td align=center><input type=checkbox name=txtRemovedKP" + rs2["ReviewID"] + " value=1></td>";
                    }
                }
            }
            else htm = htm + "<td>&nbsp</td>";
            rs2.Close();
            return htm;
        }

        // toBool
        protected bool toBool(String val)
        {
            val = val.Trim();
            if (val.Length == 0 || val == "False" || val == "0") return false;
            else return true;
        }
    }
}