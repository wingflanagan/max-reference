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

namespace TxEpic.max.rpt
{
    public partial class lkdSumryRpt : System.Web.UI.Page
    {
        public int mth { get; set; }
        public int year { get; set; }
        public int cnt { get; set; }
        public int target { get; set; }
        public float days { get; set; }
        public string name { get; set; }
        public string desc { get; set; }
        public string row1 { get; set; }
        public string row2 { get; set; }
        public string col1 { get; set; }
        public string col2 { get; set; }
        public string force { get; set; }
        public string type { get; set; }
        public string dt { get; set; }
        
        protected void Page_Load(object sender, EventArgs e)
        {
            int mths=Convert.ToInt32(Request["mths"]),cols,cnt=0,tcnt=0,mcnt=0,scnt=0,pcnt=0;
            String conn_maxStr=(String)Session["conn_max"],rptBegDt=DateTime.Now.AddMonths(-mths).Month+"/1/"+DateTime.Now.AddMonths(-mths).Year,rptEndDt=DateTime.Now.Month+"/"+DateTime.Now.Day+"/"+DateTime.Now.Year,mySql,sqld="",htm,patStatus,donorType,bgColor;
            float acnt,days,adays=0,sadays,tdays,delta;
            double pct=0;
            SqlCommand sql;
            SqlDataReader rs = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            function.LogAccess((String)Session["user_id"],"kpl",Request.ServerVariables["PATH_INFO"],null,null,conn_maxStr);
            
            cols = mths + 5;
            htm = "<HTML><BODY BGCOLOR=WHITE style='font:10pt Arial'><HEAD><TITLE>LKD Summary Report</TITLE></HEAD>\n" +
            "<TABLE BORDER=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>\n" +
            "<TR><TD COLSPAN=" + cols + " BGCOLOR=purple ALIGN=CENTER><FONT COLOR=WHITE SIZE=+2><B>LKD Summary<BR>" +
            "<FONT SIZE=+1>Referral Range: " + rptBegDt + " - " + rptEndDt + "</TD></TR><TR></TR>\n" +
            "<TR><TD COLSPAN=" + cols + " BGCOLOR=purple ALIGN=CENTER><FONT COLOR=WHITE SIZE=+1><B>Average Days Spent in Each Phase</TD></TR><TR></TR>\n" +
            "<TR><TD ALIGN=RIGHT>Month of Referral</TD>";
            
            List<lkdSumryRpt> refMths = new List<lkdSumryRpt>();
            for (int mth=mths; mth > -1; mth--)
            {
            	mySql = "SELECT datepart(month,dateadd(month,-" + mth + ",getdate())),datepart(year,dateadd(month,-" + mth + ",getdate()))";
            	sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
            	if (rs.Read())
            	{
            	    htm = htm + "<TD ALIGN=CENTER><B>" + rs.GetInt32(0) + "-" + rs.GetInt32(1) + "</TD>";            	
            	    refMths.Add(new lkdSumryRpt { mth = rs.GetInt32(0),year = rs.GetInt32(1) });
            	}
            	rs.Close();
            }
            htm = htm + "<TD ALIGN=CENTER><B><I>AVG*</TD><TD ALIGN=CENTER BGCOLOR=#9999cc><FONT COLOR=WHITE><B>Target</TD><TD ALIGN=CENTER BGCOLOR=#9999cc><FONT COLOR=WHITE><B>Delta</TD></TR>\n";
            List<lkdSumryRpt> refMtht = new List<lkdSumryRpt>();
            
            List<lkdSumryRpt> patPhases = new List<lkdSumryRpt>();
            patPhases.Add(new lkdSumryRpt { name = "Total New Referrals",desc = "<font color=gray><b><i>Total New Referrals (# of patients)", target = 0 });
            patPhases.Add(new lkdSumryRpt { name = "New Referral",desc = "<b>NEW REFERRAL:</b> Date referral comes in", target = 7 });
            patPhases.Add(new lkdSumryRpt { name = "Screening Completed",desc = "<b>SCREENING COMPLETED:</b> Initial screening completed", target = 4 });
            patPhases.Add(new lkdSumryRpt { name = "ROI Received",desc = "<b>ROI RECEIVED:</b> ROI received and records requested", target = 4 });
            patPhases.Add(new lkdSumryRpt { name = "Records Received",desc = "<b>RECORDS RECEIVED:</b> Medical records received", target = 4 });
            patPhases.Add(new lkdSumryRpt { name = "Records Reviewed",desc = "<b>RECORDS REVIEWED:</b> Records reviewed and cleared or denied", target = 7 });
            patPhases.Add(new lkdSumryRpt { name = "Work-up",desc = "<b>WORK-UP:</b> 1st attempt at Patient Scheduling", target = 75 });
            //patPhases.Add(new lkdSumryRpt { name = "Local Lab",desc = "&nbsp;&nbsp;&nbsp;<i>LOCAL LAB", target = 30 });
            //patPhases.Add(new lkdSumryRpt { name = "Outside Lab",desc = "&nbsp;&nbsp;&nbsp;<i>OUTSIDE LAB", target = 45 });
            patPhases.Add(new lkdSumryRpt { name = "Evaluation",desc = "<b>EVALUATION:</b> Date of 1st clinic visit", target = 14 });
            patPhases.Add(new lkdSumryRpt { name = "Selection",desc = "<b>SELECTION:</b> Review of patient at conference and cleared or denied", target = 19 });
            patPhases.Add(new lkdSumryRpt { name = "Pre-op",desc = "<b>PRE-OP:</b> 1st attempt at Patient Scheduling", target = 40 });
            
            foreach (var patPhase in patPhases)
            {
            	tcnt = 0;
            	mcnt = 0;
            	tdays = 0;
            	htm = htm + "<TR><TD>" + patPhase.desc + "</TD>";
            	foreach (var refMth in refMths)
            	{
            	    days = 0;
            	    cnt = 0;
            	    mySql = "SELECT DISTINCT a.[Donor Type],b.*" +
            	    " FROM ListReferrals a,max_adm.qLKDFLow b" +
            	    " WHERE a.PatientType = 'Donor'" +
            	    " AND a.Organ = 'Kidney'" +
            	    " AND datepart(month,a.ReferralDate) = " + refMth.mth +
            	    " AND datepart(year,a.ReferralDate) = " + refMth.year +
            	    " AND a.ReferralID = b.ReferralID";
            	    sql = new SqlCommand(mySql, conn_max);
                    rs = sql.ExecuteReader();
            	    while (rs.Read())
            	    {
                        if (patPhase.name == "Total New Referrals") ++cnt;
                        else if (patPhase.name == "New Referral")
                        {
                            if (rs["LOTNewReferral"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTNewReferral"];
                            	++cnt;
                            }
                            else if (rs["RoiReceivedDate"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTNewReferralRoiReceived"];
                            	++cnt;
                            }
                            else if (rs["RecReceivedDate"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTNewReferralRecReceived"];
                            	++cnt;
                            }
                            else if (rs["MDReviewDate"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTNewReferralIntake"];
                            	++cnt;
                            }
                            else if (rs["StartWorkupDate"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTNewReferralWorkup"];
                            	++cnt;
                            }
                            else if (rs["DonorAppointDate"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTNewReferralMedEval"];
                            	++cnt;
                            }
                            else if (rs["CommitteeDate"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTNewReferralSelection"];
                            	++cnt;
                            }
                            else if (rs["PreOpDate"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTNewReferralPreOp"];
                            	++cnt;
                            }
                            else if (rs["OpDate"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTNewReferralDonated"];
                            	++cnt;
                            }
                            else if (rs["LOTCurrentNewReferral"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTCurrentNewReferral"];
                            	++cnt;
                            }
                        }
                        else if (patPhase.name == "Screening Completed")
                        {
                            if (rs["LOTIDAScreen"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTIDAScreen"];
                            	++cnt;
                            }
                            else if (rs["RecReceivedDate"].ToString().Length > 0 && rs["LOTIDAScreenRecReceived"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTIDAScreenRecReceived"];
                            	++cnt;
                            }
                            else if (rs["MDReviewDate"].ToString().Length > 0 && rs["LOTIDAScreenIntake"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTIDAScreenIntake"];
                            	++cnt;
                            }
                            else if (rs["StartWorkupDate"].ToString().Length > 0 && rs["LOTIDAScreenWorkup"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTIDAScreenWorkup"];
                            	++cnt;
                            }
                            else if (rs["DonorAppointDate"].ToString().Length > 0 && rs["LOTIDAScreenMedEval"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTIDAScreenMedEval"];
                            	++cnt;
                            }
                            else if (rs["CommitteeDate"].ToString().Length > 0 && rs["LOTIDAScreenSelection"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTIDAScreenSelection"];
                            	++cnt;
                            }
                            else if (rs["PreOpDate"].ToString().Length > 0 && rs["LOTIDAScreenPreOp"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTIDAScreenPreOp"];
                            	++cnt;
                            }
                            else if (rs["OpDate"].ToString().Length > 0 && rs["LOTIDAScreenDonated"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTIDAScreenDonated"];
                            	++cnt;
                            }
                            else if (rs["LOTCurrentIDAScreen"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTCurrentIDAScreen"];
                            	++cnt;
                            }
                        }
                        else if (patPhase.name == "ROI Received")
                        {
                            if (rs["LOTRoiReceived"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTRoiReceived"];
                            	++cnt;
                            }
                            else if (rs["MDReviewDate"].ToString().Length > 0 && rs["LOTRoiReceivedIntake"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTRoiReceivedIntake"];
                            	++cnt;
                            }
                            else if (rs["StartWorkupDate"].ToString().Length > 0 && rs["LOTRoiReceivedWorkup"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTRoiReceivedWorkup"];
                            	++cnt;
                            }
                            else if (rs["DonorAppointDate"].ToString().Length > 0 && rs["LOTRoiReceivedMedEval"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTRoiReceivedMedEval"];
                            	++cnt;
                            }
                            else if (rs["CommitteeDate"].ToString().Length > 0 && rs["LOTRoiReceivedSelection"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTRoiReceivedSelection"];
                            	++cnt;
                            }
                            else if (rs["PreOpDate"].ToString().Length > 0 && rs["LOTRoiReceivedPreOp"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTRoiReceivedPreOp"];
                            	++cnt;
                            }
                            else if (rs["OpDate"].ToString().Length > 0 && rs["LOTRoiReceivedDonated"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTRoiReceivedDonated"];
                            	++cnt;
                            }
                            else if (rs["LOTCurrentRoiReceived"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTCurrentRoiReceived"];
                            	++cnt;
                            }
                        }
                        else if (patPhase.name == "Records Received")
                        {
                            if (rs["LOTRecReceived"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTRecReceived"];
                            	++cnt;
                            }
                            else if (rs["StartWorkupDate"].ToString().Length > 0 && rs["LOTRecReceivedWorkup"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTRecReceivedWorkup"];
                            	++cnt;
                            }
                            else if (rs["DonorAppointDate"].ToString().Length > 0 && rs["LOTRecReceivedMedEval"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTRecReceivedMedEval"];
                            	++cnt;
                            }
                            else if (rs["CommitteeDate"].ToString().Length > 0 && rs["LOTRecReceivedSelection"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTRecReceivedSelection"];
                            	++cnt;
                            }
                            else if (rs["PreOpDate"].ToString().Length > 0 && rs["LOTRecReceivedPreOp"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTRecReceivedPreOp"];
                            	++cnt;
                            }
                            else if (rs["OpDate"].ToString().Length > 0 && rs["LOTRecReceivedDonated"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTRecReceivedDonated"];
                            	++cnt;
                            }
                            else if (rs["LOTCurrentRecReceived"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTCurrentRecReceived"];
                            	++cnt;
                            }
                        }
                        else if (patPhase.name == "Records Reviewed")
                        {
                            if (rs["LOTIntake"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTIntake"];
                            	++cnt;
                            }
                            else if (rs["DonorAppointDate"].ToString().Length > 0 && rs["LOTIntakeMedEval"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTIntakeMedEval"];
                            	++cnt;
                            }
                            else if (rs["CommitteeDate"].ToString().Length > 0 && rs["LOTIntakeSelection"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTIntakeSelection"];
                            	++cnt;
                            }
                            else if (rs["PreOpDate"].ToString().Length > 0 && rs["LOTIntakePreOp"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTIntakePreOp"];
                            	++cnt;
                            }
                            else if (rs["OpDate"].ToString().Length > 0 && rs["LOTIntakeDonated"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTIntakeDonated"];
                            	++cnt;
                            }
                            else if (rs["LOTCurrentIntake"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTCurrentIntake"];
                            	++cnt;
                            }
                        }
                        else if (patPhase.name == "Work-up")
                        {
                            if (rs["LOTWorkup"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTWorkup"];
                            	++cnt;
                            }
                            else if (rs["CommitteeDate"].ToString().Length > 0 && rs["LOTWorkupSelection"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTWorkupSelection"];
                            	++cnt;
                            }
                            else if (rs["PreOpDate"].ToString().Length > 0 && rs["LOTWorkupPreOp"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTWorkupPreOp"];
                            	++cnt;
                            }
                            else if (rs["OpDate"].ToString().Length > 0 && rs["LOTWorkupDonated"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTWorkupDonated"];
                            	++cnt;
                            }
                            else if (rs["LOTCurrentWorkup"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTCurrentWorkup"];
                            	++cnt;
                            }
                        }
                        else if (patPhase.name == "Evaluation")
                        {
                            if (rs["LOTMedEval"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTMedEval"];
                            	++cnt;
                            }
                            else if (rs["PreOpDate"].ToString().Length > 0 && rs["LOTMedEvalPreOp"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTMedEvalPreOp"];
                            	++cnt;
                            }
                            else if (rs["OpDate"].ToString().Length > 0 && rs["LOTMedEvalDonated"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTMedEvalDonated"];
                            	++cnt;
                            }
                            else if (rs["LOTCurrentMedEval"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTCurrentMedEval"];
                            	++cnt;
                            }
                        }
                        else if (patPhase.name == "Selection")
                        {
                            if (rs["LOTSelection"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTSelection"];
                            	++cnt;
                            }
                            else if (rs["OpDate"].ToString().Length > 0 && rs["LOTSelectionDonated"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTSelectionDonated"];
                            	++cnt;
                            }
                            else if (rs["LOTCurrentSelection"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTCurrentSelection"];
                            	++cnt;
                            }
                        }
                        else if (patPhase.name == "Pre-op")
                        {
                            if (rs["LOTPreOp"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTPreOp"];
                            	++cnt;
                            }
                            else if (rs["LOTCurrentPreOp"].ToString().Length > 0)
                            {
                            	days = days + (int)rs["LOTCurrentPreOp"];
                            	++cnt;
                            }
                        }
                    }
            	    rs.Close();
            	    if (cnt > 0)
            	    {
                        ++mcnt;
                        if (patPhase.name == "Total New Referrals")
                        {
            	    	    htm = htm + "<TD ALIGN=CENTER><font color=gray><b><i>" + cnt + "</TD>";
            	    	    tcnt = tcnt + cnt;
            	    	}
                        else
                        {
            	    	    adays = days/cnt;
            	    	    htm = htm + "<TD ALIGN=CENTER>" + adays.ToString("N0") + "</TD>";
            	    	    tdays = tdays + adays;
            	    	}
            	    }
            	    else htm = htm + "<TD>&nbsp</TD>";
            	    if (patPhase.name == "Total New Referrals") refMtht.Add(new lkdSumryRpt { mth = refMth.mth,year = refMth.year,cnt = cnt });
            	}
                if (patPhase.name == "Total New Referrals" && mcnt > 0)
                {
            	    acnt = tcnt/mcnt;
            	    htm = htm + "<TD ALIGN=CENTER><font color=gray><b><i>" + acnt.ToString("N0") + "</TD><TD>&nbsp</TD><TD>&nbsp</TD></TR>\n";
            	}
                else if (mcnt > 0)
                {
            	    adays = tdays/mcnt;
            	    delta = adays - patPhase.target;
            	    if (delta >= 1) bgColor = "#dbdbdb";
            	    else bgColor = "lightyellow";
            	    
            	    htm = htm + "<TD ALIGN=CENTER><B>" + adays.ToString("N0") + "</TD>" +
                    "<TD ALIGN=CENTER><FONT COLOR=#9999cc><B>" + patPhase.target + "</TD>" +
                    "<TD ALIGN=CENTER BGCOLOR=" + bgColor + "><B>" + delta.ToString("N0") + "</TD></TR>\n";
                }
            }
            htm = htm + "</TABLE><I>Note: Time spent in phase is more accurate the older the referral date. A low recent average work-up time may be because the patient just entered that phase.</I><BR><BR><BR>\n";
            patPhases = new List<lkdSumryRpt>();
            patPhases.Add(new lkdSumryRpt { name = "Total New Referrals" });
            patPhases.Add(new lkdSumryRpt { name = "New Referral" });
            patPhases.Add(new lkdSumryRpt { name = "Screening Completed" });
            patPhases.Add(new lkdSumryRpt { name = "ROI Received" });
            patPhases.Add(new lkdSumryRpt { name = "Records Received" });
            patPhases.Add(new lkdSumryRpt { name = "Records Reviewed" });
            patPhases.Add(new lkdSumryRpt { name = "Work-up" });
            patPhases.Add(new lkdSumryRpt { name = "Evaluation" });
            patPhases.Add(new lkdSumryRpt { name = "Selection" });
            patPhases.Add(new lkdSumryRpt { name = "Pre-op" });

            List<lkdSumryRpt> rptMths = new List<lkdSumryRpt>();
            List<lkdSumryRpt> rpts = new List<lkdSumryRpt>();
            rpts.Add(new lkdSumryRpt { name = "All",row1 = "<i>Total # of donors",row2 = "<b>ALL</b> donors (days)",target = 0 });
            rpts.Add(new lkdSumryRpt { name = "Local",row1 = "<i># of LOCAL LAB donors",row2 = "<b>only LOCAL LAB</b> donors (days)",target = 120 });
            rpts.Add(new lkdSumryRpt { name = "Outside",row1 = "<i># of OUTSIDE LAB donors",row2 = "<b>only OUTSIDE LAB</b> donors (days)",target = 135 });
            
            foreach (var rpt in rpts)
            {
                if (rpt.name == "Local") sqld = " AND a.[Donor Type] like '%Local%'";
                else if (rpt.name == "Outside") sqld = " AND a.[Donor Type] like '%Outside%'";
                else sqld = "";
                
                foreach (var refMth in refMths)
                {
                    tdays = 0;
                    foreach (var patPhase in patPhases)
                    {
                        days = 0;
                        cnt = 0;
                        mySql = "SELECT DISTINCT b.*" +
                        " FROM ListReferrals a,max_adm.qLKDFLow b" +
                        " WHERE a.PatientType = 'Donor'" +
                        " AND a.Organ = 'Kidney'" +
                        " AND (a.PatientStatus = 'Donated' OR a.PatientStatus like 'Post-donation%')" + sqld +
                        " AND datepart(month,a.ReferralDate) = " + refMth.mth +
                        " AND datepart(year,a.ReferralDate) = " + refMth.year +
                        " AND a.ReferralID = b.ReferralID";
                        sql = new SqlCommand(mySql, conn_max);
                        rs = sql.ExecuteReader();
                        while (rs.Read())
                        {
                            if (patPhase.name == "Total New Referrals") ++cnt;
                            else if (patPhase.name == "New Referral")
                            {
                                if (rs["LOTNewReferral"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTNewReferral"];
                                    ++cnt;
                                }
                                else if (rs["RoiReceivedDate"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTNewReferralRoiReceived"];
                                    ++cnt;
                                }
                                else if (rs["RecReceivedDate"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTNewReferralRecReceived"];
                                    ++cnt;
                                }
                                else if (rs["MDReviewDate"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTNewReferralIntake"];
                                    ++cnt;
                                }
                                else if (rs["StartWorkupDate"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTNewReferralWorkup"];
                                    ++cnt;
                                }
                                else if (rs["DonorAppointDate"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTNewReferralMedEval"];
                                    ++cnt;
                                }
                                else if (rs["CommitteeDate"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTNewReferralSelection"];
                                    ++cnt;
                                }
                                else if (rs["PreOpDate"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTNewReferralPreOp"];
                                    ++cnt;
                                }
                                else if (rs["OpDate"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTNewReferralDonated"];
                                    ++cnt;
                                }
                                else if (rs["LOTCurrentNewReferral"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTCurrentNewReferral"];
                                    ++cnt;
                                }
                            }
                            else if (patPhase.name == "Screening Completed")
                            {
                                if (rs["LOTIDAScreen"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIDAScreen"];
                                    ++cnt;
                                }
                                else if (rs["RecReceivedDate"].ToString().Length > 0 && rs["LOTIDAScreenRecReceived"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIDAScreenRecReceived"];
                                    ++cnt;
                                }
                                else if (rs["MDReviewDate"].ToString().Length > 0 && rs["LOTIDAScreenIntake"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIDAScreenIntake"];
                                    ++cnt;
                                }
                                else if (rs["StartWorkupDate"].ToString().Length > 0 && rs["LOTIDAScreenWorkup"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIDAScreenWorkup"];
                                    ++cnt;
                                }
                                else if (rs["DonorAppointDate"].ToString().Length > 0 && rs["LOTIDAScreenMedEval"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIDAScreenMedEval"];
                                    ++cnt;
                                }
                                else if (rs["CommitteeDate"].ToString().Length > 0 && rs["LOTIDAScreenSelection"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIDAScreenSelection"];
                                    ++cnt;
                                }
                                else if (rs["PreOpDate"].ToString().Length > 0 && rs["LOTIDAScreenPreOp"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIDAScreenPreOp"];
                                    ++cnt;
                                }
                                else if (rs["OpDate"].ToString().Length > 0 && rs["LOTIDAScreenDonated"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIDAScreenDonated"];
                                    ++cnt;
                                }
                                else if (rs["LOTCurrentIDAScreen"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTCurrentIDAScreen"];
                                    ++cnt;
                                }
                            }
                            else if (patPhase.name == "ROI Received")
                            {
                                if (rs["LOTRoiReceived"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRoiReceived"];
                                    ++cnt;
                                }
                                else if (rs["MDReviewDate"].ToString().Length > 0 && rs["LOTRoiReceivedIntake"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRoiReceivedIntake"];
                                    ++cnt;
                                }
                                else if (rs["StartWorkupDate"].ToString().Length > 0 && rs["LOTRoiReceivedWorkup"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRoiReceivedWorkup"];
                                    ++cnt;
                                }
                                else if (rs["DonorAppointDate"].ToString().Length > 0 && rs["LOTRoiReceivedMedEval"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRoiReceivedMedEval"];
                                    ++cnt;
                                }
                                else if (rs["CommitteeDate"].ToString().Length > 0 && rs["LOTRoiReceivedSelection"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRoiReceivedSelection"];
                                    ++cnt;
                                }
                                else if (rs["PreOpDate"].ToString().Length > 0 && rs["LOTRoiReceivedPreOp"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRoiReceivedPreOp"];
                                    ++cnt;
                                }
                                else if (rs["OpDate"].ToString().Length > 0 && rs["LOTRoiReceivedDonated"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRoiReceivedDonated"];
                                    ++cnt;
                                }
                                else if (rs["LOTCurrentRoiReceived"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTCurrentRoiReceived"];
                                    ++cnt;
                                }
                            }
                            else if (patPhase.name == "Records Received")
                            {
                                if (rs["LOTRecReceived"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRecReceived"];
                                    ++cnt;
                                }
                                else if (rs["StartWorkupDate"].ToString().Length > 0 && rs["LOTRecReceivedWorkup"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRecReceivedWorkup"];
                                    ++cnt;
                                }
                                else if (rs["DonorAppointDate"].ToString().Length > 0 && rs["LOTRecReceivedMedEval"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRecReceivedMedEval"];
                                    ++cnt;
                                }
                                else if (rs["CommitteeDate"].ToString().Length > 0 && rs["LOTRecReceivedSelection"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRecReceivedSelection"];
                                    ++cnt;
                                }
                                else if (rs["PreOpDate"].ToString().Length > 0 && rs["LOTRecReceivedPreOp"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRecReceivedPreOp"];
                                    ++cnt;
                                }
                                else if (rs["OpDate"].ToString().Length > 0 && rs["LOTRecReceivedDonated"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRecReceivedDonated"];
                                    ++cnt;
                                }
                                else if (rs["LOTCurrentRecReceived"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTCurrentRecReceived"];
                                    ++cnt;
                                }
                            }
                            else if (patPhase.name == "Records Reviewed")
                            {
                                if (rs["LOTIntake"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIntake"];
                                    ++cnt;
                                }
                                else if (rs["DonorAppointDate"].ToString().Length > 0 && rs["LOTIntakeMedEval"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIntakeMedEval"];
                                    ++cnt;
                                }
                                else if (rs["CommitteeDate"].ToString().Length > 0 && rs["LOTIntakeSelection"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIntakeSelection"];
                                    ++cnt;
                                }
                                else if (rs["PreOpDate"].ToString().Length > 0 && rs["LOTIntakePreOp"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIntakePreOp"];
                                    ++cnt;
                                }
                                else if (rs["OpDate"].ToString().Length > 0 && rs["LOTIntakeDonated"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIntakeDonated"];
                                    ++cnt;
                                }
                                else if (rs["LOTCurrentIntake"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTCurrentIntake"];
                                    ++cnt;
                                }
                            }
                            else if (patPhase.name == "Work-up")
                            {
                                if (rs["LOTWorkup"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTWorkup"];
                                    ++cnt;
                                }
                                else if (rs["CommitteeDate"].ToString().Length > 0 && rs["LOTWorkupSelection"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTWorkupSelection"];
                                    ++cnt;
                                }
                                else if (rs["PreOpDate"].ToString().Length > 0 && rs["LOTWorkupPreOp"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTWorkupPreOp"];
                                    ++cnt;
                                }
                                else if (rs["OpDate"].ToString().Length > 0 && rs["LOTWorkupDonated"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTWorkupDonated"];
                                    ++cnt;
                                }
                                else if (rs["LOTCurrentWorkup"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTCurrentWorkup"];
                                    ++cnt;
                                }
                            }
                            else if (patPhase.name == "Evaluation")
                            {
                                if (rs["LOTMedEval"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTMedEval"];
                                    ++cnt;
                                }
                                else if (rs["PreOpDate"].ToString().Length > 0 && rs["LOTMedEvalPreOp"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTMedEvalPreOp"];
                                    ++cnt;
                                }
                                else if (rs["OpDate"].ToString().Length > 0 && rs["LOTMedEvalDonated"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTMedEvalDonated"];
                                    ++cnt;
                                }
                                else if (rs["LOTCurrentMedEval"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTCurrentMedEval"];
                                    ++cnt;
                                }
                            }
                            else if (patPhase.name == "Selection")
                            {
                                if (rs["LOTSelection"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTSelection"];
                                    ++cnt;
                                }
                                else if (rs["OpDate"].ToString().Length > 0 && rs["LOTSelectionDonated"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTSelectionDonated"];
                                    ++cnt;
                                }
                                else if (rs["LOTCurrentSelection"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTCurrentSelection"];
                                    ++cnt;
                                }
                            }
                            else if (patPhase.name == "Pre-op")
                            {
                                if (rs["LOTPreOp"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTPreOp"];
                                    ++cnt;
                                }
                                else if (rs["LOTCurrentPreOp"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTCurrentPreOp"];
                                    ++cnt;
                                }
                            }
                        }
                        rs.Close();
                        if (cnt > 0)
                        {
                            if (patPhase.name != "Total New Referrals")
                            {
                                adays = days / cnt;
                                tdays = tdays + adays;
                            }
                        }
                    }
            	    rptMths.Add(new lkdSumryRpt { name = rpt.name,mth = refMth.mth,year = refMth.year,cnt = cnt,days = tdays });
                }
            }
            htm = htm + "<TABLE BORDER=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>\n" +
            "<TR><TD COLSPAN=" + cols + " BGCOLOR=purple ALIGN=CENTER><FONT COLOR=WHITE SIZE=+1><B>Total Days-to-Donation for Donors</TD></TR><TR></TR>\n" +
            "<TR><TD ALIGN=RIGHT>Month of Referral</TD>";
            foreach (var refMth in refMths) htm = htm + "<TD ALIGN=CENTER><B>" + refMth.mth + "-" + refMth.year + "</TD>";
            htm = htm + "<TD ALIGN=CENTER><B><I>AVG*</TD><TD ALIGN=CENTER BGCOLOR=#9999cc><FONT COLOR=WHITE><B>Target</TD><TD ALIGN=CENTER BGCOLOR=#9999cc><FONT COLOR=WHITE><B>Delta</TD></TR>\n";
            foreach (var rpt in rpts)
            {
                htm = htm + "<TR><TD ALIGN=RIGHT>" + rpt.row1 + "</TD>";
                foreach (var rptMth in rptMths)
                {
                    if (rpt.name == rptMth.name)
                    {
                        if (rptMth.cnt > 0) htm = htm + "<TD ALIGN=CENTER>" + rptMth.cnt + "</TD>";
                        else htm = htm + "<TD>&nbsp</TD>";
                    }
                }
                htm = htm + "<TD>&nbsp</TD><TD>&nbsp</TD><TD>&nbsp</TD></TR>\n<TR><TD ALIGN=RIGHT>" + rpt.row2 + "</TD>";
                tdays = 0;
                mcnt = 0;
                foreach (var rptMth in rptMths)
                {
                    if (rpt.name == rptMth.name)
                    {
                        if (rptMth.days > 0)
                        {
                            htm = htm + "<TD ALIGN=CENTER><B>" + rptMth.days.ToString("N0") + "</TD>";
                            tdays = tdays + rptMth.days;
                            ++mcnt;
                        }
                        else htm = htm + "<TD>&nbsp</TD>";
                    }
                }
                if (mcnt > 0)
                {
            	    adays = tdays/mcnt;
            	    htm = htm + "<TD ALIGN=CENTER><B><I>" + adays.ToString("N0") + "</TD>";
            	    if (rpt.target > 0)
            	    {
            	      delta = adays - rpt.target;
            	      if (delta > 0) bgColor = "#dbdbdb";
            	      else bgColor = "lightyellow";
            	    
                      htm = htm + "<TD ALIGN=CENTER><FONT COLOR=#9999cc><B><I>" + rpt.target + "</TD>" +
                      "<TD ALIGN=CENTER BGCOLOR=" + bgColor + "><B><I>" + delta.ToString("N0") + "</TD></TR>\n";
                    }
                    else htm = htm + "<TD ALIGN=CENTER><FONT COLOR=#9999cc><B><I>N/A</TD><TD>&nbsp</TD></TR>\n";
                }
                else htm = htm + "<TD>&nbsp</TD><TD>&nbsp</TD><TD>&nbsp</TD></TR>\n";
            }
            cols = mths + 4;
            htm = htm + "</TABLE><BR><BR>\n<TABLE BORDER=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>\n" +
            "<TR><TD COLSPAN=" + cols + " BGCOLOR=purple ALIGN=CENTER><FONT COLOR=WHITE SIZE=+1><B>Patient Funnel (# of patients that made it to each phase)</TD></TR><TR></TR>\n" +
            "<TR><TD ALIGN=RIGHT>Month of Referral</TD>";

            foreach (var refMth in refMtht) htm = htm + "<TD ALIGN=CENTER><B>" + refMth.mth + "-" + refMth.year + "</TD>";
            htm = htm + "<TD ALIGN=CENTER><B>TOTAL</TD><TD ALIGN=CENTER BGCOLOR=#9999cc><FONT COLOR=WHITE><B>Pct</TD></TR>\n";
            patPhases = new List<lkdSumryRpt>();
            patPhases.Add(new lkdSumryRpt { name = "New Referral",desc = "<b>NEW REFERRAL:</b> Date referral comes in",dt = "" });
            patPhases.Add(new lkdSumryRpt { name = "Screening Completed",desc = "<b>SCREENING COMPLETED:</b> Initial screening completed",dt = "IDAScreenDate" });
            patPhases.Add(new lkdSumryRpt { name = "ROI Received",desc = "<b>ROI RECEIVED:</b> ROI received and records requested",dt = "RoiReceivedDate" });
            patPhases.Add(new lkdSumryRpt { name = "Records Received",desc = "<b>RECORDS RECEIVED:</b> Medical records received",dt = "RecReceivedDate" });
            patPhases.Add(new lkdSumryRpt { name = "Records Reviewed",desc = "<b>RECORDS REVIEWED:</b> Records reviewed and cleared or denied",dt = "MDReviewDate" });
            patPhases.Add(new lkdSumryRpt { name = "Work-up",desc = "<b>WORK-UP:</b> 1st attempt at Patient Scheduling",dt = "StartWorkupDate" });
            patPhases.Add(new lkdSumryRpt { name = "Evaluation",desc = "<b>EVALUATION:</b> Date of 1st clinic visit",dt = "DonorAppointDate" });
            patPhases.Add(new lkdSumryRpt { name = "Selection",desc = "<b>SELECTION:</b> Review of patient at conference and cleared or denied",dt = "CommitteeDate" });
            patPhases.Add(new lkdSumryRpt { name = "Pre-op",desc = "<b>PRE-OP:</b> 1st attempt at Patient Scheduling",dt = "PreOpDate" });
            patPhases.Add(new lkdSumryRpt { name = "Donated",desc = "<b>DONATED",dt = "OpDate" });
            
            foreach (var patPhase in patPhases)
            {
            	tcnt = 0;
            	htm = htm + "<TR><TD>" + patPhase.desc + "</TD>";
            	foreach (var refMth in refMtht)
            	{
            	    if (patPhase.name == "New Referral")
            	    {
            	    	htm = htm + "<TD ALIGN=CENTER><B><I>" + refMth.cnt + "</TD>";
                        tcnt = tcnt + refMth.cnt;
                    }
            	    else
            	    {
                        cnt = 0;
                        mySql = "SELECT DISTINCT a.PatientID,a.PatientStatus,b." + patPhase.dt +
                        " FROM ListReferrals a,max_adm.qLKDFLow b" +
                        " WHERE a.PatientType = 'Donor'" +
                        " AND a.Organ = 'Kidney'" +
                        " AND datepart(month,a.ReferralDate) = " + refMth.mth +
                        " AND datepart(year,a.ReferralDate) = " + refMth.year +
                        " AND a.ReferralID = b.ReferralID";
                        sql = new SqlCommand(mySql, conn_max);
                        rs = sql.ExecuteReader();
                        while (rs.Read())
                        {
                            if (patPhase.name == "Donated" && rs["PatientStatus"].ToString().ToLower().IndexOf("donat") > -1) ++cnt;
                            else if (rs[patPhase.dt].ToString().Length > 0) ++cnt;
                        }
                        rs.Close();
                        if (cnt > 0)
                        {
                            htm = htm + "<TD ALIGN=CENTER>" + cnt + "</TD>";
                            tcnt = tcnt + cnt;
                        }
                        else htm = htm + "<TD>&nbsp</TD>";
            	    }
            	}
            	htm = htm + "<TD ALIGN=CENTER><B><I>" + tcnt + "</TD>";
            	if (patPhase.name == "New Referral") pcnt = tcnt;
            	else if (tcnt > 0 && pcnt > 0)
            	{
                    pct = Math.Round(100*(double)tcnt/(double)pcnt,1);
                    htm = htm + "<TD ALIGN=CENTER><FONT COLOR=#9999cc><B>" + pct + "%</TD></TR>\n";
                }
                else htm = htm + "<TD>&nbsp</TD></TR>\n";
            }
            tcnt = 0;
            pcnt = 0;
            htm = htm + "<TR><TD ALIGN=RIGHT><B><I>Pct Donated</TD>";
            foreach (var refMth in refMtht)
            {
            	cnt = 0;
            	pct = 0;
                mySql = "SELECT cnt=count(DISTINCT PatientID)" +
                " FROM ListReferrals" +
                " WHERE PatientType = 'Donor'" +
                " AND [Donor Type] not like '%Outside eval%'" +
                " AND Organ = 'Kidney'" +
                " AND PatientStatus like '%donat%'" +
                " AND datepart(month,ReferralDate) = " + refMth.mth +
                " AND datepart(year,ReferralDate) = " + refMth.year;
            	sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
            	if (rs.Read()) cnt = (int)rs["cnt"];
            	rs.Close();
                tcnt = tcnt + cnt;
                pcnt = pcnt + refMth.cnt;
                if (cnt > 0 && refMth.cnt > 0)
                {
                    pct = Math.Round(100*(double)cnt/(double)refMth.cnt,1);
                    htm = htm + "<TD ALIGN=CENTER>" + pct + "%</TD>";
                }
                else htm = htm + "<TD>&nbsp</TD>";
            }
            if (pcnt > 0)
            {
                pct = Math.Round(100*(double)tcnt/(double)pcnt,1);
                htm = htm + "<TD ALIGN=CENTER><B>" + pct + "%</TD>";
            }
            else htm = htm + "<TD>&nbsp</TD>";
            
            htm = htm + "</TR></TABLE>\n<I>Note: Historically, some patients have skipped some evals and gone directly to selection. Current process dictates an eval before selection.</I><BR><BR><BR>\n" +
            "<TABLE BORDER=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>\n" +
            "<TR><TD COLSPAN=" + cols + " BGCOLOR=purple ALIGN=CENTER><FONT COLOR=WHITE SIZE=+1><B>Donor Statuses</TD></TR><TR></TR>\n" +
            "<TR><TD ALIGN=RIGHT><I>Month of Referral</TD>";
            foreach (var refMth in refMths) htm = htm + "<TD ALIGN=CENTER><B>" + refMth.mth + "-" + refMth.year + "</TD>";
            htm = htm + "<TD ALIGN=CENTER><B>TOTAL</TD><TD><FONT COLOR=GRAY><B><I>DRIVING FORCE</TD></TR>\n";

            patPhases = new List<lkdSumryRpt>();
            patPhases.Add(new lkdSumryRpt { name = "Total New Referral",force = "" });
            patPhases.Add(new lkdSumryRpt { name = "Proceeding",force = "" });
            patPhases.Add(new lkdSumryRpt { name = "Pending RN Review",force = "" });
            patPhases.Add(new lkdSumryRpt { name = "Pending IDA Review",force = "" });
            patPhases.Add(new lkdSumryRpt { name = "Pending SCH Review/Approval",force = "" });
            patPhases.Add(new lkdSumryRpt { name = "Pending Donor Response",force = "" });
            patPhases.Add(new lkdSumryRpt { name = "Pending PCP",force = "" });
            patPhases.Add(new lkdSumryRpt { name = "Approved",force = "" });
            patPhases.Add(new lkdSumryRpt { name = "Donated",force = "" });
            patPhases.Add(new lkdSumryRpt { name = "Not Eligible",force = "UWMC Medical Criteria" });
            patPhases.Add(new lkdSumryRpt { name = "Withdrew",force = "Donor" });
            patPhases.Add(new lkdSumryRpt { name = "On-hold",force = "Donor" });
            patPhases.Add(new lkdSumryRpt { name = "On-hold (pending NKR)",force = "NKR" });
            patPhases.Add(new lkdSumryRpt { name = "On-hold (pending recipient clearance)",force = "UWMC TX" });
            patPhases.Add(new lkdSumryRpt { name = "On-hold (pending recipient referral)",force = "UWMC TX" });
            patPhases.Add(new lkdSumryRpt { name = "Back-up",force = "UWMC TX" });

            foreach (var patPhase in patPhases)
            {
            	tcnt = 0;
            	htm = htm + "<TR><TD ALIGN=RIGHT>";
            	if (patPhase.name == "Total New Referral") htm = htm + "<B>";
            	htm = htm + patPhase.name + "</TD>";
            	foreach (var refMth in refMtht)
            	{
            	    if (patPhase.name == "Total New Referral")
            	    {
            	    	htm = htm + "<TD ALIGN=CENTER><B><I>" + refMth.cnt + "</TD>";
                        tcnt = tcnt + refMth.cnt;
                    }
            	    else
            	    {
                        cnt = 0;
                        mySql = "SELECT DISTINCT * " +
                        " FROM ListReferrals" +
                        " WHERE PatientType = 'Donor'" +
                        " AND [Donor Type] not like '%Outside eval%'" +
                        " AND Organ = 'Kidney'" +
                        " AND datepart(month,ReferralDate) = " + refMth.mth +
                        " AND datepart(year,ReferralDate) = " + refMth.year;
                        sql = new SqlCommand(mySql, conn_max);
                    	rs = sql.ExecuteReader();
                        while (rs.Read())
                        {
                            patStatus = rs["PatientStatus"].ToString();
                            if (patPhase.name == "Proceeding" && patStatus == "Proceeding") ++cnt;
                            else if (patPhase.name == "Pending RN Review" && patStatus == "Pending RN review") ++cnt;
                            else if (patPhase.name == "Pending IDA Review" && patStatus == "Pending IDA review") ++cnt;
                            else if (patPhase.name == "Pending SCH Review/Approval" && patStatus == "Pending SCH review/approval") ++cnt;
                            else if (patPhase.name == "Pending Donor Response" && patStatus == "Pending donor response") ++cnt;
                            else if (patPhase.name == "Pending PCP" && patStatus == "Pending PCP") ++cnt;
                            else if (patPhase.name == "Approved" && patStatus == "Approved") ++cnt;
                            else if (patPhase.name == "Donated" && patStatus.IndexOf("Post-donation") > -1) ++cnt;
                            else if (patPhase.name == "Not Eligible" && (patStatus == "Denied" || patStatus == "Not a Donor")) ++cnt;
                            else if (patPhase.name == "Withdrew" && patStatus == "Withdrew") ++cnt;
                            else if (patPhase.name == "On-hold" && patStatus == "On-hold") ++cnt;
                            else if (patPhase.name == "On-hold (pending NKR)" && patStatus == "On-hold (pending NKR)") ++cnt;
                            else if (patPhase.name == "On-hold (pending recipient clearance)" && patStatus == "On-hold (pending recipient clearance)") ++cnt;
                            else if (patPhase.name == "On-hold (pending recipient referral)" && patStatus == "On-hold (pending recipient referral)") ++cnt;
                            else if (patPhase.name == "Back-up" && patStatus == "Back-up") ++cnt;
                        }
                        rs.Close();
                        htm = htm + "<TD ALIGN=CENTER>" + cnt + "</TD>";
                        tcnt = tcnt + cnt;
            	    }
            	}
            	htm = htm + "<TD ALIGN=CENTER><B><I>" + tcnt + "</TD><TD><FONT COLOR=GRAY><B>" + patPhase.force + "</TD></TR>\n";
            	if (patPhase.name == "Total New Referral") pcnt = tcnt;
            }
            htm = htm + "</TABLE><BR><TABLE BORDER=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>\n";
            
            patPhases = new List<lkdSumryRpt>();
            patPhases.Add(new lkdSumryRpt { name = "Proceeding ratio" });
            patPhases.Add(new lkdSumryRpt { name = "Pending RN Review ratio" });
            patPhases.Add(new lkdSumryRpt { name = "Pending IDA Review ratio" });
            patPhases.Add(new lkdSumryRpt { name = "Pending SCH Review/Approval ratio" });
            patPhases.Add(new lkdSumryRpt { name = "Pending Donor Response ratio" });
            patPhases.Add(new lkdSumryRpt { name = "Pending PCP ratio" });
            patPhases.Add(new lkdSumryRpt { name = "Approved ratio" });
            patPhases.Add(new lkdSumryRpt { name = "Donated ratio" });
            patPhases.Add(new lkdSumryRpt { name = "Not Eligible ratio" });
            patPhases.Add(new lkdSumryRpt { name = "Withdrew ratio" });
            patPhases.Add(new lkdSumryRpt { name = "General donor hold ratio" });
            patPhases.Add(new lkdSumryRpt { name = "NKR hold ratio" });
            patPhases.Add(new lkdSumryRpt { name = "Recipient related hold ratio" });
            patPhases.Add(new lkdSumryRpt { name = "Back-up ratio" });

            foreach (var patPhase in patPhases)
            {
            	tcnt = 0;
            	htm = htm + "<TR><TD ALIGN=RIGHT><B>" + patPhase.name + "</TD>";
            	foreach (var refMth in refMtht)
            	{
            	    cnt = 0;
            	    pct = 0;
                    mySql = "SELECT DISTINCT * " +
                    " FROM ListReferrals" +
                    " WHERE PatientType = 'Donor'" +
                    " AND [Donor Type] not like '%Outside eval%'" +
                    " AND Organ = 'Kidney'" +
                    " AND datepart(month,ReferralDate) = " + refMth.mth +
                    " AND datepart(year,ReferralDate) = " + refMth.year;
            	    sql = new SqlCommand(mySql, conn_max);
                    rs = sql.ExecuteReader();
            	    while (rs.Read())
            	    {
            	    	patStatus = rs["PatientStatus"].ToString();
                        if (patPhase.name == "Proceeding ratio" && patStatus == "Proceeding") ++cnt;
                        else if (patPhase.name == "Pending RN Review ratio" && patStatus == "Pending RN review") ++cnt;
                        else if (patPhase.name == "Pending IDA Review ratio" && patStatus == "Pending IDA review") ++cnt;
                        else if (patPhase.name == "Pending SCH Review/Approval ratio" && patStatus == "Pending SCH review/approval") ++cnt;
                        else if (patPhase.name == "Pending Donor Response ratio" && patStatus == "Pending donor response") ++cnt;
                        else if (patPhase.name == "Pending PCP ratio" && patStatus == "Pending PCP") ++cnt;
                        else if (patPhase.name == "Approved ratio" && patStatus == "Approved") ++cnt;
                        else if (patPhase.name == "Donated ratio" && patStatus.IndexOf("Post-donation") > -1) ++cnt;
                        else if (patPhase.name == "Not Eligible ratio" && (patStatus == "Denied" || patStatus == "Not a Donor")) ++cnt;
                        else if (patPhase.name == "Withdrew ratio" && patStatus == "Withdrew") ++cnt;
                        else if (patPhase.name == "General donor hold ratio" && patStatus == "On-hold") ++cnt;
                        else if (patPhase.name == "NKR hold ratio" && patStatus == "On-hold (pending NKR)") ++cnt;
                        else if (patPhase.name == "Recipient related hold ratio" && patStatus.IndexOf("On-hold (pending recipient") > -1) ++cnt;
                        else if (patPhase.name == "Back-up ratio" && patStatus == "Back-up") ++cnt;
                    }
            	    rs.Close();
                    if (refMth.cnt > 0) pct = Math.Ceiling(100*(double)cnt/(double)refMth.cnt);
                    htm = htm + "<TD ALIGN=CENTER>" + pct + "%</TD>";
                    tcnt = tcnt + cnt;
            	}
                if (pcnt > 0) pct = Math.Ceiling(100*(double)tcnt/(double)pcnt);
                htm = htm + "<TD ALIGN=CENTER>" + pct + "%</TD>";
            }
            cols = mths + 3;
            htm = htm + "</TABLE><BR><BR><TABLE BORDER=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>\n" +
            "<TR><TD COLSPAN=" + cols + " BGCOLOR=purple ALIGN=CENTER><FONT COLOR=WHITE SIZE=+1><B>Donor Type Population Breakdown</TD></TR><TR></TR>\n" +
            "<TR><TD ALIGN=RIGHT><I>Month of Referral</TD>";
            foreach (var refMth in refMths) htm = htm + "<TD ALIGN=CENTER><B>" + refMth.mth + "-" + refMth.year + "</TD>";
            htm = htm + "<TD ALIGN=CENTER><B>TOTAL</TD></TR>\n";

            patPhases = new List<lkdSumryRpt>();
            patPhases.Add(new lkdSumryRpt { name = "Total New Referral" });
            patPhases.Add(new lkdSumryRpt { name = "Outside Lab" });
            patPhases.Add(new lkdSumryRpt { name = "Non-directed" });
            patPhases.Add(new lkdSumryRpt { name = "SCH" });
            patPhases.Add(new lkdSumryRpt { name = "NKR" });

            foreach (var patPhase in patPhases)
            {
            	tcnt = 0;
            	htm = htm + "<TR><TD ALIGN=RIGHT>";
            	if (patPhase.name == "Total New Referral") htm = htm + "<B>";
            	htm = htm + patPhase.name + "</TD>";
            	foreach (var refMth in refMtht)
            	{
            	    if (patPhase.name == "Total New Referral")
            	    {
            	    	htm = htm + "<TD ALIGN=CENTER><B><I>" + refMth.cnt + "</TD>";
                        tcnt = tcnt + refMth.cnt;
                    }
            	    else
            	    {
                        cnt = 0;
                        mySql = "SELECT DISTINCT * " +
                        " FROM ListReferrals" +
                        " WHERE PatientType = 'Donor'" +
                        " AND [Donor Type] not like '%Outside eval%'" +
                        " AND Organ = 'Kidney'" +
                        " AND datepart(month,ReferralDate) = " + refMth.mth +
                        " AND datepart(year,ReferralDate) = " + refMth.year;
                        sql = new SqlCommand(mySql, conn_max);
                        rs = sql.ExecuteReader();
                        while (rs.Read())
                        {
                            donorType = rs["Donor Type"].ToString();
                            if (patPhase.name == "Outside Lab" && donorType.IndexOf("Outside") > -1) ++cnt;
                            else if (patPhase.name == "Non-directed" && donorType.IndexOf("Non-directed") > -1) ++cnt;
                            else if (patPhase.name == "SCH" && donorType.IndexOf("SCH") > -1) ++cnt;
                            else if (patPhase.name == "NKR" && donorType.IndexOf("NKR") > -1) ++cnt;
                        }
                        rs.Close();
                        htm = htm + "<TD ALIGN=CENTER>" + cnt + "</TD>";
                        tcnt = tcnt + cnt;
            	    }
            	}
            	htm = htm + "<TD ALIGN=CENTER><B><I>" + tcnt + "</TD></TR>\n";
            }
            htm = htm + "</TABLE><BR><TABLE BORDER=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>\n";

            patPhases = new List<lkdSumryRpt>();
            patPhases.Add(new lkdSumryRpt { name = "Outside Ratio" });
            patPhases.Add(new lkdSumryRpt { name = "Altruistic Ratio" });
            patPhases.Add(new lkdSumryRpt { name = "SCH Ratio" });
            patPhases.Add(new lkdSumryRpt { name = "NKR" });

            foreach (var patPhase in patPhases)
            {
            	tcnt = 0;
            	htm = htm + "<TR><TD ALIGN=RIGHT><B>" + patPhase.name + "</TD>";
            	foreach (var refMth in refMtht)
            	{
            	    cnt = 0;
            	    pct = 0;
                    mySql = "SELECT DISTINCT * " +
                    " FROM ListReferrals" +
                    " WHERE PatientType = 'Donor'" +
                    " AND [Donor Type] not like '%Outside eval%'" +
                    " AND Organ = 'Kidney'" +
                    " AND datepart(month,ReferralDate) = " + refMth.mth +
                    " AND datepart(year,ReferralDate) = " + refMth.year;
            	    sql = new SqlCommand(mySql, conn_max);
                    rs = sql.ExecuteReader();
            	    while (rs.Read())
            	    {
            	    	donorType = rs["Donor Type"].ToString();
                        if (patPhase.name == "Outside Ratio" && donorType.IndexOf("Outside") > -1) ++cnt;
                        else if (patPhase.name == "Altruistic Ratio" && donorType.IndexOf("Non-directed") > -1) ++cnt;
                    	else if (patPhase.name == "SCH Ratio" && donorType.IndexOf("SCH") > -1) ++cnt;
                        else if (patPhase.name == "NKR" && donorType.IndexOf("NKR") > -1) ++cnt;
                    }
            	    rs.Close();
                    if (refMth.cnt > 0) pct = Math.Ceiling(100*(double)cnt/(double)refMth.cnt);
                    htm = htm + "<TD ALIGN=CENTER>" + pct + "%</TD>";
                    tcnt = tcnt + cnt;
            	}
                if (pcnt > 0) pct = Math.Ceiling(100*(double)tcnt/(double)pcnt);
                htm = htm + "<TD ALIGN=CENTER>" + pct + "%</TD>";
            }
            htm = htm + "</TABLE><I>Note: Donors can be multiple categories & &#931;% may not = 100%</I><BR><BR><BR>\n" +
            "<TABLE BORDER=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>\n" +
            "<TR><TD COLSPAN=4 BGCOLOR=green ALIGN=CENTER><FONT COLOR=WHITE SIZE=+1><B>Avg Days Spent in Phase by Donor Type</TD></TR>\n";

            List<lkdSumryRpt> donors = new List<lkdSumryRpt>();
            patPhases = new List<lkdSumryRpt>();
            patPhases.Add(new lkdSumryRpt { name = "Total New Referrals",desc = "<font color=gray><b><i>Total New Referrals (# of patients)" });
            patPhases.Add(new lkdSumryRpt { name = "New Referral",desc = "<b>NEW REFERRAL:</b> Date referral comes in" });
            patPhases.Add(new lkdSumryRpt { name = "Screening Completed",desc = "<b>SCREENING COMPLETED:</b> Initial screening completed" });
            patPhases.Add(new lkdSumryRpt { name = "ROI Received",desc = "<b>ROI RECEIVED:</b> ROI received and records requested" });
            patPhases.Add(new lkdSumryRpt { name = "Records Received",desc = "<b>RECORDS RECEIVED:</b> Medical records received" });
            patPhases.Add(new lkdSumryRpt { name = "Records Reviewed",desc = "<b>RECORDS REVIEWED:</b> Records reviewed and cleared or denied" });
            patPhases.Add(new lkdSumryRpt { name = "Work-up",desc = "<b>WORK-UP:</b> 1st attempt at Patient Scheduling" });
            patPhases.Add(new lkdSumryRpt { name = "Evaluation",desc = "<b>EVALUATION:</b> Date of 1st clinic visit" });
            patPhases.Add(new lkdSumryRpt { name = "Selection",desc = "<b>SELECTION:</b> Review of patient at conference and cleared or denied" });
            patPhases.Add(new lkdSumryRpt { name = "Pre-op",desc = "<b>PRE-OP:</b> 1st attempt at Patient Scheduling" });
            
            rpts = new List<lkdSumryRpt>();
            rpts.Add(new lkdSumryRpt { col1 = "UWMC",col2 = "SCH" });
            rpts.Add(new lkdSumryRpt { col1 = "Directed",col2 = "Non-directed" });
            rpts.Add(new lkdSumryRpt { col1 = "Local Labs",col2 = "Outside Labs" });
            rpts.Add(new lkdSumryRpt { col1 = "Standard",col2 = "NKR" });
            
            foreach (var rpt in rpts)
            {
                htm = htm + "<TR></TR>\n<TR><TD>&nbsp</TD><TD ALIGN=CENTER><B>" + rpt.col1 + "</TD><TD ALIGN=CENTER><B>" + rpt.col2 + "</TD><TD ALIGN=CENTER><B><I>Delta</TD></TR>";
                
                foreach (var patPhase in patPhases)
                {
                    htm = htm + "<TR><TD>" + patPhase.desc + "</TD>";
                    scnt = 0;
                    sadays = 0;
                    donors = new List<lkdSumryRpt>();
                    donors.Add(new lkdSumryRpt { type = rpt.col1 });
                    donors.Add(new lkdSumryRpt { type = rpt.col2 });   
                    
                    foreach (var donor in donors)
                    {
                        cnt = 0;
                        days = 0;
                        if (donor.type == "UWMC") sqld = " AND a.[Donor Type] not like '%SCH%'";
                        else if (donor.type == "SCH") sqld = " AND a.[Donor Type] like '%SCH%'";
                        else if (donor.type == "Directed") sqld = " AND a.[Donor Type] like 'Directed%'";
                        else if (donor.type == "Non-directed") sqld = " AND a.[Donor Type] like '%Non-directed%'";
                        else if (donor.type == "Local Labs") sqld = " AND a.[Donor Type] like '%Local%'";
                        else if (donor.type == "Outside Labs") sqld = " AND a.[Donor Type] like '%Outside%'";
                        else if (donor.type == "Standard") sqld = " AND a.[Donor Type] not like '%NKR%'";
                        else if (donor.type == "NKR") sqld = " AND a.[Donor Type] like '%NKR%'";

                        mySql = "SELECT DISTINCT b.*" +
                        " FROM ListReferrals a,max_adm.qLKDFLow b" +
                        " WHERE a.PatientType = 'Donor'" +
                        " AND a.Organ = 'Kidney'" + sqld +
                        " AND a.ReferralDate >= '" + rptBegDt + "'" +
                        " AND a.ReferralID = b.ReferralID";
                        sql = new SqlCommand(mySql, conn_max);
                        rs = sql.ExecuteReader();
                        while (rs.Read())
                        {
                            if (patPhase.name == "Total New Referrals") ++cnt;
                            else if (patPhase.name == "New Referral")
                            {
                                if (rs["LOTNewReferral"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTNewReferral"];
                                    ++cnt;
                                }
                                else if (rs["RoiReceivedDate"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTNewReferralRoiReceived"];
                                    ++cnt;
                                }
                                else if (rs["RecReceivedDate"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTNewReferralRecReceived"];
                                    ++cnt;
                                }
                                else if (rs["MDReviewDate"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTNewReferralIntake"];
                                    ++cnt;
                                }
                                else if (rs["StartWorkupDate"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTNewReferralWorkup"];
                                    ++cnt;
                                }
                                else if (rs["DonorAppointDate"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTNewReferralMedEval"];
                                    ++cnt;
                                }
                                else if (rs["CommitteeDate"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTNewReferralSelection"];
                                    ++cnt;
                                }
                                else if (rs["PreOpDate"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTNewReferralPreOp"];
                                    ++cnt;
                                }
                                else if (rs["OpDate"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTNewReferralDonated"];
                                    ++cnt;
                                }
                                else if (rs["LOTCurrentNewReferral"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTCurrentNewReferral"];
                                    ++cnt;
                                }
                            }
                            else if (patPhase.name == "Screening Completed")
                            {
                                if (rs["LOTIDAScreen"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIDAScreen"];
                                    ++cnt;
                                }
                                else if (rs["RecReceivedDate"].ToString().Length > 0 && rs["LOTIDAScreenRecReceived"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIDAScreenRecReceived"];
                                    ++cnt;
                                }
                                else if (rs["MDReviewDate"].ToString().Length > 0 && rs["LOTIDAScreenIntake"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIDAScreenIntake"];
                                    ++cnt;
                                }
                                else if (rs["StartWorkupDate"].ToString().Length > 0 && rs["LOTIDAScreenWorkup"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIDAScreenWorkup"];
                                    ++cnt;
                                }
                                else if (rs["DonorAppointDate"].ToString().Length > 0 && rs["LOTIDAScreenMedEval"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIDAScreenMedEval"];
                                    ++cnt;
                                }
                                else if (rs["CommitteeDate"].ToString().Length > 0 && rs["LOTIDAScreenSelection"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIDAScreenSelection"];
                                    ++cnt;
                                }
                                else if (rs["PreOpDate"].ToString().Length > 0 && rs["LOTIDAScreenPreOp"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIDAScreenPreOp"];
                                    ++cnt;
                                }
                                else if (rs["OpDate"].ToString().Length > 0 && rs["LOTIDAScreenDonated"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIDAScreenDonated"];
                                    ++cnt;
                                }
                                else if (rs["LOTCurrentIDAScreen"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTCurrentIDAScreen"];
                                    ++cnt;
                                }
                            }
                            else if (patPhase.name == "ROI Received")
                            {
                                if (rs["LOTRoiReceived"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRoiReceived"];
                                    ++cnt;
                                }
                                else if (rs["MDReviewDate"].ToString().Length > 0 && rs["LOTRoiReceivedIntake"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRoiReceivedIntake"];
                                    ++cnt;
                                }
                                else if (rs["StartWorkupDate"].ToString().Length > 0 && rs["LOTRoiReceivedWorkup"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRoiReceivedWorkup"];
                                    ++cnt;
                                }
                                else if (rs["DonorAppointDate"].ToString().Length > 0 && rs["LOTRoiReceivedMedEval"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRoiReceivedMedEval"];
                                    ++cnt;
                                }
                                else if (rs["CommitteeDate"].ToString().Length > 0 && rs["LOTRoiReceivedSelection"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRoiReceivedSelection"];
                                    ++cnt;
                                }
                                else if (rs["PreOpDate"].ToString().Length > 0 && rs["LOTRoiReceivedPreOp"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRoiReceivedPreOp"];
                                    ++cnt;
                                }
                                else if (rs["OpDate"].ToString().Length > 0 && rs["LOTRoiReceivedDonated"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRoiReceivedDonated"];
                                    ++cnt;
                                }
                                else if (rs["LOTCurrentRoiReceived"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTCurrentRoiReceived"];
                                    ++cnt;
                                }
                            }
                            else if (patPhase.name == "Records Received")
                            {
                                if (rs["LOTRecReceived"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRecReceived"];
                                    ++cnt;
                                }
                                else if (rs["StartWorkupDate"].ToString().Length > 0 && rs["LOTRecReceivedWorkup"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRecReceivedWorkup"];
                                    ++cnt;
                                }
                                else if (rs["DonorAppointDate"].ToString().Length > 0 && rs["LOTRecReceivedMedEval"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRecReceivedMedEval"];
                                    ++cnt;
                                }
                                else if (rs["CommitteeDate"].ToString().Length > 0 && rs["LOTRecReceivedSelection"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRecReceivedSelection"];
                                    ++cnt;
                                }
                                else if (rs["PreOpDate"].ToString().Length > 0 && rs["LOTRecReceivedPreOp"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRecReceivedPreOp"];
                                    ++cnt;
                                }
                                else if (rs["OpDate"].ToString().Length > 0 && rs["LOTRecReceivedDonated"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTRecReceivedDonated"];
                                    ++cnt;
                                }
                                else if (rs["LOTCurrentRecReceived"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTCurrentRecReceived"];
                                    ++cnt;
                                }
                            }
                            else if (patPhase.name == "Records Reviewed")
                            {
                                if (rs["LOTIntake"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIntake"];
                                    ++cnt;
                                }
                                else if (rs["DonorAppointDate"].ToString().Length > 0 && rs["LOTIntakeMedEval"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIntakeMedEval"];
                                    ++cnt;
                                }
                                else if (rs["CommitteeDate"].ToString().Length > 0 && rs["LOTIntakeSelection"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIntakeSelection"];
                                    ++cnt;
                                }
                                else if (rs["PreOpDate"].ToString().Length > 0 && rs["LOTIntakePreOp"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIntakePreOp"];
                                    ++cnt;
                                }
                                else if (rs["OpDate"].ToString().Length > 0 && rs["LOTIntakeDonated"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTIntakeDonated"];
                                    ++cnt;
                                }
                                else if (rs["LOTCurrentIntake"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTCurrentIntake"];
                                    ++cnt;
                                }
                            }
                            else if (patPhase.name == "Work-up")
                            {
                                if (rs["LOTWorkup"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTWorkup"];
                                    ++cnt;
                                }
                                else if (rs["CommitteeDate"].ToString().Length > 0 && rs["LOTWorkupSelection"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTWorkupSelection"];
                                    ++cnt;
                                }
                                else if (rs["PreOpDate"].ToString().Length > 0 && rs["LOTWorkupPreOp"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTWorkupPreOp"];
                                    ++cnt;
                                }
                                else if (rs["OpDate"].ToString().Length > 0 && rs["LOTWorkupDonated"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTWorkupDonated"];
                                    ++cnt;
                                }
                                else if (rs["LOTCurrentWorkup"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTCurrentWorkup"];
                                    ++cnt;
                                }
                            }
                            else if (patPhase.name == "Evaluation")
                            {
                                if (rs["LOTMedEval"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTMedEval"];
                                    ++cnt;
                                }
                                else if (rs["PreOpDate"].ToString().Length > 0 && rs["LOTMedEvalPreOp"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTMedEvalPreOp"];
                                    ++cnt;
                                }
                                else if (rs["OpDate"].ToString().Length > 0 && rs["LOTMedEvalDonated"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTMedEvalDonated"];
                                    ++cnt;
                                }
                                else if (rs["LOTCurrentMedEval"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTCurrentMedEval"];
                                    ++cnt;
                                }
                            }
                            else if (patPhase.name == "Selection")
                            {
                                if (rs["LOTSelection"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTSelection"];
                                    ++cnt;
                                }
                                else if (rs["OpDate"].ToString().Length > 0 && rs["LOTSelectionDonated"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTSelectionDonated"];
                                    ++cnt;
                                }
                                else if (rs["LOTCurrentSelection"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTCurrentSelection"];
                                    ++cnt;
                                }
                            }
                            else if (patPhase.name == "Pre-op")
                            {
                                if (rs["LOTPreOp"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTPreOp"];
                                    ++cnt;
                                }
                                else if (rs["LOTCurrentPreOp"].ToString().Length > 0)
                                {
                                    days = days + (int)rs["LOTCurrentPreOp"];
                                    ++cnt;
                                }
                            }
                        }
                        rs.Close();
                        if (patPhase.name == "Total New Referrals")
                        {
                            htm = htm + "<TD ALIGN=CENTER><I>" + cnt + "</TD>";
                            if (donor.type == rpt.col1) scnt = cnt;
                        }
                        else
                        {
                            if (cnt > 0) adays = days / cnt;
                            else adays = 0;
                            htm = htm + "<TD ALIGN=CENTER>" + adays.ToString("N1") + "</TD>";
                            if (donor.type == rpt.col1) sadays = adays;
                        }
                    }
                    bgColor = "white>";
                    if (patPhase.name == "Total New Referrals")
                    {
                        delta = scnt - cnt;
                        bgColor = bgColor + "<I>";
                    }
                    else
                    {
                        delta = sadays - adays;
                        if (delta > 0) bgColor = "#dbdbdb>";
                    }
                    htm = htm + "<TD ALIGN=CENTER BGCOLOR=" + bgColor + delta.ToString("N1") + "</TD></TR>\n";
                }
            }
            htm = htm + "</TABLE></BODY></HTML>\n";
            Response.Write(htm);
            conn_max.Close();
        }
    }
}