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
    public partial class lungCdcHighRisk : System.Web.UI.Page
    {
        protected SqlConnection conn_max1;
        protected SqlConnection conn_mindU,conn_mindH;
        protected DateTime dt { get; set; }
        protected String val { get; set; }        
        protected void Page_Load(object sender, EventArgs e)
        {
            String conn_maxStr=(String)Session["conn_max"],begDt,endDt,MRN,txDate,oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            SqlCommand sql;
            SqlDataReader rs=null;
            SqlConnection conn_max = new SqlConnection();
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
            function.LogAccess((String)Session["user_id"],"lung",Request.ServerVariables["PATH_INFO"],null,null,conn_maxStr);
            
            if (Request["begDt"].Trim().Length == 0 || Request["endDt"].Trim().Length == 0)
            {
                Response.Write("<P><FONT COLOR=RED>Must enter Tx Date range.");
                return;
            }
            begDt = Request["begDt"];
            endDt = Request["endDt"];
            Response.Write("<html><body bgcolor=white style='font:8pt Arial'><head><title>Lung CDC High Risk Recipients</title></head>"+
            "<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td width=225><b>Lung CDC High Risk Recipients</td>" +
            "<td width=200><b>Tx Date: " + begDt + " to " + endDt + "</td>" +
            "<td><input type=button value=Print onclick='window.print();'></input></td></tr></table><p/>\n" +
            "<TABLE BORDER=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n"+
            "<TR bgcolor=lightyellow valign=bottom><TD><B>Name</TD><TD ALIGN=CENTER><B>MRN</TD><TD ALIGN=CENTER><B>Donor UNOS ID</TD><TD ALIGN=CENTER><B>Tx Date</TD><TD ALIGN=CENTER><B>Type</TD><TD ALIGN=CENTER><B>Hep B Ab</TD><TD ALIGN=CENTER><B>Hep B Ag</TD><TD ALIGN=CENTER><B>Hep B core</TD><TD ALIGN=CENTER><B>Hep C</TD><TD ALIGN=CENTER><B>HIV</TD></TR>");
            
            sql = new SqlCommand("SELECT distinct Name=d.LastName + ', ' + d.FirstName + ' ' + isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,w.ReferralID,t.TxID,t.TxDate,t.LCadaverUNOSID"+
            " FROM PatientDemographic d,WorkupLung w,PreTxLungClinical p,LungTransplants t"+
            " WHERE d.LungPatient = 1"+
            " AND d.LastName not in ('Doe','Zztest')"+
            " AND d.PatientID = w.PatientID"+
            " AND w.ReferralID = p.ReferralID"+
            " AND p.ReferralID = t.ReferralID"+
            " AND t.LHighRiskDonorViral = 'Yes'"+
            " AND t.TxDate between '" + begDt + " 00:00:00' and '" + endDt + " 23:59:59'"+
            " ORDER BY Name",conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                MRN = (String)rs["MRN"];
                txDate = function.trim12AM(rs["TxDate"].ToString());
                Response.Write("<TR VALIGN=TOP bgcolor="+bgColor+"><TD>" + rs["Name"] + "</TD>"+
                "<TD ALIGN=CENTER><a target=_blank href=/lung/default.aspx?tab=tx&page=vbs/lung/transplant/logistic.asp&ID=" + rs["PatientID"] + "&Referral=" + rs["ReferralID"] + "&Tx=" + rs["TxID"] + "&MRN=" + MRN + ">" + MRN + "</a></TD>"+
                "<TD ALIGN=CENTER>" + rs["LCadaverUNOSID"] + "&nbsp;</TD>"+
                "<TD ALIGN=CENTER>" + txDate + "</TD>"+
                "<TD ALIGN=CENTER>Pre</TD>"+
                "<TD>" + getSerologies(MRN,(int)rs["PatientID"],"pre",txDate,"BSAB","61") + "&nbsp;</TD>"+
                "<TD>" + getSerologies(MRN,(int)rs["PatientID"],"pre",txDate,"HBAG","60") + "&nbsp;</TD>"+
                "<TD>" + getSerologies(MRN,(int)rs["PatientID"],"pre",txDate,"BCAB","62") + "&nbsp;</TD>"+
                "<TD>" + getSerologies(MRN,(int)rs["PatientID"],"pre",txDate,"HCABR,HCABRX,HCQNR","63,148") + "&nbsp;</TD>"+
                "<TD>" + getSerologies(MRN,(int)rs["PatientID"],"pre",txDate,"H12ER,HAGAB","65") + "&nbsp;</TD></TR>\n"+
                "<TR VALIGN=TOP bgcolor="+bgColor+"><TD colspan=4>&nbsp;</TD>"+
                "<TD ALIGN=CENTER>Post</TD>"+
                "<TD>" + getSerologies(MRN,(int)rs["PatientID"],"post",txDate,"BSAB","61") + "&nbsp;</TD>"+
                "<TD>" + getSerologies(MRN,(int)rs["PatientID"],"post",txDate,"HBAG","60") + "&nbsp;</TD>"+
                "<TD>" + getSerologies(MRN,(int)rs["PatientID"],"post",txDate,"BCAB","62") + "&nbsp;</TD>"+
                "<TD>" + getSerologies(MRN,(int)rs["PatientID"],"post",txDate,"HCABR,HCABRX,HCQNR","63,148") + "&nbsp;</TD>"+
                "<TD>" + getSerologies(MRN,(int)rs["PatientID"],"post",txDate,"H12ER,HAGAB","65") + "&nbsp;</TD></TR>\n");
            	if (bgColor == oddColor) bgColor = evnColor;
            	else bgColor = oddColor;            
            }
            rs.Close();
            Response.Write("</table></body></html>");
            conn_max.Close();
            conn_max1.Close();
            conn_mindU.Close();
            conn_mindH.Close();
        }
        
        protected string getSerologies(String MRN, int patientId, String txType, String txDate, String mcode, String labNum)
        {
            String mySql,result="",results="";
            List<lungCdcHighRisk> labs = new List<lungCdcHighRisk>();
            if (txType == "pre") txDate = " < '" + txDate + "'";
            else txDate = " >= '" + txDate + "'";
            
            mySql = "SELECT distinct b.collect_dttm,r.result,resultTxt=trim(isnull(t.lab_result_txt,''))"+
            " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r"+
            " LEFT JOIN lab_result_txt t"+
            " ON r.pat_no = t.pat_no"+
            " AND r.lab_result_seq = t.lab_result_seq"+
            " AND t.lab_result_txt_order = 0"+
            " AND t.note_no = 0,"+
            " mcode m"+
            " WHERE i1.id = '" + MRN + "'"+
            " AND i1.ent_id = i2.ent_id"+
            " AND i2.id = b.pat_no"+
            " AND b.result_status not in ('P','X')"+
            " AND b.collect_dttm" + txDate+
            " AND b.pat_no = r.pat_no"+
            " AND b.lab_batt_seq = r.lab_batt_seq"+
            " AND r.test_mcode_seq = m.mcode_seq"+
            " AND m.mcode in ('" + mcode.Replace(",","','") + "')"+
            " ORDER BY b.collect_dttm";
            SqlCommand sqlm = new SqlCommand(mySql, conn_mindU);
            SqlDataReader rsm = sqlm.ExecuteReader();
            while (rsm.Read())
            {
                result = "";
                if (rsm["result"].ToString().Length > 0) result = rsm["result"].ToString();
                else if (rsm["resultTxt"].ToString().Length > 0) result = (String)rsm["resultTxt"];
                if (result.Length > 0) labs.Add(new lungCdcHighRisk { dt = (DateTime)rsm["collect_dttm"], val = result });
            }
            rsm.Close();
            
            sqlm = new SqlCommand(mySql, conn_mindH);
            rsm = sqlm.ExecuteReader();
            while (rsm.Read())
            {
                result = "";
                if (rsm["result"].ToString().Length > 0) result = rsm["result"].ToString();
                else if (rsm["resultTxt"].ToString().Length > 0) result = (String)rsm["resultTxt"];
                if (result.Length > 0) labs.Add(new lungCdcHighRisk { dt = (DateTime)rsm["collect_dttm"], val = result });
            }
            rsm.Close();
            
            SqlCommand sql1 = new SqlCommand("SELECT DISTINCT LabDate,LabValue" +
            " FROM LabValues" +
            " WHERE PatientID = " + patientId +
            " AND LabDate" + txDate +
            " AND LabNum in (" + labNum + ")"+
            " ORDER BY LabDate", conn_max1);
            SqlDataReader rs1 = sql1.ExecuteReader();
            while (rs1.Read()) labs.Add(new lungCdcHighRisk { dt = (DateTime)rs1["LabDate"], val = rs1["LabValue"].ToString().Trim() });
            rs1.Close();
            labs.Sort(delegate(lungCdcHighRisk p1, lungCdcHighRisk p2) { return p1.dt.CompareTo(p2.dt); });
            foreach (var lab in labs)
            {
                if (txType == "pre")
                    results = lab.val.Trim() + " (" + function.trim12AM(lab.dt.ToString()) + ")";
                else
                {
                    if (results.Length > 0) results = results + "<br>";
                    results = results + lab.val.Trim() + " (" + function.trim12AM(lab.dt.ToString()) + ")";
                }
            }
            return results;
        }        
    }
}