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
    public partial class lkdStatusRpt : System.Web.UI.Page
    {
        public string name { get; set; }
        public string num { get; set; }
        public string item { get; set; }
        
        protected void Page_Load(object sender, EventArgs e)
        {
            String rptBegDt=Request["txtStart"],rptEndDt=Request["txtEnd"],conn_maxStr=(String)Session["conn_max"],mySql="",htm,bgColor="",oddColor="#E0FFFF",evnColor="white",italic;
            int cnt;
            SqlCommand sql;
            SqlDataReader rs = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            List<lkdStatusRpt> actions = new List<lkdStatusRpt>();
            function.LogAccess((String)Session["user_id"],"kpl",Request.ServerVariables["PATH_INFO"],null,null,conn_maxStr);
            
            htm = "<HTML><BODY bgcolor=white style='font:10pt Arial'><head><title>LKD Status Report</title></head>" +
            "<FONT SIZE=+1><B>LKD Status Report</B></FONT><BR>" +
            rptBegDt + " to " + rptEndDt + "<BR><BR>" +
            "<B><U>Green - Proceeding Normally</U></B><BR><BR>" +
            "<TABLE BORDER=1 WIDTH=600 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>" +
            "<TR BGCOLOR=GREEN><TD ALIGN=CENTER><FONT COLOR=WHITE><B>Phase</TD><TD ALIGN=CENTER><FONT COLOR=WHITE><B>Total Patients</TD><TD ALIGN=CENTER><FONT COLOR=WHITE><B>Avg Days Spent in Phase</TD></TR>";
            
            List<lkdStatusRpt> patPhases = new List<lkdStatusRpt>();
            patPhases.Add(new lkdStatusRpt { name = "New Referral" });
            patPhases.Add(new lkdStatusRpt { name = "Screening Completed" });
            patPhases.Add(new lkdStatusRpt { name = "ROI Received" });
            patPhases.Add(new lkdStatusRpt { name = "Records Received" });
            patPhases.Add(new lkdStatusRpt { name = "Records Reviewed" });
            patPhases.Add(new lkdStatusRpt { name = "Work-up" });
            patPhases.Add(new lkdStatusRpt { name = "Evaluation" });
            patPhases.Add(new lkdStatusRpt { name = "Selection" });
            patPhases.Add(new lkdStatusRpt { name = "Pre-op" });
            patPhases.Add(new lkdStatusRpt { name = "Donated" });

            bgColor = oddColor;
            foreach (var patPhase in patPhases)
            {
            	italic = "";
            	if (patPhase.name == "New Referral")
            	{
            	    mySql = "select cnt=Count(patientID),avg=avg(LOTCurrentNewReferral)" +
            	    " from max_adm.qLKDFLow" +
            	    " where Organ = 'Kidney'" +
            	    " and IDAScreenDate is null" +
            	    " and RoiReceivedDate is null" +
            	    " and RecReceivedDate is null" +
            	    " and MDReviewDate is null" +
            	    " and StartWorkupDate is null" +
            	    " and DonorAppointDate is null" +
            	    " and CommitteeDate is null" +
            	    " and PreOpDate is null" +
            	    " and OpDate is null" +
            	    " and PatientStatus in ('New Referral')";
            	}
            	else if (patPhase.name == "Screening Completed")
            	{
            	    mySql = "select cnt=Count(patientID),avg=avg(LOTCurrentIDAScreen)" +
            	    " from max_adm.qLKDFLow" +
            	    " where Organ = 'Kidney'" +
            	    " and IDAScreenDate is not null" +
            	    " and RoiReceivedDate is null" +
            	    " and RecReceivedDate is null" +
            	    " and MDReviewDate is null" +
            	    " and StartWorkupDate is null" +
            	    " and DonorAppointDate is null" +
            	    " and CommitteeDate is null" +
            	    " and PreOpDate is null" +
            	    " and OpDate is null" +
            	    " and PatientStatus in ('Proceeding')";
            	}
            	else if (patPhase.name == "ROI Received")
            	{
            	    mySql = "select cnt=Count(patientID),avg=avg(LOTCurrentRoiReceived)" +
            	    " from max_adm.qLKDFLow" +
            	    " where Organ = 'Kidney'" +
            	    " and RoiReceivedDate is not null" +
            	    " and RecReceivedDate is null" +
            	    " and MDReviewDate is null" +
            	    " and StartWorkupDate is null" +
            	    " and DonorAppointDate is null" +
            	    " and CommitteeDate is null" +
            	    " and PreOpDate is null" +
            	    " and OpDate is null" +
            	    " and PatientStatus in ('Proceeding')";
            	}
            	else if (patPhase.name == "Records Received")
            	{
            	    mySql = "select cnt=Count(patientID),avg=avg(LOTCurrentRecReceived)" +
            	    " from max_adm.qLKDFLow" +
            	    " where Organ = 'Kidney'" +
            	    " and RecReceivedDate is not null" +
            	    " and MDReviewDate is null" +
            	    " and StartWorkupDate is null" +
            	    " and DonorAppointDate is null" +
            	    " and CommitteeDate is null" +
            	    " and PreOpDate is null" +
            	    " and OpDate is null" +
            	    " and PatientStatus in ('Proceeding')";
            	}
            	else if (patPhase.name == "Records Reviewed")
            	{
            	    mySql = "select cnt=Count(patientID),avg=avg(LOTCurrentIntake)" +
            	    " from max_adm.qLKDFLow" +
            	    " where Organ = 'Kidney'" +
            	    " and MDReviewDate is not null" +
            	    " and StartWorkupDate is null" +
            	    " and DonorAppointDate is null" +
            	    " and CommitteeDate is null" +
            	    " and PreOpDate is null" +
            	    " and OpDate is null" +
            	    " and PatientStatus in ('Proceeding')";
            	}
            	else if (patPhase.name == "Work-up")
            	{
            	    mySql = "select cnt=Count(patientID),avg=avg(LOTCurrentWorkup)" +
            	    " from max_adm.qLKDFLow" +
            	    " where Organ = 'Kidney'" +
            	    " and StartWorkupDate is not null" +
            	    " and DonorAppointDate is null" +
            	    " and CommitteeDate is null" +
            	    " and PreOpDate is null" +
            	    " and OpDate is null" +
            	    " and PatientStatus in ('Proceeding')";
            	}
            	else if (patPhase.name == "Evaluation")
            	{
            	    mySql = "select cnt=Count(patientID),avg=avg(LOTCurrentMedEval)" +
            	    " from max_adm.qLKDFLow" +
            	    " where Organ = 'Kidney'" +
            	    " and DonorAppointDate is not null" +
            	    " and CommitteeDate is null" +
            	    " and PreOpDate is null" +
            	    " and OpDate is null" +
            	    " and PatientStatus in ('Proceeding')";
            	}
            	else if (patPhase.name == "Selection")
            	{
            	    mySql = "select cnt=Count(patientID),avg=avg(LOTCurrentSelection)" +
            	    " from max_adm.qLKDFLow" +
            	    " where Organ = 'Kidney'" +
            	    " and CommitteeDate is not null" +
            	    " and PreOpDate is null" +
            	    " and OpDate is null" +
            	    " and PatientStatus in ('Proceeding')";
            	}
            	else if (patPhase.name == "Pre-op")
            	{
            	    mySql = "select cnt=Count(patientID),avg=avg(LOTCurrentPreOp)" +
            	    " from max_adm.qLKDFLow" +
            	    " where Organ = 'Kidney'" +
            	    " and PreOpDate is not null" +
            	    " and OpDate is null" +
            	    " and PatientStatus in ('Proceeding')";
            	}
            	else if (patPhase.name == "Donated")
            	{
            	    mySql = "select cnt=Count(patientID),avg='n/a'" +
            	    " from max_adm.ListNephrectomies" +
            	    " where OpDate between '" + rptBegDt + " 00:00:00' and '" + rptEndDt + " 23:59:59'" +
            	    " and [Donor Type] like '%Directed%'";
            	    italic = "<I>";
            	}
                htm = htm + "<TR BGCOLOR=" + bgColor + "><TD ALIGN=CENTER><B>" + italic + patPhase.name + "</TD>";
            	sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
            	if (rs.Read()) htm = htm + "<TD ALIGN=CENTER>" + rs["cnt"] + "</TD><TD ALIGN=CENTER>" + rs["avg"] + "</TD></TR>";
            	rs.Close();
            	if (bgColor == oddColor) bgColor = evnColor;
            	else bgColor = oddColor;
            }
            htm = htm + "</TABLE><BR>" +
            "<B><U>Yellow - Requires Attention</U></B><BR><BR>" +
            "<TABLE BORDER=1 WIDTH=600 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>" +
            "<TR BGCOLOR=YELLOW><TD ALIGN=CENTER><B>Pending Status</TD><TD ALIGN=CENTER><B>Total Patients</TD><TD ALIGN=CENTER><B>Avg Days Since Last Communication</TD></TR>";

            List<lkdStatusRpt> patStatuses = new List<lkdStatusRpt>();
            patStatuses.Add(new lkdStatusRpt { name = "Pending PCP" });
            patStatuses.Add(new lkdStatusRpt { name = "SCH Approval" });
            patStatuses.Add(new lkdStatusRpt { name = "NKR Hold" });
            patStatuses.Add(new lkdStatusRpt { name = "Financial Review" });
            
            bgColor = oddColor;
            foreach (var patStatus in patStatuses)
            {
            	if (patStatus.name == "Pending PCP")
            	{
            	    mySql = "select cnt=Count(patientID),avg=avg(LOTLastCommunication)" +
            	    " from max_adm.qLKDFLow" +
            	    " where Organ = 'Kidney'" +
            	    " and PatientStatus = 'Pending PCP'";
            	}
            	else if (patStatus.name == "SCH Approval")
            	{
            	    mySql = "select cnt=Count(patientID),avg=avg(LOTLastCommunication)" +
            	    " from max_adm.qLKDFLow" +
            	    " where Organ = 'Kidney'" +
            	    " and PatientStatus = 'Pending SCH review/approval'";
            	}
            	else if (patStatus.name == "NKR Hold")
            	{
            	    mySql = "select cnt=Count(patientID),avg=avg(LOTLastCommunication)" +
            	    " from max_adm.qLKDFLow" +
            	    " where Organ = 'Kidney'" +
            	    " and PatientStatus = 'On-hold (pending NKR)'";
            	}
            	else if (patStatus.name == "Financial Review")
            	{
            	    mySql = "select cnt=Count(patientID),avg=avg(LOTLastCommunication)" +
            	    " from max_adm.qLKDFLow" +
            	    " where Organ = 'Kidney'" +
            	    " and PatientStatus = 'Pending financial review'";
            	}
            	sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
            	if (rs.Read())
            	{
            	    cnt = (int)rs["cnt"];
            	    if (cnt > 0)
            	    {
            	        htm = htm + "<TR BGCOLOR=" + bgColor + "><TD ALIGN=CENTER><B>" + patStatus.name + "</TD>" +
            	        "<TD ALIGN=CENTER>" + cnt + "</TD><TD ALIGN=CENTER>" + rs["avg"] + "</TD></TR>";
            	        if (patStatus.name == "Pending PCP")
            	            actions.Add(new lkdStatusRpt { item = cnt + " pending PCP" });
            	        else if (patStatus.name == "SCH Approval")
            	            actions.Add(new lkdStatusRpt { item = cnt + " pending SCH approval" });
            	        else if (patStatus.name == "NKR Hold")
            	            actions.Add(new lkdStatusRpt { item = cnt + " pending NKR hold" });
            	        else if (patStatus.name == "Financial Review")
            	            actions.Add(new lkdStatusRpt { item = cnt + " pending financial review" });

            		if (bgColor == oddColor) bgColor = evnColor;
            		else bgColor = oddColor;            	            
            	    }
            	}
            	rs.Close();
            }
            htm = htm + "</TABLE><BR>" +
            "<B><U>Red - Requires Immediate Attention</U></B><BR><BR>" +
            "<TABLE BORDER=1 WIDTH=600 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>" +
            "<TR BGCOLOR=RED><TD ALIGN=CENTER><FONT COLOR=WHITE><B>Pending Status</TD><TD ALIGN=CENTER><FONT COLOR=WHITE><B>Total Patients</TD><TD ALIGN=CENTER><FONT COLOR=WHITE><B>Avg Days Since Last Communication</TD></TR>";

            patStatuses = new List<lkdStatusRpt>();
            patStatuses.Add(new lkdStatusRpt { name = "MD Review" });
            patStatuses.Add(new lkdStatusRpt { name = "Approved for Donation" });
            patStatuses.Add(new lkdStatusRpt { name = "Donor Response" });
            patStatuses.Add(new lkdStatusRpt { name = "Follow-up Response" });
            
            bgColor = oddColor;
            foreach (var patStatus in patStatuses)
            {
            	if (patStatus.name == "MD Review")
            	{
            	    mySql = "select cnt=Count(patientID),avg=avg(LOTLastCommunication)" +
            	    " from max_adm.qLKDFLow" +
            	    " where Organ = 'Kidney'" +
            	    " and PatientStatus = 'Pending MD review'";
            	}
            	else if (patStatus.name == "Approved for Donation")
            	{
            	    mySql = "select cnt=Count(patientID),avg=avg(LOTLastCommunication)" +
            	    " from max_adm.qLKDFLow" +
            	    " where Organ = 'Kidney'" +
            	    " and PatientStatus = 'Approved'";
            	}
            	else if (patStatus.name == "Donor Response")
            	{
            	    mySql = "select cnt=Count(patientID),avg=avg(LOTLastCommunication)" +
            	    " from max_adm.qLKDFLow" +
            	    " where Organ = 'Kidney'" +
            	    " and PatientStatus = 'Pending donor response'";
            	}
            	else if (patStatus.name == "Follow-up Response")
            	{
            	    mySql = "select cnt=Count(patientID),avg=avg(LOTLastCommunication)" +
            	    " from max_adm.qLKDFLow" +
            	    " where Organ = 'Kidney'" +
            	    " and PatientStatus = 'Pending followup response'";
            	}
            	sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
            	if (rs.Read())
            	{
            	    cnt = (int)rs["cnt"];
            	    if (cnt > 0)
            	    {
            	        htm = htm + "<TR BGCOLOR=" + bgColor + "><TD ALIGN=CENTER><B>" + patStatus.name + "</TD>" +
            	        "<TD ALIGN=CENTER>" + cnt + "</TD><TD ALIGN=CENTER>" + rs["avg"] + "</TD></TR>";
            	        if (patStatus.name == "MD Review")
            	            actions.Add(new lkdStatusRpt { item = cnt + " pending MD review to be reviewed by MD" });
            	        else if (patStatus.name == "Approved for Donation")
            	            actions.Add(new lkdStatusRpt { item = cnt + " approved need to be scheduled for surgery" });
            	        else if (patStatus.name == "Donor Response")
            	            actions.Add(new lkdStatusRpt { item = cnt + " pending donor response to be called by PC/SW/RN to move forward" });
            	        else if (patStatus.name == "Follow-up Response")
            	            actions.Add(new lkdStatusRpt { item = cnt + " pending follow-up response" });

            		if (bgColor == oddColor) bgColor = evnColor;
            		else bgColor = oddColor;            	            
            	    }
            	}
            	rs.Close();
            }
            htm = htm + "</TABLE><BR>" +
            "<B><U>Grey - Donors on Hold (kidney recipient bottleneck)</U></B><BR><BR>" +
            "<TABLE BORDER=1 WIDTH=600 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>" +
            "<TR BGCOLOR=#808080><TD ALIGN=CENTER><FONT COLOR=WHITE><B>Pending</TD><TD ALIGN=CENTER><FONT COLOR=WHITE><B>Total Patients</TD></TR>";

            patStatuses = new List<lkdStatusRpt>();
            patStatuses.Add(new lkdStatusRpt { name = "Recipient Clearance" });
            patStatuses.Add(new lkdStatusRpt { name = "Recipient Referral" });
            
            bgColor = oddColor;
            foreach (var patStatus in patStatuses)
            {
            	if (patStatus.name == "Recipient Clearance")
            	{
            	    mySql = "select cnt=Count(patientID)" +
            	    " from max_adm.qLKDFLow" +
            	    " where Organ = 'Kidney'" +
            	    " and PatientStatus = 'On-hold (pending recipient clearance)'";
            	}
            	else if (patStatus.name == "Recipient Referral")
            	{
            	    mySql = "select cnt=Count(patientID)" +
            	    " from max_adm.qLKDFLow" +
            	    " where Organ = 'Kidney'" +
            	    " and PatientStatus = 'On-hold (pending recipient referral)'";
            	}
            	sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
            	if (rs.Read())
            	{
            	    if ((int)rs["cnt"] > 0)
            	    {
            	        htm = htm + "<TR BGCOLOR=" + bgColor + "><TD ALIGN=CENTER><B>" + patStatus.name + "</TD>" +
            	        "<TD ALIGN=CENTER>" + rs["cnt"] + "</TD></TR>";
            		if (bgColor == oddColor) bgColor = evnColor;
            		else bgColor = oddColor;            	            
            	    }
            	}
            	rs.Close();
            }
            conn_max.Close();
            
            htm = htm + "</TABLE><BR><BR>" +
            "<B><U>Action Items</U><BR><BR>";
            foreach (var action in actions)
            {
                htm = htm + "* " + action.item + "<BR>";
            }
            htm = htm + "* Send list of recipients needing clearance to the Kidney Tx Recipient Team<BR><BR><BR>" +
            "<U>Definitions</U><BR><BR>" +
            "<TABLE BORDER=1 WIDTH=600 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>" +
            "<TR BGCOLOR=PURPLE><TD ALIGN=CENTER><FONT COLOR=" + evnColor + "><B>Phase</TD><TD ALIGN=CENTER><FONT COLOR=" + evnColor + "><B>Triggered By</TD><TD ALIGN=CENTER><FONT COLOR=" + evnColor + "><B>Phase Start Description</TD></TR>" +
            "<TR VALIGN=TOP BGCOLOR=" + oddColor + "><TD ALIGN=CENTER><B>New Referral</TD><TD ALIGN=CENTER>IDA</TD><TD>Date referral comes in</TD></TR>" +
            "<TR VALIGN=TOP BGCOLOR=" + evnColor + "><TD ALIGN=CENTER><B>Screening Completed</TD><TD ALIGN=CENTER>IDA</TD><TD>Initial screening completed</TD></TR>" +
            "<TR VALIGN=TOP BGCOLOR=" + oddColor + "><TD ALIGN=CENTER><B>ROI Received</TD><TD ALIGN=CENTER>RN</TD><TD>ROI received and records requested</TD></TR>" +
            "<TR VALIGN=TOP BGCOLOR=" + evnColor + "><TD ALIGN=CENTER><B>Records Received</TD><TD ALIGN=CENTER>RN</TD><TD>Medical records received</TD></TR>" +
            "<TR VALIGN=TOP BGCOLOR=" + oddColor + "><TD ALIGN=CENTER><B>Records Reviewed</TD><TD ALIGN=CENTER>RN, MD & SW</TD><TD>Records reviewed and cleared or denied</TD></TR>" +
            "<TR VALIGN=TOP BGCOLOR=" + evnColor + "><TD ALIGN=CENTER><B>Work-up</TD><TD ALIGN=CENTER>PC</TD><TD>1st attempt at Patient Scheduling</TD></TR>" +
            "<TR VALIGN=TOP BGCOLOR=" + oddColor + "><TD ALIGN=CENTER><B>Evaluation</TD><TD ALIGN=CENTER>RN</TD><TD>Date of 1st clinic visit</TD></TR>" +
            "<TR VALIGN=TOP BGCOLOR=" + evnColor + "><TD ALIGN=CENTER><B>Selection</TD><TD ALIGN=CENTER>RN</TD><TD>Review of patient at conference and cleared or denied</TD></TR>" +
            "<TR VALIGN=TOP BGCOLOR=" + oddColor + "><TD ALIGN=CENTER><B>Pre-op</TD><TD ALIGN=CENTER>PCC</TD><TD>1st attempt at Patient Scheduling</TD></TR>" +
            "<TR VALIGN=TOP BGCOLOR=" + evnColor + "><TD ALIGN=CENTER><B>Donated</TD><TD ALIGN=CENTER>RN</TD><TD>Date of nephrectomy</TD></TR></TABLE><BR>" +
            "<B>IDA</B> = Independent Donor Advocate (SW)<BR>" +
            "<B>PCC</B> = Patient Care Coordinator<BR>" +
            "<B>PC</B> = Program Coordinator<BR>" +
            "</BODY></HTML>";
            Response.Write(htm);
        }
    }
}