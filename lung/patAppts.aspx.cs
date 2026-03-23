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

namespace TxEpic.max.lung
{
    public partial class patAppts : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String patientId=Request["ID"],htm="",max1Url=(String)Session["max1Url"],conn_maxStr=(String)Session["conn_max"],oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            DateTime apptDttm=DateTime.Now,oldApptDttm=DateTime.Now;
            SqlConnection conn_max;
            SqlCommand sql;
            SqlDataReader rs=null;
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX Lung Post-Tx Appointments</title></head>\n" + function.GetPatHdr(patientId,conn_maxStr) +
            "<b>Lung Post-Tx Appointments</b><p/>\n" +
            "<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>" +
            "<tr bgcolor=lightyellow valign=bottom>" +
            "<td align=center><b>Appointment</td>" +
            "<td align=center><b>MD</td>" +
            "<td align=center><b>Labs</td>" +
            "<td align=center><b>Comments</td>" +
            "<td align=center><b>Letter</td></tr>\n");

            sql = new SqlCommand("SELECT a.*,MRN='U'+Replace(d.HospitalNum,'-',''),Name=isnull(la.Name,'TX MD')" +
            " FROM LungAppt a left join LungAttendings la ON a.ApptMD = la.UPIN,PatientDemographic d,WorkupLung w,LungTransplants t" +
            " WHERE a.ApptDate is not null" +
            " AND a.PatientID = " + patientId +
            " AND a.PatientID = d.PatientID" +
            " AND d.PatientID = w.PatientID" +
            " AND a.ReferralID = w.ReferralID" +
            " AND w.ReferralID = t.ReferralID" +
            " AND t.TxDate = (SELECT MAX(t1.TxDate) FROM LungTransplants t1 WHERE t.ReferralID = t1.ReferralID)" +
            " ORDER BY a.ApptDate desc",conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {            	
                Response.Write("<tr bgcolor=" + bgColor + ">" +
                "<td align=center>" + rs["ApptDate"] + "</td>" +
                "<td align=center>" + rs["Name"].ToString() + "</td>");
                htm = "";                
                if ((bool)rs["TAC"]) htm = ", TAC";
                if ((bool)rs["CSA"]) htm = htm + ", CSA";
                if ((bool)rs["SIRO"]) htm = htm + ", SIRO";
                if ((bool)rs["BMP"]) htm = htm + ", BMP";
                if ((bool)rs["CBD"]) htm = htm + ", CBD";
                if ((bool)rs["LFT"]) htm = htm + ", LFT";
                if ((bool)rs["CMV"]) htm = htm + ", CMV";
                if ((bool)rs["EBV"]) htm = htm + ", EBV";
                if ((bool)rs["POSA"]) htm = htm + ", POSA";
                if ((bool)rs["VORI"]) htm = htm + ", VORI";
                if (rs["Other"].ToString().Length > 0) htm = htm + ", " + rs["Other"];
                if (htm.Length > 0) htm = htm.Substring(2);
                
                Response.Write("<td>" + htm + "</td><td>" + rs["Comment"].ToString().Replace("\n","<br>") + "&nbsp;</td>" +
                "<td align=center><a target=_blank href=" + max1Url + "/vbs/lung/reports/patSelect.asp?ID=" + patientId + "&apptId=" + (int)rs["ApptID"] + ">View</a></td></tr>\n");
                if (bgColor == oddColor) bgColor = evnColor;
                else bgColor = oddColor;
            }
            rs.Close();
            conn_max.Close();
            Response.Write("</table></body></html>");
        }
    }
}