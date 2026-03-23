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
    public partial class careLineProv : System.Web.UI.Page
    {
        public int prd { get; set; }
        public int year { get; set; }
        public int id { get; set; }
        public string name { get; set; }
        public string practice { get; set; }
        public string address { get; set; }
        public int cnt { get; set; }
        
        protected void Page_Load(object sender, EventArgs e)
        {
            String organ=Request["organ"],conn_maxStr=(String)Session["conn_max"],htm,prdType="",rptBegDt="",fYearEnd,address,sqlTop="",sqlState="",sqlTumor="",sqlOrd="",oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            int qtrs=11,begMth,rptYear,rptPrd=0,fYear,lfYear;
            DateTime rptEndDt;
            SqlCommand sql;
            SqlDataReader rs = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            List<careLineProv> rptDts = new List<careLineProv>();
            function.LogAccess((String)Session["user_id"],"kpl",Request.ServerVariables["PATH_INFO"],null,null,conn_maxStr);
            
            if (Request["state"] != null)
            {
               htm = "<HTML><BODY BGCOLOR=WHITE><HEAD><TITLE>" + Request["state"].Substring(3) + " Providers Referring to " + organ + " Care Line Report</TITLE></HEAD>\n" +
               "<DIV style='font:10pt Arial'><FONT SIZE=+1><B>" + Request["state"].Substring(3) + " Providers Referring to " + organ + " Care Line";
               sqlState = " AND ph.State in ('" + Request["state"].Substring(0,2) + "','" + Request["state"].Substring(3) + "')";
            }
            else if (Request["tumor"] != null)
            {
               htm = "<HTML><BODY BGCOLOR=WHITE><HEAD><TITLE>Providers Referring to " + organ + " Tumor Care Line Report</TITLE></HEAD>\n" +
               "<DIV style='font:10pt Arial'><FONT SIZE=+1><B>Providers Referring to " + organ + " Tumor Care Line";
               sqlTumor = " AND d.PatientType = '" + organ + " Tumor'";
            }
            else
            {
               htm = "<HTML><BODY BGCOLOR=WHITE><HEAD><TITLE>MAX Top 100 Providers Referring to " + organ + " Care Line Report</TITLE></HEAD>\n" +
               "<DIV style='font:10pt Arial'><FONT SIZE=+1><B>Top 100 Providers Referring to " + organ + " Care Line";
               sqlTop = "TOP(100) ";
               sqlOrd = "count(w.ReferralID) desc,";
            }
            if (Request["rptType"] == "fy")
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
                htm = htm + " FY" + fYear + "</B></FONT><BR>" + rptBegDt + " - " + function.trimTime(rptEndDt.ToString()) + "</DIV><BR>\n" +
                "<TABLE BORDER=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>\n" +
                "<TR BGCOLOR=lightyellow><TD ALIGN=CENTER><B>Name</TD><TD ALIGN=CENTER><B>Practice</TD><TD ALIGN=CENTER><B>Address</TD><TD ALIGN=CENTER><B>Total</TD>";

                for (int mth = 11; mth > -1; mth--)
                {
                    sql = new SqlCommand("SELECT datepart(month,dateadd(month,-" + mth + ",'" + fYearEnd + "')),datepart(year,dateadd(month,-" + mth + ",'" + fYearEnd + "'))", conn_max);
                    rs = sql.ExecuteReader();
                    if (rs.Read())
                    {
                        htm = htm + "<TD ALIGN=CENTER><B>" + rs.GetInt32(0) + "-" + rs.GetInt32(1) + "</TD>";
                        rptDts.Add(new careLineProv { prd = rs.GetInt32(0), year = rs.GetInt32(1) });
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
                
                if (Request["state"] != null || Request["tumor"] != null)
                {
                    rptBegDt = "1/1/" + Request["refYear"];
                    sql = new SqlCommand("SELECT datediff(quarter,'" + rptBegDt + "','" + rptEndDt + "')", conn_max);
                    rs = sql.ExecuteReader();
                    if (rs.Read()) qtrs = rs.GetInt32(0);
                }
                else
                {
                sql = new SqlCommand("SELECT datepart(month,dateadd(quarter,-" + qtrs + ",'" + rptEndDt + "')),datepart(year,dateadd(quarter,-" + qtrs + ",'" + rptEndDt + "'))", conn_max);
                    rs = sql.ExecuteReader();
                    if (rs.Read())
                    {
                        begMth = rs.GetInt32(0);
                        if (begMth < 4) begMth = 1;
                        else if (begMth < 7) begMth = 4;
                        else if (begMth < 10) begMth = 7;
                        else begMth = 10;
                        rptBegDt = begMth + "/1/" + rs.GetInt32(1);
                    }
                }
                rs.Close();
                htm = htm + "</B></FONT><BR>" + rptBegDt + " - " + function.trimTime(rptEndDt.ToString()) + "</DIV><BR>\n" +
                "<TABLE BORDER=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>\n" +
                "<TR BGCOLOR=lightyellow><TD ALIGN=CENTER><B>Name</TD><TD ALIGN=CENTER><B>Practice</TD><TD ALIGN=CENTER><B>Address</TD><TD ALIGN=CENTER><B>Total</TD>";

                for (int qtr = qtrs; qtr > -1; qtr--)
                {
                    sql = new SqlCommand("SELECT datepart(quarter,dateadd(quarter,-" + qtr + ",'" + rptEndDt + "')),datepart(year,dateadd(quarter,-" + qtr + ",'" + rptEndDt + "'))", conn_max);
                    rs = sql.ExecuteReader();
                    if (rs.Read())
                    {
                        htm = htm + "<TD ALIGN=CENTER><B>Q" + rs.GetInt32(0) + "<BR>" + rs.GetInt32(1) + "</TD>";
                        rptDts.Add(new careLineProv { prd = rs.GetInt32(0), year = rs.GetInt32(1) });
                    }
                    rs.Close();
                }
            }
            htm = htm + "</TR>\n";
            List<careLineProv> refProvs = new List<careLineProv>();
            
            sql = new SqlCommand("SELECT "+sqlTop+"pr.PhysicianID,ph.LName+', '+ph.FName,ph.Address1,ph.Address2,ph.City,ph.State,ph.Zip,count(w.ReferralID)" +
            " FROM Workup w,PatientDemographic d,Providers pr,Physicians ph" +
            " WHERE w.Organ like '%" + organ + "%'" +
            " AND w.ReferralDate between '" + rptBegDt + " 00:00:00' and '" + function.trimTime(rptEndDt.ToString()) + " 23:59:59'" +
            " AND w.PatientID = d.PatientID" +
            " AND d.PatientType <> 'Donor'" + sqlTumor +
            " AND d.PatientID = pr.PatientID" +
            " AND pr.Inactive = 0" +
            " AND pr.Referring = 1" +
            " AND pr.PhysicianID = ph.PhysicianID" + sqlState +
            " GROUP BY pr.PhysicianID,ph.LName+', '+ph.FName,ph.Address1,ph.Address2,ph.City,ph.State,ph.Zip" +
            " ORDER BY "+sqlOrd+"ph.LName+', '+ph.FName", conn_max);
            rs = sql.ExecuteReader();
            sql.CommandTimeout = 600;
            while (rs.Read())
            {
                address = rs[3].ToString();
                if (address.Length > 0) address = address + ", ";
                address = address + rs[4].ToString() + ", " + rs[5].ToString() + " " + rs[6].ToString();
                refProvs.Add(new careLineProv { id = (int)rs[0], name = rs[1].ToString(), practice = rs[2].ToString(), address = address, cnt = (int)rs[7] });
            }
            rs.Close();

            foreach (var refProv in refProvs)
            {
            	htm = htm + "<tr bgcolor=" + bgColor + "><TD NOWRAP>" + refProv.name + "</TD><TD NOWRAP>" + refProv.practice + "</TD><TD NOWRAP>" + refProv.address + "</TD><TD ALIGN=CENTER>" + refProv.cnt + "</TD>";
            	foreach (var rptDt in rptDts)
            	{
                    sql = new SqlCommand("SELECT count(w.ReferralID)" +
                    " FROM Workup w,PatientDemographic d,Providers pr" +
                    " WHERE w.Organ like '%" + organ + "%'" +
                    " AND datepart(" + prdType + ",w.ReferralDate) = " + rptDt.prd +
                    " AND datepart(year,w.ReferralDate) = " + rptDt.year +
                    " AND w.PatientID = d.PatientID" +
                    " AND d.PatientType <> 'Donor'" + sqlTumor +
                    " AND d.PatientID = pr.PatientID" +
                    " AND pr.Inactive = 0" +
                    " AND pr.Referring = 1" +
                    " AND pr.PhysicianID = " + refProv.id, conn_max);
                    rs = sql.ExecuteReader();
                    sql.CommandTimeout = 600;
                    if (rs.Read())
                    {
                        if (rs[0].ToString() != "0" && rs[0].ToString() != "") htm = htm + "<TD ALIGN=CENTER>" + rs[0] + "</TD>";
                        else htm = htm + "<TD>&nbsp;</TD>";
                    }
                    else htm = htm + "<TD>&nbsp;</TD>";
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