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
    public partial class splash : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String app = Request["app"];
            Response.Write("<link rel=stylesheet type=text/css href=max.css/>"+
            "<html><body><head runat=server><title>"+app+"</title>"+
            "<meta http-equiv=PRAGMA content=NO-CACHE/>"+
            "<meta http-equiv=EXPIRES content=-1/>"+
            "</head><center><b><font face='Times New Roman' size=10 color=purple><i>"+app+"</i><p><font size=5>");
            
            if (app == "MAX") Response.Write("Organ Transplant Information System");
            else if (app == "MAX Heart") Response.Write("Heart Transplant Information System");            
            else if (app == "MAX Lung") Response.Write("Lung Transplant Information System");            
            else if (app == "MAX VCA") Response.Write("Vascularized Composite Allografts Information System");            
            else if (app == "OHANA") Response.Write("Online Head and Neck Access Information System");            
            else if (app == "Cardiac Surgery") Response.Write("Information System");            
            
            Response.Write("</font></font></p></b><font color=purple>Authorized Personnel Only<br>"+
            "&#169 <script>document.write((new Date()).getFullYear());</script> University of Washington.  All rights reserved.</font><p/>");            
            if (Request.Browser.Browser == "InternetExplorer" && Environment.OSVersion.Version.Major == 6.1)
            {
                Response.Write("<FONT COLOR=RED>Internet Explorer browser may not work properly with "+app+".<br>Please use Google Chrome browser instead.</FONT><br><br>");
            }
            //Response.Write("<FONT face=Arial size=3 COLOR=RED>"+app+" down from 8:30pm to 10:00pm this evening for database maintenance.</FONT>");
            Response.Write("<FONT face=Arial size=3 COLOR=RED>"+app+" read only and static since 3/26/21, due to the ");
            //Response.Write("<FONT face=Arial size=3 COLOR=RED>On Friday 3/26 11pm, "+app+" will be read only and static, due to the ");
            if (app.Substring(0,3) == "MAX") Response.Write("Epic Phoenix implementation.");
            else Response.Write("D1 implementation.  Access Epic for current info.");
            //else Response.Write("D1 implementation.");
            Response.Write("</FONT></center></body></html>");
        }
    }
}