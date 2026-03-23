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

namespace TxEpic.max
{
    public partial class top : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String MRN = (String)Session["MRN"],unitCd,sp5="&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n"+
            "<html><body><head><title>MAX</title></head>\n" +
            "<img src=uwmed-logo.gif border=0 style='margin-left:3px;margin-top:5px;margin-bottom:2px'>\n" +
            "<table class=menuTop><tr><td>&nbsp;&nbsp;MAX <font color=orange size=1>(read only and static)</td>" +
            "<td align=center nowrap>");
            if (MRN != null)
            {
                Response.Write(function.GetPatName((String)Session["ID"],(String)Session["conn_max"])+"&nbsp;&nbsp;&nbsp;"+
                "<A HREF=https://epiccarelinksso.medical.washington.edu/Epiccarelink/common/epic_check.asp?mode=HEADERSSO&SA=20&mrn="+MRN+" TARGET=_blank><FONT COLOR=WHITE><u>"+MRN+"</u></FONT></A>&nbsp;&nbsp;&nbsp;");
                unitCd = function.GetPatUnit(MRN,(String)Session["conn_mindU"]);
                if (unitCd.Length > 0) Response.Write("<FONT COLOR=YELLOW>Current Inpatient "+unitCd);
            }
            Response.Write("</td><td align=right>" +
            "<a class=menuTop target=_top href=default.aspx>home</a>"+sp5+
            "<a class=menuTop target=mindscapeFrame href="+Session["max1Url"]+"/vbs/RNBreakCalendar.asp>RN break calendar</a>"+sp5+
            "<a class=menuTop target=mindscapeFrame href="+Session["max1Url"]+"/vbs/physicians.asp>physicians</a>"+sp5+
            "<a class=menuTop target=mindscapeFrame href=" + Session["max1Url"] + "/vbs/careCenters.asp>care centers</a>" + sp5 +
            "<a class=menuTop target=mindscapeFrame href=" + Session["max1Url"] + "/vbs/profile.html>links</a>" + sp5 +
            "<a class=menuTop href='mailto:mpeccoud@uw.edu;arich@uw.edu'>get help</a>"+sp5+
            "<a class=menuTop href=logoff.htm target=_top>logoff</a>"+sp5+
            "</td></tr>\n" +
            "</table></body></html>\n");
        }
    }
}