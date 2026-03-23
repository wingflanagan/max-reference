using System;
using System.Collections;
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
    public partial class EBVPreempList : System.Web.UI.Page
    {
        protected SqlConnection conn_mindU;
        protected void Page_Load(object sender, EventArgs e)
        {
            String sqld = "", sqlr, mySql, sqls = "", reqBegDt = "", reqEndDt = "", ordBy,oddColor = "#E0FFFF", evnColor = "white", app = Request["app"], bgColor = oddColor;
            String max1Url=(String)Session["max1Url"],conn_maxStr = (String)Session["conn_max"], userId = (String)Session["user_id"], userJob = function.GetEmployeeInfo("Job", userId, app, conn_maxStr);
            DateTime w2duedt, w4duedt, w6duedt, w8duedt, w10duedt, m3duedt, m4duedt, m5duedt, m6duedt, m9duedt, m12duedt;
            int done, patientId, ebvId;
            SqlCommand sql, sql1, sqlm;
            SqlDataReader rs = null, rs1 = null, rsm=null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            SqlConnection conn_max2 = new SqlConnection();
            conn_max2.ConnectionString = conn_maxStr;
            conn_max2.Open();
            conn_mindU = new SqlConnection();
            conn_mindU.ConnectionString = (String)Session["conn_mindU"];
            conn_mindU.Open();

           
            if (Request["done"] == null) done = 0;
            else done = Convert.ToInt32(Request["done"]);
            if (Request["ordBy"] == null) ordBy = "TxDate,PatientName ";
            else ordBy = Request["ordBy"];

            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>EBV Patient Monitoring</title></head>\n" +

            "<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'  bgcolor=#dbdbdb>\n" +
            "<tr valign=baseline  ><td ><font color=#191995 size=3><b>EBV Patient Monitoring in SOT</td></tr></table>\n" +
            "<br><b>Monitoring & Preemptive Therapy</b>" +
            "<li>EBV D+/R-: all patients monitored for 1 year with plasma EBV qPCR. Every 2 weeks for the first 3 months, then monthly until month 6, and then at months 9 and 12.</li><br>" +
            
            "<form action=\"EBVPreempList.aspx?update=1&done=" + done + "&ordBy=" + ordBy + "\" method=post>\n");
            if ((userJob == "Nurse") || (userJob == "PCC"))
            {
                Response.Write("<input type=submit value=Save>");
                if (Request["update"] == "1") Response.Write(" <font color=purple><b>Save Successful!</b></font>");
            }
            Response.Write("<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n" +
            "<tr bgcolor=lightyellow>" +
            "<td align=center><b><a href=\"EBVPreempList.aspx?done=" + done + "&ordBy=PatientName,TxDate \"><font color=purple>Patient Name</a></td>" +
            "<td align=center><b>MRN</td>" +
            "<td align=center><b><a href=\"EBVPreempList.aspx?done=" + done + "&ordBy=TxDate,PatientName \"><font color=purple>Tx Date</a></td>" +
            "<td align=center><b>Next Appoint.</td>" +
            "<td align=center><b>Week 2</td>" +
            "<td align=center><b>Week 4</td>" +
            "<td align=center><b>Week 6</td>" +
            "<td align=center><b>Week 8</td>" +
            "<td align=center><b>Week 10</td>" +
            "<td align=center><b>Month 3</td>" +
            "<td align=center><b>Month 4</td>" +
            "<td align=center><b>Month 5</td>" +
            "<td align=center><b>Month 6</td>" +
            "<td align=center><b>Month 9</td>" +
            "<td align=center><b>Month 12</td>" +
            "<td align=center><b>Done</td>");
           
            Response.Write("</tr>\n");

            sqlr = "SELECT r.*,MRN='U'+Replace(d.HospitalNum,'-',''),daysWeek2=DateDiff(dd,getdate(),Week2DueDate),daysWeek4=DateDiff(dd,getdate(),Week4DueDate),daysWeek6=DateDiff(dd,getdate(),Week6DueDate),daysWeek8=DateDiff(dd,getdate(),Week8DueDate),daysWeek10=DateDiff(dd,getdate(),Week10DueDate),daysMonth3=DateDiff(dd,getdate(),Month3DueDate),daysMonth4=DateDiff(dd,getdate(),Month4DueDate),daysMonth5=DateDiff(dd,getdate(),Month5DueDate),daysMonth6=DateDiff(dd,getdate(),Month6DueDate),daysMonth9=DateDiff(dd,getdate(),Month9DueDate),daysMonth12=DateDiff(dd,getdate(),Month12DueDate),PatientName=d.LastName+', '+d.FirstName+' '+d.MiddleName" +
            " FROM IDReviewEBVProtocol r,PatientDemographic d" +
            " WHERE r.PatientID = d.PatientID" +
            " AND r.Done = 0 " +
            " ORDER BY " + ordBy;
            if (Request["update"] == "1")
            {
                sql = new SqlCommand(sqlr, conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    ebvId = (int)rs["EBVID"];

                    sqls = "UPDATE IDReviewEBVProtocol SET Week2Comment = '" + function.sqlStr(Request["Week2Comment" + ebvId]) + "'" +
                        ",Week4Comment = '" + function.sqlStr(Request["Week4Comment" + ebvId]) + "'" +
                        ",Week6Comment = '" + function.sqlStr(Request["Week6Comment" + ebvId]) + "'" +
                        ",Week8Comment = '" + function.sqlStr(Request["Week8Comment" + ebvId]) + "'" +
                        ",Week10Comment = '" + function.sqlStr(Request["Week10Comment" + ebvId]) + "'" +
                        ",Month3Comment = '" + function.sqlStr(Request["Month3Comment" + ebvId]) + "'" +
                        ",Month4Comment = '" + function.sqlStr(Request["Month4Comment" + ebvId]) + "'" +
                        ",Month5Comment = '" + function.sqlStr(Request["Month5Comment" + ebvId]) + "'" +
                        ",Month6Comment = '" + function.sqlStr(Request["Month6Comment" + ebvId]) + "'" +
                        ",Month9Comment = '" + function.sqlStr(Request["Month9Comment" + ebvId]) + "'" +
                        ",CommentMD = '" + function.sqlStr(Request["txtCommentMD" + ebvId]) + "'" +
                        ",OrderingMD = '" + function.sqlStr(Request["txtOrderingMD" + ebvId]) + "'" +
                        ",Month12Comment = '" + function.sqlStr(Request["Month12Comment" + ebvId]) + "'";

                
                    if (Request["Week2Review" + ebvId] == "on") sqls = sqls + ",Week2Review = 1";
                    else sqls = sqls + ",Week2Review = 0";
                    if (Request["Week4Review" + ebvId] == "on") sqls = sqls + ",Week4Review = 1";
                    else sqls = sqls + ",Week4Review = 0";
                    if (Request["Week6Review" + ebvId] == "on") sqls = sqls + ",Week6Review = 1";
                    else sqls = sqls + ",Week6Review = 0";
                    if (Request["Week8Review" + ebvId] == "on") sqls = sqls + ",Week8Review = 1";
                    else sqls = sqls + ",Week8Review = 0";
                    if (Request["Week10Review" + ebvId] == "on") sqls = sqls + ",Week10Review = 1";
                    else sqls = sqls + ",Week10Review = 0";
                    if (Request["Month3Review" + ebvId] == "on") sqls = sqls + ",Month3Review = 1";
                    else sqls = sqls + ",Month3Review = 0";
                    if (Request["Month4Review" + ebvId] == "on") sqls = sqls + ",Month4Review = 1";
                    else sqls = sqls + ",Month4Review = 0";
                    if (Request["Month5Review" + ebvId] == "on") sqls = sqls + ",Month5Review = 1";
                    else sqls = sqls + ",Month5Review = 0";
                    if (Request["Month6Review" + ebvId] == "on") sqls = sqls + ",Month6Review = 1";
                    else sqls = sqls + ",Month6Review = 0";
                    if (Request["Month9Review" + ebvId] == "on") sqls = sqls + ",Month9Review = 1";
                    else sqls = sqls + ",Month9Review = 0";
                    if (Request["Month12Review" + ebvId] == "on") sqls = sqls + ",Month12Review = 1";
                    else sqls = sqls + ",Month12Review = 0";
                    if (Request["done" + ebvId] == "on") sqls = sqls + ",Done = 1";
                    else sqls = sqls + ",Done = 0";
                    sql1 = new SqlCommand(sqls + " WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max1);
                    sql1.ExecuteNonQuery();
                }
                rs.Close();
            }

            sql = new SqlCommand(sqlr, conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                patientId = (int)rs["PatientID"];
                ebvId = (int)rs["EBVID"];

                if ((rs["Week2LabDate"].ToString().Length == 0) && (!(bool)rs["Done"]))
                {
                    w2duedt = (DateTime)rs["Week2DueDate"];

                    // get External EBV labs
                    sqlm = new SqlCommand("SELECT DISTINCT l.LabDate,l.LabValue" +
                    " FROM LabValues l" +
                    " WHERE l.PatientID = " + patientId +
                    " AND l.LabDate between '" + w2duedt.AddDays(-7) + " ' and '" + w2duedt.AddDays(7) + "'" +
                    " AND l.LabNum = '165'", conn_max1);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Week2LabDate = '" + rsm["LabDate"] + "',  Week2LabResult= '" + rsm["LabValue"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();

                    // get UWMC EBV labs
                    sqlm = new SqlCommand("SELECT mcode=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(isnull(t.lab_result_txt,''))" +
                      " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" +
                      " LEFT JOIN lab_result_txt t" +
                          " ON r.pat_no = t.pat_no" +
                          " AND r.lab_result_seq = t.lab_result_seq" +
                          " AND t.lab_result_txt_order = 0" +
                          " AND t.note_no = 0" +
                          " AND t.lab_result_txt not like '%Wrong test%'" +
                          " AND t.lab_result_txt not like '%Canceled%'" +
                          " AND t.lab_result_txt not like '%Please see%'" +
                          " AND t.lab_result_txt not like '%Cancelled%'" +
                          " AND t.lab_result_txt not like '%Data entry correction%'," +
                          " mcode m" +
                          " WHERE i1.id = '" + rs["MRN"] + "'" +
                      " AND i1.ent_id = i2.ent_id" +
                      " AND i2.id = b.pat_no" +
                      " AND m.mcode in ('EBVQNR','EBQNR')" +
                      " AND b.pat_no = r.pat_no" +
                      " AND b.result_status in ('F')" +
                      " AND b.lab_batt_seq = r.lab_batt_seq" +
                      " AND b.collect_dttm between '" + w2duedt.AddDays(-7) + " ' and '" + w2duedt.AddDays(7) + "'" +
                      " AND r.test_mcode_seq = m.mcode_seq" +
                      " ORDER BY b.collect_dttm desc", conn_mindU);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Week2LabDate = '" + rsm["collect_dttm"] + "',  Week2LabResult= '" + rsm["result"].ToString()+ " "+ rsm["result_txt"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();
                }
                
                if ((rs["Week4LabDate"].ToString().Length == 0) && (!(bool)rs["Done"]))
                {
                    w4duedt = (DateTime)rs["Week4DueDate"];

                    // get External EBV labs
                    sqlm = new SqlCommand("SELECT DISTINCT l.LabDate,l.LabValue" +
                    " FROM LabValues l" +
                    " WHERE l.PatientID = " + patientId +
                    " AND l.LabDate between '" + w4duedt.AddDays(-7) + " ' and '" + w4duedt.AddDays(7) + "'" +
                    " AND l.LabNum = '165'" , conn_max1);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Week4LabDate = '" + rsm["LabDate"] + "',  Week4LabResult= '" + rsm["LabValue"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();

                    // get UWMC EBV labs
                    sqlm = new SqlCommand("SELECT mcode=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(isnull(t.lab_result_txt,''))" +
                      " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" +
                      " LEFT JOIN lab_result_txt t" +
                          " ON r.pat_no = t.pat_no" +
                          " AND r.lab_result_seq = t.lab_result_seq" +
                          " AND t.lab_result_txt_order = 0" +
                          " AND t.note_no = 0" +
                          " AND t.lab_result_txt not like '%Wrong test%'" +
                          " AND t.lab_result_txt not like '%Canceled%'" +
                          " AND t.lab_result_txt not like '%Please see%'" +
                          " AND t.lab_result_txt not like '%Cancelled%'" +
                          " AND t.lab_result_txt not like '%Data entry correction%'," +
                          " mcode m" +
                          " WHERE i1.id = '" + rs["MRN"] + "'" +
                      " AND i1.ent_id = i2.ent_id" +
                      " AND i2.id = b.pat_no" +
                      " AND m.mcode in ('EBVQNR','EBQNR')" +
                      " AND b.pat_no = r.pat_no" +
                      " AND b.result_status in ('F')" +
                      " AND b.lab_batt_seq = r.lab_batt_seq" +
                      " AND b.collect_dttm between '" + w4duedt.AddDays(-7) + " ' and '" + w4duedt.AddDays(7) + "'" +
                      " AND r.test_mcode_seq = m.mcode_seq" +
                      " ORDER BY b.collect_dttm desc", conn_mindU);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Week4LabDate = '" + rsm["collect_dttm"] + "',  Week4LabResult= '" + rsm["result"].ToString() + " " + rsm["result_txt"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();
                }

                if ((rs["Week6LabDate"].ToString().Length == 0) && (!(bool)rs["Done"]))
                {
                    w6duedt = (DateTime)rs["Week6DueDate"];

                    // get External EBV labs
                    sqlm = new SqlCommand("SELECT DISTINCT l.LabDate,l.LabValue" +
                    " FROM LabValues l" +
                    " WHERE l.PatientID = " + patientId +
                    " AND l.LabDate between '" + w6duedt.AddDays(-7) + " ' and '" + w6duedt.AddDays(7) + "'" +
                    " AND l.LabNum = '165'", conn_max1);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Week6LabDate = '" + rsm["LabDate"] + "',  Week6LabResult= '" + rsm["LabValue"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();

                    // get UWMC EBV labs
                    sqlm = new SqlCommand("SELECT mcode=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(isnull(t.lab_result_txt,''))" +
                      " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" +
                      " LEFT JOIN lab_result_txt t" +
                          " ON r.pat_no = t.pat_no" +
                          " AND r.lab_result_seq = t.lab_result_seq" +
                          " AND t.lab_result_txt_order = 0" +
                          " AND t.note_no = 0" +
                          " AND t.lab_result_txt not like '%Wrong test%'" +
                          " AND t.lab_result_txt not like '%Please see%'" +
                          " AND t.lab_result_txt not like '%Canceled%'" +
                          " AND t.lab_result_txt not like '%Cancelled%'" +
                          " AND t.lab_result_txt not like '%Data entry correction%'," +
                          " mcode m" +
                          " WHERE i1.id = '" + rs["MRN"] + "'" +
                      " AND i1.ent_id = i2.ent_id" +
                      " AND i2.id = b.pat_no" +
                      " AND m.mcode in ('EBVQNR','EBQNR')" +
                      " AND b.pat_no = r.pat_no" +
                      " AND b.result_status in ('F')" +
                      " AND b.lab_batt_seq = r.lab_batt_seq" +
                      " AND b.collect_dttm between '" + w6duedt.AddDays(-7) + " ' and '" + w6duedt.AddDays(7) + "'" +
                      " AND r.test_mcode_seq = m.mcode_seq" +
                      " ORDER BY b.collect_dttm desc", conn_mindU);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Week6LabDate = '" + rsm["collect_dttm"] + "',  Week6LabResult= '" + rsm["result"].ToString() + " " + rsm["result_txt"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();
                } 
                
                if ((rs["Week8LabDate"].ToString().Length == 0) && (!(bool)rs["Done"]))
                {
                    w8duedt = (DateTime)rs["Week8DueDate"];

                    // get External EBV labs
                    sqlm = new SqlCommand("SELECT DISTINCT l.LabDate,l.LabValue" +
                    " FROM LabValues l" +
                    " WHERE l.PatientID = " + patientId +
                    " AND l.LabDate between '" + w8duedt.AddDays(-7) + " ' and '" + w8duedt.AddDays(7) + "'" +
                    " AND l.LabNum = '165'", conn_max1);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Week8LabDate = '" + rsm["LabDate"] + "',  Week8LabResult= '" + rsm["LabValue"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();

                    // get UWMC EBV labs
                    sqlm = new SqlCommand("SELECT mcode=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(isnull(t.lab_result_txt,''))" +
                      " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" +
                      " LEFT JOIN lab_result_txt t" +
                          " ON r.pat_no = t.pat_no" +
                          " AND r.lab_result_seq = t.lab_result_seq" +
                          " AND t.lab_result_txt_order = 0" +
                          " AND t.note_no = 0" +
                          " AND t.lab_result_txt not like '%Wrong test%'" +
                          " AND t.lab_result_txt not like '%Please see%'" +
                          " AND t.lab_result_txt not like '%Canceled%'" +
                          " AND t.lab_result_txt not like '%Cancelled%'" +
                          " AND t.lab_result_txt not like '%Data entry correction%'," +
                          " mcode m" +
                          " WHERE i1.id = '" + rs["MRN"] + "'" +
                      " AND i1.ent_id = i2.ent_id" +
                      " AND i2.id = b.pat_no" +
                      " AND m.mcode in ('EBVQNR','EBQNR')" +
                      " AND b.pat_no = r.pat_no" +
                      " AND b.result_status in ('F')" +
                      " AND b.lab_batt_seq = r.lab_batt_seq" +
                      " AND b.collect_dttm between '" + w8duedt.AddDays(-7) + " ' and '" + w8duedt.AddDays(7) + "'" +
                      " AND r.test_mcode_seq = m.mcode_seq" +
                      " ORDER BY b.collect_dttm desc", conn_mindU);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Week8LabDate = '" + rsm["collect_dttm"] + "',  Week8LabResult= '" + rsm["result"].ToString() + " " + rsm["result_txt"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();
                }

                if ((rs["Week10LabDate"].ToString().Length == 0) && (!(bool)rs["Done"]))
                {
                    w10duedt = (DateTime)rs["Week10DueDate"];

                    // get External EBV labs
                    sqlm = new SqlCommand("SELECT DISTINCT l.LabDate,l.LabValue" +
                    " FROM LabValues l" +
                    " WHERE l.PatientID = " + patientId +
                    " AND l.LabDate between '" + w10duedt.AddDays(-7) + " ' and '" + w10duedt.AddDays(7) + "'" +
                    " AND l.LabNum = '165'", conn_max1);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Week10LabDate = '" + rsm["LabDate"] + "',  Week10LabResult= '" + rsm["LabValue"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();

                    // get UWMC EBV labs
                    sqlm = new SqlCommand("SELECT mcode=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(isnull(t.lab_result_txt,''))" +
                      " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" +
                      " LEFT JOIN lab_result_txt t" +
                          " ON r.pat_no = t.pat_no" +
                          " AND r.lab_result_seq = t.lab_result_seq" +
                          " AND t.lab_result_txt_order = 0" +
                          " AND t.note_no = 0" +
                          " AND t.lab_result_txt not like '%Wrong test%'" +
                          " AND t.lab_result_txt not like '%Please see%'" +
                          " AND t.lab_result_txt not like '%Canceled%'" +
                          " AND t.lab_result_txt not like '%Cancelled%'" +
                          " AND t.lab_result_txt not like '%Data entry correction%'," +
                          " mcode m" +
                          " WHERE i1.id = '" + rs["MRN"] + "'" +
                      " AND i1.ent_id = i2.ent_id" +
                      " AND i2.id = b.pat_no" +
                      " AND m.mcode in ('EBVQNR','EBQNR')" +
                      " AND b.pat_no = r.pat_no" +
                      " AND b.result_status in ('F')" +
                      " AND b.lab_batt_seq = r.lab_batt_seq" +
                      " AND b.collect_dttm between '" + w10duedt.AddDays(-7) + " ' and '" + w10duedt.AddDays(7) + "'" +
                      " AND r.test_mcode_seq = m.mcode_seq" +
                      " ORDER BY b.collect_dttm desc", conn_mindU);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Week10LabDate = '" + rsm["collect_dttm"] + "',  Week10LabResult= '" + rsm["result"].ToString() + " " + rsm["result_txt"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();
                }

                if ((rs["Month3LabDate"].ToString().Length == 0) && (!(bool)rs["Done"]))
                {
                    m3duedt = (DateTime)rs["Month3DueDate"];

                    // get External EBV labs
                    sqlm = new SqlCommand("SELECT DISTINCT l.LabDate,l.LabValue" +
                    " FROM LabValues l" +
                    " WHERE l.PatientID = " + patientId +
                    " AND l.LabDate between '" + m3duedt.AddDays(-7) + " ' and '" + m3duedt.AddDays(14) + "'" +
                    " AND l.LabNum = '165'", conn_max1);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Month3LabDate = '" + rsm["LabDate"] + "',  Month3LabResult= '" + rsm["LabValue"] + "' WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();

                    // get UWMC EBV labs
                    sqlm = new SqlCommand("SELECT mcode=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(isnull(t.lab_result_txt,''))" +
                      " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" +
                      " LEFT JOIN lab_result_txt t" +
                          " ON r.pat_no = t.pat_no" +
                          " AND r.lab_result_seq = t.lab_result_seq" +
                          " AND t.lab_result_txt_order = 0" +
                          " AND t.note_no = 0" +
                          " AND t.lab_result_txt not like '%Wrong test%'" +
                          " AND t.lab_result_txt not like '%Please see%'" +
                          " AND t.lab_result_txt not like '%Canceled%'" +
                          " AND t.lab_result_txt not like '%Cancelled%'" +
                          " AND t.lab_result_txt not like '%Data entry correction%'," +
                          " mcode m" +
                          " WHERE i1.id = '" + rs["MRN"] + "'" +
                      " AND i1.ent_id = i2.ent_id" +
                      " AND i2.id = b.pat_no" +
                      " AND m.mcode in ('EBVQNR','EBQNR')" +
                      " AND b.pat_no = r.pat_no" +
                      " AND b.result_status in ('F')" +
                      " AND b.lab_batt_seq = r.lab_batt_seq" +
                      " AND b.collect_dttm between '" + m3duedt.AddDays(-7) + " ' and '" + m3duedt.AddDays(14) + "'" +
                      " AND r.test_mcode_seq = m.mcode_seq" +
                      " ORDER BY b.collect_dttm desc", conn_mindU);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Month3LabDate = '" + rsm["collect_dttm"] + "',  Month3LabResult=  '" + rsm["result"].ToString() + " " + rsm["result_txt"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();
                }

                if ((rs["Month4LabDate"].ToString().Length == 0) && (!(bool)rs["Done"]))
                {
                    m4duedt = (DateTime)rs["Month4DueDate"];

                    // get External EBV labs
                    sqlm = new SqlCommand("SELECT DISTINCT l.LabDate,l.LabValue" +
                    " FROM LabValues l" +
                    " WHERE l.PatientID = " + patientId +
                    " AND l.LabDate between '" + m4duedt.AddDays(-14) + " ' and '" + m4duedt.AddDays(14) + "'" +
                    " AND l.LabNum = '165'", conn_max1);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Month4LabDate = '" + rsm["LabDate"] + "',  Month4LabResult= '" + rsm["LabValue"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();

                    // get UWMC EBV labs
                    sqlm = new SqlCommand("SELECT mcode=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(isnull(t.lab_result_txt,''))" +
                      " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" +
                      " LEFT JOIN lab_result_txt t" +
                          " ON r.pat_no = t.pat_no" +
                          " AND r.lab_result_seq = t.lab_result_seq" +
                          " AND t.lab_result_txt_order = 0" +
                          " AND t.note_no = 0" +
                          " AND t.lab_result_txt not like '%Please see%'" +
                          " AND t.lab_result_txt not like '%Wrong test%'" +
                          " AND t.lab_result_txt not like '%Canceled%'" +
                          " AND t.lab_result_txt not like '%Cancelled%'" +
                          " AND t.lab_result_txt not like '%Data entry correction%'," +
                          " mcode m" +
                          " WHERE i1.id = '" + rs["MRN"] + "'" +
                      " AND i1.ent_id = i2.ent_id" +
                      " AND i2.id = b.pat_no" +
                      " AND m.mcode in ('EBVQNR','EBQNR')" +
                      " AND b.pat_no = r.pat_no" +
                      " AND b.result_status in ('F')" +
                      " AND b.lab_batt_seq = r.lab_batt_seq" +
                      " AND b.collect_dttm between '" + m4duedt.AddDays(-14) + " ' and '" + m4duedt.AddDays(14) + "'" +
                      " AND r.test_mcode_seq = m.mcode_seq" +
                      " ORDER BY b.collect_dttm desc", conn_mindU);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Month4LabDate = '" + rsm["collect_dttm"] + "',  Month4LabResult= '" + rsm["result"].ToString() + " " + rsm["result_txt"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();
                }

                if ((rs["Month5LabDate"].ToString().Length == 0) && (!(bool)rs["Done"]))
                {
                    m5duedt = (DateTime)rs["Month5DueDate"];

                    // get External EBV labs
                    sqlm = new SqlCommand("SELECT DISTINCT l.LabDate,l.LabValue" +
                    " FROM LabValues l" +
                    " WHERE l.PatientID = " + patientId +
                    " AND l.LabDate between '" + m5duedt.AddDays(-14) + " ' and '" + m5duedt.AddDays(14) + "'" +
                    " AND l.LabNum = '165'", conn_max1);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Month5LabDate = '" + rsm["LabDate"] + "',  Month5LabResult= '" + rsm["LabValue"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();

                    // get UWMC EBV labs
                    sqlm = new SqlCommand("SELECT mcode=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(isnull(t.lab_result_txt,''))" +
                      " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" +
                      " LEFT JOIN lab_result_txt t" +
                          " ON r.pat_no = t.pat_no" +
                          " AND r.lab_result_seq = t.lab_result_seq" +
                          " AND t.lab_result_txt_order = 0" +
                          " AND t.note_no = 0" +
                          " AND t.lab_result_txt not like '%Wrong test%'" +
                          " AND t.lab_result_txt not like '%Please see%'" +
                          " AND t.lab_result_txt not like '%Canceled%'" +
                          " AND t.lab_result_txt not like '%Cancelled%'" +
                          " AND t.lab_result_txt not like '%Data entry correction%'," +
                          " mcode m" +
                          " WHERE i1.id = '" + rs["MRN"] + "'" +
                      " AND i1.ent_id = i2.ent_id" +
                      " AND i2.id = b.pat_no" +
                      " AND m.mcode in ('EBVQNR','EBQNR')" +
                      " AND b.pat_no = r.pat_no" +
                      " AND b.result_status in ('F')" +
                      " AND b.lab_batt_seq = r.lab_batt_seq" +
                      " AND b.collect_dttm between '" + m5duedt.AddDays(-14) + " ' and '" + m5duedt.AddDays(14) + "'" +
                      " AND r.test_mcode_seq = m.mcode_seq" +
                      " ORDER BY b.collect_dttm desc", conn_mindU);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Month5LabDate = '" + rsm["collect_dttm"] + "',  Month5LabResult= '" + rsm["result"].ToString() + " " + rsm["result_txt"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();
                }

                if ((rs["Month6LabDate"].ToString().Length == 0) && (!(bool)rs["Done"]))
                {
                    m6duedt = (DateTime)rs["Month6DueDate"];

                    // get External EBV labs
                    sqlm = new SqlCommand("SELECT DISTINCT l.LabDate,l.LabValue" +
                    " FROM LabValues l" +
                    " WHERE l.PatientID = " + patientId +
                    " AND l.LabDate between '" + m6duedt.AddDays(-14) + " ' and '" + m6duedt.AddMonths(2) + "'" +
                    " AND l.LabNum = '165'", conn_max1);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Month6LabDate = '" + rsm["LabDate"] + "',  Month6LabResult= '" + rsm["LabValue"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();

                    // get UWMC EBV labs
                    sqlm = new SqlCommand("SELECT mcode=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(isnull(t.lab_result_txt,''))" +
                      " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" +
                      " LEFT JOIN lab_result_txt t" +
                          " ON r.pat_no = t.pat_no" +
                          " AND r.lab_result_seq = t.lab_result_seq" +
                          " AND t.lab_result_txt_order = 0" +
                          " AND t.note_no = 0" +
                          " AND t.lab_result_txt not like '%Wrong test%'" +
                          " AND t.lab_result_txt not like '%Please see%'" +
                          " AND t.lab_result_txt not like '%Canceled%'" +
                          " AND t.lab_result_txt not like '%Cancelled%'" +
                          " AND t.lab_result_txt not like '%Data entry correction%'," +
                          " mcode m" +
                          " WHERE i1.id = '" + rs["MRN"] + "'" +
                      " AND i1.ent_id = i2.ent_id" +
                      " AND i2.id = b.pat_no" +
                      " AND m.mcode in ('EBVQNR','EBQNR')" +
                      " AND b.pat_no = r.pat_no" +
                      " AND b.result_status in ('F')" +
                      " AND b.lab_batt_seq = r.lab_batt_seq" +
                      " AND b.collect_dttm between '" + m6duedt.AddDays(-14) + " ' and '" + m6duedt.AddMonths(2) + "'" +
                      " AND r.test_mcode_seq = m.mcode_seq" +
                      " ORDER BY b.collect_dttm desc", conn_mindU);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Month6LabDate = '" + rsm["collect_dttm"] + "',  Month6LabResult= '" + rsm["result"].ToString() + " " + rsm["result_txt"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();
                }

                if ((rs["Month9LabDate"].ToString().Length == 0) && (!(bool)rs["Done"]))
                {
                    m9duedt = (DateTime)rs["Month9DueDate"];

                    // get External EBV labs
                    sqlm = new SqlCommand("SELECT DISTINCT l.LabDate,l.LabValue" +
                    " FROM LabValues l" +
                    " WHERE l.PatientID = " + patientId +
                    " AND l.LabDate between '" + m9duedt.AddMonths(-1) + " ' and '" + m9duedt.AddMonths(2) + "'" +
                    " AND l.LabNum = '165'", conn_max1);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Month9LabDate = '" + rsm["LabDate"] + "',  Month9LabResult= '" + rsm["LabValue"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();

                    // get UWMC EBV labs
                    sqlm = new SqlCommand("SELECT mcode=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(isnull(t.lab_result_txt,''))" +
                      " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" +
                      " LEFT JOIN lab_result_txt t" +
                          " ON r.pat_no = t.pat_no" +
                          " AND r.lab_result_seq = t.lab_result_seq" +
                          " AND t.lab_result_txt_order = 0" +
                          " AND t.note_no = 0" +
                          " AND t.lab_result_txt not like '%Wrong test%'" +
                          " AND t.lab_result_txt not like '%Canceled%'" +
                          " AND t.lab_result_txt not like '%Please see%'" +
                          " AND t.lab_result_txt not like '%Cancelled%'" +
                          " AND t.lab_result_txt not like '%Data entry correction%'," +
                          " mcode m" +
                          " WHERE i1.id = '" + rs["MRN"] + "'" +
                      " AND i1.ent_id = i2.ent_id" +
                      " AND i2.id = b.pat_no" +
                      " AND m.mcode in ('EBVQNR','EBQNR')" +
                      " AND b.pat_no = r.pat_no" +
                      " AND b.result_status in ('F')" +
                      " AND b.lab_batt_seq = r.lab_batt_seq" +
                      " AND b.collect_dttm between '" + m9duedt.AddMonths(-1) + " ' and '" + m9duedt.AddMonths(2) + "'" +
                      " AND r.test_mcode_seq = m.mcode_seq" +
                      " ORDER BY b.collect_dttm desc", conn_mindU);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Month9LabDate = '" + rsm["collect_dttm"] + "',  Month9LabResult= '" + rsm["result"].ToString() + " " + rsm["result_txt"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();
                }

                if ((rs["Month12LabDate"].ToString().Length == 0) && (!(bool)rs["Done"]))
                {
                    m12duedt = (DateTime)rs["Month12DueDate"];

                    // get External EBV labs
                    sqlm = new SqlCommand("SELECT DISTINCT l.LabDate,l.LabValue" +
                    " FROM LabValues l" +
                    " WHERE l.PatientID = " + patientId +
                    " AND l.LabDate between '" + m12duedt.AddMonths(-1) + " ' and '" + m12duedt.AddMonths(2) + "'" +
                    " AND l.LabNum = '165'", conn_max1);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Month12LabDate = '" + rsm["LabDate"] + "',  Month12LabResult= '" + rsm["LabValue"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();

                    // get UWMC EBV labs
                    sqlm = new SqlCommand("SELECT mcode=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(isnull(t.lab_result_txt,''))" +
                      " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" +
                      " LEFT JOIN lab_result_txt t" +
                          " ON r.pat_no = t.pat_no" +
                          " AND r.lab_result_seq = t.lab_result_seq" +
                          " AND t.lab_result_txt_order = 0" +
                          " AND t.note_no = 0" +
                          " AND t.lab_result_txt not like '%Wrong test%'" +
                          " AND t.lab_result_txt not like '%Please see%'" +
                          " AND t.lab_result_txt not like '%Canceled%'" +
                          " AND t.lab_result_txt not like '%Cancelled%'" +
                          " AND t.lab_result_txt not like '%Data entry correction%'," +
                          " mcode m" +
                          " WHERE i1.id = '" + rs["MRN"] + "'" +
                      " AND i1.ent_id = i2.ent_id" +
                      " AND i2.id = b.pat_no" +
                      " AND m.mcode in ('EBVQNR','EBQNR')" +
                      " AND b.pat_no = r.pat_no" +
                      " AND b.result_status in ('F')" +
                      " AND b.lab_batt_seq = r.lab_batt_seq" +
                      " AND b.collect_dttm between '" + m12duedt.AddMonths(-1) + " ' and '" + m12duedt.AddMonths(2) + "'" +
                      " AND r.test_mcode_seq = m.mcode_seq" +
                      " ORDER BY b.collect_dttm desc", conn_mindU);
                    rsm = sqlm.ExecuteReader();
                    while (rsm.Read())
                    {
                        sql1 = new SqlCommand("UPDATE IDReviewEBVProtocol SET Month12LabDate = '" + rsm["collect_dttm"] + "',  Month12LabResult= '" + rsm["result"].ToString() + " " + rsm["result_txt"] + "'  WHERE PatientID = " + rs["PatientID"] + " AND EBVID = " + ebvId, conn_max2);
                        sql1.ExecuteNonQuery();
                    }
                    rsm.Close();
                }

            }
            rs.Close();

            sql = new SqlCommand(sqlr, conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                ebvId = (int)rs["EBVID"];
                patientId = (int)rs["PatientID"];
                               
                Response.Write("<tr bgcolor=" + bgColor + " valign=top>" +
                "<td align=center>" + rs["PatientName"] + "</td>" +
                "<td align=center><a target=_top href=default.aspx?tab=labs&page=labs.aspx&ID=" + patientId + "&MRN=" + rs["MRN"] + ">" + rs["MRN"] + "</a></td>" +
                "<td align=center>" + function.trim12AM(rs["TxDate"].ToString()) + "<br><font size=-2>" + rs["Organ"] + "<br><br>MD:<input type=text style='font:8pt Arial' name=txtOrderingMD" + ebvId + " size=5 value='" + rs["OrderingMD"] + "'><br>Comment:<textarea style='font:8pt Arial' rows=2 cols=12 name=txtCommentMD" + ebvId + ">" + rs["CommentMD"].ToString() + "</textarea></td><td align=center>");
                
                // display Next Appointment
                    mySql = "SELECT apptDt = min(appt_start_dttm)" +
                    " FROM appt_sch" +
                    " WHERE pat_no = '" + rs["MRN"] + "'" +
                    //" AND appt_poc in ('046','079','536','538','535','545','564','565','534','544','537','554','555','047','026','032','034')" +
                    " AND appt_start_dttm > '"+ DateTime.Now +"'" +
                    " AND rev_status = 'A'" +
                    " AND appt_status = 'SCH'";
                    sqlm = new SqlCommand(mySql, conn_mindU);
                    rsm = sqlm.ExecuteReader();
                    if (rsm.Read() && rsm["apptDt"].ToString().Length > 0) Response.Write( rsm["apptDt"].ToString() );
                    rsm.Close();



                Response.Write("</td><td align=center><input type=checkbox name=Week2Review" + ebvId);
                if ((bool)rs["Week2Review"]) Response.Write(" checked");
                Response.Write("><br>");
                if ((!(bool)rs["Week2Review"]) && ((int)rs["daysWeek2"] < 0)) Response.Write("<font color=red>" + function.trim12AM(rs["Week2DueDate"].ToString()) + "</font>");
                else Response.Write(function.trim12AM(rs["Week2DueDate"].ToString()));
                Response.Write("<br><i><font color='green'>(" + function.trim12AM(rs["Week2LabDate"].ToString()) + " " + rs["Week2LabResult"] + ")</i><br>" +
                "<textarea style='font:8pt Arial' rows=2 cols=12 name=Week2Comment" + ebvId + ">" + rs["Week2Comment"].ToString() + "</textarea></td>");
                
                Response.Write("<td align=center><input type=checkbox name=Week4Review" + ebvId);
                if ((bool)rs["Week4Review"]) Response.Write(" checked");
                Response.Write("><br>");
                if ((!(bool)rs["Week4Review"]) && ((int)rs["daysWeek4"] < 0)) Response.Write("<font color=red>" + function.trim12AM(rs["Week4DueDate"].ToString()) + "</font>");
                else Response.Write(function.trim12AM(rs["Week4DueDate"].ToString()));
                Response.Write("<br><i><font color='green'>(" + function.trim12AM(rs["Week4LabDate"].ToString()) + " " + rs["Week4LabResult"] + ")</i><br>" +
                "<textarea style='font:8pt Arial' rows=2 cols=12 name=Week4Comment" + ebvId + ">" + rs["Week4Comment"].ToString() + "</textarea></td>");
                
                Response.Write("<td align=center><input type=checkbox name=Week6Review" + ebvId);
                if ((bool)rs["Week6Review"]) Response.Write(" checked");
                Response.Write("><br>");
                if ((!(bool)rs["Week6Review"]) && ((int)rs["daysWeek6"] < 0)) Response.Write("<font color=red>" + function.trim12AM(rs["Week6DueDate"].ToString()) + "</font>");
                else Response.Write(function.trim12AM(rs["Week6DueDate"].ToString()));
                Response.Write("<br><i><font color='green'>(" + function.trim12AM(rs["Week6LabDate"].ToString()) + " " + rs["Week6LabResult"] + ")</i><br>" +
                "<textarea style='font:8pt Arial' rows=2 cols=12 name=Week6Comment" + ebvId + ">" + rs["Week6Comment"].ToString() + "</textarea></td>");

                Response.Write("<td align=center><input type=checkbox name=Week8Review" + ebvId);
                if ((bool)rs["Week8Review"]) Response.Write(" checked");
                Response.Write("><br>");
                if ((!(bool)rs["Week8Review"]) && ((int)rs["daysWeek8"] < 0)) Response.Write("<font color=red>" + function.trim12AM(rs["Week8DueDate"].ToString()) + "</font>");
                else Response.Write(function.trim12AM(rs["Week8DueDate"].ToString()));
                Response.Write("<br><i><font color='green'>(" + function.trim12AM(rs["Week8LabDate"].ToString()) + " " + rs["Week8LabResult"] + ")</i><br>" +
                "<textarea style='font:8pt Arial' rows=2 cols=12 name=Week8Comment" + ebvId + ">" + rs["Week8Comment"].ToString() + "</textarea></td>");

                Response.Write("<td align=center><input type=checkbox name=Week10Review" + ebvId);
                if ((bool)rs["Week10Review"]) Response.Write(" checked");
                Response.Write("><br>");
                if ((!(bool)rs["Week10Review"]) && ((int)rs["daysWeek10"] < 0)) Response.Write("<font color=red>" + function.trim12AM(rs["Week10DueDate"].ToString()) + "</font>");
                else Response.Write(function.trim12AM(rs["Week10DueDate"].ToString()));
                Response.Write("<br><i><font color='green'>(" + function.trim12AM(rs["Week10LabDate"].ToString()) + " " + rs["Week10LabResult"] + ")</i><br>" +
                "<textarea style='font:8pt Arial' rows=2 cols=12 name=Week10Comment" + ebvId + ">" + rs["Week10Comment"].ToString() + "</textarea></td>");

                Response.Write("<td align=center><input type=checkbox name=Month3Review" + ebvId);
                if ((bool)rs["Month3Review"]) Response.Write(" checked");
                Response.Write("><br>");
                if ((!(bool)rs["Month3Review"]) && ((int)rs["daysMonth3"] < 0)) Response.Write("<font color=red>" + function.trim12AM(rs["Month3DueDate"].ToString()) + "</font>");
                else Response.Write(function.trim12AM(rs["Month3DueDate"].ToString()));
                Response.Write("<br><i><font color='green'>(" + function.trim12AM(rs["Month3LabDate"].ToString()) + " " + rs["Month3LabResult"] + ")</i><br>" +
                "<textarea style='font:8pt Arial' rows=2 cols=12 name=Month3Comment" + ebvId + ">" + rs["Month3Comment"].ToString() + "</textarea></td>");

                Response.Write("<td align=center><input type=checkbox name=Month4Review" + ebvId);
                if ((bool)rs["Month4Review"]) Response.Write(" checked");
                Response.Write("><br>");
                if ((!(bool)rs["Month4Review"]) && ((int)rs["daysMonth4"] < 0)) Response.Write("<font color=red>" + function.trim12AM(rs["Month4DueDate"].ToString()) + "</font>");
                else Response.Write(function.trim12AM(rs["Month4DueDate"].ToString()));
                Response.Write("<br><i><font color='green'>(" + function.trim12AM(rs["Month4LabDate"].ToString()) + " " + rs["Month4LabResult"] + ")</i><br>" +
                "<textarea style='font:8pt Arial' rows=2 cols=12 name=Month4Comment" + ebvId + ">" + rs["Month4Comment"].ToString() + "</textarea></td>");

                Response.Write("<td align=center><input type=checkbox name=Month5Review" + ebvId);
                if ((bool)rs["Month5Review"]) Response.Write(" checked");
                Response.Write("><br>");
                if ((!(bool)rs["Month5Review"]) && ((int)rs["daysMonth5"] < 0)) Response.Write("<font color=red>" + function.trim12AM(rs["Month5DueDate"].ToString()) + "</font>");
                else Response.Write(function.trim12AM(rs["Month5DueDate"].ToString()));
                Response.Write("<br><i><font color='green'>(" + function.trim12AM(rs["Month5LabDate"].ToString()) + " " + rs["Month5LabResult"] + ")</i><br>" +
                "<textarea style='font:8pt Arial' rows=2 cols=12 name=Month5Comment" + ebvId + ">" + rs["Month5Comment"].ToString() + "</textarea></td>");

                Response.Write("<td align=center><input type=checkbox name=Month6Review" + ebvId);
                if ((bool)rs["Month6Review"]) Response.Write(" checked");
                Response.Write("><br>");
                if ((!(bool)rs["Month6Review"]) && ((int)rs["daysMonth6"] < 0)) Response.Write("<font color=red>" + function.trim12AM(rs["Month6DueDate"].ToString()) + "</font>");
                else Response.Write(function.trim12AM(rs["Month6DueDate"].ToString()));
                Response.Write("<br><i><font color='green'>(" + function.trim12AM(rs["Month6LabDate"].ToString()) + " " + rs["Month6LabResult"] + ")</i><br>" +
                "<textarea style='font:8pt Arial' rows=2 cols=12 name=Month6Comment" + ebvId + ">" + rs["Month6Comment"].ToString() + "</textarea></td>");

                Response.Write("<td align=center><input type=checkbox name=Month9Review" + ebvId);
                if ((bool)rs["Month9Review"]) Response.Write(" checked");
                Response.Write("><br>");
                if ((!(bool)rs["Month9Review"]) && ((int)rs["daysMonth9"] < 0)) Response.Write("<font color=red>" + function.trim12AM(rs["Month9DueDate"].ToString()) + "</font>");
                else Response.Write(function.trim12AM(rs["Month9DueDate"].ToString()));
                Response.Write("<br><i><font color='green'>(" + function.trim12AM(rs["Month9LabDate"].ToString()) + " " + rs["Month9LabResult"] + ")</i><br>" +
                "<textarea style='font:8pt Arial' rows=2 cols=12 name=Month9Comment" + ebvId + ">" + rs["Month9Comment"].ToString() + "</textarea></td>");

                Response.Write("<td align=center><input type=checkbox name=Month12Review" + ebvId);
                if ((bool)rs["Month12Review"]) Response.Write(" checked");
                Response.Write("><br>");
                if ((!(bool)rs["Month12Review"]) && ((int)rs["daysMonth12"] < 0)) Response.Write("<font color=red>" + function.trim12AM(rs["Month12DueDate"].ToString()) + "</font>");
                else Response.Write(function.trim12AM(rs["Month12DueDate"].ToString()));
                Response.Write("<br><i><font color='green'>(" + function.trim12AM(rs["Month12LabDate"].ToString()) + " " + rs["Month12LabResult"] + ")</i><br>" +
                "<textarea style='font:8pt Arial' rows=2 cols=12 name=Month12Comment" + ebvId + ">" + rs["Month12Comment"].ToString() + "</textarea></td>");
                    
                    
                Response.Write("<td align=center><input type=checkbox name=done" + ebvId + "></td>");
                Response.Write("</tr>\n");
                if (bgColor == oddColor) bgColor = evnColor;
                else bgColor = oddColor;
            }
            rs.Close();
            conn_max.Close();
            conn_max1.Close();
            Response.Write("</table>");
            if ((userJob == "Nurse") || (userJob == "PCC")) Response.Write("<input type=submit value=Save></form>");

            Response.Write("<form target=report action="+ max1Url +"/vbs/ID/listAllPreemptiveEBV.asp method=post name=frmDisplay >");
				Response.Write("<input type=submit name=btnSubmit value='Report of All Patients' >");

            Response.Write("</form></body></html>");
        }
    }
}
