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
    public partial class noteView : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String MRN = Request["MRN"], sv_doc_seq = Request["sv_doc_seq"], docType = "", contentType = "";
            SqlConnection conn_ofx = new SqlConnection();
            conn_ofx.ConnectionString = (String)Session["conn_ofx"];
            conn_ofx.Open();
            SqlCommand sql = new SqlCommand("SELECT DocType FROM notes_blob WHERE MRN = '" + MRN + "' And sv_doc_seq = " + sv_doc_seq, conn_ofx);
            SqlDataReader rs = sql.ExecuteReader();
            if (rs.Read())
            {
                docType = rs.GetString(0);
                if (docType == "pdf") contentType = "application/pdf";
                else contentType = "text/html";
            }
            else
            {
                Response.Write("<H3>Note Not Found!</H3>");
                Response.End();
            }
            rs.Close();
            sql = new SqlCommand("SELECT NoteBlob FROM notes_blob WHERE MRN = '" + MRN + "' And sv_doc_seq = " + sv_doc_seq, conn_ofx);
            byte[] buffer = (byte[])sql.ExecuteScalar();
            conn_ofx.Close();
            Response.ContentType = contentType;
            Response.AddHeader("content-length", buffer.Length.ToString());
            Response.AddHeader("content-disposition", "inline; filename=ORCAFlex." + docType);
            Response.BinaryWrite(buffer);
        }
    }
}