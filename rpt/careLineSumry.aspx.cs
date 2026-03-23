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
    public partial class careLineSumry : System.Web.UI.Page
    {
        public int prd { get; set; }
        public int year { get; set; }
        public string name { get; set; }
        public int indent { get; set; }
        
        protected void Page_Load(object sender, EventArgs e)
        {
            String organ=Request["organ"],conn_maxStr=(String)Session["conn_max"],wuTable=Request["wuTable"],wuFinClear,htm,prdType="",mySql="",rptBegDt="",fYearEnd,oddColor="#E0FFFF",evnColor="white",bgColor=oddColor,indent="&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
            int begMth,rptYear,rptPrd=0,fYear,lfYear;
            DateTime rptEndDt;
            SqlCommand sql;
            SqlDataReader rs = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            List<careLineSumry> rptDts = new List<careLineSumry>();
            function.LogAccess((String)Session["user_id"],"kpl",Request.ServerVariables["PATH_INFO"],null,null,conn_maxStr);

            htm = "<HTML><BODY BGCOLOR=WHITE><HEAD><TITLE>MAX " + organ + " Care Line Summary Report</TITLE></HEAD>\n" +
            "<DIV style='font:10pt Arial'><FONT SIZE=+1><B>" + organ + " Care Line";
            
            if (Request["rptType"] == "cy")
            {
                prdType = "month";
                rptYear = Convert.ToInt32(Request["refYear"]);
                htm = htm + " for " + rptYear + "</B></FONT></DIV><BR>" +
                "<TABLE BORDER=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>\n<TR BGCOLOR=lightyellow><TD></TD>";
                
                for (int mth = 1; mth <= 12; mth++)
                {
                    htm = htm + "<TD ALIGN=CENTER><B>" + mth + "-" + rptYear + "</TD>";
                    rptDts.Add(new careLineSumry { prd = mth, year = rptYear });
                }
            }
            else if (Request["rptType"] == "fy")
            {
                prdType = "month";
                rptEndDt = DateTime.Now;
            	if (rptEndDt.Month > 6) fYear = rptEndDt.Year + 1;
            	else fYear = rptEndDt.Year;
                rptYear = rptEndDt.Year;
                rptPrd = rptEndDt.Month;
                lfYear = fYear - 1;
                fYearEnd = "6/30/" + fYear;
                rptBegDt = "7/1/" + lfYear;
                htm = htm + " FY" + fYear + "</B></FONT><BR>" + rptBegDt + " - " + function.trimTime(rptEndDt.ToString()) + "</DIV><BR>" +
                "<TABLE BORDER=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>\n<TR BGCOLOR=lightyellow><TD></TD>";

                for (int mth = 11; mth > -1; mth--)
                {
                    sql = new SqlCommand("SELECT datepart(month,dateadd(month,-" + mth + ",'" + fYearEnd + "')),datepart(year,dateadd(month,-" + mth + ",'" + fYearEnd + "'))", conn_max);
                    rs = sql.ExecuteReader();
                    if (rs.Read())
                    {
                        htm = htm + "<TD ALIGN=CENTER><B>" + rs.GetInt32(0) + "-" + rs.GetInt32(1) + "</TD>";
                        rptDts.Add(new careLineSumry { prd = rs.GetInt32(0), year = rs.GetInt32(1) });
                        if (rs.GetInt32(1) == rptYear && rs.GetInt32(0) == rptPrd)
                        {
                    	    rs.Close();
                            break;
                        }
                    }
                    rs.Close();
                }
            }
            else
            {
                prdType = "quarter";
                rptEndDt = DateTime.Now.AddDays(-1);
                rptYear = rptEndDt.Year;
                
                sql = new SqlCommand("SELECT datepart(month,dateadd(quarter,-11,'" + rptEndDt + "')),datepart(year,dateadd(quarter,-11,'" + rptEndDt + "')),datepart(quarter,'" + rptEndDt + "')", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    begMth = rs.GetInt32(0);
                    if (begMth < 4) begMth = 1;
                    else if (begMth < 7) begMth = 4;
                    else if (begMth < 10) begMth = 7;
                    else begMth = 10;
                    rptBegDt = begMth + "/1/" + rs.GetInt32(1);
                    rptPrd = (int)rs[2];
                }
                rs.Close();
                htm = htm + "</B></FONT><BR>" + rptBegDt + " - " + function.trimTime(rptEndDt.ToString()) + "</DIV><BR>\n" +
                "<TABLE BORDER=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>\n<TR BGCOLOR=lightyellow><TD></TD>";

                for (int qtr = 11; qtr > -1; qtr--)
                {
                    sql = new SqlCommand("SELECT datepart(quarter,dateadd(quarter,-" + qtr + ",'" + rptEndDt + "')),datepart(year,dateadd(quarter,-" + qtr + ",'" + rptEndDt + "'))", conn_max);
                    rs = sql.ExecuteReader();
                    if (rs.Read())
                    {
                        htm = htm + "<TD ALIGN=CENTER><B>CY Q" + rs.GetInt32(0) + "<BR>" + rs.GetInt32(1) + "</TD>";
                        rptDts.Add(new careLineSumry { prd = rs.GetInt32(0), year = rs.GetInt32(1) });
                    }
                    rs.Close();
                }
            }
            htm = htm + "</TR>\n";            
            List<careLineSumry> rptStats = new List<careLineSumry>();
            
            if (organ == "Liver")
            {
                rptStats.Add(new careLineSumry { name = "Total # of referrals to Liver Care Line",indent = 0 });
            	rptStats.Add(new careLineSumry { name = "# OLT",indent = 1 });
            	rptStats.Add(new careLineSumry { name = "# " + organ + " Tumor",indent = 1 });
            	rptStats.Add(new careLineSumry { name = "# Hepatology",indent = 1 });
                rptStats.Add(new careLineSumry { name = "# of patients started work-up", indent = 0 });
            	wuFinClear = "PayorsDate";
            }
            else if (organ == "Intestine")
            {
                rptStats.Add(new careLineSumry { name = "# of Referrals for Intestine Transplant Evaluation", indent = 0 });
                wuFinClear = "AuthDate";
            }
            else
            {
                rptStats.Add(new careLineSumry { name = "# of Referrals for Kidney Transplant Evaluation", indent = 0 });
                //rptStats.Add(new careLineSumry { name = "# Tx Clinic", indent = 1 });
                wuFinClear = "AuthDate";
            }            
            rptStats.Add(new careLineSumry { name = "Total # of Committee decisions",indent = 0 });
            rptStats.Add(new careLineSumry { name = "# Denied",indent = 1 });
            rptStats.Add(new careLineSumry { name = "# Deferred",indent = 1 });
            rptStats.Add(new careLineSumry { name = "# Approved",indent = 1 });
            rptStats.Add(new careLineSumry { name = "# Approved Pending",indent = 1 });

            if (organ == "Liver") rptStats.Add(new careLineSumry { name = "# Discussed Only", indent = 1 });
            

            rptStats.Add(new careLineSumry { name = "# of patients listed during the " + prdType,indent = 0 });
            rptStats.Add(new careLineSumry { name = "Total # of patients currently listed",indent = 0 });
            rptStats.Add(new careLineSumry { name = "# Actively Listed",indent = 1 });
            rptStats.Add(new careLineSumry { name = "# Status 7",indent = 1 });
            if (organ == "Liver") rptStats.Add(new careLineSumry { name = "# of patients Approved Pending Timing", indent = 0 });
            
            if (organ == "Liver") rptStats.Add(new careLineSumry { name = "Median time from Referral to Hepatologist reviewed",indent = 0 });
            if (organ == "Liver") rptStats.Add(new careLineSumry { name = "Median time from Referral to Financial clearance", indent = 0 });
            
            
            rptStats.Add(new careLineSumry { name = "Median time from Referral to making appointment",indent = 0 });
            rptStats.Add(new careLineSumry { name = "Median time from Referral to first appointment",indent = 0 });
            rptStats.Add(new careLineSumry { name = "Median time from first appointment to committee",indent = 0 });

            if (organ == "Liver") rptStats.Add(new careLineSumry { name = "Median time from Chart to Financial for approval to listed", indent = 0 });

            rptStats.Add(new careLineSumry { name = "Median time from committee approved to listing", indent = 0 });
            rptStats.Add(new careLineSumry { name = "# of " + organ + " transplants performed",indent = 0 });
            
            foreach (var rptStat in rptStats)
            {
            	htm = htm + "<tr bgcolor=" + bgColor + "><TD WIDTH=350><B>";
            	if (rptStat.indent == 1) htm = htm + indent;
            	htm = htm + rptStat.name + "</TD>";
            	foreach (var rptDt in rptDts)
            	{
                    if (rptStat.name == "Total # of referrals to Liver Care Line" || rptStat.name == "# of Referrals for Kidney Transplant Evaluation" || rptStat.name == "# of Referrals for Intestine Transplant Evaluation")
                    {
                        mySql = "SELECT count(d.PatientID)" +
                        " FROM Workup w,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND datepart(" + prdType + ",w.ReferralDate) = " + rptDt.prd +
                        " AND datepart(year,w.ReferralDate) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'";
                    }
                    /*
                    else if (rptStat.name == "# Tx Clinic")
                    {
                        mySql = "SELECT count(d.PatientID)" +
                        " FROM Workup w,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND datepart(" + prdType + ",w.ReferralDate) = " + rptDt.prd +
                        " AND datepart(year,w.ReferralDate) = " + rptDt.year +
                        " AND (w.NephrologyOnly <> 1 OR w.NephrologyOnly is null)" +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'";
                    }
                    */
                    else if (rptStat.name == "# OLT")
                    {
                        mySql = "SELECT count(d.PatientID)" +
                        " FROM Workup w,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND datepart(" + prdType + ",w.ReferralDate) = " + rptDt.prd +
                        " AND datepart(year,w.ReferralDate) = " + rptDt.year +
                        " AND (w.HepatologyOnly <> 1 OR w.HepatologyOnly is null)" +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType not in ('" + organ + " Tumor','Donor','NWH Hepatology')";
                    }
                    else if (rptStat.name == "# " + organ + " Tumor")
                    {
                        mySql = "SELECT count(d.PatientID)" +
                        " FROM Workup w,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND datepart(" + prdType + ",w.ReferralDate) = " + rptDt.prd +
                        " AND datepart(year,w.ReferralDate) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'" +
                        " AND d.PatientType = '" + organ + " Tumor'";
                    }
                    else if (rptStat.name == "# Hepatology")
                    {
                        mySql = "SELECT count(d.PatientID)" +
                        " FROM Workup w,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND datepart(" + prdType + ",w.ReferralDate) = " + rptDt.prd +
                        " AND datepart(year,w.ReferralDate) = " + rptDt.year +
                        " AND w.HepatologyOnly = 1" +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType not in ('" + organ + " Tumor','Donor')";
                    }
                    else if (rptStat.name == "# of patients started work-up")
                    {
                        mySql = "SELECT count(w.ReferralID)" +
                        " FROM Workup w," + wuTable + " l,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = l.ReferralID" +
                        " AND datepart(" + prdType + ",l.ClassDate) = " + rptDt.prd +
                        " AND datepart(year,l.ClassDate) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'";
                    }
                    else if (rptStat.name == "Total # of Committee decisions")
                    {
                        mySql = "SELECT count(c.ConfID)" +
                        " FROM Workup w,CommitteeConf c,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = c.ReferralID" +
                        " AND datepart(" + prdType + ",c.Committee) = " + rptDt.prd +
                        " AND datepart(year,c.Committee) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'";
                    }
                    else if (rptStat.name == "# Denied")
                    {
                        mySql = "SELECT count(c.ConfID)" +
                        " FROM Workup w,CommitteeConf c,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = c.ReferralID" +
                        " AND c.Decision = 'Denied'" +
                        " AND datepart(" + prdType + ",c.Committee) = " + rptDt.prd +
                        " AND datepart(year,c.Committee) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'";
                    }
                    else if (rptStat.name == "# Deferred")
                    {
                        mySql = "SELECT count(c.ConfID)" +
                        " FROM Workup w,CommitteeConf c,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = c.ReferralID" +
                        " AND c.Decision = 'Deferred'" +
                        " AND datepart(" + prdType + ",c.Committee) = " + rptDt.prd +
                        " AND datepart(year,c.Committee) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'";
                    }
                    else if (rptStat.name == "# Approved")
                    {
                        mySql = "SELECT count(c.ConfID)" +
                        " FROM Workup w,CommitteeConf c,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = c.ReferralID" +
                        " AND c.Decision = 'Approved'" +
                        " AND datepart(" + prdType + ",c.Committee) = " + rptDt.prd +
                        " AND datepart(year,c.Committee) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'";
                    }
                    else if (rptStat.name == "# Approved Pending")
                    {
                        mySql = "SELECT count(c.ConfID)" +
                        " FROM Workup w,CommitteeConf c,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = c.ReferralID" +
                        " AND c.Decision in ('Approved Pending','Approved Pending-Timing','Approved Med WU','Approved Pending-Team Visit','Approved Pending-Surgeon Talk','Surgeon Evaluation')" +
                        " AND datepart(" + prdType + ",c.Committee) = " + rptDt.prd +
                        " AND datepart(year,c.Committee) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'";
                    }
                    else if (rptStat.name == "# Discussed Only")
                    {
                        mySql = "SELECT count(c.ConfID)" +
                        " FROM Workup w,CommitteeConf c,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = c.ReferralID" +
                        " AND c.Decision = 'Discussed'  " +
                        " AND datepart(" + prdType + ",c.Committee) = " + rptDt.prd +
                        " AND datepart(year,c.Committee) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'";
                    }
                    
                    else if (rptStat.name.IndexOf("# of patients listed during the") > -1)
                    {
                        mySql = "SELECT count(f.ReferralID)" +
                        " FROM Workup w,max_adm.qFirstListed f,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = f.ReferralID" +
                        " AND datepart(" + prdType + ",f.FirstListed) = " + rptDt.prd +
                        " AND datepart(year,f.FirstListed) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'";
                    }
                    else if (rptStat.name == "Total # of patients currently listed")
                    {
                        if (rptDt.year == rptYear && rptDt.prd == rptPrd)
                        {
                            sql = new SqlCommand("DELETE FROM careLineRpt" +
                            " WHERE organ = '" + organ + "'" +
                            " AND rptStat = '" + rptStat.name + "'" +
                            " AND rptYear = " + rptDt.year +
                            " AND rptPrd = " + rptDt.prd +
                            " AND rptPrdType = '" + prdType + "'", conn_max);
                            sql.ExecuteNonQuery();
                            
                            sql = new SqlCommand("INSERT INTO careLineRpt" +
                            " SELECT '" + organ + "',rptStat='" + rptStat.name + "',rptYear=" + rptDt.year + ",rptPrd=" + rptDt.prd + ",rptPrdType='" + prdType + "',rptCnt=count(distinct w.ReferralID)" +
                            " FROM Workup w,PatientDemographic d" +
                            " WHERE w.Organ like '%" + organ + "%'" +
                            " AND w.Status = 'Activated'" +
                            " AND d.PatientType <> 'Donor'", conn_max);
                            sql.ExecuteNonQuery();
                        }
                        mySql = "SELECT rptCnt" +
                        " FROM careLineRpt" +
                        " WHERE organ = '" + organ + "'" +
                        " AND rptStat = '" + rptStat.name + "'" +
                        " AND rptYear = " + rptDt.year +
                        " AND rptPrd = " + rptDt.prd +
                        " AND rptPrdType = '" + prdType + "'";
                    }
                    else if (rptStat.name == "# Actively Listed")
                    {
                        if (rptDt.year == rptYear && rptDt.prd == rptPrd)
                        {
                            sql = new SqlCommand("DELETE FROM careLineRpt" +
                            " WHERE organ = '" + organ + "'" +
                            " AND rptStat = '" + rptStat.name + "'" +
                            " AND rptYear = " + rptDt.year +
                            " AND rptPrd = " + rptDt.prd +
                            " AND rptPrdType = '" + prdType + "'", conn_max);
                            sql.ExecuteNonQuery();
                            
                            sql = new SqlCommand("INSERT INTO careLineRpt" +
                            " SELECT '" + organ + "',rptStat='" + rptStat.name + "',rptYear=" + rptDt.year + ",rptPrd=" + rptDt.prd + ",rptPrdType='" + prdType + "',rptCnt=count(w.ReferralID)" +
                            " FROM Workup w,PatientDemographic d" +
                            " WHERE w.Organ like '%" + organ + "%'" +
                            " AND w.Status = 'Activated'" +
                            " AND w.PatientID = d.PatientID" +
                            " AND d.PatientType <> 'Donor'" +
                            " AND d.PatientStatus like '%Active%" + organ + "%'", conn_max);
                            sql.ExecuteNonQuery();
                        }
                        mySql = "SELECT rptCnt" +
                        " FROM careLineRpt" +
                        " WHERE organ = '" + organ + "'" +
                        " AND rptStat = '" + rptStat.name + "'" +
                        " AND rptYear = " + rptDt.year +
                        " AND rptPrd = " + rptDt.prd +
                        " AND rptPrdType = '" + prdType + "'";
                    }
                    else if (rptStat.name == "# Status 7")
                    {
                        if (rptDt.year == rptYear && rptDt.prd == rptPrd)
                        {
                            sql = new SqlCommand("DELETE FROM careLineRpt" +
                            " WHERE organ = '" + organ + "'" +
                            " AND rptStat = '" + rptStat.name + "'" +
                            " AND rptYear = " + rptDt.year +
                            " AND rptPrd = " + rptDt.prd +
                            " AND rptPrdType = '" + prdType + "'", conn_max);
                            sql.ExecuteNonQuery();
                            
                            sql = new SqlCommand("INSERT INTO careLineRpt" +
                            " SELECT '" + organ + "',rptStat='" + rptStat.name + "',rptYear=" + rptDt.year + ",rptPrd=" + rptDt.prd + ",rptPrdType='" + prdType + "',rptCnt=count(w.ReferralID)" +
                            " FROM Workup w,PatientDemographic d" +
                            " WHERE w.Organ like '%" + organ + "%'" +
                            " AND w.Status = 'Activated'" +
                            " AND w.PatientID = d.PatientID" +
                            " AND d.PatientType <> 'Donor'" +
                            " AND d.PatientStatus not like '%Active%" + organ + "%'", conn_max);
                            sql.ExecuteNonQuery();
                        }
                        mySql = "SELECT rptCnt" +
                        " FROM careLineRpt" +
                        " WHERE organ = '" + organ + "'" +
                        " AND rptStat = '" + rptStat.name + "'" +
                        " AND rptYear = " + rptDt.year +
                        " AND rptPrd = " + rptDt.prd +
                        " AND rptPrdType = '" + prdType + "'";
                    }
                    else if (rptStat.name == "# of patients Approved Pending Timing")
                    {
                        if (rptDt.year == rptYear && rptDt.prd == rptPrd)
                        {
                            sql = new SqlCommand("DELETE FROM careLineRpt" +
                            " WHERE organ = '" + organ + "'" +
                            " AND rptStat = '" + rptStat.name + "'" +
                            " AND rptYear = " + rptDt.year +
                            " AND rptPrd = " + rptDt.prd +
                            " AND rptPrdType = '" + prdType + "'", conn_max);
                            sql.ExecuteNonQuery();
                            
                            sql = new SqlCommand("INSERT INTO careLineRpt" +
                            " SELECT '" + organ + "',rptStat='" + rptStat.name + "',rptYear=" + rptDt.year + ",rptPrd=" + rptDt.prd + ",rptPrdType='" + prdType + "',rptCnt=count(d.PatientID)" +
                            " FROM Workup w,PatientDemographic d" +
                            " WHERE w.Organ like '%" + organ + "%'" +
                            " AND w.Status = 'In Workup'" +
                            " AND w.PatientID = d.PatientID" +
                            " AND d.PatientType <> 'Donor'" +
                            " AND (d.PatientStatus like '%Approved Pending%' OR d.PatientStatus like '%Accept Pending%' OR d.PatientStatus like '%APT - Low Meld%' OR d.PatientStatus like '%Approved Timing%')", conn_max);
                            sql.ExecuteNonQuery();
                        }
                        mySql = "SELECT rptCnt" +
                        " FROM careLineRpt" +
                        " WHERE organ = '" + organ + "'" +
                        " AND rptStat = '" + rptStat.name + "'" +
                        " AND rptYear = " + rptDt.year +
                        " AND rptPrd = " + rptDt.prd +
                        " AND rptPrdType = '" + prdType + "'";
                    }
                    else if (rptStat.name == "Median time from Referral to Hepatologist reviewed")
                    {
                        mySql = "SELECT ((SELECT TOP 1 days FROM (SELECT TOP 50 PERCENT days=datediff(d,w.ReferralDate,l.RecordsReviewDate)" +
                        " FROM Workup w," + wuTable + " l,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = l.ReferralID" +
                        " AND datepart(" + prdType + ",l.RecordsReviewDate) = " + rptDt.prd +
                        " AND datepart(year,l.RecordsReviewDate) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'" +
                        " ORDER BY days) AS A ORDER BY days DESC) +" +
                        " (SELECT TOP 1 days FROM (SELECT TOP 50 PERCENT days=datediff(d,w.ReferralDate,l.RecordsReviewDate)" +
                        " FROM Workup w," + wuTable + " l,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = l.ReferralID" +
                        " AND datepart(" + prdType + ",l.RecordsReviewDate) = " + rptDt.prd +
                        " AND datepart(year,l.RecordsReviewDate) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'" +
                        " ORDER BY days DESC) AS A ORDER BY days)) / 2";
                    }
                    else if (rptStat.name == "Median time from Referral to Financial clearance")
                    {
                        mySql = "SELECT ((SELECT TOP 1 days FROM (SELECT TOP 50 PERCENT days=datediff(d,w.ReferralDate,l." + wuFinClear + ")" +
                        " FROM Workup w," + wuTable + " l,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = l.ReferralID" +
                        " AND datepart(" + prdType + ",l." + wuFinClear + ") = " + rptDt.prd +
                        " AND datepart(year,l." + wuFinClear + ") = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'" +
                        " ORDER BY days) AS A ORDER BY days DESC) +" +
                        " (SELECT TOP 1 days FROM (SELECT TOP 50 PERCENT days=datediff(d,w.ReferralDate,l." + wuFinClear + ")" +
                        " FROM Workup w," + wuTable + " l,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = l.ReferralID" +
                        " AND datepart(" + prdType + ",l." + wuFinClear + ") = " + rptDt.prd +
                        " AND datepart(year,l." + wuFinClear + ") = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'" +
                        " ORDER BY days DESC) AS A ORDER BY days)) / 2";
                    }
                    else if (rptStat.name == "Median time from Referral to making appointment")
                    {
                        mySql = "SELECT ((SELECT TOP 1 days FROM (SELECT TOP 50 PERCENT days=datediff(d,w.ReferralDate,l.ClinicDate)" +
                        " FROM Workup w," + wuTable + " l,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = l.ReferralID" +
                        " AND datepart(" + prdType + ",l.ClinicDate) = " + rptDt.prd +
                        " AND datepart(year,l.ClinicDate) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'" +
                        " ORDER BY days) AS A ORDER BY days DESC) +" +
                        " (SELECT TOP 1 days FROM (SELECT TOP 50 PERCENT days=datediff(d,w.ReferralDate,l.ClinicDate)" +
                        " FROM Workup w," + wuTable + " l,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = l.ReferralID" +
                        " AND datepart(" + prdType + ",l.ClinicDate) = " + rptDt.prd +
                        " AND datepart(year,l.ClinicDate) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'" +
                        " ORDER BY days DESC) AS A ORDER BY days)) / 2";
                    }
                    else if (rptStat.name == "Median time from Referral to first appointment")
                    {
                        mySql = "SELECT ((SELECT TOP 1 days FROM (SELECT TOP 50 PERCENT days=datediff(d,w.ReferralDate,l.ClinicAppointDate)" +
                        " FROM Workup w," + wuTable + " l,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = l.ReferralID" +
                        " AND datepart(" + prdType + ",l.ClinicAppointDate) = " + rptDt.prd +
                        " AND datepart(year,l.ClinicAppointDate) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'" +
                        " ORDER BY days) AS A ORDER BY days DESC) +" +
                        " (SELECT TOP 1 days FROM (SELECT TOP 50 PERCENT days=datediff(d,w.ReferralDate,l.ClinicAppointDate)" +
                        " FROM Workup w," + wuTable + " l,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = l.ReferralID" +
                        " AND datepart(" + prdType + ",l.ClinicAppointDate) = " + rptDt.prd +
                        " AND datepart(year,l.ClinicAppointDate) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'" +
                        " ORDER BY days DESC) AS A ORDER BY days)) / 2";
                    }
                    else if (rptStat.name == "Median time from first appointment to committee")
                    {
                        mySql = "SELECT ((SELECT TOP 1 days FROM (SELECT TOP 50 PERCENT days=datediff(d,l.ClinicAppointDate,c.CommDate)" +
                        " FROM Workup w," + wuTable + " l,max_adm.ViewFistCommitteeConf c,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = l.ReferralID" +
                        " AND l.ClinicAppointDate is not null" +
                        " AND l.ReferralID = c.ReferralID" +
                        " AND datepart(" + prdType + ",c.CommDate) = " + rptDt.prd +
                        " AND datepart(year,c.CommDate) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'" +
                        " ORDER BY days) AS A ORDER BY days DESC) +" +
                        " (SELECT TOP 1 days FROM (SELECT TOP 50 PERCENT days=datediff(d,l.ClinicAppointDate,c.CommDate)" +
                        " FROM Workup w," + wuTable + " l,max_adm.ViewFistCommitteeConf c,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = l.ReferralID" +
                        " AND l.ClinicAppointDate is not null" +
                        " AND l.ReferralID = c.ReferralID" +
                        " AND datepart(" + prdType + ",c.CommDate) = " + rptDt.prd +
                        " AND datepart(year,c.CommDate) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'" +
                        " ORDER BY days DESC) AS A ORDER BY days)) / 2";
                    }
                    else if (rptStat.name == "Median time from Chart to Financial for approval to listed")
                    {
                        mySql = "SELECT ((SELECT TOP 1 days FROM (SELECT TOP 50 PERCENT days=datediff(d,c.ToFCListingCleardate,f.FirstListed)" +
                        " FROM Workup w," + wuTable + " l,PreTxClinical c, max_adm.qFirstListed f,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = l.ReferralID" +
                        " AND l.ReferralID = f.ReferralID" +
                        " AND l.ReferralID = c.ReferralID" +
                        
                        " AND datepart(" + prdType + ",f.FirstListed) = " + rptDt.prd +
                        " AND datepart(year,f.FirstListed) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'" +
                        
                        " ORDER BY days) AS A ORDER BY days DESC) +" +
                        " (SELECT TOP 1 days FROM (SELECT TOP 50 PERCENT days=datediff(d,c.ToFCListingCleardate,f.FirstListed)" +
                        " FROM Workup w," + wuTable + " l,PreTxClinical c, max_adm.qFirstListed f,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = l.ReferralID" +
                        " AND l.ReferralID = f.ReferralID" +
                        " AND l.ReferralID = c.ReferralID" +
                        
                        " AND datepart(" + prdType + ",f.FirstListed) = " + rptDt.prd +
                        " AND datepart(year,f.FirstListed) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'" +
                        
                        " ORDER BY days DESC) AS A ORDER BY days)) / 2";
                    }
                    else if (rptStat.name == "Median time from committee approved to listing")
                    {
                        mySql = "SELECT ((SELECT TOP 1 days FROM (SELECT TOP 50 PERCENT days=datediff(d,c.Committee,f.FirstListed)" +
                        " FROM Workup w," + wuTable + " l,CommitteeConf c, max_adm.qFirstListed f,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = l.ReferralID" +
                        " AND l.ReferralID = f.ReferralID" +
                        " AND l.ReferralID = c.ReferralID" +
                        " AND c.Committee <= f.FirstListed " +
                        " AND datepart(" + prdType + ",f.FirstListed) = " + rptDt.prd +
                        " AND datepart(year,f.FirstListed) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'" +
                        " AND c.Decision in ('Approved','Approved Pending')" +
                        " ORDER BY days) AS A ORDER BY days DESC) +" +
                        " (SELECT TOP 1 days FROM (SELECT TOP 50 PERCENT days=datediff(d,c.Committee,f.FirstListed)" +
                        " FROM Workup w," + wuTable + " l,CommitteeConf c, max_adm.qFirstListed f,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = l.ReferralID" +
                        " AND l.ReferralID = f.ReferralID" +
                        " AND l.ReferralID = c.ReferralID" +
                        " AND c.Committee <= f.FirstListed " +
                        " AND datepart(" + prdType + ",f.FirstListed) = " + rptDt.prd +
                        " AND datepart(year,f.FirstListed) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'" +
                        " AND c.Decision in ('Approved','Approved Pending')" +
                        " ORDER BY days DESC) AS A ORDER BY days)) / 2";
                    }
                    else if (rptStat.name == "# of " + organ + " transplants performed")
                    {
                        mySql = "SELECT count(TxID)" +
                        " FROM Transplants" +
                        " WHERE Len(" + organ + "Type) > 0 " +
                        " AND datepart(" + prdType + ",TxDate) = " + rptDt.prd +
                        " AND datepart(year,TxDate) = " + rptDt.year;
                    }
                    sql = new SqlCommand(mySql, conn_max);
                    rs = sql.ExecuteReader();
                    if (rs.Read())
                    {
                        if (rs[0].ToString() != "0" && rs[0].ToString() != "")
                        {
                            htm = htm + "<TD ALIGN=CENTER>" + rs[0];
                            if (rptStat.name.IndexOf("Median") > -1) htm = htm + " days";
                            htm = htm + "</TD>";
                        }
                        else if (rs[0].ToString() == "0" && rptStat.name.IndexOf("Median") > -1) htm = htm + "<TD><1 day</TD>";
                        else htm = htm + "<TD></TD>";
                    }
                    else htm = htm + "<TD></TD>";
                    rs.Close();
            	}
            	htm = htm + "</TR>\n";
            	if (bgColor == oddColor) bgColor = evnColor;
            	else bgColor = oddColor;
            }
            htm = htm + "</TABLE></BODY></HTML>\n";
            Response.Write(htm);
            conn_max.Close();
        }
    }
}