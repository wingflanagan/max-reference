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
    public partial class docs : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String patientId=Request["ID"],ordBy,sqlr="",oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            String conn_maxStr=(String)Session["conn_max"],userJob=function.GetEmployeeInfo("Job",(String)Session["user_id"],"lung",conn_maxStr);
            DateTime minDt=DateTime.Now,maxDt=DateTime.Now;
            SqlCommand sql,sql1;
            SqlDataReader rs=null,rs1=null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX Documents</title></head>\n" + function.GetPatHdr(patientId,conn_maxStr) +
            "<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n<tr valign=baseline><td><b>Documents</td><td width=25></td>");
            if (userJob == "Nurse") Response.Write("<td><form action='docUpload.aspx?ID=" + patientId + "&docId=' method=post><input type=submit value='Add Document'></form></td>");
            Response.Write("</tr></table>\n" +
            "<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr bgcolor=lightyellow>" +
            "<td align=center><b><a href=\"docs.aspx?ID="+patientId+"&ordBy=DocDt desc,isnull(replace(left(DocType,5),'Other',DocTypeOth),DocType),isnull(replace(left(DocSrc,5),'Other',DocSrcOth),DocSrc),UpdDt desc\"><font color=purple>Date</a></td>" +
            "<td align=center><b><a href=\"docs.aspx?ID="+patientId+"&ordBy=isnull(replace(left(DocType,5),'Other',DocTypeOth),DocType),isnull(replace(left(DocSrc,5),'Other',DocSrcOth),DocSrc),DocDt desc,UpdDt desc\"><font color=purple>Type</a></td>" +
            "<td align=center><b><a href=\"docs.aspx?ID="+patientId+"&ordBy=isnull(replace(left(DocSrc,5),'Other',DocSrcOth),DocSrc),isnull(replace(left(DocType,5),'Other',DocTypeOth),DocType),DocDt desc,UpdDt desc\"><font color=purple>Source</a></td>" +
            "<td align=center><b>Request</td>" +
            "<td align=center><b>Action</td></tr>\n");
            if (Request["reqId"] != null) sqlr = " AND ReqId = " + Request["reqId"];
            if (Request["ordBy"] == null) ordBy = "DocDt desc,isnull(replace(left(DocType,5),'Other',DocTypeOth),DocType),isnull(replace(left(DocSrc,5),'Other',DocSrcOth),DocSrc),UpdDt desc";
            else ordBy = Request["ordBy"];
            
            sql = new SqlCommand("SELECT * FROM Docs WHERE PatientID = " + patientId + sqlr + " ORDER BY " + ordBy, conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                Response.Write("<tr bgcolor=" + bgColor + " valign=top><td>" + function.trim12AM(rs["DocDt"].ToString()) + "</td>" +
                "<td nowrap><a href=docDownload.aspx?ID=" + patientId + "&docId=" + rs["DocID"] + " target=doc>");
                if (rs["DocType"].ToString() == "Other") Response.Write(rs["DocTypeOth"].ToString());
                else Response.Write(rs["DocType"].ToString());
                Response.Write("</a></td><td nowrap>");
                if (rs["DocSrc"].ToString() == "Other") Response.Write(rs["DocSrcOth"].ToString());
                else Response.Write(rs["DocSrc"].ToString());
                
                sql1 = new SqlCommand("SELECT * FROM RecReqs WHERE PatientID = " + patientId + " AND ReqID = " + rs["ReqID"], conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read()) Response.Write("</td><td nowrap><a href='recReqUpd.aspx?ID=" + patientId + "&reqId=" + rs["ReqID"] + "'>" + function.trim12AM(rs1["ReqDt"].ToString()) + " by " + rs1["addBy"] + "</a></td><td align=center>");
                else Response.Write("</td><td>&nbsp;</td><td align=center>");
                rs1.Close();
                if (userJob == "Nurse")
                {
                    Response.Write("<a href='recRecNotify.aspx?ID=" + patientId + "&docId=" + rs["DocID"] + "'>Notif</a>&nbsp;&nbsp;" +
                    "<a href='docUpload.aspx?ID=" + patientId + "&docId=" + rs["DocID"] + "'><font color=purple>Amend</a>");
                }
                Response.Write("</td></tr>");
            	if (bgColor == oddColor) bgColor = evnColor;
            	else bgColor = oddColor;
            }
            rs.Close();
            conn_max.Close();
            conn_max1.Close();
            Response.Write("</table></body></html>");
        }
    }
}
