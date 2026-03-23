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
    public partial class clinicalEvents : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String patientId=Request["ID"],pComp="",htm,conn_maxStr=(String)Session["conn_max"],userId=(String)Session["user_id"],userJob=function.GetEmployeeInfo("Job",userId,"lung",conn_maxStr);
            SqlCommand sql;
            SqlDataReader rs=null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            if (Request["btnSubmit"] == "Save")
            {
                sql = new SqlCommand("UPDATE PatientDemographic SET" +
                " ceReviewDt = '" + Request["ceReviewDt"] + "'," +
                " ceReviewBy = '" + userId + "'" +
                " WHERE PatientID = " + patientId,conn_max);
                sql.ExecuteNonQuery();
            }
            sql = new SqlCommand("SELECT ceReviewBy,ceReviewDt FROM PatientDemographic WHERE PatientID = " + patientId,conn_max);
            rs = sql.ExecuteReader();
            rs.Read();
            Response.Write("<html><body bgcolor=white><head><title>Clinical Events</title></head>\n" + function.GetPatHdr(patientId,conn_maxStr) +
            "<table width=635 border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n<tr valign=baseline><td width=33%><b>Clinical Events</td><td>");
            if (userJob == "Nurse") Response.Write("<form action='clinicalEventUpd.aspx?ID=" + patientId + "&eventId=' method=post><input type=submit value='Add Event'></form>");
            Response.Write("</td><td align=right><form action=clinicalEvents.aspx?ID=" + patientId + " method=post>" +
            "Review Date <input type=text name=ceReviewDt size=9 onBlur=\"validate_date(this,'Review Date')\" maxlength=10 value=" + function.trim12AM(rs["ceReviewDt"].ToString()) + ">");
            if (userJob == "Nurse") Response.Write("<input type=submit name=btnSubmit value=Save>");
            if (rs["ceReviewBy"].ToString().Length > 0) Response.Write(" by " + rs["ceReviewBy"]);
            rs.Close();
            Response.Write("</form></td></tr></table>\n");
            sql = new SqlCommand("SELECT * FROM LungClinicalEvent" +
            " WHERE PatientID = " + patientId +
            " ORDER BY Complication,EventDt desc", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                if ((String)rs["Complication"] != pComp)
                {
                    Response.Write("</table><br><table border=1 cellpadding=2 cellspacing=0 style='font:9pt Arial'>\n" +
                    "<tr bgcolor=lightyellow><td colspan=3 align=center><b>" + rs["Complication"] + "</td></tr>\n" +
                    "<tr><td align=center><b>Date</td>" +
                    "<td align=center><b>Type</td>" +
                    "<td align=center><b>Treatment</td></tr>\n");
                }
                Response.Write("<tr valign=top><td><a href='clinicalEventUpd.aspx?ID=" + patientId + "&eventId=" + rs["EventID"] + "'><font color=purple>" + function.trim12AM(rs["EventDt"].ToString()) + "</a></td><td nowrap>");
                if (rs["Type"].ToString() == "Other") Response.Write(rs["TypeOther"].ToString());
                else Response.Write(rs["Type"].ToString());
                htm = "";
                if ((bool)rs["Biopsies"]) htm = htm + ", Biopsies";
                if ((bool)rs["Steroids"]) htm = htm + ", Pulse Steroids";
                if ((bool)rs["ATG"]) htm = htm + ", ATG";
                if ((bool)rs["Rituxan"]) htm = htm + ", Rituxan";
                if ((bool)rs["IVIG"]) htm = htm + ", IVIG";
                if ((bool)rs["Plasmapheresis"]) htm = htm + ", Plasmapheresis";
                if ((bool)rs["Velcade"]) htm = htm + ", Velcade";
                if (htm.Length > 0) htm = htm.Substring(2) + "<br>";
                Response.Write("</td><td>" + htm + rs["Treatment"].ToString().Replace("\n","<br>") + "&nbsp;</td></tr>\n");
            	pComp = (String)rs["Complication"];
            }
            rs.Close();
            conn_max.Close();
            Response.Write("</table></body></html>");
        }
    }
}