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
    public partial class picDownload : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = (String)Session["conn_max"];
            conn_max.Open();
            
            SqlCommand sql = new SqlCommand("SELECT PicImage FROM Pictures" +
            " WHERE PatientID = " + Request["ID"] +
            " AND PicSeq = " + Request["PicSeq"], conn_max);
            byte[] buffer = (byte[])sql.ExecuteScalar();
            conn_max.Close();
            Response.ContentType = "image/jpeg";
            Response.AddHeader("content-length", buffer.Length.ToString());
            Response.AddHeader("content-disposition", "inline; filename=PIC."+Request["ID"]+"_"+Request["PicSeq"]);
            Response.BinaryWrite(buffer);
        }
    }
}