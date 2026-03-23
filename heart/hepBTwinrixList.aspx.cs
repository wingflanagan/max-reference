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

namespace TxEpic.max.heart
{
    public partial class hepBTwinrixList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Write("<HTML><BODY BGCOLOR=WHITE style='font:11pt Arial'><b>Hep B Twinrix Lists<br>" +
            "<TABLE BORDER=0 CELLPADDING=2 CELLSPACING=0 width=600 style='font:10pt Arial'>"+
            "<tr><td colspan=2><hr></td></tr>"+
            "<tr valign=baseline><form target=report action='hepBTwinrix.aspx?process=1&Type=Pre1&Status=Incomplete&HbsAb=All&sortBy=inj2Dt,inj3Dt,Name' method=post>" +
            "<td><b>Pre-Tx:</b> Active - Heart List, Status 7, Workup in Progress, Congenital/Workup in Progress</td>"+
            "<td><input type=submit value=View></form></td></tr>"+
            "<tr><td colspan=2><hr></td></tr>"+
            "<tr valign=baseline><form target=report action='hepBTwinrix.aspx?process=1&Type=Pre2&Status=Incomplete&HbsAb=All&sortBy=inj2Dt,inj3Dt,Name' method=post>" +
            "<td><b>Pre-Tx:</b> Destination Therapy, Destination Therapy/Workup in Progress</td>"+
            "<td><input type=submit value=View></form></td></tr>"+
            "<tr><td colspan=2><hr></td></tr>"+
            "<tr valign=baseline><form target=report action='hepBTwinrix.aspx?process=1&Type=Pre3&Status=Incomplete&HbsAb=All&sortBy=inj2Dt,inj3Dt,Name' method=post>" +
            "<td><b>Pre-Tx:</b> Workup on Hold</td>"+
            "<td><input type=submit value=View></form></td></tr>"+
            "<tr><td colspan=2><hr></td></tr>"+
            "<tr valign=baseline><form target=report action='hepBTwinrix.aspx?process=1&Type=Post&Status=Incomplete&HbsAb=All&sortBy=inj2Dt,inj3Dt,Name' method=post>"+
            "<td><b>Post-Tx</b></td>"+
            "<td><input type=submit value=View></form></td></tr>"+
            "<tr><td colspan=2><hr></td></tr>"+
            "</TABLE></BODY></HTML>");
        }
    }
}