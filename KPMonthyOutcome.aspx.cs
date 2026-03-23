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
    public partial class KPMonthyOutcome : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String patientId = Request["ID"], app = Request["app"], oddColor = "#E0FFFF", mySql, evnColor = "white", labBegDt = "", labEndDt = "", bgColor = oddColor;
            String user_id = (String)Session["user_id"], conn_maxStr = (String)Session["conn_max"], Inductions = "", minduCRE = "", MRN;
            DateTime begDt = DateTime.Now, endDt = DateTime.Now, TransplantDt = DateTime.Now;
            SqlCommand sql, sql1, sql2;
            SqlDataReader rs = null, rs1 = null, rs2 = null;
            SqlConnection conn_max = new SqlConnection();
            SqlCommand sqlm;
            SqlDataReader rsm = null;
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            SqlConnection conn_max2 = new SqlConnection();
            conn_max2.ConnectionString = conn_maxStr;
            conn_max2.Open();
            SqlConnection conn_mindU = new SqlConnection();
            conn_mindU.ConnectionString = (string)Session["conn_mindU"];
            conn_mindU.Open();

            Response.Write("<font color=#191995 size=3><b>Kidney Transplant Outcomes Report</b><br /> As of " + DateTime.Now + "</font>");
            Response.Write("<br><br></tr></table>\n<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n<tr><td align=center bgcolor=#dbdbdb><b>Patient Name</td><td align=center bgcolor=#dbdbdb><b>UHospital Number</td><td align=center bgcolor=#dbdbdb><b>DOB</td><td align=center bgcolor=#dbdbdb><b>Organ</td><td align=center bgcolor=#dbdbdb><b>Tx Date</td><td align=center bgcolor=#dbdbdb><b>ESRD Cause</td><td align=center bgcolor=#dbdbdb><b>Tx Type</td><td align=center bgcolor=#dbdbdb><b>Previous Tx</td><td align=center bgcolor=#dbdbdb><b>Induction</td><td align=center bgcolor=#dbdbdb><b>CIT</td><td align=center bgcolor=#dbdbdb><b>WIT</td><td align=center bgcolor=#dbdbdb><b>DGF Date</td><td align=center bgcolor=#dbdbdb><b>Admit Date</td><td align=center bgcolor=#dbdbdb><b>Discharge Date</td><td align=center bgcolor=#dbdbdb><b>LOS</td><td align=center bgcolor=#dbdbdb><b>Creat 1mo</td><td align=center bgcolor=#dbdbdb><b>Creat 3mo</td><td align=center bgcolor=#dbdbdb><b>Creat 6mo</td><td align=center bgcolor=#dbdbdb><b>Creat 12mo</td><td align=center bgcolor=#dbdbdb><b>Creat 24mo</td><td align=center bgcolor=#dbdbdb><b>Creat 36mo</td><td align=center bgcolor=#dbdbdb><b>Graft Loss Cause</td><td align=center bgcolor=#dbdbdb><b>Graft Loss Date</td><td align=center bgcolor=#dbdbdb><b>Death Cause</td><td align=center bgcolor=#dbdbdb><b>Death Date</td><td align=center bgcolor=#dbdbdb><b>Last Medical Event</td><td align=center bgcolor=#dbdbdb><b>Event Date</td>");

            // display liver inpatients list
            sql = new SqlCommand("SELECT * " +
            " FROM max_adm.qKidneyMonthlyOutcome" +
            " ORDER BY TxDate, PatientName", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {

                
                MRN = "U" + rs["HospitalNum"].ToString().Replace("-", "");
                TransplantDt = (DateTime)rs["TxDate"];
                begDt = TransplantDt.AddDays(15);
                endDt = TransplantDt.AddDays(45);
                labBegDt = begDt.ToString();
                labEndDt = endDt.ToString();
                labBegDt = function.trimTime(labBegDt);
                labEndDt = function.trimTime(labEndDt);

                minduCRE = "";

                // get max UWMC lab date
                mySql = "SELECT DISTINCT mcode=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(isnull(t.lab_result_txt,'')),r.abn_flag,b.result_status,origin='UWMC'" +
            " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" +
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
            " AND b.pat_no = r.pat_no" +
            " AND b.lab_batt_seq = r.lab_batt_seq" +
            " AND r.test_mcode_seq = m.mcode_seq" +
            " AND m.mcode = 'CRE'" +
            " ORDER BY b.collect_dttm  desc";


                sqlm = new SqlCommand(mySql, conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read())
                {
                    minduCRE = rsm["result"].ToString();
                   
                }
                else
                {
                    // load External labs
                    sql2 = new SqlCommand("SELECT DISTINCT l.LabNum,l.LabDate,l.LabValue FROM LabValues l" +
                    " WHERE l.PatientID = " + rs["PatientID"] +
                    " AND l.LabDate between '" + labBegDt + " 00:00:00' and '" + labEndDt + " 23:59:59'" +
                    " AND l.LabNum = '7'" +
                    " ORDER BY l.LabDate desc", conn_max2);
                    rs2 = sql2.ExecuteReader();
                    if (rs2.Read()) minduCRE = rs2["LabValue"].ToString();
                    rs2.Close();
                }

                rsm.Close();



                Inductions = "";

                    sql1 = new SqlCommand("SELECT Immuno FROM max_adm.qTxInductions" +
                    " WHERE TxID = " + rs["TxID"] +
                    " ORDER BY Immuno", conn_max1);
                    rs1 = sql1.ExecuteReader();
                    while (rs1.Read())
                    {
                        Inductions = Inductions + " " +rs1["Immuno"].ToString();

                    }
                    rs1.Close();


                    Response.Write("<TR bgcolor=" + bgColor + "><TD align=center><A target=_top HREF=default.aspx?tab=demog&page=vbs/patient/summary.asp" +
                              "&ID=" + rs["PatientID"] + "&MRN=U" + rs["HospitalNum"] + "><FONT COLOR=PURPLE>" + rs["PatientName"] + "</A></TD>");
                    Response.Write("<td align=center>" + MRN + "&nbsp;</td>");
                    Response.Write("<td align=center >" + function.trim12AM(rs["DOB"].ToString()) + "&nbsp;</td>");
                    Response.Write("<td align=center>Kidney &nbsp;</td>");
                    Response.Write("<td align=center>" + function.trim12AM(rs["TxDate"].ToString()) + "&nbsp;</td>");
                    Response.Write("<td align=center>" + rs["KPrimDx"] + "&nbsp;</td>");
                    Response.Write("<td align=center>" + rs["KidneyType"] + "&nbsp;</td>");
                    if (rs["PreviousTx"].ToString() == "1") Response.Write("<td align=center>Yes &nbsp;</td>");
                    else Response.Write("<td align=center>No &nbsp;</td>");
                    Response.Write("<td align=center>" + Inductions + "&nbsp;</td>");
                    Response.Write("<td align=center>" + rs["KTotalColdIschemia"] + "&nbsp;</td>");
                    Response.Write("<td align=center>" + rs["KWarmIschemiaTime"] + "&nbsp;</td>");
                    Response.Write("<td align=center>" + function.trim12AM(rs["EventDGF"].ToString()) + "&nbsp;</td>");
                    Response.Write("<td align=center>" + function.trim12AM(rs["AdmitDate"].ToString()) + "&nbsp;</td>");
                    Response.Write("<td align=center>" + function.trim12AM(rs["DischargeDate"].ToString()) + "&nbsp;</td>");
                    Response.Write("<td align=center>" + rs["LOS"] + "&nbsp;</td>");
                    Response.Write("<td align=center>" + minduCRE + "&nbsp;</td>");
                    Response.Write("<td align=center>CRE &nbsp;</td>");
                    Response.Write("<td align=center>CRE &nbsp;</td>");
                    Response.Write("<td align=center>CRE &nbsp;</td>");
                    Response.Write("<td align=center>CRE &nbsp;</td>");
                    Response.Write("<td align=center>CRE &nbsp;</td>");
                    Response.Write("<td align=center>" + rs["Treatment"] + "&nbsp;</td>");
                    Response.Write("<td align=center>" + function.trim12AM(rs["Failure"].ToString()) + "&nbsp;</td>");
                    Response.Write("<td align=center>" + rs["CauseDeath"] + "&nbsp;</td>");
                    Response.Write("<td align=center>" + function.trim12AM(rs["DeathDate"].ToString()) + "&nbsp;</td>");
                    Response.Write("<td align=center>" + rs["Area"] + "; " + rs["Type"] + "; " + rs["OtherType"] + "; " + rs["EventTreat"] + "; " + rs["OtherTreatment"] + "&nbsp;</td>");
                    Response.Write("<td align=center>" + function.trim12AM(rs["EventDate"].ToString()) + "&nbsp;</td>");
                    Response.Write("</tr>\n");
                    if (bgColor == oddColor) bgColor = evnColor;
                    else bgColor = oddColor;
                

            }
            rs.Close();
            conn_mindU.Close();
            conn_max.Close();
            conn_max1.Close();
            conn_max2.Close();
        }
    }
}