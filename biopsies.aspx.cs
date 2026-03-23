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
    public partial class biopsies : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request["process"] == "1")
            {
            	Response.Write("<script language=javascript>\n" +
            	"function doProcess(){\nlocation.replace('biopsies.aspx?action=" + Request["action"] + "&biopsyBegDt=" + Request["biopsyBegDt"] + "&biopsyEndDt=" + Request["biopsyEndDt"] + "&MRN=" + Request["MRN"] + "&ID=" + Request["ID"] + "&app=" + Request["app"] + "');\n}\n" +
            	"</script>\n" +
            	"<body onLoad='javascript:doProcess();return false'>\n" +
            	"<p align=center><font face=arial size=2><b>Please wait...</b></font><br><br>\n" +
            	"<img src=wait.gif></p>\n" +
            	"</body>");
            	return;
            }
            String patientId=Request["ID"],MRN=Request["MRN"],app=Request["app"],biopsyBegDt="",biopsyEndDt="",biopsyCode="",oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            String user_id=(String)Session["user_id"],conn_maxStr=(String)Session["conn_max"],user_job=function.GetEmployeeInfo("Job",user_id,app,conn_maxStr);
            DateTime minDt=DateTime.Now,maxDt=DateTime.Now;
            int cols=1;
            SqlCommand sql,sql1,sql2;
            SqlDataReader rs=null,rs1=null,rs2=null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            SqlConnection conn_max2 = new SqlConnection();
            conn_max2.ConnectionString = conn_maxStr;
            conn_max2.Open();

            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX Biopsies</title></head>\n" + function.GetPatTxHdr(patientId,"",app,conn_maxStr));
            
            // get min & max biopsy dates
            sql = new SqlCommand("SELECT isnull(min(BiopsyDt),getdate()),isnull(max(BiopsyDt),getdate()) FROM " + app + "Biopsies WHERE PatientID = '" + patientId + "'", conn_max);
            rs = sql.ExecuteReader();
            if (rs.Read())
            {
                minDt = (DateTime)rs[0];
                maxDt = (DateTime)rs[1];
            }
            rs.Close();
            biopsyBegDt = minDt.ToString();
            biopsyEndDt = maxDt.ToString();
            
            if (Request["action"] == "FromTo")
            {
                biopsyBegDt = Request["biopsyBegDt"].Trim();
                biopsyEndDt = Request["biopsyEndDt"].Trim();
            }
            biopsyBegDt = function.trimTime(biopsyBegDt);
            biopsyEndDt = function.trimTime(biopsyEndDt);
            
            // display biopsy hdr
            Response.Write("<br><table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=top>" +
            "<td><form action=biopsies.aspx?process=1&action=FromTo&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + " method=post name=biopsyDt>" +
            "<b>Biopsies from <input type=text name=biopsyBegDt size=8 onBlur=\"validate_date(this,'Start Date')\" value=" + biopsyBegDt + "> " +
            "to <input type=text name=biopsyEndDt size=8 onBlur=\"validate_date(this,'End Date')\" value=" + biopsyEndDt + "> " +
            "<input type=submit value=Submit>&nbsp;&nbsp;&nbsp;" +
            "</form></td>");
            
            if (user_job == "Nurse") Response.Write("<td align=right><form action=biopsyUpd.aspx?ID=" + patientId +"&MRN=" + MRN + "&act=Add&biopsyDt=&app=" + app + " method=post name=biopsyUpd><input type=submit value='Add Biopsy'></form></td>");
            
            Response.Write("</tr></table>\n<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n<tr><td align=center bgcolor=#dbdbdb>Date</td>");
            
            // display biopsy dates
            sql = new SqlCommand("SELECT DISTINCT BiopsyDt FROM " + app + "Biopsies" +
            " WHERE PatientID = " + patientId +
            " AND BiopsyDt between '" + biopsyBegDt + " 00:00:00' and '" + biopsyEndDt + " 23:59:59'" +
            " ORDER BY BiopsyDt desc", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                Response.Write("<td align=center nowrap>" + function.trim12AM(rs["BiopsyDt"].ToString()) + "</td>");
                ++cols;
            }
            rs.Close();
            Response.Write("</tr>\n");
            
            // display biopsies
            sql = new SqlCommand("SELECT BiopsyCode" +
            " FROM " + app + "BiopsyCode" +
            " ORDER BY BiopsySeq", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                biopsyCode = (String)rs["BiopsyCode"];
                Response.Write("<tr bgcolor=" + bgColor + "><td align=center bgcolor=#dbdbdb>" + biopsyCode + "</td>");
                
                sql1 = new SqlCommand("SELECT DISTINCT BiopsyDt FROM " + app + "Biopsies" +
                " WHERE PatientID = " + patientId +
                " AND BiopsyDt between '" + biopsyBegDt + " 00:00:00' and '" + biopsyEndDt + " 23:59:59'" +
                " ORDER BY BiopsyDt desc", conn_max1);
                rs1 = sql1.ExecuteReader();
                while (rs1.Read())
                {
                    sql2 = new SqlCommand("SELECT BiopsyValue FROM " + app + "Biopsies" +
                    " WHERE PatientID = " + patientId +
                    " AND BiopsyDt = '" + rs1["BiopsyDt"] + "'" +
                    " AND BiopsyCode = '" + biopsyCode + "'", conn_max2);
                    rs2 = sql2.ExecuteReader();
                    if (rs2.Read())
                    {                    
                        if (biopsyCode != "Entered By")
                            Response.Write("<td>" + rs2["BiopsyValue"] + "</td>");
                        else
                        {
                            Response.Write("<td align=center>" + rs2["BiopsyValue"]);
                            if (user_job == "Nurse") Response.Write("<br><a href='biopsyUpd.aspx?ID=" + patientId +"&MRN=" + MRN + "&act=Change&biopsyDt=" + rs1["BiopsyDt"] + "&app=" + app + "'>Change</a>");                        
                            Response.Write("</td>");
                        }
                    }
                    else Response.Write("<td>&nbsp</td>");
                    rs2.Close();
                }
                rs1.Close();
                Response.Write("</tr>\n");
            	if (bgColor == oddColor) bgColor = evnColor;
            	else bgColor = oddColor;
            }
            rs.Close();
            conn_max.Close();
            conn_max1.Close();
            conn_max2.Close();
            Response.Write("</table></body></html>");
        }
    }
}