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

namespace TxEpic.max.rpt
{
    public partial class heartPostTx : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request["ex"] == "1") Response.ContentType = "application/vnd.ms-excel";
            String conn_maxStr=(String)Session["conn_max"],sqld="",yrHdg="",PRADate2,PRAResults2,CPRA2,RHC,UNOSStatus,Echo,oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            int cnt=0;
            SqlConnection conn_max,conn_max1;
            SqlCommand sql,sql1;
            SqlDataReader rs=null,rs1=null;
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            function.LogAccess((String)Session["user_id"],"heart",Request.ServerVariables["PATH_INFO"],null,null,conn_maxStr);
            if (Request["txYear"].Length > 0)
            {
                sqld = " AND YEAR(t.TxDate) = " + Request["txYear"];
                yrHdg = " " + Request["txYear"];
            }
            Response.Write("<html><body bgcolor=white style='font:10pt Arial'><center><head><title>MAX Heart Post Tx Report</title></head>\n" +
            "<p><b>UWMC Heart Transplant Program<br>Active Post Transplant Patients" + yrHdg + "</b>\n");
            if (Request["ex"] != "1") Response.Write("<br><a href='heartPostTx.aspx?txYear="+Request["txYear"]+"&sortBy="+Request["sortBy"]+"&ex=1'><font size=1 color=blue>Export to Excel</font></a>\n");
            Response.Write("</p><table border=1 CELLPADDING=2 CELLSPACING=0 style='font:8pt Arial'>\n" +
            "<tr bgcolor=lightyellow><td></td><td><b>Name</td><td><b>Attending</td><td><b>Age</td><td><b>MRN</td><td><b>Status/Listed</td><td><b>Tx Date</td>");
            if (Request["CMV"] == "Y") Response.Write("<td align=center><b>CMV</td>");
            Response.Write("<td align=center><b>ABO/XM</td><td align=center><b>Wt</td><td align=center><b>Ht</td><td nowrap><b>PRA Date</td><td><b>Results</td><td><b>CPRA</td><td><b>RHC/ECHO</td><td><b>Contact</td></tr>");

            sql = new SqlCommand("SELECT PatientName=d.LastName + ', ' + d.FirstName + ' ' + isnull(d.MiddleName,''),a.Name,MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,age=cast(datediff(day,d.DOB,'"+DateTime.Now+"')/365.25 as int)," +
            "f.FirstListed,t.ReferralID,t.TxID,t.TxDate,TxWeight=round(t.TxWeight,1),t.TxHeight,p.ABO,p.ABODate,BMI=Cast(p.BMI as int),p.MechSptDevice,p.ImplantDate,EchoDate=isnull(p.EchoDate,'1/1/1900'),p.EchoEF,p.EchoRA,p.EchoPAP," +
            "p.Arrhythmia,p.PreventArrhythmia,p.MI,p.OtherMedHx,p.CrossMatchRqed,pra.PRADate,PRAResults=pra.T+'/'+pra.B,CPRA=pra.C,wl.UNOSStatus,d.HomePhone,d.CellPhone" +
            " FROM PatientDemographic d," +
            " HeartTransplants t," +
            " PreTxHeartClinical p," +
            " WorkupHeart w left join max_adm.qHeartFirstListed f on w.ReferralID = f.ReferralID" +
            " left join HeartAttendings a on w.SurgeonUPIN = a.UPIN" +
            " left join HeartPRA pra on w.ReferralID = pra.ReferralID AND pra.PRADate = (SELECT max(pra1.PRADate) FROM HeartPRA pra1 WHERE pra.ReferralID = pra1.ReferralID)" +
            " left join HeartWaitList wl on w.ReferralID = wl.ReferralID AND wl.StartDate = (SELECT max(wl2.StartDate) FROM HeartWaitList wl2 WHERE wl.ReferralID = wl2.ReferralID)" +
            " WHERE d.HeartPatient = 1" +
            " AND d.DeathDate is null" +
            " AND d.PatientID = t.PatientID" + sqld +
            " AND t.ReferralID = p.ReferralID" +
            " AND p.ReferralID = w.ReferralID" +
            " ORDER BY " + Request["sortBy"], conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
            	++cnt;
                sql1 = new SqlCommand("SELECT PRADate,PRAResults=T+'/'+B,CPRA=C" +
                " FROM HeartPRA" +
                " WHERE ReferralID = " + rs["ReferralID"] +
                " AND PRADate < '" + rs["PRADate"] + "'" +
                " ORDER BY PRADate desc", conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read())
                {
                    PRADate2 = function.trimTime(rs1["PRADate"].ToString());
                    PRAResults2 = rs1["PRAResults"].ToString();
                    CPRA2 = rs1["CPRA"].ToString();
                }
                else
                {
                    PRADate2 = "";
                    PRAResults2 = "";
                    CPRA2 = "";
                }
                rs1.Close();
                
                sql1 = new SqlCommand("SELECT * FROM HeartRCath" +
                " WHERE ReferralID = " + rs["ReferralID"] +
                " AND RCathDate <> '1/1/1900'" +
                " ORDER BY RCathDate desc", conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read()) RHC = function.trimTime(rs1["RCathDate"].ToString())+"&nbsp;&nbsp;PA "+rs1["PASys"].ToString()+":"+rs1["PADia"].ToString()+":"+rs1["PAMean"]+"&nbsp;&nbsp;TPG "+rs1["TPG"].ToString()+"&nbsp;&nbsp;PVR "+rs1["PVR"].ToString();
                else RHC = "";
                rs1.Close();
                
                if ((DateTime)rs["EchoDate"] != Convert.ToDateTime("1/1/1900")) Echo = function.trimTime(rs["EchoDate"].ToString())+"&nbsp;&nbsp;EF "+rs["EchoEF"].ToString()+"&nbsp;&nbsp;RA "+rs["EchoRA"].ToString()+"&nbsp;&nbsp;PA "+rs["EchoPAP"].ToString();
                else Echo = "&nbsp;";

                if (rs["UNOSStatus"].ToString().Length > 0) UNOSStatus = rs["UNOSStatus"].ToString().Replace("Status ","") + "<br>" + function.trimTime(rs["FirstListed"].ToString());
                else UNOSStatus = "&nbsp;";

                Response.Write("<tr valign=baseline bgcolor=" + bgColor + "><td align=center>" + cnt + "</td><td nowrap>" + rs["PatientName"].ToString() + "</td><td nowrap>" + rs["Name"].ToString() + "&nbsp;</td><td nowrap>" + rs["age"] + "</td>" +
                "<td nowrap><a target=_blank href=/heart/default.aspx?tab=tx&page=vbs/heart/transplant/logistic.asp&Tx=" + rs["TxID"] + "&Referral=" + rs["ReferralID"] + "&ID=" + rs["PatientID"] + "&MRN=" + rs["MRN"] + ">" + rs["MRN"] + "</a></td>" +
                "<td nowrap align=center>" + UNOSStatus + "</td><td nowrap>" + function.trimTime(rs["TxDate"].ToString()) + "</td><td align=center>" + rs["ABO"].ToString() + "<br>" + function.trimTime(rs["ABODate"].ToString()) + "</td>" +
                "<td align=center nowrap>" + rs["TxWeight"].ToString() + "&nbsp;</td><td align=center nowrap>" + rs["TxHeight"].ToString() + "&nbsp;</td><td nowrap>" + function.trimTime(rs["PRADate"].ToString()) + "<br>" + PRADate2 + "</td>" +
                "<td nowrap>" + rs["PRAResults"].ToString() + "<br>" + PRAResults2 + "</td><td nowrap>" + rs["CPRA"].ToString() + "<br>" + CPRA2 + "</td><td nowrap>" + RHC + "<br>" + Echo + "</td><td nowrap>" + rs["HomePhone"].ToString() + "<br>" + rs["CellPhone"].ToString() + "</td></tr>\n");                
            	if (bgColor == oddColor) bgColor = evnColor;
            	else bgColor = oddColor;
            }
            rs.Close();
            Response.Write("</table></center></body></html>");
            conn_max.Close();
            conn_max1.Close();
        }
    }
}