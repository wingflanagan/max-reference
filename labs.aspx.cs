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
    public partial class labs : System.Web.UI.Page
    {
        protected String patientId,MRN,app,labTable,max1Url;
        protected bool labChange;
        protected int cols;
        protected SqlConnection conn_max,conn_max2;
        protected SqlConnection conn_mindU,conn_mindH;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request["process"] == "1")
            {
            	Response.Write("<script language=javascript>\n" +
            	"function doProcess(){\nlocation.replace('labs.aspx?action=" + Request["action"] + "&labBegDt=" + Request["labBegDt"] + "&labEndDt=" + Request["labEndDt"] + "&monthsBack=" + Request["monthsBack"] + "&oldMonthsBack=" + Request["oldMonthsBack"] + "&MRN=" + Request["MRN"] + "&ID=" + Request["ID"] + "&app=" + Request["app"] + "');\n}\n" +
            	"</script>\n" +
            	"<body onLoad='javascript:doProcess();return false'>\n" +
            	"<p align=center><font face=arial size=2><b>Please wait...</b></font><br><br>\n" +
            	"<img src=wait.gif></p>\n" +
            	"</body>");
            	return;
            }
            String mySel,mySql,list,mcodes="",labBegDt="",labEndDt="",result="";
            String user_id=(String)Session["user_id"],conn_maxStr=(String)Session["conn_max"];
            DateTime minduDt=DateTime.Now,mindhDt=DateTime.Now,maxDt=DateTime.Now,begDt=DateTime.Now.AddYears(1),endDt=DateTime.Now;
            bool firstRec=true;
            int dcnt=1,monthsBack=0;
            SqlCommand sql;
            SqlDataReader rs=null;
            SqlCommand sqlm;
            SqlDataReader rsm=null;
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            conn_max2 = new SqlConnection();
            conn_max2.ConnectionString = conn_maxStr;
            conn_max2.Open();
            conn_mindU = new SqlConnection();
            conn_mindU.ConnectionString = (string)Session["conn_mindU"];
            conn_mindU.Open();
            conn_mindH = new SqlConnection();
            conn_mindH.ConnectionString = (string)Session["conn_mindH"];
            conn_mindH.Open();
            patientId = Request["ID"];
            MRN = Request["MRN"];
            app = Request["app"];
            max1Url = (String)Session["max1Url"];
            labChange = function.GetEmployeeFlag("LabChange",user_id,app,conn_maxStr);
            cols = 1;

            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX Labs</title></head>\n" + function.GetPatHdr(patientId,conn_maxStr));
            
            // get mcodes
            sql = new SqlCommand("SELECT distinct mcode FROM " + app + "LabCode WHERE LabNum > 0", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read()) mcodes = mcodes + ",'" + rs["mcode"].ToString().Replace(",","','") + "'";
            rs.Close();
            mcodes = mcodes.Substring(1);
            
            if (Request["action"] == "FromTo")
            {
                labBegDt = Request["labBegDt"].Trim();
                labEndDt = Request["labEndDt"].Trim();
            }
            else
            {
            	if (Request["action"] == null) dcnt = 9;
            	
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
                    " AND l.LabNum = c.LabNum", conn_max);
                    rs = sql.ExecuteReader();
                    if (rs.Read()) maxDt = (DateTime)rs[0];
                    rs.Close();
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
            if (app == "") mySql = mySql + " AND isnull(b.specimen_type,'') in ('Urine','Urine, Clean Catch','Urine, Catheterized','')";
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
            " AND l.LabNum = c.LabNum", conn_max);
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
            Response.Write("<br><table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=top>" +
            "<td><form action=labs.aspx?process=1&action=FromTo&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + " method=post name=labDt>" +
            "<b>Labs from <input type=text name=labBegDt size=8 onBlur=\"validate_date(this,'Start Date')\" value=" + labBegDt + "> " +
            "to <input type=text name=labEndDt size=8 onBlur=\"validate_date(this,'End Date')\" value=" + labEndDt + "> " +
            "<input type=submit value=Submit></form></td>" +
            "<td width=25></td><td><form action=labs.aspx?process=1&action=Back&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + " method=post name=mthBk onSubmit='return ValidateForm(this)'>" +
            "Go <input type=text name=monthsBack size=1 value=" + Request["monthsBack"] + "> Months " +
            "<input type=hidden name=oldMonthsBack value=" + monthsBack + "><input type=submit value=Back></form></td>");
            if (labChange) Response.Write("<td width=50></td><td><form action=labUpd.aspx?ID=" + patientId + "&MRN=" + MRN + "&act=Add&collectDt=&app=" + app + " method=post name=labUpd><input type=submit value='Add Labs'></form></td>");
            Response.Write("<td width=50></td><td><input type=button value='View Friendly Labs' onclick=\"window.open('" + max1Url + "vbs/"+app+"/reports/printFriendlyLabs.asp?MRN=" + MRN + "&ID=" + patientId + "&labBegDt=" + labBegDt + "&labEndDt=" + labEndDt + "')\"></td>" +
            "</tr></table>\n<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n<tr><td align=center bgcolor=#dbdbdb>Date</td>");

            // display lab dates
            sqlm = new SqlCommand("SELECT * FROM " + labTable + "_dt", conn_mindH);
            rsm = sqlm.ExecuteReader();
            while (rsm.Read())
            {
                Response.Write("<td align=center nowrap>" + function.trim12AM(rsm["collect_dttm"].ToString()) + "<br>" + rsm["origin"] + "</td>");
                ++cols;
            }
            rsm.Close();
            
            if (labChange)
            {
                // display lab review button
                Response.Write("</tr>\n<tr><td align=center bgcolor=#dbdbdb>Needs Lab Review</td>");
                if (app == "")
                {
                    if (function.GetPostTxOrgan(patientId,"",conn_max) == "Liver") list = "liver";
                    else list = "kp";
                }
                else list = app;
                sqlm = new SqlCommand("SELECT * FROM " + labTable + "_dt", conn_mindH);
                rsm = sqlm.ExecuteReader();
                while (rsm.Read())
                {
                    Response.Write("<td align=center><form action=immunosupList.aspx?add=1&list="+list+"&ID="+patientId+" method=post>" +
                    "<input type=hidden name=LabDate value='" + rsm["collect_dttm"] + "'><input type=hidden name=LabOrigin value=" + rsm["origin"] + ">" +
                    "<input type=submit value=Add></form></td>");
                }
                rsm.Close();
            }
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
            else if (app == "vca")
            {
                Response.Write(getLabs("Immunosuppression"));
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
                if (app == "")
                {
                    Response.Write(getLabs("Antibiotics"));
                    Response.Write(getLabs("24 Hour Urine"));
                    Response.Write(getLabs("Urine Analysis"));
                }
                Response.Write(getLabs("Other Labs"));
                if (app == "") Response.Write(getLabs("Virology"));
                Response.Write(getLabs("Immunosuppression"));
            }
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
                    Response.Write("</table><br>\n<b>Other Lab Results</b>");
                    if (labChange) Response.Write("&nbsp;&nbsp;&nbsp;&nbsp;<a href=labUpdOth.aspx?ID=" + patientId +"&MRN=" + MRN + "&app="+app+">Change</a>");
                    Response.Write("<br>\n<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n" +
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
            conn_max2.Close();
        }
        
        // getLabs
        protected string getLabs(String labCat)
        {
            String htm, oddColor = "#E0FFFF", evnColor = "white", bgColor = oddColor, labType, mcode, collectDt;
            bool dialysisPat = false;
            int rec;
            SqlCommand sql,sql2;
            SqlDataReader rs = null,rs2 = null;
            SqlCommand sqlm,sqlm1;
            SqlDataReader rsm=null,rsm1=null;

            if (labCat == "Virology" && app != "lung" && app != "vca")
            {
                htm = "<tr><td><font size=2><b>Virology</td>";
                sqlm = new SqlCommand("SELECT * FROM " + labTable + "_dt", conn_mindH);
                rsm = sqlm.ExecuteReader();
                while (rsm.Read())
                {
                    htm = htm + "<td align=center nowrap";
                    sqlm1 = new SqlCommand("SELECT * FROM " + labTable + " WHERE collect_dttm = '" + rsm["collect_dttm"] + "' AND result_status = 'P'", conn_mindU);
                    rsm1 = sqlm1.ExecuteReader();
                    if (rsm1.Read()) htm = htm + " bgcolor=#d3d3d3";
                    rsm1.Close();
                    htm = htm + ">" + function.trim12AM(rsm["collect_dttm"].ToString()) + "<br>" + rsm["origin"] + "</td>";
                }
                rsm.Close();
                htm = htm + "</tr>\n";
            }
            else htm = "<tr><td colspan=" + cols + "><font size=2><b>" + labCat.Replace("1", "") + "</td></tr>\n";
            
            sql = new SqlCommand("SELECT LabType,mcode" +
            " FROM " + app + "LabCode" +
            " WHERE LabCat = '" + labCat + "'" +
            " AND (LabNum > 0 OR LabType in ('MELD Score','MELD-Na Score','From/Entered By'))" +
            " ORDER BY LabCatSeq", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                labType = (String)rs["LabType"];
                htm = htm + "<tr bgcolor=" + bgColor + ">";
                if (app == "lung" && labType == "PSA") htm = htm + "<td bgcolor=#dbdbdb><b>" + labType + "</td>";
                else htm = htm + "<td align=center bgcolor=#dbdbdb>" + labType + "</td>";
                
                if (labType == "MELD Score")
                {
                    sql2 = new SqlCommand("SELECT a.PatientID FROM PreTxClinical a" +
                    " WHERE a.PatientID = " + patientId +
                    " AND a.DialysisType in ('Hemodialysis','Peritoneal Dialysis')" +
                    " AND a.ReferralID = (SELECT MAX(b.ReferralID) FROM PreTxClinical b WHERE a.PatientID = b.PatientID)", conn_max2);
                    rs2 = sql2.ExecuteReader();
                    if (rs2.Read()) dialysisPat = true;
                    rs2.Close();
                }
                sqlm = new SqlCommand("SELECT * FROM " + labTable + "_dt", conn_mindH);
                rsm = sqlm.ExecuteReader();
                while (rsm.Read())
                {
                    collectDt = rsm["collect_dttm"].ToString();
                    if (labType == "MELD Score")
                    {
                        double val=0,valCRE=0,valBIL=0,valINR=0,meld;

                        sqlm1 = new SqlCommand("SELECT mcode,result,result_txt FROM " + labTable +
                        " WHERE mcode in ('CRE','BIL','PROINR')" +
                        " AND collect_dttm = '" + collectDt + "'", conn_mindU);
                        rsm1 = sqlm1.ExecuteReader();
                        while (rsm1.Read())
                        {
                            mcode = (String)rsm1["mcode"];
                            if (rsm1["result"].ToString().Length > 0) val = (float)rsm1["result"];
                            else if (double.TryParse(rsm1["result_txt"].ToString(),out val)) val = Convert.ToDouble(rsm1["result_txt"]);
                            if (val > 0)
                            {
                                if (mcode == "CRE")
                                {
                                    if (val < 1) valCRE = 1;
                                    else if (val > 4) valCRE = 4;
                                    else valCRE = Math.Round(val,1);
                                }
                                else if (mcode == "BIL")
                                {
                                    if (val < 1) valBIL = 1;
                                    else valBIL = Math.Round(val,1);
                                }
                                else if (mcode == "PROINR")
                                {
                                    if (val < 1) valINR = 1;
                                    else valINR = Math.Round(val,1);
                                }
                            }
                        }
                        rsm1.Close();
                        if (dialysisPat) valCRE = 4;

                        if (valCRE > 0 && valBIL > 0 && valINR > 0)
                        {
                            meld = Math.Round((0.957 * Math.Log(valCRE) + 0.378 * Math.Log(valBIL) + 1.120 * Math.Log(valINR) + 0.643) * 10,0);
                            if (meld > 40) meld = 40;
                            htm = htm + "<td align=center>" + meld + "</td>";
                        }
                        else htm = htm + "<td>&nbsp</td>";
                    }

                    else if (labType == "MELD-Na Score")
                    {
                        double val = 0, valCRE = 0, valBIL = 0, valINR = 0, valNA = 0, meld, meldNa;

                        sqlm1 = new SqlCommand("SELECT mcode,result,result_txt FROM " + labTable +
                        " WHERE mcode in ('CRE','BIL','PROINR','NA')" +
                        " AND collect_dttm = '" + collectDt + "'", conn_mindU);
                        rsm1 = sqlm1.ExecuteReader();
                        while (rsm1.Read())
                        {
                            mcode = (String)rsm1["mcode"];
                            if (rsm1["result"].ToString().Length > 0) val = (float)rsm1["result"];
                            else if (double.TryParse(rsm1["result_txt"].ToString(), out val)) val = Convert.ToDouble(rsm1["result_txt"]);
                            if (val > 0)
                            {
                                if (mcode == "CRE")
                                {
                                    if (val < 1) valCRE = 1;
                                    else if (val > 4) valCRE = 4;
                                    else valCRE = Math.Round(val, 1);
                                }
                                else if (mcode == "BIL")
                                {
                                    if (val < 1) valBIL = 1;
                                    else valBIL = Math.Round(val, 1);
                                }
                                else if (mcode == "PROINR")
                                {
                                    if (val < 1) valINR = 1;
                                    else valINR = Math.Round(val, 1);
                                }
                                else if (mcode == "NA")
                                {
                                    if (val < 125) valNA = 125;
                                    else if (val > 137) valNA = 137;
                                    else valNA = Math.Round(val, 0);
                                }
                            }
                        }
                        rsm1.Close();
                        if (dialysisPat) valCRE = 4;

                        if (valCRE > 0 && valBIL > 0 && valINR > 0 && valNA > 0)
                        {
                            meld = Math.Round((0.957 * Math.Log(valCRE) + 0.378 * Math.Log(valBIL) + 1.120 * Math.Log(valINR) + 0.643) * 10, 0);
                            if (meld > 40) meld = 40;
                            if (meld > 11)
                            {
                                meldNa = Math.Round(meld + 1.32 * (137 - valNA) - (0.033 * meld *(137 - valNA)), 0);
                                htm = htm + "<td align=center>" + meldNa + "</td>";
                            }
                            else htm = htm + "<td>&nbsp</td>";
                        }
                        else htm = htm + "<td>&nbsp</td>";
                        
                    }
                    else if (labType != "From/Entered By")
                    {
                        htm = htm + "<td align=center>";
                        rec = 0;
                        sqlm1 = new SqlCommand("SELECT distinct result,result_txt,abn_flag,result_status FROM " + labTable +
                        " WHERE mcode in ('" + rs["mcode"].ToString().Replace(",", "','") + "')" +
                        " AND collect_dttm = '" + collectDt + "'", conn_mindU);
                        rsm1 = sqlm1.ExecuteReader();
                        while (rsm1.Read())
                        {
                            if (rec == 0)
                            {
                                if ((String)rsm1["result_status"] == "P") htm = htm + "Pending<br>";
                                if (rsm1["result"].ToString().Length > 0)
                                {
                                    htm = htm + rsm1["result"] + " <font color=red>" + rsm1["abn_flag"] + "</font>";
                                    ++rec;
                                }
                            }
                            if (rsm1["result_txt"].ToString().Length > 0)
                            {
                                if (rec > 0) htm = htm + "<br>";
                                htm = htm + rsm1["result_txt"];
                            }
                            ++rec;
                        }
                        rsm1.Close();
                        htm = htm + "&nbsp</td>";
                    }
                    else if ((String)rsm["origin"] == "External")
                    {
                        sql2 = new SqlCommand("SELECT LabFrom,EntryBy" +
                        " FROM LabValues" +
                        " WHERE PatientID = " + patientId +
                        " AND LabDate = '" + collectDt + "'", conn_max2);
                        rs2 = sql2.ExecuteReader();
                        if (rs2.Read())
                        {
                            htm = htm + "<td align=center>" + rs2["LabFrom"] + "<br>" + rs2["EntryBy"];
                            if (labChange) htm = htm + "<br><a href='labUpd.aspx?ID=" + patientId +"&MRN=" + MRN + "&act=Change&collectDt=" + collectDt + "&app=" + app + "'>Change</a>";
                            if (labChange && app == "") htm = htm + "<br><a href='" + max1Url + "vbs/reports/reportExternalLab.asp?ID=" + patientId + "&LDate=" + collectDt + "' target=report>Report to Mind</a>";
                                                                
                            htm = htm + "</td>";
                        }
                        else htm = htm + "<td>&nbsp</td>";
                        rs2.Close();
                    }
                    else htm = htm + "<td>&nbsp</td>";
                }
                rsm.Close();
                htm = htm + "</tr>\n";
            	if (bgColor == oddColor) bgColor = evnColor;
            	else bgColor = oddColor;
            }
            rs.Close();
            return htm;
        }
    }
}