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
    public partial class heartCareLineSumry : System.Web.UI.Page
    {
        public int prd { get; set; }
        public int year { get; set; }
        public string name { get; set; }
        public int indent { get; set; }
        
        protected void Page_Load(object sender, EventArgs e)
        {
            String conn_maxStr=(String)Session["conn_max"],htm,prdType="",mySql="",rptBegDt="",fYearEnd,oddColor="#E0FFFF",evnColor="white",bgColor=oddColor,indent="&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
            int begMth,rptYear,rptPrd=0,fYear,lfYear;
            DateTime rptEndDt;
            SqlCommand sql;
            SqlDataReader rs = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            List<heartCareLineSumry> rptDts = new List<heartCareLineSumry>();
            function.LogAccess((String)Session["user_id"],"kpl",Request.ServerVariables["PATH_INFO"],null,null,conn_maxStr);

            htm = "<HTML><BODY BGCOLOR=WHITE><HEAD><TITLE>MAX Heart Care Line Summary Report</TITLE></HEAD>\n" +
            "<DIV style='font:10pt Arial'><FONT SIZE=+1><B>Heart Care Line";
            
            if (Request["rptType"] == "cy")
            {
                prdType = "month";
                rptYear = Convert.ToInt32(Request["refYear"]);
                htm = htm + " for " + rptYear + "</B></FONT></DIV><BR>" +
                "<TABLE BORDER=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>\n<TR BGCOLOR=lightyellow><TD></TD>";
                
                for (int mth = 1; mth <= 12; mth++)
                {
                    htm = htm + "<TD ALIGN=CENTER><B>" + mth + "-" + rptYear + "</TD>";
                    rptDts.Add(new heartCareLineSumry { prd = mth, year = rptYear });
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
                        rptDts.Add(new heartCareLineSumry { prd = rs.GetInt32(0), year = rs.GetInt32(1) });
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
                        htm = htm + "<TD ALIGN=CENTER><B>Q" + rs.GetInt32(0) + "<BR>" + rs.GetInt32(1) + "</TD>";
                        rptDts.Add(new heartCareLineSumry { prd = rs.GetInt32(0), year = rs.GetInt32(1) });
                    }
                    rs.Close();
                }
            }
            htm = htm + "</TR>\n";
            List<heartCareLineSumry> rptStats = new List<heartCareLineSumry>();            
            rptStats.Add(new heartCareLineSumry { name = "Referrals",indent = 0 });
            rptStats.Add(new heartCareLineSumry { name = "Actively Listed",indent = 0 });
            rptStats.Add(new heartCareLineSumry { name = "New Listings",indent = 0 });
            
            foreach (var rptStat in rptStats)
            {
            	htm = htm + "<tr bgcolor=" + bgColor + "><TD WIDTH=350><B>";
            	if (rptStat.indent == 1) htm = htm + indent;
            	htm = htm + rptStat.name + "</TD>";
            	foreach (var rptDt in rptDts)
            	{
                    if (rptStat.name == "Referrals")
                    {
                        mySql = "SELECT count(d.PatientID)" +
                        " FROM WorkupHeart w,PatientDemographic d" +
                        " WHERE datepart(" + prdType + ",w.ReferralDate) = " + rptDt.prd +
                        " AND datepart(year,w.ReferralDate) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID";
                    }
                    else if (rptStat.name == "Actively Listed")
                    {
                        if (rptDt.year == rptYear && rptDt.prd == rptPrd)
                        {
                            sql = new SqlCommand("DELETE FROM heartCareLineRpt" +
                            " WHERE rptStat = '" + rptStat.name + "'" +
                            " AND rptYear = " + rptDt.year +
                            " AND rptPrd = " + rptDt.prd +
                            " AND rptPrdType = '" + prdType + "'", conn_max);
                            sql.ExecuteNonQuery();
                            
                            sql = new SqlCommand("INSERT INTO heartCareLineRpt" +
                            " SELECT rptStat='" + rptStat.name + "',rptYear=" + rptDt.year + ",rptPrd=" + rptDt.prd + ",rptPrdType='" + prdType + "',rptCnt=count(distinct d.PatientID)" +
                            " FROM PatientDemographic d,WorkupHeart w" +
                            " WHERE d.PatientID = w.PatientID" +
                            " AND w.Status = 'Activated'",conn_max);
                            sql.ExecuteNonQuery();
                        }
                        mySql = "SELECT rptCnt" +
                        " FROM heartCareLineRpt" +
                        " WHERE rptStat = '" + rptStat.name + "'" +
                        " AND rptYear = " + rptDt.year +
                        " AND rptPrd = " + rptDt.prd +
                        " AND rptPrdType = '" + prdType + "'";
                    }
                    else if (rptStat.name == "New Listings")
                    {
                        mySql = "SELECT count(distinct f.ReferralID)" +
                        " FROM PatientDemographic d,WorkupHeart w,max_adm.qHeartFirstListed f" +
                        " WHERE d.PatientID = w.PatientID" +
                        " AND w.ReferralID = f.ReferralID" +
                        " AND datepart(" + prdType + ",f.FirstListed) = " + rptDt.prd +
                        " AND datepart(year,f.FirstListed) = " + rptDt.year;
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