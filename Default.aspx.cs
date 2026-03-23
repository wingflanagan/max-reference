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
    public partial class _Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Cache.SetCacheability(System.Web.HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            String tab = Request["tab"],page = Request["page"];
            Session["MRN"] = null;
            int cols=165;
            if (Request.Browser.Browser == "Firefox") cols = 146;
            else if (Request.Browser.Browser == "Chrome" || Request.Browser.Browser == "AppleMAC-Safari") cols = 179;
            
            if (tab == null)
            {
                tab = "home";
                page = "splash.aspx";
                Response.Write("<HTML><HEAD><TITLE>MAX</TITLE></HEAD>\n" +
                "<meta http-equiv='PRAGMA' content='NO-CACHE'/>\n" +
                "<meta http-equiv='EXPIRES' content='-1'/>\n" +
                "<FRAMESET ROWS='67,*' FRAMEBORDER=NO FRAMESPACING=0>\n" +
                "<FRAME SRC=top.aspx NAME=top_frame SCROLLING=NO NORESIZE>\n" +
                "<FRAMESET COLS='"+cols+",*' FRAMEBORDER=NO FRAMESPACING=0>\n" +
                "<FRAME SRC=menu.aspx?tab=" + tab + "&page=" + page + " TARGET=parent NAME=menu_frame>\n" +
                "<FRAME SRC='" + page + "?app=MAX' TARGET=_parent NAME=mindscapeFrame>\n" +
                "</FRAMESET></FRAMESET></HTML>");
            }
            else
            {
                if (Request["MRN"] != null)
                {
                    Session["MRN"] = Request["MRN"].Replace("-","");
                    page = page + "_MRN=" + Session["MRN"];
                }
                if (Request["ID"] != null)
                {
                    Session["ID"] = Request["ID"];
                    page = page + "|ID=" + Session["ID"];
                }
                if (Request["IPID"] != null)
                {
                    Session["IPID"] = Request["IPID"];
                    Session["VID"] = null;
                    page = page + "|IPID=" + Session["IPID"];
                }
                else if (Request["VID"] != null)
                {
                    Session["VID"] = Request["VID"];
                    Session["IPID"] = null;
                    page = page + "|VID=" + Session["VID"];
                }
                if (Request["RID"] != null)
                {
                    Session["RID"] = Request["RID"];
                    page = page + "|RID=" + Session["RID"];
                }
                if (Request["HBVID"] != null)
                {
                    Session["HBVID"] = Request["HBVID"];
                    page = page + "|HBVID=" + Session["HBVID"];
                }
                if (Request["Referral"] != null)
                {
                    Session["Referral"] = Request["Referral"];
                    page = page + "|Referral=" + Session["Referral"];
                }
                else if (Request["ID"] != null)
                {
                    SqlConnection conn_max = new SqlConnection();
                    conn_max.ConnectionString = (String)Session["conn_max"];
                    conn_max.Open();
                    SqlCommand sql = new SqlCommand("SELECT a.ReferralID" +
                    " FROM Workup a" +
                    " WHERE a.PatientID = " + Request["ID"] +
                    " AND a.Status != 'Inactive'" +
                    " AND EXISTS (SELECT b.PatientID,count(*)" +
                    " FROM Workup b" +
                    " WHERE b.PatientID = a.PatientID" +
                    " AND b.Status != 'Inactive'" +
                    " GROUP BY b.PatientID" +
                    " HAVING count(*) = 1)",conn_max);
                    SqlDataReader rs = sql.ExecuteReader();
                    if (rs.Read())
                    {
                        Session["Referral"] = rs[0].ToString();
                        page = page + "|Referral=" + Session["Referral"];
                    }
                    rs.Close();
                    conn_max.Close();
                }
                if (Request["Tx"] != null)
                {
                    Session["Tx"] = Request["Tx"];
                    page = page + "|Tx=" + Session["Tx"];
                }
                if (Request["Donor"] != null)
                {
                    if (Request["Donor"] == "1") Session["Donor"] = "1";
                    else
                    {
                        Session["IPID"] = null;
                        Session["VID"] = null;
                        Session["HBVID"] = null;
                        Session["Referral"] = null;
                        Session["Tx"] = null;
                        Session["sTab"] = null;
                        if (Request["Donor"] == "Y") Session["Donor"] = "1";
                        else Session["Donor"] = null;
                    }
                }
                if (Request["app"] != null) page = page + "|app=" + Request["app"];
                if (Request["list"] != null) page = page + "|list=" + Request["list"];
                if (tab == "hosp" || tab == "fup" || tab == "htn" || tab == "renal" || tab == "ckd") Session["sTab"] = tab;
                
                Response.Write("<HTML><HEAD><TITLE>MAX</TITLE></HEAD>\n" +
                "<meta http-equiv='PRAGMA' content='NO-CACHE'/>\n" +
                "<meta http-equiv='EXPIRES' content='-1'/>\n" +
                "<FRAMESET ROWS='67,*' FRAMEBORDER=NO FRAMESPACING=0>\n" +
                "<FRAME SRC=top.aspx NAME=top_frame SCROLLING=NO NORESIZE>\n" +
                "<FRAMESET COLS='"+cols+",*' FRAMEBORDER=NO FRAMESPACING=0>\n" +
                "<FRAME SRC=menu.aspx?tab=" + tab + "&page=" + page + " TARGET=parent NAME=menu_frame>\n" +
                "<FRAME SRC=process.aspx?tab=" + tab + "&page=" + page + " TARGET=_parent NAME=mindscapeFrame>\n" +
                "</FRAMESET></FRAMESET></HTML>");
            }
            function.LogAccess((String)Session["user_id"],"kpl",page,(String)Session["ID"],(String)Session["MRN"],(String)Session["conn_max"]);
        }
    }
}