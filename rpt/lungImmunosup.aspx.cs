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
    public partial class lungImmunosup : System.Web.UI.Page
    {
        protected String patientId,app,user_job,user_pfx,labTable,organ,list,immunoMD,immunoType,labBegDt,labEndDt,max1Url;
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
            	"function doProcess(){\nlocation.replace('lungImmunosup.aspx?action=" + Request["action"] + "&labBegDt=" + Request["labBegDt"] + "&labEndDt=" + Request["labEndDt"] + "&monthsBack=" + Request["monthsBack"] + "&oldMonthsBack=" + Request["oldMonthsBack"] + "&colDt=" + Request["colDt"] + "&MRN=" + Request["MRN"] + "&ID=" + Request["ID"] + "&app=" + Request["app"] + "&labs=" + Request["labs"] + "');\n}\n" +
            	"</script>\n" +
            	"<body onLoad='javascript:doProcess();return false'>\n" +
            	"<p align=center><font face=arial size=2><b>Please wait...</b></font><br><br>\n" +
            	"<img src=/wait.gif></p>\n" +
            	"</body>");
            	return;
            }
            String MRN=Request["MRN"].Replace("-",""),mySel,mySql,txDate="",patName="",birthDt="",patType="",patHPhone="",patCPhone="",patWPhone="",referralId="",mcodes="",result="";
            String user_id=(String)Session["user_id"],conn_maxStr=(String)Session["conn_max"],labs="",updBy="";
            bool firstRec=true;
            DateTime minduDt=DateTime.Now,mindhDt=DateTime.Now,maxDt=DateTime.Now,dt=DateTime.Now,begDt=DateTime.Now.AddYears(1),endDt=DateTime.Now;
            int dcnt,monthsBack=0;
            SqlCommand sql;
            SqlDataReader rs=null;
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
            user_pfx = function.GetEmployeeInfo("Prefixe",user_id,app,conn_maxStr);
            max1Url = (String)Session["max1Url"];
            noImmunoChange = true;
            cols = 1;

            labs = Request["labs"];
            sql = new SqlCommand("UPDATE UserConfig SET immunoLabs = '" + labs + "' WHERE UserLogin = '" + user_id + "'", conn_max);
            sql.ExecuteNonQuery();
            if (Request["action"] == "AddCol" && Request["colDt"].Length > 0)
            {
                sql = new SqlCommand("SELECT PatientID FROM LabValues" +
                " WHERE PatientID = " + Request["ID"] +
                " AND LabDate = '" + Request["colDt"] + "'", conn_max);
                rs = sql.ExecuteReader();
                if (!rs.Read())
                {
                    rs.Close();
                    sql = new SqlCommand("INSERT INTO LabValues VALUES(" + Request["ID"] + ",1,'" + Request["colDt"] + "','','" + user_id + "<br>" + maxDt + "','')", conn_max);
                    sql.ExecuteNonQuery();
                }
                else rs.Close();
                sql = new SqlCommand("SELECT PatientID FROM ImmunoReview" +
                " WHERE PatientID = " + Request["ID"] +
                " AND LabDate = '" + Request["colDt"] + "'", conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    mySql = "UPDATE ImmunoReview" +
                    " SET Removed = 0,RemovedLung = 0" +
                    " WHERE PatientId = " + Request["ID"] +
                    " AND LabDate = '" + Request["colDt"] + "'" +
                    " AND Origin = 'External'";
                }
                else
                {
                    mySql = "INSERT INTO ImmunoReview (PatientID,LabDate,Origin,Removed,RemovedLiver,RemovedKP,RemovedLung,RemovedHeart)" +
                    " VALUES (" + Request["ID"] + ",'" + Request["colDt"] + "','External',0,0,0,0,0)";
                }
                rs.Close();
                sql = new SqlCommand(mySql, conn_max);
                sql.ExecuteNonQuery();
            }
            sql = new SqlCommand("SELECT ReferralID FROM WorkupLung WHERE PatientID = " + patientId + " AND Status not in ('Inactive','In Workup','Activated') ORDER BY ReferralDate desc", conn_max);
            rs = sql.ExecuteReader();
            if (rs.Read()) referralId = rs["ReferralID"].ToString();
            else
            {
                rs.Close();
                sql = new SqlCommand("SELECT ReferralID FROM WorkupLung WHERE PatientID = " + patientId + " ORDER BY ReferralDate desc", conn_max);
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
            sql = new SqlCommand("EXEC qLungPagePatientInfoReferral @IDReferral = " + referralId, conn_max);
            rs = sql.ExecuteReader();
            if (rs.Read())
            {
                patName = (String)rs["LastName"] + ", " + (String)rs["FirstName"];
                birthDt = function.trim12AM(rs["DOB"].ToString());
                patType = (String)rs["PatientType"];
                patHPhone = rs["HomePhone"].ToString();
                patWPhone = rs["WorkPhone"].ToString();
                patCPhone = rs["CellPhone"].ToString();
                organ = (String)rs["Organ"];
            }
            rs.Close();
            
            // get transplant info
            sql = new SqlCommand("SELECT TxDate FROM LungTransplants WHERE PatientID = " + patientId + " AND ReferralID = " + referralId + " ORDER BY TxDate desc", conn_max);
            rs = sql.ExecuteReader();
            if (rs.Read()) txDate = rs["TxDate"].ToString();
            rs.Close();
            
            // display pat hdr
            if (txDate != "1/1/1900") txDate = function.trim12AM(txDate);
            else txDate = "";
            Response.Write("<link rel=stylesheet type=text/css href='/max.css'/>\n" +
            "<html><body><head><title></title></head>\n" +
            "<table width=635 border=0 cellpadding=0 cellspacing=0 style='font:11pt Arial;color:purple'>\n" +
            "<tr><td><b>" + patName + "&nbsp;&nbsp;" + MRN + "</td><td><b>" + patType + " " + txDate + "</td><td><b>DOB " + birthDt + "</td></tr></table><br>\n");
            
            // get mcodes
            sql = new SqlCommand("SELECT distinct mcode FROM " + app + "LabCode WHERE LabNum > 0" + immunoType, conn_max);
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
            	if (Request["action"] == "Back") dcnt = 1;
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
                    
                    // get max PFT lab date
                    sql = new SqlCommand("SELECT isnull(max(TestDate),'1/1/1900')" +
                    " FROM LungPostTxPFTs" +
                    " WHERE PatientID = " + patientId +
                    " AND TestDate < '" + begDt + "'", conn_max);
                    rs = sql.ExecuteReader();
                    if (rs.Read()) dt = (DateTime)rs[0];
                    rs.Close();
                    if (dt > maxDt) maxDt = dt;
                    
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
            
            mySel = "SELECT DISTINCT mcode=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(isnull(t.lab_result_txt,'')),r.abn_flag,b.result_status,origin=cast('UWMC' as varchar(8)),upd_by=cast('' as varchar(50))";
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
                sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('" + rsm["mcode"] + "','" + rsm["collect_dttm"] + "'," + result + ",'" + rsm["result_txt"].ToString().Replace("'","''") + "','" + rsm["abn_flag"] + "','" + rsm["result_status"] + "','" + rsm["origin"] + "','')", conn_mindU);
                sqlm.ExecuteNonQuery();
            }
            rsm.Close();
            sqlm = new SqlCommand(mySel.Replace("UWMC","HMC") + mySql + " AND NOT EXISTS (SELECT * FROM " + labTable + "_dt d WHERE b.collect_dttm = d.collect_dttm)", conn_mindH);
            rsm = sqlm.ExecuteReader();
            while (rsm.Read())
            {
                if (rsm["result"].ToString().Length > 0) result = rsm["result"].ToString();
                else result = "null";
                sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('" + rsm["mcode"] + "','" + rsm["collect_dttm"] + "'," + result + ",'" + rsm["result_txt"].ToString().Replace("'","''") + "','" + rsm["abn_flag"] + "','" + rsm["result_status"] + "','" + rsm["origin"] + "','')", conn_mindU);
                sqlm.ExecuteNonQuery();
            }
            rsm.Close();
            
            // load External labs
            sql = new SqlCommand("SELECT DISTINCT c.mcode,l.LabDate,l.LabValue,l.EntryBy" +
            " FROM LabValues l," + app + "LabCode c" +
            " WHERE l.PatientID = " + patientId +
            " AND l.LabDate between '" + labBegDt + " 00:00:00' and '" + labEndDt + " 23:59:59'" +
            " AND l.LabNum = c.LabNum" + immunoType, conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                foreach (string mcode in rs["mcode"].ToString().Split(','))
                {
                    sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('" + mcode + "','" + rs["LabDate"] + "',null,'" + rs["LabValue"] + "','','','External','" + rs["EntryBy"] + "')", conn_mindU);
                    sqlm.ExecuteNonQuery();
                }
            }
            rs.Close();

            // load PFT labs
            sql = new SqlCommand("SELECT * FROM LungPostTxPFTs" +
            " WHERE PatientID = " + patientId +
            " AND TestDate between '" + labBegDt + " 00:00:00' and '" + labEndDt + " 23:59:59'", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                if (rs["FEV1FVC"].ToString().Length > 0)
                {
                    sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('FEV1FVC','" + rs["TestDate"] + "',null,'" + rs["FEV1FVC"] + "','','','External','')", conn_mindU);
                    sqlm.ExecuteNonQuery();
                }
                if (rs["FEV1"].ToString().Length > 0)
                {
                    sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('FEV1','" + rs["TestDate"] + "',null,'" + rs["FEV1"] + "/" + rs["FEV1Percent"].ToString() + "%','','','External','')", conn_mindU);
                    sqlm.ExecuteNonQuery();
                }
                if (rs["FVC"].ToString().Length > 0)
                {
                    sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('FVC','" + rs["TestDate"] + "',null,'" + rs["FVC"] + "/" + rs["FVCPercent"].ToString() + "%','','','External','')", conn_mindU);
                    sqlm.ExecuteNonQuery();
                }
                if (rs["FEF"].ToString().Length > 0)
                {
                    sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('FEF','" + rs["TestDate"] + "',null,'" + rs["FEF"] + "/" + rs["FEFPercent"].ToString() + "%','','','External','')", conn_mindU);
                    sqlm.ExecuteNonQuery();
                }
                if (rs["TLC"].ToString().Length > 0)
                {
                    sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('TLC','" + rs["TestDate"] + "',null,'" + rs["TLC"] + "/" + rs["TLCPercent"].ToString() + "%','','','External','')", conn_mindU);
                    sqlm.ExecuteNonQuery();
                }
                if (rs["RV"].ToString().Length > 0)
                {
                    sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('RV','" + rs["TestDate"] + "',null,'" + rs["RV"] + "/" + rs["RVPercent"].ToString() + "%','','','External','')", conn_mindU);
                    sqlm.ExecuteNonQuery();
                }
                if (rs["DLCO"].ToString().Length > 0)
                {
                    sqlm = new SqlCommand("INSERT INTO " + labTable + " VALUES('DLCO','" + rs["TestDate"] + "',null,'" + rs["DLCO"] + "/" + rs["DLCOPercent"].ToString() + "%','','','External','')", conn_mindU);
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

            Response.Write("<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n" +
            "<tr><td align=center bgcolor=#dbdbdb>Date</td>");
            
            // display lab dates
            sqlm = new SqlCommand("SELECT DISTINCT collect_dttm,origin"+updBy+" FROM " + labTable + " ORDER BY collect_dttm desc", conn_mindU);
            rsm = sqlm.ExecuteReader();
            while (rsm.Read())
            {
                Response.Write("<td align=center nowrap>" + function.trim12AM(rsm["collect_dttm"].ToString()) + "</td>");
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
            Response.Write(getLabs("Immunosuppression"));
            Response.Write(getLabs("Chemistry"));
            Response.Write(getLabs("Hematology"));
            Response.Write(getLabs("Immunosuppression1"));
            Response.Write(getLabs("PFT"));
            Response.Write("</table>\n");
            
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
            String mySql="",htm="",oddColor = "#E0FFFF",evnColor = "white",bgColor = oddColor,labType,collectDt;
            bool printRow = false;
            int rec;
            SqlCommand sql;
            SqlDataReader rs = null;
            SqlCommand sqlm,sqlm1;
            SqlDataReader rsm = null,rsm1 = null;
            
            if (labCat != "Immunosuppression") htm = "<tr><td colspan=" + cols + "><font size=2><b>" + labCat.Replace("1","") + "</td></tr>\n";
            /*
            if (!doseFound("Tac,Prograf","Immuno")) mySql = " AND LabType not like 'Tacro %'";
            if (!doseFound("CSA,Neoral","Immuno")) mySql = mySql + " AND LabType not like 'CSA %'";
            if (!doseFound("Antimetabolite","Category")) mySql = mySql + " AND LabType not like 'Antimetabolite %'";
            if (!doseFound("Neupogen","Category")) mySql = mySql + " AND LabType not like 'Neupogen %'";
            if (!doseFound("Steroid","Category")) mySql = mySql + " AND LabType not like 'Steroid %'";
            if (!doseFound("Antifungal","Category")) mySql = mySql + " AND LabType not like 'Antifungal %'";
            if (!doseFound("Antibody","Category")) mySql = mySql + " AND LabType not like 'Antibody %'";
            if (!doseFound("Cytokine Inhibitor","Category")) mySql = mySql + " AND LabType not like 'Cytokine Inhib %'";
            if (!doseFound("Antiviral","Category")) mySql = mySql + " AND LabType not like 'Antiviral %'";
            if (!doseFound("Antibiotic","Category")) mySql = mySql + " AND LabType not like 'Antibiotic %'";
            if (!doseFound("Azithromycin","Category")) mySql = mySql + " AND LabType not like 'Azithromycin %'";
            if (!doseFound("Other","Category")) mySql = mySql + " AND LabType not like 'Other %'";
            */
            sql = new SqlCommand("SELECT LabType,mcode" +
            " FROM " + app + "LabCode" +
            " WHERE LabCat = '" + labCat + "'" +
            " AND LabType not like 'Sirol%'" + mySql +
            " AND LabType not in ('Cylex','Lab order','MELD Score','From/Entered By')" + immunoType +
            " ORDER BY LabCatSeq", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                printRow = true;
                if (rs["mcode"].ToString().Length > 0)
                {
                    sqlm = new SqlCommand("SELECT * FROM " + labTable + " WHERE mcode in ('" + rs["mcode"].ToString().Replace(",", "','") + "')", conn_mindU);
                    rsm = sqlm.ExecuteReader();
                    if (!rsm.Read()) printRow = false;
                    rsm.Close();
                }
                if (printRow)
                {
                    labType = (String)rs["LabType"];
                    htm = htm + "<tr bgcolor=" + bgColor + "><td align=center bgcolor=#dbdbdb>" + labType + "</td>";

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
                        else if (labType.IndexOf(" comment") > -1)
                            htm = htm + getComment(labType,collectDt,(String)rsm["origin"]);
                        else if (rs["mcode"].ToString().Length == 0)
                            htm = htm + getOther(labType,collectDt,(String)rsm["origin"]);
                        else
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

        // doseFound
        protected bool doseFound(String med,String medType)
        {
            bool foundDose = false;
            
            SqlCommand sql2 = new SqlCommand("SELECT *" +
            " FROM immunosup" +
            " WHERE PatientID = " + patientId +
            " AND " + medType + " in ('" + med.Replace(",", "','") + "')" +
            " AND Len(Dose) > 0" +
            " AND StartDate < '" + labEndDt + "'" +
            " AND (StopDate is null OR StopDate >= '" + labBegDt + "')", conn_max1);
            SqlDataReader rs2 = sql2.ExecuteReader();
            if (rs2.Read()) foundDose = true;
            else foundDose = false;
            rs2.Close();
            return foundDose;
        }
        
        // getDose
        protected string getDose(String labType,String collectDt)
        {
            String htm = "", immuno = "", category = "", dosage,mySql;
            
            if (labType == "Sirol dose") immuno = "Sirolimus";
            else if (labType == "Everol dose") immuno = "Everolimus";
            else if (labType == "CSA dose") immuno = "CSA,Neoral";
            else if (labType == "Tacro dose") immuno = "Tac,Prograf";
            else if (labType == "Antimetabolite dose") category = "Antimetabolite";
            else if (labType == "Steroid dose") category = "Steroid";
            else if (labType == "Antibody dose") category = "Antibody";
            else if (labType == "HCV Meds dose") category = "HCVTreatment";
            else if (labType == "Cytokine Inhib dose") category = "Cytokine Inhibitor";
            else if (labType == "Diuretic dose") category = "Diuretic";
            else if (labType == "Neupogen dose") category = "Neupogen";
            else if (labType == "Antifungal dose") category = "Antifungal";
            else if (labType == "PCP Prophylaxis dose") category = "Prophylaxis";
            else if (labType == "Antiviral dose") category = "Antiviral";
            else if (labType == "Azithromycin dose") category = "Azithromycin";
            else if (labType == "Antibiotic dose") category = "Antibiotic";
            else if (labType == "Prednisone dose") category = "Prednisone";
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
            if (rs2.HasRows)
            {
                htm = htm + "<td align=center bgcolor=lightblue>";
                while (rs2.Read())
                {
                    dosage = (String)rs2["Dosage"];
                    if (dosage.IndexOf(":") == 0) dosage = dosage.Substring(2);
                    htm = htm + dosage + "<br>";
                }
            }
            else htm = htm + "<td>&nbsp;";
            htm = htm + "</td>";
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
                    htm = htm + "<td align=center><font color=green>" + rs2[3] + "&nbsp</td>";
                //else if (organ != "Liver" && (!noImmunoChange || (noImmunoChange && origin != "External")))
                    //htm = htm + "<td align=center><input type=text style='font-size:8pt;color:green' name='txt" + goal + (int)rs2["ReviewID"] + "' value='" + rs2[3] + "' size=18 maxlength=50></td>";
                else htm = htm + "<td>&nbsp</td>";
            }
            else htm = htm + "<td>&nbsp</td>";
            rs2.Close();
            return htm;
        }

        // getOrder
        protected string getOrder(String labType,String collectDt,String origin)
        {
            String htm="",order="",chk=" checked",currentOrder="";
            int reviewId;
            
            if (labType == "Sirol order") order = "SirolOrder";
            else if (labType == "Everol order") order = "EverolOrder";
            else if (labType == "CSA order") order = "CSAOrder";
            else if (labType == "Tacro order") order = "TacroOrder";
            else if (labType == "Antimetabolite order") order = "MMFOrder";
            else if (labType == "Steroid order") order = "SteroidOrder";
            else if (labType == "Antibody order") order = "AntibodyOrder";
            else if (labType == "Cytokine Inhib order") order = "CytokineInhibitorOrder";
            else if (labType == "Diuretic order") order = "DiureticOrder";
            else if (labType == "Neupogen order") order = "NeupogenOrder";
            else if (labType == "Antifungal order") order = "AntifungalOrder";
            else if (labType == "PCP Prophylaxis order") order = "ProphylaxisOrder";
            else if (labType == "Antiviral order") order = "AntiviralOrder";
            else if (labType == "Azithromycin order") order = "AzithromycinOrder";
            else if (labType == "Antibiotic order") order = "AntibioticOrder";
            else if (labType == "Prednisone order") order = "PrednisoneOrder";
            else if (labType == "Other order") order = "OtherOrder";
            else if (labType == "Lab order")
            {
                if (organ == "Heart") order = "BMPFlag=isnull(BMPFlag,0),CBCFlag=isnull(CBCFlag,0),CMPFlag=isnull(CMPFlag,0),CSAFlag=isnull(CSAFlag,0),CylexFlag=isnull(CylexFlag,0),MPAFlag=isnull(MPAFlag,0),SirolFlag=isnull(SirolFlag,0),TacroFlag=isnull(TacroFlag,0)";
                else order = "TacroTf=isnull(TacroTf,''),CSATf=isnull(CSATf,''),SirolTf=isnull(SirolTf,''),BMPTf=isnull(BMPTf,''),CBDTf=isnull(CBDTf,''),LFTTf=isnull(LFTTf,''),CMVTf=isnull(CMVTf,''),OtherTf=isnull(OtherTf,''),OtherLabOrder=isnull(OtherLabOrder,'')";
            }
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
                    if (organ == "Heart")
                    {
                        htm = htm + "<td align=center>BMP<input type=checkbox name=BMPFlag" + reviewId;
                        if ((bool)rs2["BMPFlag"]) htm = htm + chk;
                        htm = htm + "><br>CBC<input type=checkbox name=CBCFlag" + reviewId;
                        if ((bool)rs2["CBCFlag"]) htm = htm + chk;
                        htm = htm + "><br>CMP<input type=checkbox name=CMPFlag" + reviewId;
                        if ((bool)rs2["CMPFlag"]) htm = htm + chk;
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
                        htm = htm + ">";
                    }
                    else
                    {
                        htm = htm + "<td align=right nowrap>Tacro " + getLabOrderTf("TacroTf"+reviewId,(String)rs2["TacroTf"]) +
                        "CSA " + getLabOrderTf("CSATf"+reviewId,(String)rs2["CSATf"]) +
                        "Sirol " + getLabOrderTf("SirolTf"+reviewId,(String)rs2["SirolTf"]) +
                        "BMP " + getLabOrderTf("BMPTf"+reviewId,(String)rs2["BMPTf"]) +
                        "CBD " + getLabOrderTf("CBDTf"+reviewId,(String)rs2["CBDTf"]) +
                        "LFT " + getLabOrderTf("LFTTf"+reviewId,(String)rs2["LFTTf"]) +
                        "CMV PCR " + getLabOrderTf("CMVTf"+reviewId,(String)rs2["CMVTf"]) +
                        "<input type=text style='font-size:8pt' name='OtherLabOrder" + reviewId + "' value='" + rs2["OtherLabOrder"] + "' size=4 maxlength=50>" +
                        getLabOrderTf("OtherTf"+reviewId,(String)rs2["OtherTf"]);
                    }
                }
                else if (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["Removed"])
                {
                    if (rs2[3].ToString().Length > 0)
                    {
                        htm = htm + "<td align=center><div style='background-color:yellow'>" + rs2[3];
                        currentOrder = (String)rs2[3];
                    }
                    else htm = htm + "<td>&nbsp;";
                }
                else htm = htm + "<td>&nbsp";
            }
            else htm = htm + "<td>&nbsp";
            rs2.Close();
            if (organ == "Lung")
            {
                sql2 = new SqlCommand("SELECT ReviewDate," + order +
                " FROM ImmunoReviewHist" +
                " WHERE PatientID = " + patientId +
                " AND LabDate = '" + collectDt + "'" +
                " ORDER BY ReviewDate desc", conn_max1);
                rs2 = sql2.ExecuteReader();
                while (rs2.Read())
                {
                    if (labType == "Lab order")
                    {
                        if ((String)rs2["TacroTf"] != "" || (String)rs2["CSATf"] != "" || (String)rs2["SirolTf"] != "" || (String)rs2["BMPTf"] != "" || (String)rs2["CBDTf"] != "" || (String)rs2["LFTTf"] != "" || (String)rs2["CMVTf"] != "" || (String)rs2["OtherTf"] != "") htm = htm + "<hr noshade size=1><i>" + rs2["ReviewDate"] + "</i>";
                        if ((String)rs2["TacroTf"] != "") htm = htm + "<br>Tacro: " + rs2["TacroTf"];
                        if ((String)rs2["CSATf"] != "") htm = htm + "<br>CSA: " + rs2["CSATf"];
                        if ((String)rs2["SirolTf"] != "") htm = htm + "<br>Sirol: " + rs2["SirolTf"];
                        if ((String)rs2["BMPTf"] != "") htm = htm + "<br>BMP: " + rs2["BMPTf"];
                        if ((String)rs2["CBDTf"] != "") htm = htm + "<br>CBD: " + rs2["CBDTf"];
                        if ((String)rs2["LFTTf"] != "") htm = htm + "<br>LFT: " + rs2["LFTTf"];
                        if ((String)rs2["CMVTf"] != "") htm = htm + "<br>CMV PCR: " + rs2["CMVTf"];
                        if ((String)rs2["OtherTf"] != "") htm = htm + rs2["OtherLabOrder"] + ": " + rs2["OtherTf"];
                    }
                    else if (rs2[1].ToString().Length > 0 && rs2[1].ToString() != currentOrder) htm = htm + "</div><hr noshade size=1><i>" + rs2["ReviewDate"] + "</i><br>" + rs2[1];
                }
                rs2.Close();
            }
            htm = htm + "</td>";
            return htm;
        }

        // getLabOrderTf
        protected string getLabOrderTf(String tfName,String tf)
        {
            String htm = "<select name=" + tfName + " style='font-size:8pt'><option><option value='1-2 days'";
            if (tf == "1-2 days") htm = htm + " selected";
            htm = htm + ">1-2 days<option value='3-5 days'";
            if (tf == "3-5 days") htm = htm + " selected";
            htm = htm + ">3-5 days<option value='6-10 days'";
            if (tf == "6-10 days") htm = htm + " selected";
            htm = htm + ">6-10 days<option value='11-20 days'";
            if (tf == "11-20 days") htm = htm + " selected";
            htm = htm + ">11-20 days<option value='1-2 months'";
            if (tf == "1-2 months") htm = htm + " selected";
            htm = htm + ">1-2 months<option value='2-3 months'";
            if (tf == "2-3 months") htm = htm + " selected";
            htm = htm + ">2-3 months</select><br>";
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
            else if (labType == "PCP Prophylaxis comment") comment = "ProphylaxisComment";
            else if (labType == "Antibody comment") comment = "AntibodyComment";
            else if (labType == "Cytokine Inhib comment") comment = "CytokineInhibitorComment";
            else if (labType == "Antiviral comment") comment = "AntiviralComment";
            else if (labType == "Azithromycin comment") comment = "AzithromycinComment";
            else if (labType == "Antibiotic comment") comment = "AntibioticComment";
            else if (labType == "Other comment") comment = "OtherComment";

            SqlCommand sql2 = new SqlCommand("SELECT ReviewID,MDReview,RemovedLung=isnull(RemovedLung,0),Removed=isnull(Removed,0)," + comment +
            " FROM ImmunoReview" +
            " WHERE PatientID = " + patientId +
            " AND LabDate = '" + collectDt + "'", conn_max1);
            SqlDataReader rs2 = sql2.ExecuteReader();
            if (rs2.Read())
            {
                if (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["RemovedLung"] || (bool)rs2["Removed"]) htm = htm + "<td align=center>" + rs2[4].ToString() + "&nbsp</td>";
                //else htm = htm + "<td align=center><textarea style='font-size:8pt' rows=2 cols=14 name='txt" + comment + rs2["ReviewID"] + "'>" + rs2[4].ToString() + "</textarea></td>";
            }
            else htm = htm + "<td>&nbsp</td>";
            rs2.Close();
            return htm;
        }
        
        // getOther
        protected string getOther(String labType,String collectDt,String origin)
        {
            String noChange,htm = "";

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
                        htm = htm + "<td align=center><textarea style='font-size:8pt' rows=3 cols=14 name='txtComments" + rs2["ReviewID"] + "'>" + rs2["Comments"] + "</textarea></td>";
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
                            if (user_job == "MD" || user_pfx == "MD" || user_pfx == "ARNP")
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
                            else
                            {
                                if (immunoMD.IndexOf("Nephrologist/Hepatologist") > -1) htm = htm + "<td align=center><font color=red>needs nephrologist/hepatologist review</td>";
                                else if (immunoMD.IndexOf("Nephrologist/Liver Surgeon") > -1) htm = htm + "<td align=center><font color=red>needs nephrologist/liver surgeon review</td>";
                                else if (immunoMD.IndexOf("Nephrologist") > -1) htm = htm + "<td align=center><font color=red>nephrologist review only</td>";
                                else htm = htm + "<td align=center>&nbsp</td>";
                            }

                        }
                    }
                    else
                    {
                        if (user_job == "MD" || user_pfx == "MD" || user_pfx == "ARNP")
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
                                if ((immunoMD.IndexOf("Nephrologist") > -1) || (immunoMD.IndexOf("Nephrologist/Hepatologist") > -1)) htm = htm + "<br><font color=red>needs nephrologist/hepatologist review</td>";
                            }
                            else
                            {
                                htm = htm + "<td align=center><input type=radio name='txtNoChange" + rs2["ReviewID"] + "' value=1>No Change<br>" +
                                "<br><font color=red>local nephrologist following patient</font><br>" +
                                "Suggestion: <input type=text style='font-size:8pt' name='txtComments" + rs2["ReviewID"] + "' value=\"" + rs2["Comments"] + "\" size=18></td>";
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
                                htm = htm + "<td align=center><font color=red>needs HMC records review</td>";
                            }
                            else if (!noImmunoChange || (noImmunoChange && origin != "External"))
                            {
                                htm = htm + "<td align=center>&nbsp";
                                if ((immunoMD.IndexOf("Nephrologist") > -1) || (immunoMD.IndexOf("Nephrologist/Hepatologist") > -1)) htm = htm + "<br><font color=red>needs nephrologist/hepatologist review</td>";
                            }
                            else
                            {
                                htm = htm + "<td align=center><font color=red>local nephrologist following patient</font><br>" +
                                "Suggestion: <input type=text style='font-size:8pt' name='txtComments" + rs2["ReviewID"] + "' value=\"" + rs2["Comments"] + "\" size=18></td>";
                            }
                        }
                    }
                }
                else if (labType == "Date Stamp")
                {
                    htm = htm + "<td align=center>" + rs2["MDReview"] + "<br>" + rs2["ReviewDate"] + "</td>";
                }
                else if (labType == "Patient Notified")
                {
                    if (organ == "Lung" && rs2["DatePtNotified"].ToString().Length > 0 && (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["RemovedLung"] || (bool)rs2["Removed"])) htm = htm + "<td align=center>" + rs2["DatePtNotified"] + "</td>";
                    else if (organ != "Lung" && rs2["DatePtNotified"].ToString().Length > 0) htm = htm + "<td align=center>" + rs2["DatePtNotified"] + "</td>";
                    else htm = htm + "<td align=center><textarea style='font-size:8pt' rows=3 cols=14 name='txtDatePtNotified" + rs2["ReviewID"] + "'>" + rs2["DatePtNotified"].ToString() + "</textarea></td>";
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
                            htm = htm + "<td align=center><textarea style='font-size:8pt' rows=3 cols=14 name='txtAddendum" + rs2["ReviewID"] + "'></textarea></td>";
                    }
                    else if (organ == "Lung")
                    {
                        if (rs2["Addendum"].ToString().Length > 0 && (rs2["MDReview"].ToString().Length > 0 || (bool)rs2["RemovedLung"] || (bool)rs2["Removed"])) htm = htm + "<td align=center>" + rs2["Addendum"];
                        else htm = htm + "<td align=center><textarea style='font-size:8pt' rows=3 cols=14 name='txtAddendum" + rs2["ReviewID"] + "'>" + rs2["Addendum"] + "</textarea>";
                        if (user_job == "Nurse") htm = htm + "<br><input type=submit style=width:85px name='btnSubmit" + rs2["ReviewID"] + "' value='Alert MD'>";
                        htm = htm + "</td>";
                    }
                    else if (organ == "Heart")
                    {
                        if ((bool)rs2["RemovedHeart"] || (bool)rs2["Removed"] || rs2["Addendum"].ToString().Length > 0)
                            htm = htm + "<td align=center>" + rs2["Addendum"] + "<input type=hidden name='txtAddendum" + rs2["ReviewID"] + "' value=\"" + rs2["Addendum"] + "\"></td>";
                        else
                            htm = htm + "<td align=center><textarea style='font-size:8pt' rows=3 cols=14 name='txtAddendum" + rs2["ReviewID"] + "'></textarea></td>";
                    }
                    else
                    {
                        if (rs2["Addendum"].ToString().Length > 0)
                            htm = htm + "<td align=center>" + rs2["Addendum"] + "<input type=hidden name='txtAddendum" + rs2["ReviewID"] + "' value=\"" + rs2["Addendum"] + "\"></td>";
                        else
                            htm = htm + "<td align=center><textarea style='font-size:8pt' rows=3 cols=14 name='txtAddendum" + rs2["ReviewID"] + "'></textarea></td>";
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
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterLNoImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                            else if (organ == "Lung" && noChange == "True")
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterLungNoImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                            else if (organ == "Heart" && noChange == "True")
                                htm = htm + "<br><a href=" + max1Url + "vbs/heart/reports/letterImmuno.asp?chg=0&ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                            else if (noChange == "True")
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterKPNoImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                        }
                    }
                    else
                    {
                        htm = htm + "<td align=center><textarea style='font-size:8pt' rows=3 cols=14 name='txtRNNote" + rs2["ReviewID"] + "'>" + rs2["RNNote"] + "</textarea>";
                        if (user_job == "Nurse")
                        {
                            htm = htm + "<br><input type=submit style=width:85px name='btnSubmit" + rs2["ReviewID"] + "' value='Send Order'>";
                            if (organ == "Liver" && noChange == "True")
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterLNoImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                            else if (organ == "Liver" && noChange == "False")
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterLImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                            else if (organ == "Lung" && noChange == "True")
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterLungNoImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                            else if (organ == "Lung" && noChange == "False")
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterLungImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                            else if (organ == "Heart" && noChange == "True")
                                htm = htm + "<br><a href=" + max1Url + "vbs/heart/reports/letterImmuno.asp?chg=0&ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                            else if (organ == "Heart" && noChange == "False")
                                htm = htm + "<br><a href=" + max1Url + "vbs/heart/reports/letterImmuno.asp?chg=1&ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                            else if (noChange == "True")
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterKPNoImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                            else if (noChange == "False")
                                htm = htm + "<br><a href=" + max1Url + "vbs/reports/letterKPImmunoChange.asp?ID=" + patientId + "&Review=" + rs2["ReviewID"] + " target=report>Patient Letter</a>";
                        }
                    }
                    if (organ == "Lung" && user_job == "Nurse" && noChange.Length > 0) htm = htm + "<br><input type=submit style=width:85px name='btnSubmit" + rs2["ReviewID"] + "' value='New Order'>";
                    htm = htm + "</td>";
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