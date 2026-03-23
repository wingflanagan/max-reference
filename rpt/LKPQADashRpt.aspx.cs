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
    public partial class LKPQADashRpt : System.Web.UI.Page
    {
        public int prd { get; set; }
        public int year { get; set; }
        public string name { get; set; }
        public int target { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            String organ = Request["organ"], conn_maxStr = (String)Session["conn_max"], wuTable = Request["wuTable"], htm, prdType = "", mySql = "", rptBegDt = "", oddColor = "#E0FFFF", evnColor = "white", bgColor = oddColor;
            int begMth, rptYear, rptPrd = 0, numListed = 0, ratioListed = 0, numTxs=0, ratioTx = 0;
            DateTime rptEndDt;
            SqlCommand sql;
            SqlDataReader rs = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            List<LKPQADashRpt> rptDts = new List<LKPQADashRpt>();
            function.LogAccess((String)Session["user_id"], "kpl", Request.ServerVariables["PATH_INFO"], null, null, conn_maxStr);

            htm = "<HTML><BODY BGCOLOR=WHITE><CENTER><HEAD><TITLE>MAX " + organ + " QA Dashboard</TITLE></HEAD>\n" +
            "<DIV style='font:10pt Arial'><FONT SIZE=+1><B>UWMC " + organ + " Transplantation<br>Process and Outcomes Dashboard Last Four Quarters ";

           
                prdType = "quarter";
                rptEndDt = DateTime.Now.AddDays(-1);
                rptYear = rptEndDt.Year;

                sql = new SqlCommand("SELECT datepart(month,dateadd(quarter,-3,'" + rptEndDt + "')),datepart(year,dateadd(quarter,-3,'" + rptEndDt + "')),datepart(quarter,'" + rptEndDt + "')", conn_max);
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
                "<TABLE BORDER=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>\n<TR BGCOLOR=lightyellow><TD ALIGN=CENTER><B>Pre-Transplant</TD>";

                for (int qtr = 3; qtr > -1; qtr--)
                {
                    sql = new SqlCommand("SELECT datepart(quarter,dateadd(quarter,-" + qtr + ",'" + rptEndDt + "')),datepart(year,dateadd(quarter,-" + qtr + ",'" + rptEndDt + "'))", conn_max);
                    rs = sql.ExecuteReader();
                    if (rs.Read())
                    {
                        htm = htm + "<TD ALIGN=CENTER COLSPAN=3><B>Q" + rs.GetInt32(0) + "<BR>CY" + rs.GetInt32(1) + "</TD>";
                        rptDts.Add(new LKPQADashRpt { prd = rs.GetInt32(0), year = rs.GetInt32(1) });
                    }
                    rs.Close();
                }
            
            htm = htm + "</TR>\n";
            htm = htm + "<TR><TD ALIGN=CENTER>Measure</TD><TD>Actual</TD><TD>Target</TD><TD>Met</TD><TD>Actual</TD><TD>Target</TD><TD>Met</TD><TD>Actual</TD><TD>Target</TD><TD>Met</TD><TD>Actual</TD><TD>Target</TD><TD>Met</TD></TR>\n";

            htm = htm + "</TR>\n";
            htm = htm + "<TR bgcolor=#CED8F6><TD ><FONT Size=-1><b>Process</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD></TR>\n";


            htm = htm + "<tr bgcolor=" + bgColor + "><TD WIDTH=350><FONT Size=-1>";
            htm = htm + "# of Patient Acknowledgement signed and returned</TD>";
            foreach (var rptDt in rptDts)
            {
                mySql = "SELECT count(f.ReferralID)" +
                 " FROM Workup w,max_adm.qFirstListed f,PatientDemographic d" +
                 " WHERE w.Organ like '%" + organ + "%'" +
                 " AND w.ReferralID = f.ReferralID" +
                 " AND datepart(" + prdType + ",f.FirstListed) = " + rptDt.prd +
                 " AND datepart(year,f.FirstListed) = " + rptDt.year +
                 " AND w.PatientID = d.PatientID";
                    sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) numListed = (int)rs[0];
                rs.Close();

                mySql = "SELECT count(f.ReferralID)" +
               " FROM Workup w,max_adm.qFirstListed f,PreTxClinical g,PatientDemographic d" +
               " WHERE w.Organ like '%" + organ + "%'" +
               " AND w.ReferralID = f.ReferralID" +
               " AND w.ReferralID = g.ReferralID" +
               " AND datepart(" + prdType + ",f.FirstListed) = " + rptDt.prd +
               " AND datepart(year,f.FirstListed) = " + rptDt.year +
               " AND g.NotifyPtAcknowlgt = 1 " +
               " AND w.PatientID = d.PatientID";

                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    if (rs[0].ToString() != "0" && rs[0].ToString() != "")
                    {
                        htm = htm + "<TD ALIGN=CENTER>" + rs[0] + "/" + numListed;
                        htm = htm + "</TD><TD ALIGN=CENTER>100%</TD>";
                        ratioListed = (int)rs[0] / numListed;
                        if (ratioListed >= 1) htm = htm + "<TD ALIGN=CENTER>Y</TD>";
                        else htm = htm + "<TD ALIGN=CENTER bgcolor=#F7FE2E>N</TD>";
                    }
                    else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                }
                else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                rs.Close();
            }

            htm = htm + "</TR>\n";
            if (bgColor == oddColor) bgColor = evnColor;
            else bgColor = oddColor;


            
            
            htm = htm + "<tr bgcolor=" + bgColor + "><TD WIDTH=350><FONT Size=-1>";
            htm = htm + "# of Selection Criteria signed and returned</TD>";
            foreach (var rptDt in rptDts)
            {
                            mySql = "SELECT count(f.ReferralID)" +
                            " FROM Workup w,max_adm.qFirstListed f,PatientDemographic d" +
                            " WHERE w.Organ like '%" + organ + "%'" +
                            " AND w.ReferralID = f.ReferralID" +
                            " AND datepart(" + prdType + ",f.FirstListed) = " + rptDt.prd +
                            " AND datepart(year,f.FirstListed) = " + rptDt.year +
                            " AND w.PatientID = d.PatientID";
                            sql = new SqlCommand(mySql, conn_max);
                            rs = sql.ExecuteReader();
                            if (rs.Read()) numListed = (int)rs[0];
                            rs.Close();
                
                            mySql = "SELECT count(f.ReferralID)" +
                           " FROM Workup w,max_adm.qFirstListed f,PreTxClinical g,PatientDemographic d" +
                           " WHERE w.Organ like '%" + organ + "%'" +
                           " AND w.ReferralID = f.ReferralID" +
                           " AND w.ReferralID = g.ReferralID" +
                           " AND datepart(" + prdType + ",f.FirstListed) = " + rptDt.prd +
                           " AND datepart(year,f.FirstListed) = " + rptDt.year +
                           " AND g.NotifySelectCriteria = 1 " +
                           " AND w.PatientID = d.PatientID";

                         sql = new SqlCommand(mySql, conn_max);
                         rs = sql.ExecuteReader();
                         if (rs.Read())
                         {
                             if (rs[0].ToString() != "0" && rs[0].ToString() != "")
                             {
                                 htm = htm + "<TD ALIGN=CENTER>" + rs[0] + "/" + numListed;
                                 htm = htm + "</TD><TD ALIGN=CENTER>100%</TD>";
                                 ratioListed = (int)rs[0]/numListed;
                                 if (ratioListed >= 1) htm = htm + "<TD ALIGN=CENTER>Y</TD>";
                                 else htm = htm + "<TD ALIGN=CENTER bgcolor=#F7FE2E>N</TD>";
                             }
                             else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                         }
                         else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                         rs.Close();
            }

            htm = htm + "</TR>\n";
            if (bgColor == oddColor) bgColor = evnColor;
            else bgColor = oddColor;


          

            htm = htm + "<tr bgcolor=" + bgColor + "><TD WIDTH=350><FONT Size=-1>";
            htm = htm + "# of Psychosocial Eval. completed before listing</TD>";
            foreach (var rptDt in rptDts)
            {
                mySql = "SELECT count(f.ReferralID)" +
                       " FROM Workup w,max_adm.qFirstListed f,PatientDemographic d" +
                       " WHERE w.Organ like '%" + organ + "%'" +
                       " AND w.ReferralID = f.ReferralID" +
                       " AND datepart(" + prdType + ",f.FirstListed) = " + rptDt.prd +
                       " AND datepart(year,f.FirstListed) = " + rptDt.year +
                       " AND w.PatientID = d.PatientID";
                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) numListed = (int)rs[0];
                rs.Close();

                mySql = "SELECT count(DISTINCT w.ReferralID)" +
               " FROM Workup w,max_adm.qFirstListed f,max_adm.Regulations g,PatientDemographic d" +
               " WHERE w.Organ like '%" + organ + "%'" +
               " AND w.ReferralID = f.ReferralID" +
               " AND w.PatientID = g.PatientID" +
               " AND datepart(" + prdType + ",f.FirstListed) = " + rptDt.prd +
               " AND datepart(year,f.FirstListed) = " + rptDt.year +
               " AND g.RegulType like 'Psycho Social Pre-tx Eval' " +
               " AND g.RegulDate <= f.FirstListed " +
               " AND w.PatientID = d.PatientID";

                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    if (rs[0].ToString() != "0" && rs[0].ToString() != "")
                    {
                        htm = htm + "<TD ALIGN=CENTER>" + rs[0] + "/" + numListed;
                        htm = htm + "</TD><TD ALIGN=CENTER>100%</TD>";
                        ratioListed = (int)rs[0] / numListed;
                        if (ratioListed >= 1) htm = htm + "<TD ALIGN=CENTER>Y</TD>";
                        else htm = htm + "<TD ALIGN=CENTER bgcolor=#F7FE2E>N</TD>";
                    }
                    else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                }
                else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                rs.Close();
            }

            htm = htm + "</TR>\n";
            if (bgColor == oddColor) bgColor = evnColor;
            else bgColor = oddColor;


            htm = htm + "<tr bgcolor=" + bgColor + "><TD WIDTH=350><FONT Size=-1>";
            htm = htm + "# of ABOs completed and documented prior to listing</TD>";
            foreach (var rptDt in rptDts)
            {
                mySql = "SELECT count(f.ReferralID)" +
                       " FROM Workup w,max_adm.qFirstListed f,PatientDemographic d" +
                       " WHERE w.Organ like '%" + organ + "%'" +
                       " AND w.ReferralID = f.ReferralID" +
                       " AND datepart(" + prdType + ",f.FirstListed) = " + rptDt.prd +
                       " AND datepart(year,f.FirstListed) = " + rptDt.year +
                       " AND w.PatientID = d.PatientID";
                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) numListed = (int)rs[0];
                rs.Close();

                mySql = "SELECT count(f.ReferralID)" +
               " FROM Workup w,max_adm.qFirstListed f,PreTxClinical g,PatientDemographic d" +
               " WHERE w.Organ like '%" + organ + "%'" +
               " AND w.ReferralID = f.ReferralID" +
               " AND w.ReferralID = g.ReferralID" +
               " AND datepart(" + prdType + ",f.FirstListed) = " + rptDt.prd +
               " AND datepart(year,f.FirstListed) = " + rptDt.year +
               " AND Len(g.ABOCheck1) > 0 " +
               " AND Len(g.ABOCheck2) > 0 " +
               " AND w.PatientID = d.PatientID";

                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    if (rs[0].ToString() != "0" && rs[0].ToString() != "")
                    {
                        htm = htm + "<TD ALIGN=CENTER>" + rs[0] + "/" + numListed;
                        htm = htm + "</TD><TD ALIGN=CENTER>100%</TD>";
                        ratioListed = (int)rs[0] / numListed;
                        if (ratioListed >= 1) htm = htm + "<TD ALIGN=CENTER>Y</TD>";
                        else htm = htm + "<TD ALIGN=CENTER bgcolor=#F7FE2E>N</TD>";
                    }
                    else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                }
                else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                rs.Close();
            }

            htm = htm + "</TR>\n";
            if (bgColor == oddColor) bgColor = evnColor;
            else bgColor = oddColor;

            htm = htm + "<TR bgcolor=#CED8F6><TD ><FONT Size=-1><b>Outcome</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD></TR>\n";

            bgColor = oddColor;

            htm = htm + "<tr bgcolor=" + bgColor + "><TD WIDTH=350><FONT Size=-1>";
            htm = htm + "# of patients referred</TD>";
            foreach (var rptDt in rptDts)
            {
                mySql = "SELECT count(d.PatientID)" +
               " FROM Workup w,PatientDemographic d" +
               " WHERE w.Organ like '%" + organ + "%'" +
               " AND datepart(" + prdType + ",w.ReferralDate) = " + rptDt.prd +
               " AND datepart(year,w.ReferralDate) = " + rptDt.year +
               " AND (w.HepatologyOnly <> 1 OR w.HepatologyOnly is null)" +
               " AND w.PatientID = d.PatientID" +
               " AND d.PatientType like 'Tx Patient'";

                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    if (rs[0].ToString() != "0" && rs[0].ToString() != "")
                    {
                        htm = htm + "<TD ALIGN=CENTER>" + rs[0];
                        htm = htm + "</TD><TD ALIGN=CENTER>105</TD>";
                        if ((int)rs[0] >= 105) htm = htm + "<TD ALIGN=CENTER>Y</TD>";
                        else htm = htm + "<TD ALIGN=CENTER bgcolor=#F7FE2E>N</TD>";
    
                    }
                    else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                }
                else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                rs.Close();
            }

            htm = htm + "</TR>\n";
            if (bgColor == oddColor) bgColor = evnColor;
            else bgColor = oddColor;

            htm = htm + "<tr bgcolor=" + bgColor + "><TD WIDTH=350><FONT Size=-1>";
            htm = htm + "# of patients evaluated (started workup)</TD>";
            foreach (var rptDt in rptDts)
            {
                mySql = "SELECT count(w.ReferralID)" +
                        " FROM Workup w," + wuTable + " l,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = l.ReferralID" +
                        " AND datepart(" + prdType + ",l.ClassDate) = " + rptDt.prd +
                        " AND datepart(year,l.ClassDate) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID";
                   

                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    if (rs[0].ToString() != "0" && rs[0].ToString() != "")
                    {
                        htm = htm + "<TD ALIGN=CENTER>" + rs[0];
                        htm = htm + "</TD><TD ALIGN=CENTER>35</TD>";
                        if ((int)rs[0] >= 35) htm = htm + "<TD ALIGN=CENTER>Y</TD>";
                        else htm = htm + "<TD ALIGN=CENTER bgcolor=#F7FE2E>N</TD>";
                    }
                    else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                }
                else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                rs.Close();
            }

            htm = htm + "</TR>\n";
            if (bgColor == oddColor) bgColor = evnColor;
            else bgColor = oddColor;
            
            htm = htm + "<tr bgcolor=" + bgColor + "><TD WIDTH=350><FONT Size=-1>";
            htm = htm + "# of patients who went to selection conference</TD>";
            foreach (var rptDt in rptDts)
            {
                mySql = "SELECT count(c.ConfID)" +
                        " FROM Workup w,CommitteeConf c,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = c.ReferralID" +
                        " AND datepart(" + prdType + ",c.Committee) = " + rptDt.prd +
                        " AND datepart(year,c.Committee) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID" +
                        " AND d.PatientType <> 'Donor'";

                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    if (rs[0].ToString() != "0" && rs[0].ToString() != "")
                    {
                        htm = htm + "<TD ALIGN=CENTER>" + rs[0];
                        htm = htm + "</TD><TD ALIGN=CENTER>125</TD>";
                        if ((int)rs[0] >= 125) htm = htm + "<TD ALIGN=CENTER>Y</TD>";
                        else htm = htm + "<TD ALIGN=CENTER bgcolor=#F7FE2E>N</TD>";
                    }
                    else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                }
                else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                rs.Close();
            }

            htm = htm + "</TR>\n";
            if (bgColor == oddColor) bgColor = evnColor;
            else bgColor = oddColor;

            htm = htm + "<tr bgcolor=" + bgColor + "><TD WIDTH=350><FONT Size=-1>";
            htm = htm + "# of patient listed</TD>";
            foreach (var rptDt in rptDts)
            {
                mySql = "SELECT count(f.ReferralID)" +
                        " FROM Workup w,max_adm.qFirstListed f,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.ReferralID = f.ReferralID" +
                        " AND datepart(" + prdType + ",f.FirstListed) = " + rptDt.prd +
                        " AND datepart(year,f.FirstListed) = " + rptDt.year +
                        " AND w.PatientID = d.PatientID";
                    

                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    if (rs[0].ToString() != "0" && rs[0].ToString() != "")
                    {
                        htm = htm + "<TD ALIGN=CENTER>" + rs[0];
                        htm = htm + "</TD><TD ALIGN=CENTER>25</TD>";
                        if ((int)rs[0] >= 25) htm = htm + "<TD ALIGN=CENTER>Y</TD>";
                        else htm = htm + "<TD ALIGN=CENTER bgcolor=#F7FE2E>N</TD>";
                    }
                    else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                }
                else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                rs.Close();
            }

            htm = htm + "</TR>\n";
            if (bgColor == oddColor) bgColor = evnColor;
            else bgColor = oddColor;

            htm = htm + "<tr bgcolor=" + bgColor + "><TD WIDTH=350><FONT Size=-1>";
            htm = htm + "# of patient deaths while listed</TD>";
            foreach (var rptDt in rptDts)
            {
                mySql = "SELECT count(w.ReferralID)" +
                        " FROM Workup w,PatientDemographic d" +
                        " WHERE w.Organ like '%" + organ + "%'" +
                        " AND w.PatientID = d.PatientID" +
                        " AND datepart(" + prdType + ",d.DeathDate) = " + rptDt.prd +
                        " AND datepart(year,d.DeathDate) = " + rptDt.year +
                        " AND d.PatientStatus like 'Died on Waitlist'";


                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    if (rs[0].ToString() != "0" && rs[0].ToString() != "")
                    {
                        htm = htm + "<TD ALIGN=CENTER>" + rs[0];
                        htm = htm + "</TD><TD ALIGN=CENTER>5</TD>";
                        if ((int)rs[0] <= 5) htm = htm + "<TD ALIGN=CENTER>Y</TD>";
                        else htm = htm + "<TD ALIGN=CENTER bgcolor=#F7FE2E>N</TD>";
                    }
                    else htm = htm + "<TD ALIGN=CENTER>0</TD><TD ALIGN=CENTER>5</TD><TD ALIGN=CENTER>Y</TD>";
                }
                else htm = htm + "<TD ALIGN=CENTER>0</TD><TD ALIGN=CENTER>5</TD><TD ALIGN=CENTER>Y</TD>";
                rs.Close();
            }

            htm = htm + "</TR>\n";
            if (bgColor == oddColor) bgColor = evnColor;
            else bgColor = oddColor;

            htm = htm + "<TR BGCOLOR=lightyellow><TD ALIGN=CENTER><B>Peri-Operative (Transplant Hospitalization)</TD>";
            foreach (var rptDt in rptDts)
            {
               
                    htm = htm + "<TD ALIGN=CENTER COLSPAN=3><B>Q" + rptDt.prd + "<BR>CY" + rptDt.year + "</TD>";
            }

            htm = htm + "</TR>\n";
            htm = htm + "<TR><TD ALIGN=CENTER>Measure</TD><TD>Actual</TD><TD>Target</TD><TD>Met</TD><TD>Actual</TD><TD>Target</TD><TD>Met</TD><TD>Actual</TD><TD>Target</TD><TD>Met</TD><TD>Actual</TD><TD>Target</TD><TD>Met</TD></TR>\n";

            htm = htm + "</TR>\n";
            htm = htm + "<TR bgcolor=#CED8F6><TD ><FONT Size=-1><b>Process</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD></TR>\n";

            bgColor = oddColor;

            htm = htm + "<tr bgcolor=" + bgColor + "><TD WIDTH=350><FONT Size=-1>";
            htm = htm + "# of ABO Verifications of Donor/Recipient (Pre-Implant)</TD>";
            foreach (var rptDt in rptDts)
            {
                mySql = "SELECT count(TxID)" +
                        " FROM Transplants" +
                        " WHERE " + organ + "Type is not null" +
                        " AND datepart(" + prdType + ",TxDate) = " + rptDt.prd +
                        " AND datepart(year,TxDate) = " + rptDt.year;
                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) numTxs = (int)rs[0];
                rs.Close();

                mySql = "SELECT count(t.ReferralID)" +
               " FROM Transplants t,TxLClinical g,PatientDemographic d" +
               " WHERE  t.PatientID = d.PatientID" +
               " AND t.TxID = g.TxID" +
               " AND datepart(" + prdType + ",t.TxDate) = " + rptDt.prd +
               " AND datepart(year,t.TxDate) = " + rptDt.year +
               " AND Len(g.LCheck1) > 0 " +
               " AND Len(g.LCheck2) > 0 ";

                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    if (rs[0].ToString() != "0" && rs[0].ToString() != "")
                    {
                        htm = htm + "<TD ALIGN=CENTER>" + rs[0] + "/" + numTxs;
                        htm = htm + "</TD><TD ALIGN=CENTER>100%</TD>";
                        ratioTx = (int)rs[0] / numTxs;
                        if (ratioTx >= 1) htm = htm + "<TD ALIGN=CENTER>Y</TD>";
                        else htm = htm + "<TD ALIGN=CENTER bgcolor=#F7FE2E>N</TD>";

                    }
                    else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                }
                else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                rs.Close();
            }

            htm = htm + "</TR>\n";
            if (bgColor == oddColor) bgColor = evnColor;
            else bgColor = oddColor;

            htm = htm + "<tr bgcolor=" + bgColor + "><TD WIDTH=350><FONT Size=-1>";
            htm = htm + "# of patients removed within 24 hours of transplantation</TD>";
            foreach (var rptDt in rptDts)
            {
                mySql = "SELECT count(TxID)" +
                        " FROM Transplants" +
                        " WHERE " + organ + "Type is not null" +
                        " AND datepart(" + prdType + ",TxDate) = " + rptDt.prd +
                        " AND datepart(year,TxDate) = " + rptDt.year;
                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) numTxs = (int)rs[0];
                rs.Close();

                mySql = "SELECT count(distinct t.ReferralID)" +
               " FROM Transplants t,max_adm.Regulations g,PatientDemographic d" +
               " WHERE " + organ + "Type is not null" +
               " AND t.PatientID = d.PatientID" +
               " AND datepart(" + prdType + ",t.TxDate) = " + rptDt.prd +
               " AND datepart(year,t.TxDate) = " + rptDt.year +
               " AND g.RegulType like 'UNOS Delisting Notification' " +
               " AND g.RegulDate <= dateadd(day,1,t.TxDate) " +
               " AND g.RegulDate >=  t.TxDate " +
               " AND t.PatientID = g.PatientID";

                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    if (rs[0].ToString() != "0" && rs[0].ToString() != "")
                    {
                        htm = htm + "<TD ALIGN=CENTER>" + rs[0] + "/" + numTxs;
                        htm = htm + "</TD><TD ALIGN=CENTER>100%</TD>";
                        ratioTx = (int)rs[0] / numTxs;
                        if (ratioTx >= 1) htm = htm + "<TD ALIGN=CENTER>Y</TD>";
                        else htm = htm + "<TD ALIGN=CENTER bgcolor=#F7FE2E>N</TD>";

                    }
                    else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                }
                else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                rs.Close();
            }

            htm = htm + "</TR>\n";
            if (bgColor == oddColor) bgColor = evnColor;
            else bgColor = oddColor;

            htm = htm + "<tr bgcolor=" + bgColor + "><TD WIDTH=350><FONT Size=-1>";
            htm = htm + "# of Psychosocial Eval. in Transplant Inpatient Care</TD>";
            foreach (var rptDt in rptDts)
            {
                mySql = "SELECT count(TxID)" +
                        " FROM Transplants" +
                        " WHERE " + organ + "Type is not null" +
                        " AND datepart(" + prdType + ",TxDate) = " + rptDt.prd +
                        " AND datepart(year,TxDate) = " + rptDt.year;
                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) numTxs = (int)rs[0];
                rs.Close();

                mySql = "SELECT count(distinct t.ReferralID)" +
               " FROM Transplants t,max_adm.Regulations g,PatientDemographic d" +
               " WHERE " + organ + "Type is not null" +
               " AND t.PatientID = d.PatientID" +
               " AND datepart(" + prdType + ",t.TxDate) = " + rptDt.prd +
               " AND datepart(year,t.TxDate) = " + rptDt.year +
               " AND g.RegulType like 'Psycho Social In-Patient/Post-tx Eval' " +
               " AND g.RegulDate >=  t.TxDate " +
               " AND t.PatientID = g.PatientID";

                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    if (rs[0].ToString() != "0" && rs[0].ToString() != "")
                    {
                        htm = htm + "<TD ALIGN=CENTER>" + rs[0] + "/" + numTxs;
                        htm = htm + "</TD><TD ALIGN=CENTER>100%</TD>";
                        ratioTx = (int)rs[0] / numTxs;
                        if (ratioTx >= 1) htm = htm + "<TD ALIGN=CENTER>Y</TD>";
                        else htm = htm + "<TD ALIGN=CENTER bgcolor=#F7FE2E>N</TD>";

                    }
                    else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                }
                else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                rs.Close();
            }

            htm = htm + "</TR>\n";
            if (bgColor == oddColor) bgColor = evnColor;
            else bgColor = oddColor;

            htm = htm + "<tr bgcolor=" + bgColor + "><TD WIDTH=350><FONT Size=-1>";
            htm = htm + "# of Nutrition Education in Transplant Inpatient Care</TD>";
            foreach (var rptDt in rptDts)
            {
                mySql = "SELECT count(TxID)" +
                        " FROM Transplants" +
                        " WHERE " + organ + "Type is not null" +
                        " AND datepart(" + prdType + ",TxDate) = " + rptDt.prd +
                        " AND datepart(year,TxDate) = " + rptDt.year;
                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) numTxs = (int)rs[0];
                rs.Close();

                mySql = "SELECT count(distinct t.ReferralID)" +
               " FROM Transplants t,max_adm.Regulations g,PatientDemographic d" +
               " WHERE " + organ + "Type is not null" +
               " AND t.PatientID = d.PatientID" +
               " AND datepart(" + prdType + ",t.TxDate) = " + rptDt.prd +
               " AND datepart(year,t.TxDate) = " + rptDt.year +
               " AND g.RegulType like 'Nutrition In-Patient/Post-tx Eval' " +
               " AND g.RegulDate >=  t.TxDate " +
               " AND t.PatientID = g.PatientID";

                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    if (rs[0].ToString() != "0" && rs[0].ToString() != "")
                    {
                        htm = htm + "<TD ALIGN=CENTER>" + rs[0] + "/" + numTxs;
                        htm = htm + "</TD><TD ALIGN=CENTER>100%</TD>";
                        ratioTx = (int)rs[0] / numTxs;
                        if (ratioTx >= 1) htm = htm + "<TD ALIGN=CENTER>Y</TD>";
                        else htm = htm + "<TD ALIGN=CENTER bgcolor=#F7FE2E>N</TD>";

                    }
                    else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                }
                else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                rs.Close();
            }

            htm = htm + "</TR>\n";
            if (bgColor == oddColor) bgColor = evnColor;
            else bgColor = oddColor;

            htm = htm + "<tr bgcolor=" + bgColor + "><TD WIDTH=350><FONT Size=-1>";
            htm = htm + "# of Pharmacy Education in Transplant Inpatient Care</TD>";
            foreach (var rptDt in rptDts)
            {
                mySql = "SELECT count(TxID)" +
                        " FROM Transplants" +
                        " WHERE " + organ + "Type is not null" +
                        " AND datepart(" + prdType + ",TxDate) = " + rptDt.prd +
                        " AND datepart(year,TxDate) = " + rptDt.year;
                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) numTxs = (int)rs[0];
                rs.Close();

                mySql = "SELECT count(distinct t.ReferralID)" +
               " FROM Transplants t,max_adm.Regulations g,PatientDemographic d" +
               " WHERE " + organ + "Type is not null" +
               " AND t.PatientID = d.PatientID" +
               " AND datepart(" + prdType + ",t.TxDate) = " + rptDt.prd +
               " AND datepart(year,t.TxDate) = " + rptDt.year +
               " AND g.RegulType like 'Pharmacy Inpatient Teaching' " +
               " AND g.RegulDate >=  t.TxDate " +
               " AND t.PatientID = g.PatientID";

                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    if (rs[0].ToString() != "0" && rs[0].ToString() != "")
                    {
                        htm = htm + "<TD ALIGN=CENTER>" + rs[0] + "/" + numTxs;
                        htm = htm + "</TD><TD ALIGN=CENTER>100%</TD>";
                        ratioTx = (int)rs[0] / numTxs;
                        if (ratioTx >= 1) htm = htm + "<TD ALIGN=CENTER>Y</TD>";
                        else htm = htm + "<TD ALIGN=CENTER bgcolor=#F7FE2E>N</TD>";

                    }
                    else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                }
                else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                rs.Close();
            }

            htm = htm + "</TR>\n";
            if (bgColor == oddColor) bgColor = evnColor;
            else bgColor = oddColor;


            htm = htm + "<tr bgcolor=" + bgColor + "><TD WIDTH=350><FONT Size=-1>";
            htm = htm + "# of Pharmacy Education at Hospital Discharge</TD>";
            foreach (var rptDt in rptDts)
            {
                mySql = "SELECT count(TxID)" +
                        " FROM Transplants" +
                        " WHERE " + organ + "Type is not null" +
                        " AND datepart(" + prdType + ",TxDate) = " + rptDt.prd +
                        " AND datepart(year,TxDate) = " + rptDt.year;
                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) numTxs = (int)rs[0];
                rs.Close();

                mySql = "SELECT count(distinct t.ReferralID)" +
               " FROM Transplants t,max_adm.Regulations g,PatientDemographic d" +
               " WHERE " + organ + "Type is not null" +
               " AND t.PatientID = d.PatientID" +
               " AND datepart(" + prdType + ",t.TxDate) = " + rptDt.prd +
               " AND datepart(year,t.TxDate) = " + rptDt.year +
               " AND g.RegulType like 'Pharmacy Hosp Discharge' " +
               " AND g.RegulDate >=  t.TxDate " +
               " AND t.PatientID = g.PatientID";

                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    if (rs[0].ToString() != "0" && rs[0].ToString() != "")
                    {
                        htm = htm + "<TD ALIGN=CENTER>" + rs[0] + "/" + numTxs;
                        htm = htm + "</TD><TD ALIGN=CENTER>100%</TD>";
                        ratioTx = (int)rs[0] / numTxs;
                        if (ratioTx >= 1) htm = htm + "<TD ALIGN=CENTER>Y</TD>";
                        else htm = htm + "<TD ALIGN=CENTER bgcolor=#F7FE2E>N</TD>";

                    }
                    else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                }
                else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                rs.Close();
            }

            htm = htm + "</TR>\n";
            if (bgColor == oddColor) bgColor = evnColor;
            else bgColor = oddColor;

            htm = htm + "<tr bgcolor=" + bgColor + "><TD WIDTH=350><FONT Size=-1>";
            htm = htm + "# of RN Education at Hospital Discharge</TD>";
            foreach (var rptDt in rptDts)
            {
                mySql = "SELECT count(TxID)" +
                        " FROM Transplants" +
                        " WHERE " + organ + "Type is not null" +
                        " AND datepart(" + prdType + ",TxDate) = " + rptDt.prd +
                        " AND datepart(year,TxDate) = " + rptDt.year;
                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read()) numTxs = (int)rs[0];
                rs.Close();

                mySql = "SELECT count(distinct t.ReferralID)" +
               " FROM Transplants t,max_adm.Regulations g,PatientDemographic d" +
               " WHERE " + organ + "Type is not null" +
               " AND t.PatientID = d.PatientID" +
               " AND datepart(" + prdType + ",t.TxDate) = " + rptDt.prd +
               " AND datepart(year,t.TxDate) = " + rptDt.year +
               " AND g.RegulType like 'Nursing Education - Hosp Discharge Teaching' " +
               " AND g.RegulDate >=  t.TxDate " +
               " AND t.PatientID = g.PatientID";

                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    if (rs[0].ToString() != "0" && rs[0].ToString() != "")
                    {
                        htm = htm + "<TD ALIGN=CENTER>" + rs[0] + "/" + numTxs;
                        htm = htm + "</TD><TD ALIGN=CENTER>100%</TD>";
                        ratioTx = (int)rs[0] / numTxs;
                        if (ratioTx >= 1) htm = htm + "<TD ALIGN=CENTER>Y</TD>";
                        else htm = htm + "<TD ALIGN=CENTER bgcolor=#F7FE2E>N</TD>";

                    }
                    else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                }
                else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                rs.Close();
            }

            htm = htm + "</TR>\n";
            if (bgColor == oddColor) bgColor = evnColor;
            else bgColor = oddColor;

          
            htm = htm + "<TR bgcolor=#CED8F6><TD ><FONT Size=-1><b>Outcome</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD></TR>\n";

            bgColor = oddColor;

            htm = htm + "<tr bgcolor=" + bgColor + "><TD WIDTH=350><FONT Size=-1>";
            htm = htm + "# of Liver Transplants</TD>";
            foreach (var rptDt in rptDts)
            {
                mySql = "SELECT count(TxID)" +
                        " FROM Transplants" +
                        " WHERE " + organ + "Type is not null" +
                        " AND datepart(" + prdType + ",TxDate) = " + rptDt.prd +
                        " AND datepart(year,TxDate) = " + rptDt.year;

                sql = new SqlCommand(mySql, conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    if (rs[0].ToString() != "0" && rs[0].ToString() != "")
                    {
                        htm = htm + "<TD ALIGN=CENTER>" + rs[0];
                        htm = htm + "</TD><TD ALIGN=CENTER>24</TD>";
                        if ((int)rs[0] >= 24) htm = htm + "<TD ALIGN=CENTER>Y</TD>";
                        else htm = htm + "<TD ALIGN=CENTER bgcolor=#F7FE2E>N</TD>";

                    }
                    else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                }
                else htm = htm + "<TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD>";
                rs.Close();
            }

            htm = htm + "</TR>\n";
            if (bgColor == oddColor) bgColor = evnColor;
            else bgColor = oddColor;

            htm = htm + "<TR BGCOLOR=lightyellow><TD ALIGN=CENTER><B>Post-transplant</TD>";
            for (int qtr = 3; qtr > -1; qtr--)
            {
                sql = new SqlCommand("SELECT datepart(quarter,dateadd(quarter,-" + qtr + ",'" + rptEndDt + "')),datepart(year,dateadd(quarter,-" + qtr + ",'" + rptEndDt + "'))", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    htm = htm + "<TD ALIGN=CENTER COLSPAN=3><B>Q" + rs.GetInt32(0) + "<BR>CY" + rs.GetInt32(1) + "</TD>";
                    rptDts.Add(new LKPQADashRpt { prd = rs.GetInt32(0), year = rs.GetInt32(1) });
                }
                rs.Close();
            }

            htm = htm + "</TR>\n";
            htm = htm + "<TR><TD ALIGN=CENTER>Measure</TD><TD>Actual</TD><TD>Target</TD><TD>Met</TD><TD>Actual</TD><TD>Target</TD><TD>Met</TD><TD>Actual</TD><TD>Target</TD><TD>Met</TD><TD>Actual</TD><TD>Target</TD><TD>Met</TD></TR>\n";

            htm = htm + "</TR>\n";
            htm = htm + "<TR bgcolor=#CED8F6><TD ><FONT Size=-1><b>Process</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD><TD>&nbsp;</TD></TR>\n";

           


            htm = htm + "</TABLE></CENTER></BODY></HTML>\n";
            Response.Write(htm);
            conn_max.Close();
        }
        
    }
}