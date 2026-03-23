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
    public partial class heartWaitList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String conn_maxStr=(String)Session["conn_max"];
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            Context.Response.Clear();
            Context.Response.Cache.SetCacheability(HttpCacheability.Private);
            if (Request["ex"] == null) Context.Response.ContentType = "text/HTML";
            else Context.Response.ContentType = "application/vnd.ms-excel";
            Context.Response.Write(function.heartWaitList(Request["sortBy"],0,Convert.ToSingle(Request["donorWt"]),Convert.ToSingle(Request["donorHt"]),(String)Session["conn_mindU"],(String)Session["conn_mindH"],conn_max,conn_max1));
            Context.Response.End();
            conn_max.Close();
            conn_max1.Close();
        }
    }
}