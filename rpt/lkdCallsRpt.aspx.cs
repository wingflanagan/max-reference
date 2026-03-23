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
    public partial class lkdCallsRpt : System.Web.UI.Page
    {
        public string name { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            String conn_maxStr=(String)Session["conn_max"], mySql = "", sqld = "", htm, organ = Request["txtOrgan"], rptBegDt = Request["txtStart"], rptEndDt = Request["txtEnd"];
            SqlCommand sql;
            SqlDataReader rs = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            function.LogAccess((String)Session["user_id"],"kpl",Request.ServerVariables["PATH_INFO"],null,null,conn_maxStr);

            htm = "<HTML><BODY BGCOLOR=WHITE style='font:10pt Arial'><HEAD><TITLE>Living " + organ + " Donor Initial Calls Report</TITLE></HEAD>\n" +
            "<FONT SIZE=+1><B>" + organ + " Living Donor Initial Calls Report</B></FONT><BR>";
            if (rptBegDt.Length > 0) htm = htm + rptBegDt + " to " + rptEndDt + "<BR>";
            htm = htm + "<BR><TABLE BORDER=1 WIDTH=500 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>" +
            "<TR BGCOLOR=LIGHTYELLOW><TD ALIGN=CENTER><B>Outcome</TD><TD ALIGN=CENTER><B>UWMC</TD><TD ALIGN=CENTER><B>SCH</TD><TD ALIGN=CENTER><B>(other)</TD></TR>";

            List<lkdCallsRpt> outcomes = new List<lkdCallsRpt>();
            outcomes.Add(new lkdCallsRpt { name = "" });
            outcomes.Add(new lkdCallsRpt { name = "No response" });
            outcomes.Add(new lkdCallsRpt { name = "Info only" });
            outcomes.Add(new lkdCallsRpt { name = "R/O" });
            outcomes.Add(new lkdCallsRpt { name = "Proceed with interview" });

            List<lkdCallsRpt> medCenters = new List<lkdCallsRpt>();
            medCenters.Add(new lkdCallsRpt { name = "UWMC" });
            medCenters.Add(new lkdCallsRpt { name = "SCH" });
            medCenters.Add(new lkdCallsRpt { name = "" });
            
            if (organ == "Unknown")
            {
                sqld = " and Len(isnull(c.Organ,'')) = 0 and c.Comments not like '%Kidney%' and c.Comments not like '%Liver%'" +
                " and not exists (select * from Workup w where c.PatientID = w.PatientID and (w.Organ like '%Kidney%' or w.Organ like '%Liver%'))" +
                " and not exists (select * from PatientDemographic d,Workup w where c.LName = d.LastName and c.FName = d.FirstName and d.PatientType = 'Donor' and d.PatientID = w.PatientID and (w.Organ like '%Kidney%' or w.Organ like '%Liver%'))";
            }
            else if (organ.Length > 0)
            {
                sqld = " and (c.Organ = '" + organ + "' or c.Comments like '%" + organ + "%'" +
                " or exists (select * from Workup w where c.PatientID = w.PatientID and w.Organ like '%" + organ + "%')" +
                " or exists (select * from PatientDemographic d,Workup w where c.LName = d.LastName and c.FName = d.FirstName and d.PatientType = 'Donor' and d.PatientID = w.PatientID and w.Organ like '%" + organ + "%'))";
            }
            if (rptBegDt.Length > 0) sqld = sqld + " and c.ReferralDate between '" + rptBegDt + " 00:00:00' and '" + rptEndDt + " 23:59:59'";
            
            foreach (var outcome in outcomes)
            {
            	if (outcome.name == "") htm = htm + "<TR><TD ALIGN=CENTER><B>(other)</TD>";
                else htm = htm + "<TR><TD ALIGN=CENTER><B>" + outcome.name + "</TD>";
                
                foreach (var medCenter in medCenters)
                {
                    mySql = "select cnt=Count(distinct c.CallID)" +
                    " from max_adm.LKDCalls c" +
                    " where c.MedCenter = '" + medCenter.name + "'" +
                    " and c.Outcome = '" + outcome.name + "'" + sqld;
                    sql = new SqlCommand(mySql, conn_max);
                    rs = sql.ExecuteReader();
                    if (rs.Read()) htm = htm + "<TD ALIGN=CENTER>" + rs["cnt"] + "</TD>";
                    rs.Close();
                }
                htm = htm + "</TR>";
            }
            htm = htm + "<TR><TD ALIGN=RIGHT><B>TOTAL</TD>";

            foreach (var medCenter in medCenters)
            {
                mySql = "select cnt=Count(distinct c.CallID)" +
                " from max_adm.LKDCalls c" +
                " where c.MedCenter = '" + medCenter.name + "'" + sqld;
                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) htm = htm + "<TD ALIGN=CENTER>" + rs["cnt"] + "</TD>";
                rs.Close();
            }
            htm = htm + "</TR></TABLE></BODY></HTML>";
            Response.Write(htm);
            conn_max.Close();
        }
    }
}