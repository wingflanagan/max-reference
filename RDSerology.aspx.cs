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
    public partial class RDSerology : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String patientId=Request["ID"],conn_maxStr = (String)Session["conn_max"],oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            SqlCommand sql, sql1;
            SqlDataReader rs = null, rs1 = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();

            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX Recipient/Donor Serology</title></head>\n" + function.GetPatHdr(patientId, conn_maxStr) +
            "<br><b>Recipient/Donor Serology</b><br><br><table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n<tr><td align=center bgcolor=#dbdbdb>TEST</td>" +
            "<td align=center nowrap bgcolor=#dbdbdb>DONOR</td>" +
            "<td align=center nowrap bgcolor=#dbdbdb>RECIPIENT<br>AT TIME OF TX</td>" +
            "<td align=center nowrap bgcolor=#dbdbdb>RECIPIENT<br>MOST RECENT</td></tr>\n");

            sql = new SqlCommand("SELECT SerologyCode" +
            " FROM IDSerologyCode" +
            " ORDER BY SerologySeq", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                Response.Write("<tr bgcolor=" + bgColor + "><td align=center bgcolor=#dbdbdb>" + rs["SerologyCode"] + "</td>");
                
                sql1 = new SqlCommand("SELECT DISTINCT dbo.Transplants.PatientID, dbo.Transplants.TxDate, dbo.TxLClinical.LCadaverUNOSID, dbo.TxLClinical.LHBcAbV, dbo.TxLClinical.LHCV, "+
                " dbo.TxLClinical.LHIV, dbo.TxLClinical.LHBsAgV, dbo.TxLClinical.LCMV, dbo.TxLClinical.LRPR, dbo.TxLClinical.LHBsAbV, dbo.TxLClinical.LEBV "+
                " FROM dbo.Transplants " +
                " INNER JOIN dbo.TxLClinical ON dbo.Transplants.TxID = dbo.TxLClinical.TxID" +
                " WHERE PatientID = " + patientId +
                " ORDER BY TxDate desc", conn_max1);
                rs1 = sql1.ExecuteReader();
                while (rs1.Read()) Response.Write("<td>" + rs1["TxDate"] + "</td><td>" + rs1["TxDate"] + "</td>");
                rs1.Close();
                Response.Write("</tr>\n");
            	if (bgColor == oddColor) bgColor = evnColor;
            	else bgColor = oddColor;
            }
            rs.Close();
            conn_max.Close();
            conn_max1.Close();
            Response.Write("</table></body></html>");
        }
    }
}