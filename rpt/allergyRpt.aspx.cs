using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.Odbc;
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
    public partial class allergyRpt : System.Web.UI.Page
    {
        protected String MRN, patientId;
        protected SqlConnection conn_amalga;
        protected OdbcConnection conn_mindU;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request["process"] == "1")
            {
                Response.Write("<script language=javascript>\n" +
                "function doProcess(){\nlocation.replace('heartMMRVZV.aspx?Status=" + Request["Status"] + "');\n}\n" +
                "</script>\n" +
                "<body onLoad='javascript:doProcess();return false'>\n" +
                "<p align=center><font face=arial size=2 color=purple><b>Please wait...</b></font><br><br>\n" +
                "<img src=/wait.gif></p>\n" +
                "</body>");
                return;
            }
            String conn_maxStr = (String)Session["conn_max"], userId = (String)Session["user_id"], maxUrl = "https://" + HttpContext.Current.Request.Url.Host.ToString();
            String maxSql, maxSql1, Status = Request["Status"], unit, oddColor = "#E0FFFF", bgColor = oddColor;

            SqlConnection conn_max;
            SqlCommand sql, sql1;
            SqlDataReader rs = null, rs1 = null;

            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            conn_amalga = new SqlConnection();
            conn_amalga.ConnectionString = "Server=" + System.Environment.GetEnvironmentVariable("AmalgaReportServer") + ";Database=uwEpicClarity;Trusted_Connection=True";
            conn_amalga.Open();
            conn_mindU = new OdbcConnection();
            conn_mindU.ConnectionString = (String)Session["conn_mindU"];
            conn_mindU.Open();

            Response.Write("<html><body bgcolor=white><head><title>Allergy Report</title></head>");


            Response.Write("<TABLE BORDER=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n" +
            "<TR><TD ALIGN=CENTER><B>Name</TD><TD ALIGN=CENTER><B>MRN</TD><TD ALIGN=CENTER><B>Status</TD><TD ALIGN=CENTER><B>Unit</TD></TR>\n");

            maxSql = "SELECT distinct TxDate,Name=d.LastName + ', ' + d.FirstName + ' ' + isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID" +
            " FROM max_adm.viewImlayAllergyIRB7746 d" +
            " ORDER BY TxDate ,LastName";

            sql = new SqlCommand(maxSql, conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                MRN = (String)rs["MRN"];
                patientId = rs["PatientID"].ToString();

                maxSql1 = "SELECT a.* " +
                    " FROM uwEpicClarity.dbo.IDENTITY_ID i (nolock), uwEpicClarity.dbo.ALLERGY a (nolock) " +
                    " WHERE i.IDENTITY_ID = '" + MRN + "'" +
                    " AND i.IDENTITY_TYPE_ID = 20" +
                    " AND i.PAT_ID = a.PAT_ID";
                sql1 = new SqlCommand(maxSql1, conn_amalga);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read()) unit = (String)rs1[0];
                else unit = "&nbsp;";
                rs1.Close();


                Response.Write("<TR VALIGN=TOP><TD>" + rs["Name"] + "</TD>" +
                "<TD>" + MRN + "</TD>" +
                "<TD>" + rs["TxDate"] + "</TD>" +
                "<TD>" + unit + "</TD>");

                Response.Write("</TR>\n");


            }
            rs.Close();
            Response.Write("</table>\n");

            Response.Write("</body></html>");
            conn_max.Close();
            conn_amalga.Close();
            conn_mindU.Close();
        }


    }
}