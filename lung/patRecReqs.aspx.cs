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
    public partial class patRecReqs : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String patientId=Request["ID"],ordBy,sqls,sqlu="",oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            String conn_maxStr=(String)Session["conn_max"],userJob=function.GetEmployeeInfo("Job",(String)Session["user_id"],"lung",conn_maxStr);
            int done,reqId;
            SqlCommand sql,sql1;
            SqlDataReader rs=null,rs1=null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>Records Requests</title></head>\n" + function.GetPatHdr(patientId,conn_maxStr) +
            "<table width=635 border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td width=33%><b>Records Requests</td>");
            if (userJob == "Nurse") Response.Write("<td><form action='recReqUpd.aspx?ID=" + patientId + "&reqId=' method=post><input type=submit value='Add Request'></form></td>");
            if (Request["done"] == null) done = 0;
            else done = Convert.ToInt32(Request["done"]);
            if (Request["ordBy"] == null) ordBy = "ReqDt,isnull(replace(left(DocType,5),'Other',DocTypeOth),DocType),isnull(replace(left(DocSrc,5),'Other',DocSrcOth),DocSrc),UpdDt desc";
            else ordBy = Request["ordBy"];
            
            Response.Write("<td align=right><input type=button value=");
            if (done == 0) Response.Write("'Display Dones' OnClick=\"location.href='patRecReqs.aspx?ID="+patientId+"&done=1'\">");
            else Response.Write("'Display Not Dones' OnClick=\"location.href='patRecReqs.aspx?ID="+patientId+"&done=0'\">");
            
            Response.Write("</td></tr></table>\n" +
            "<form action=\"patRecReqs.aspx?update=1&ID="+patientId+"&done="+done+"&ordBy="+ordBy+"\" method=post>\n" +
            "<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr bgcolor=lightyellow>" +
            "<td align=center><b><a href=\"patRecReqs.aspx?ID="+patientId+"&ordBy=ReqDt,isnull(replace(left(DocType,5),'Other',DocTypeOth),DocType),isnull(replace(left(DocSrc,5),'Other',DocSrcOth),DocSrc),UpdDt desc\"><font color=purple>Requested</a></td>" +
            "<td align=center><b><a href=\"patRecReqs.aspx?ID="+patientId+"&ordBy=isnull(replace(left(DocType,5),'Other',DocTypeOth),DocType),isnull(replace(left(DocSrc,5),'Other',DocSrcOth),DocSrc),ReqDt,UpdDt desc\"><font color=purple>Type</a></td>" +
            "<td align=center><b><a href=\"patRecReqs.aspx?ID="+patientId+"&ordBy=isnull(replace(left(DocSrc,5),'Other',DocSrcOth),DocSrc),isnull(replace(left(DocType,5),'Other',DocTypeOth),DocType),ReqDt,UpdDt desc\"><font color=purple>Source</a></td>" +
            "<td align=center><b>PSS/PC</td>" +
            "<td align=center><b>Date Range</td>" +
            "<td align=center><b>PSS Request</td>" +
            "<td align=center><b>Received</td>" +
            "<td align=center><b>Comments</td>" +
            "<td align=center><b>Action</td>" +
            "<td align=center><b>Unavail</td>" +
            "<td align=center><b>Done</td>");
            if (done == 1) Response.Write("<td align=center><b>Purge</td>");
            Response.Write("</tr>\n");
            sqls = "SELECT * FROM RecReqs WHERE PatientID = " + patientId + " AND Done = " + done + " ORDER BY " + ordBy;
            
            if (Request["update"] == "1")
            {
                sql = new SqlCommand(sqls,conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    reqId = (int)rs["ReqID"];
                    if (Request["purge"+reqId] == "on")
                        sqlu = "DELETE FROM RecReqs";
                    else
                    {
                        sqlu = "UPDATE RecReqs SET" +
                        " PSSReqDt = " + function.sqlDt(Request["PSSReqDt"+reqId]) +
                        ",RecDt = " + function.sqlDt(Request["recDt"+reqId]);
                        if (Request["unavail"+reqId] == "on") sqlu = sqlu + ",Unavail = 1";
                        else sqlu = sqlu + ",Unavail = 0";
                        if (Request["done"+reqId] == "on") sqlu = sqlu + ",Done = 1";
                        else sqlu = sqlu + ",Done = 0";
                    }
                    sql1 = new SqlCommand(sqlu + " WHERE PatientID = " + patientId + " AND ReqID = " + reqId,conn_max1);
                    sql1.ExecuteNonQuery();
                }
                rs.Close();
            }
            sql = new SqlCommand(sqls,conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                reqId = (int)rs["ReqID"];
                Response.Write("<tr bgcolor=" + bgColor + " valign=top><td align=center>" + function.trim12AM(rs["ReqDt"].ToString()) + "<br><font size=-2>" + rs["AddBy"] + "</td><td>");
                
                sql1 = new SqlCommand("SELECT DocID FROM Docs WHERE PatientID = " + patientId + " AND ReqID = " + reqId,conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read()) Response.Write("<a href=docs.aspx?ID=" + patientId + "&reqId=" + reqId + " target=docs>");
                rs1.Close();
                if (rs["DocType"].ToString() == "Other") Response.Write(rs["DocTypeOth"].ToString());
                else Response.Write(rs["DocType"].ToString());
                Response.Write("</a></td><td>");
                if (rs["DocSrc"].ToString() == "Other") Response.Write(rs["DocSrcOth"].ToString());
                else Response.Write(rs["DocSrc"].ToString());
                Response.Write("</td><td align=center>" + rs["PSSPCID"] + "&nbsp;</td><td align=center>");
                if (rs["BegDt"].ToString().Length > 0)
                {
                    Response.Write(function.trim12AM(rs["BegDt"].ToString()));
                    if (rs["EndDt"].ToString().Length > 0) Response.Write(" to " + function.trim12AM(rs["EndDt"].ToString()));
                }
                Response.Write("&nbsp;</td><td align=center><input type=text name=PSSReqDt" + reqId + " size=9 onBlur=\"validate_date(this,'PSS Request Date')\" maxlength=10 value=" + function.trim12AM(rs["PSSReqDt"].ToString()) + "></td>" +
                "<td align=center><input type=text name=recDt" + reqId + " size=9 onBlur=\"validate_date(this,'Received Date')\" maxlength=10 value=" + function.trim12AM(rs["RecDt"].ToString()) + "></td>" +
                "<td>" + rs["Comment"].ToString().Replace("\n","<br>") + "&nbsp;</td><td nowrap align=center>");
                if (userJob == "Nurse")
                {
                    if (rs["RecDt"].ToString().Length == 0 && rs["PSSPCID"].ToString().Length > 0) Response.Write("<a href='recReqNotify.aspx?PSSPCID=" + rs["PSSPCID"] + "&ID=" + patientId + "&reqId=" + reqId + "'>Send Request Notif</a><br>");
                    Response.Write("<a href='recReqMsg.aspx?ID=" + patientId + "&reqId=" + reqId + "'>Send Comment</a><br>" +
                    "<a href=\"docUpload.aspx?refUpload=1&ID=" + patientId + "&docId=&DocDt=" + function.trim12AM(rs["ReqDt"].ToString()) + "&DocType=" + rs["DocType"].ToString() + "&DocTypeOth=" + rs["DocTypeOth"].ToString()  + "&DocSrc=" + rs["DocSrc"].ToString() + "&DocSrcOth=" + rs["DocSrcOth"].ToString() + "&reqId=" + reqId + "\">Upload Doc</a><br>" +
                    "<a href=recReqUpd.aspx?ID=" + patientId + "&reqId=" + reqId + ">Edit</a>");
                }
                Response.Write("</td><td align=center><input type=checkbox name=unavail" + reqId);
                if ((bool)rs["Unavail"]) Response.Write(" checked");
                Response.Write("></td><td align=center><input type=checkbox name=done" + reqId);
                if ((bool)rs["Done"]) Response.Write(" checked");
                Response.Write("></td>");
                if (done == 1) Response.Write("<td align=center><input type=checkbox name=purge" + reqId + "></td>");
                Response.Write("</tr>\n");
            	if (bgColor == oddColor) bgColor = evnColor;
            	else bgColor = oddColor;
            }
            rs.Close();
            conn_max.Close();
            conn_max1.Close();
            Response.Write("</table>");
            if (userJob == "Nurse") Response.Write("<input type=submit value=Save>");
            Response.Write("</form></body></html>");
        }
    }
}
