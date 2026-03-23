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
    public partial class careLine : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {            
            DateTime dt=DateTime.Now;
            SqlCommand sql;
            SqlDataReader rs = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = (String)Session["conn_max"];
            conn_max.Open();
            Response.Write("<HTML><head><title>MAX Care Line Reports</title></head><BODY BGCOLOR=WHITE>\n"+
            "<p style='font:12pt Arial;color:purple'><b>Kidney Care Line<hr width=475 align=left>\n"+
            "<TABLE BORDER=0 CELLPADDING=2 CELLSPACING=2 style='font:10pt Arial'>\n"+
            "<tr><form target=report action=careLineSumry.aspx?organ=Kidney&wuTable=WorkupKP&rptType=qtr method=post>\n"+
            "<td><b>Quarterly CY Summary</td><td width=15></td><td><input type=submit value=View></td></form></tr>\n"+
            "<tr><form target=report action=careLineProv.aspx?organ=Kidney&rptType=qtr method=post>"+
            "<td><b>Quarterly Provider Referrals (top 100)</td><td width=15></td><td><input type=submit value=View></td></form></tr>\n"+
            "<tr><form target=report action=careLineProv.aspx?organ=Kidney&rptType=qtr method=post>"+
            "<td><b>Quarterly Provider Referrals from <select name=state>");
            
            sql = new SqlCommand("SELECT * FROM state ORDER BY stateAbbrev", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read()) Response.Write("<option value="+rs["stateAbbrev"]+"|"+rs["stateName"]+">"+rs["stateAbbrev"]);
            rs.Close();
            Response.Write("</select> starting <select name=refYear>");
            for (int yr = dt.Year; yr > 2009; yr--)
            {
                Response.Write("<option value="+yr+">"+yr);
                dt = dt.AddYears(-1);
            }
            rs.Close();
            Response.Write("</select></td><td width=15></td><td><input type=submit value=View></td></form></tr>\n"+
            "<tr><form target=report action=careLineSumry.aspx?organ=Kidney&wuTable=WorkupKP&rptType=cy method=post>\n"+
            "<td><b>Calendar Year Summary for <select name=refYear>");
            dt=DateTime.Now;
            for (int yr = dt.Year; yr > 2009; yr--)
            {
                Response.Write("<option value="+yr+">"+yr);
                dt = dt.AddYears(-1);
            }
            Response.Write("</select></td><td width=15></td><td><input type=submit value=View></td></form></tr>\n"+
            "<tr><form target=report action=careLineSumry.aspx?organ=Kidney&wuTable=WorkupKP&rptType=fy method=post>\n"+
            "<td><b>Current FY Summary</td><td width=15></td><td><input type=submit value=View></td></form></tr>\n"+
            "<tr><form target=report action=careLineProv.aspx?organ=Kidney&rptType=fy method=post>"+
            "<td><b>Current FY Provider Referrals (top 100)</td><td width=15></td><td><input type=submit value=View></td></form></tr>\n"+
            "</TABLE><hr width=475 align=left></p>\n"+
            "<p style='font:12pt Arial;color:purple'><b>Liver Care Line<hr width=475 align=left>\n"+
            "<TABLE BORDER=0 CELLPADDING=2 CELLSPACING=2 style='font:10pt Arial'>\n"+
            "<tr><form target=report action=careLineSumry.aspx?organ=Liver&wuTable=WorkupL&rptType=qtr method=post>\n"+
            "<td><b>Quarterly CY Summary</td><td width=15></td><td><input type=submit value=View></td></form></tr>\n"+
            "<tr><form target=report action=careLineProv.aspx?organ=Liver&rptType=qtr method=post>"+
            "<td><b>Quarterly Provider Referrals (top 100)</td><td width=15></td><td><input type=submit value=View></td></form></tr>\n"+
            "<tr><form target=report action=careLineProv.aspx?organ=Liver&rptType=qtr method=post>"+
            "<td><b>Quarterly Provider Referrals from <select name=state>");
            
            rs = sql.ExecuteReader();
            while (rs.Read()) Response.Write("<option value="+rs["stateAbbrev"]+"|"+rs["stateName"]+">"+rs["stateAbbrev"]);
            rs.Close();
         
            Response.Write("</select> starting <select name=refYear>");
            dt = DateTime.Now;
            for (int yr = dt.Year; yr > 2009; yr--)
            {
                Response.Write("<option value="+yr+">"+yr);
                dt = dt.AddYears(-1);
            }
            Response.Write("</select></td><td width=15></td><td><input type=submit value=View></td></form></tr>\n"+
            "<tr><form target=report action=careLineProv.aspx?organ=Liver&rptType=qtr method=post>"+
            "<input type=hidden name=tumor value=1>\n"+
            "<td><b>Quarterly Provider Referrals to Liver Tumor starting <select name=refYear>");
            dt = DateTime.Now;
            for (int yr = dt.Year; yr > 2009; yr--)
            {
                Response.Write("<option value="+yr+">"+yr);
                dt = dt.AddYears(-1);
            }
            Response.Write("</select></td><td width=15></td><td><input type=submit value=View></td></form></tr>\n"+
            "<tr><form target=report action=careLineSumry.aspx?organ=Liver&wuTable=WorkupL&rptType=cy method=post>\n"+
            "<td><b>Calendar Year Summary for <select name=refYear>");
            dt=DateTime.Now;
            for (int yr = dt.Year; yr > 2009; yr--)
            {
                Response.Write("<option value="+yr+">"+yr);
                dt = dt.AddYears(-1);
            }
            Response.Write("</select></td><td width=15></td><td><input type=submit value=View></td></form></tr>\n"+
            "<tr><form target=report action=careLineSumry.aspx?organ=Liver&wuTable=WorkupL&rptType=fy method=post>\n"+
            "<td><b>Current FY Summary</td><td width=15></td><td><input type=submit value=View></td></form></tr>\n"+
            "<tr><form target=report action=careLineProv.aspx?organ=Liver&rptType=fy method=post>"+
            "<td><b>Current FY Provider Referrals (top 100)</td><td width=15></td><td><input type=submit value=View></td></form></tr>\n"+
            "<tr><form target=report action=SRTRProjectRpt.aspx?organ=Liver&wuTable=WorkupL&rptType=qtr method=post>\n" +
            "<td><b>SRTR Projections Data</td><td width=15></td><td><input type=submit value=View></td></form></tr>\n" +
            //"<tr><form target=report action=LKPQADashRpt.aspx?organ=Liver&wuTable=WorkupL&rptType=qtr method=post>\n" +
            //"<td><b>QA Dashboard - Quarterly</td><td width=15></td><td><input type=submit value=View></td></form></tr>\n" +
            "</TABLE><hr width=475 align=left></p>\n" +

            "<p style='font:12pt Arial;color:purple'><b>Intestine Care Line<hr width=475 align=left>\n" +
            "<TABLE BORDER=0 CELLPADDING=2 CELLSPACING=2 style='font:10pt Arial'>\n" +
            "<tr><form target=report action=careLineSumry.aspx?organ=Intestine&wuTable=max_adm.WorkupI&rptType=qtr method=post>\n" +
            "<td><b>Quarterly CY Summary</td><td width=15></td><td><input type=submit value=View></td></form></tr>\n" +
            "<tr><form target=report action=careLineProv.aspx?organ=Intestine&rptType=qtr method=post>" +
            "<td><b>Quarterly Provider Referrals (top 100)</td><td width=15></td><td><input type=submit value=View></td></form></tr>\n" +
            "<tr><form target=report action=careLineProv.aspx?organ=Intestine&rptType=qtr method=post>" +
            "<td><b>Quarterly Provider Referrals from <select name=state>");

            rs = sql.ExecuteReader();
            while (rs.Read()) Response.Write("<option value=" + rs["stateAbbrev"] + "|" + rs["stateName"] + ">" + rs["stateAbbrev"]);
            rs.Close();
            conn_max.Close();
            Response.Write("</select> starting <select name=refYear>");
            dt = DateTime.Now;
            for (int yr = dt.Year; yr > 2009; yr--)
            {
                Response.Write("<option value=" + yr + ">" + yr);
                dt = dt.AddYears(-1);
            }
            Response.Write("</select></td><td width=15></td><td><input type=submit value=View></td></form></tr>\n" +
            
            "<tr><form target=report action=careLineSumry.aspx?organ=Intestine&wuTable=max_adm.WorkupI&rptType=cy method=post>\n" +
            "<td><b>Calendar Year Summary for <select name=refYear>");
            dt = DateTime.Now;
            for (int yr = dt.Year; yr > 2009; yr--)
            {
                Response.Write("<option value=" + yr + ">" + yr);
                dt = dt.AddYears(-1);
            }
            Response.Write("</select></td><td width=15></td><td><input type=submit value=View></td></form></tr>\n" +
            "<tr><form target=report action=careLineSumry.aspx?organ=Intestine&wuTable=max_adm.WorkupI&rptType=fy method=post>\n" +
            "<td><b>Current FY Summary</td><td width=15></td><td><input type=submit value=View></td></form></tr>\n" +
            "<tr><form target=report action=careLineProv.aspx?organ=Intestine&rptType=fy method=post>" +
            "<td><b>Current FY Provider Referrals (top 100)</td><td width=15></td><td><input type=submit value=View></td></form></tr>\n" +
           
            "</TABLE><hr width=475 align=left></p>\n" +



            "</BODY></HTML>");
        }
    }
}