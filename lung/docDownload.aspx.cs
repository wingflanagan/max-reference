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

namespace TxEpic.max.lung
{
    public partial class docDownload : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String contentType;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = (String)Session["conn_max"];
            conn_max.Open();
            SqlCommand sql = new SqlCommand("SELECT contentType=isnull(contentType,'application/pdf')" +
            " FROM Docs" +
            " WHERE PatientID = " + Request["ID"] +
            " AND DocID = " + Request["DocID"], conn_max);
            SqlDataReader rs = sql.ExecuteReader();
            rs.Read();
            contentType = (String)rs[0];
            rs.Close();
            sql = new SqlCommand("SELECT DocImage FROM Docs" +
            " WHERE PatientID = " + Request["ID"] +
            " AND DocID = " + Request["DocID"], conn_max);
            byte[] buffer = (byte[])sql.ExecuteScalar();
            conn_max.Close();
            Response.ContentType = contentType;
            Response.AddHeader("content-length", buffer.Length.ToString());
            Response.AddHeader("content-disposition", "inline; filename=PIC."+Request["ID"]+"_"+Request["DocID"]);
            Response.BinaryWrite(buffer);
        }
    }
}
