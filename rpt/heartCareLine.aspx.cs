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
    public partial class heartCareLine : System.Web.UI.Page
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
            "<p style='font:11pt Arial;color:purple'><b>Heart Care Line</b></p>\n"+
            "<TABLE BORDER=0 CELLPADDING=2 CELLSPACING=2 style='font:10pt Arial'>\n"+
            "<tr bgcolor=#E0FFFF><form target=report action=heartCareLineSumry.aspx?rptType=qtr method=post>\n"+
            "<td><b>Quarterly Summary</td><td width=15></td><td><input type=submit value=View></td></form></tr>\n"+
            "<tr><form target=report action=heartCareLineProv.aspx?rptType=qtr method=post>"+
            "<td><b>Quarterly Provider Referrals (top 100) for "+
            "<select name=refType><option value=>(all referral types)</option>\n"+
            "<option>Inpatient DT VAD\n"+
            "<option>Outpatient DT VAD\n"+
            "<option>Inpatient Tx Eval\n"+
            "<option>Outpatient Tx Eval\n"+
            "<option>Post Tx Transfer\n"+
            "</select></td><td width=15></td><td><input type=submit value=View></td></form></tr>\n"+
            "<tr bgcolor=#E0FFFF><form target=report action=heartCareLineProv.aspx?rptType=qtr method=post>"+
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
            Response.Write("</select><select name=refType><option value=>(all referral types)</option>\n"+
            "<option>Inpatient DT VAD\n"+
            "<option>Outpatient DT VAD\n"+
            "<option>Inpatient Tx Eval\n"+
            "<option>Outpatient Tx Eval\n"+
            "<option>Post Tx Transfer\n"+
            "</select></td><td width=15></td><td><input type=submit value=View></td></form></tr>\n"+
            "<tr><form target=report action=heartCareLineSumry.aspx?rptType=cy method=post>\n"+
            "<td><b>Calendar Year Summary for <select name=refYear>");
            dt=DateTime.Now;
            for (int yr = dt.Year; yr > 2009; yr--)
            {
                Response.Write("<option value="+yr+">"+yr);
                dt = dt.AddYears(-1);
            }
            Response.Write("</select></td><td width=15></td><td><input type=submit value=View></td></form></tr>\n"+
            "<tr bgcolor=#E0FFFF><form target=report action=heartCareLineSumry.aspx?rptType=fy method=post>\n"+
            "<td><b>Current FY Summary</td><td width=15></td><td><input type=submit value=View></td></form></tr>\n"+
            "<tr><form target=report action=heartCareLineProv.aspx?rptType=fy method=post>"+
            "<td><b>Current FY Provider Referrals (top 100) for <select name=refType><option value=>(all referral types)</option>\n"+
            "<option>Inpatient DT VAD\n"+
            "<option>Outpatient DT VAD\n"+
            "<option>Inpatient Tx Eval\n"+
            "<option>Outpatient Tx Eval\n"+
            "<option>Post Tx Transfer\n"+
            "</select></td><td width=15></td><td><input type=submit value=View></td></form></tr>\n"+
            "</TABLE></BODY></HTML>");
        }
    }
}