using System;
using System.Collections;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;

namespace TxEpic.max
{
    public partial class process : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Cache.SetCacheability(System.Web.HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            String tab = Request["tab"],page = Request["page"].Replace("_", "?");
            if (page.Substring(0,4) == "vbs/") page = (String)Session["max1Url"] + page;
            Response.Write("<meta http-equiv='PRAGMA' content='NO-CACHE'/>\n" +
            "<meta http-equiv='EXPIRES' content='-1'/>\n" +
            "<script language=javascript>\n" +
            "function doProcess() {\n" +
            "location.replace('" + page.Replace("|", "&") + "');\n" +
            "}\n" +
            "</script>\n" +
            "<body onLoad='javascript:doProcess();return false'>\n" +
            "<p align=center><font face=arial size=2><b>Please wait...</b></font><br><br>\n" +
            "<img src=wait.gif></p>\n" +
            "</body>");
        }
    }
}