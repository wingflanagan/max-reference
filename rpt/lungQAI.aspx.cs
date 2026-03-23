using System;
using System.Collections;
using System.Configuration;
using System.Data;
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
    public partial class lungQAI : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            DateTime nowDt=DateTime.Now,firstDayMth = Convert.ToDateTime(nowDt.Month+"/1/"+nowDt.Year);
            String lastBegYr=function.trimTime("1/1/"+nowDt.AddYears(-1).Year),lastEndYr=function.trimTime("12/31/"+nowDt.AddYears(-1).Year),max1Url=(String)Session["max1Url"];
            Response.Write("<html><body bgcolor=white style='font:8pt Arial'><head><title>Lung QAI Reports</title></head>"+
            "<table width=700 border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>"+
            "<tr><td colspan=3 align=center><font size=+1><b>Lung QAI Reports<hr size=1></td></tr>"+
            "<tr><form target=report action="+max1Url+"vbs/lung/reports/ImmunosupReviewTime.asp method=post>"+
            "<td><b>Immunosup Review Time</td><td>Review Date:<input type=text name=begDt value='" + lastBegYr + "' size=9 onBlur=\"validate_date(this,'Review Begin Date')\" maxlength=10> to "+
            "<input type=text name=endDt value='" + function.trimTime(nowDt.ToString()) + "' size=9 onBlur=\"validate_date(this,'Review End Date')\" maxlength=10></td>"+
            "<td><input type=submit value=View></td></form></tr>"+
            "<tr><td colspan=3><hr size=1></td></tr>"+
            "<tr><form target=report action=lungCdcHighRisk.aspx method=post>"+
            "<td><b>CDC High Risk</td><td>Tx Date:<input type=text name=begDt value='" + lastBegYr + "' size=9 onBlur=\"validate_date(this,'Tx Begin Date')\" maxlength=10> to "+
            "<input type=text name=endDt value='" + function.trimTime(nowDt.ToString()) + "' size=9 onBlur=\"validate_date(this,'Tx End Date')\" maxlength=10></td>"+
            "<td><input type=submit value=View></td></form></tr>"+
            "<tr><td colspan=3><hr size=1></td></tr>"+
            "<tr><form target=report action=lungCmvMonitor.aspx method=post>"+
            "<td><b>CMV Monitor</td><td>Tx Date:<input type=text name=begDt value='" + lastBegYr + "' size=9 onBlur=\"validate_date(this,'Tx Begin Date')\" maxlength=10> to "+
            "<input type=text name=endDt value='" + function.trimTime(nowDt.ToString()) + "' size=9 onBlur=\"validate_date(this,'Tx End Date')\" maxlength=10></td>"+
            "<td><input type=submit value=View></td></form></tr>"+
            "<tr><td colspan=3><hr size=1></td></tr>"+
            "<tr><form target=report action="+max1Url+"vbs/lung/reports/TxDeaths.asp method=post>"+
            "<td><b>Deaths</td><td>Death Date:<input type=text name=begDt value='" + function.trimTime(firstDayMth.AddMonths(-3).ToString()) + "' size=9 onBlur=\"validate_date(this,'Death Begin Date')\" maxlength=10> to "+
            "<input type=text name=endDt value='" + function.trimTime(firstDayMth.AddDays(-1).ToString()) + "' size=9 onBlur=\"validate_date(this,'Death End Date')\" maxlength=10></td>"+
            "<td><input type=submit value=View></td></form></tr>"+
            "<tr><td colspan=3><hr size=1></td></tr>"+
            "<tr><form target=report action="+max1Url+"vbs/lung/reports/preTxDeaths.asp method=pre>"+
            "<td><b>Pre-Tx Deaths</td><td>Death Date:<input type=text name=begDt value='" + function.trimTime(firstDayMth.AddMonths(-3).ToString()) + "' size=9 onBlur=\"validate_date(this,'Death Begin Date')\" maxlength=10> to "+
            "<input type=text name=endDt value='" + function.trimTime(firstDayMth.AddDays(-1).ToString()) + "' size=9 onBlur=\"validate_date(this,'Death End Date')\" maxlength=10></td>"+
            "<td><input type=submit value=View></td></form></tr>"+
            "<tr><td colspan=3><hr size=1></td></tr>"+
            "<tr><form target=report action="+max1Url+"vbs/lung/reports/postTxDeaths.asp method=post>"+
            "<td><b>Post-Tx Deaths</td><td>Death Date:<input type=text name=begDt value='" + function.trimTime(firstDayMth.AddMonths(-3).ToString()) + "' size=9 onBlur=\"validate_date(this,'Death Begin Date')\" maxlength=10> to "+
            "<input type=text name=endDt value='" + function.trimTime(firstDayMth.AddDays(-1).ToString()) + "' size=9 onBlur=\"validate_date(this,'Death End Date')\" maxlength=10></td>"+
            "<td><input type=submit value=View></td></form></tr>"+
            "<tr><td colspan=3><hr size=1></td></tr>"+
            "<tr><form target=report action="+max1Url+"vbs/lung/reports/listReadmits.asp?sortBy=Name method=post>"+
            "<td><b>Post-Tx Readmits</td><td>Within:<input type=text name=days value=30 size=1 maxlength=3>days"+
            "&nbsp;&nbsp;&nbsp;&nbsp;Tx Date:<input type=text name=begDt value='" + lastBegYr + "' size=9 onBlur=\"validate_date(this,'Tx Begin Date')\" maxlength=10> to "+
            "<input type=text name=endDt value='" + lastEndYr + "' size=9 onBlur=\"validate_date(this,'Tx End Date')\" maxlength=10></td>"+
            "<td><input type=submit value=View></td></form></tr>"+
            "<tr><td colspan=3><hr size=1></td></tr>"+
            "<tr><form target=report action="+max1Url+"vbs/lung/reports/postTxLungCancer.asp method=post>"+
            "<td><b>Post-Tx Lung Cancer Screening</td><td>Tx Date:<input type=text name=begDt size=9 onBlur=\"validate_date(this,'Tx Begin Date')\" maxlength=10> to "+
            "<input type=text name=endDt size=9 onBlur=\"validate_date(this,'Tx End Date')\" maxlength=10></td>"+
            "<td><input type=submit value=View></td></form></tr>"+
            "<tr><td colspan=3><hr size=1></td></tr>"+
            "</table></body></html>");
        }
    }
}
