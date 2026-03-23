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
    public partial class recReqs : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request["ex"] == "1") Response.ContentType = "application/vnd.ms-excel";
            String sqld="",sqlr,sqls="",PSSPCID,reqBegDt="",reqEndDt="",ordBy,oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            String conn_maxStr=(String)Session["conn_max"],userId=(String)Session["user_id"],userJob=function.GetEmployeeInfo("Job",userId,"lung",conn_maxStr);
            int done,patientId,reqId;
            SqlCommand sql,sql1;
            SqlDataReader rs=null,rs1=null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            if (Request["PSSPCID"] == null)
            {
                sql = new SqlCommand("SELECT recReqPSSPCID FROM UserConfig WHERE UserLogin = '"+userId+"'",conn_max);
                rs = sql.ExecuteReader();
                rs.Read();
                PSSPCID = rs[0].ToString();
                rs.Close();
            }
            else
            {
                PSSPCID = Request["PSSPCID"]; 
                sql = new SqlCommand("UPDATE UserConfig SET recReqPSSPCID = '" + PSSPCID + "' WHERE UserLogin = '"+userId+"'",conn_max);
                sql.ExecuteNonQuery();
            }
            if (PSSPCID.Length > 0) sqld = " AND PSSPCID = '" + PSSPCID + "'";
            
            if (Request["reqBegDt"] != null && Request["reqBegDt"].Length > 0)
            {
                reqBegDt = Request["reqBegDt"];
                reqEndDt = Request["reqEndDt"];
                sqld = sqld + " AND r.ReqDt between '" + reqBegDt + " 00:00:00' and '" + reqEndDt + " 23:59:59'";
            }
            if (Request["done"] == null) done = 0;
            else done = Convert.ToInt32(Request["done"]);
            if (Request["ordBy"] == null) ordBy = "ReqDt,PatientName,isnull(replace(left(DocType,5),'Other',DocTypeOth),DocType),isnull(replace(left(DocSrc,5),'Other',DocSrcOth),DocSrc),UpdDt desc";
            else ordBy = Request["ordBy"];
            
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>Records Requests</title></head>\n");
            if (Request["ex"] != "1") Response.Write("<br><a target=_blank href=\"recReqs.aspx?ex=1&done="+done+"&ordBy="+ordBy+"\"><font size=1 color=blue>Export to Excel</font></a>\n");
            Response.Write("<form action=recReqs.aspx method=post>\n" +
            "<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td width=175><font size=3><b>Records Requests</td>" +
            "<td bgcolor=lightblue>Requested <input style='font:10pt Arial' type=text name=reqBegDt size=8 onBlur=\"validate_date(this,'Start Date')\" value=" + reqBegDt + "> " +
            "to <input style='font:10pt Arial' type=text name=reqEndDt size=8 onBlur=\"validate_date(this,'End Date')\" value=" + reqEndDt + ">&nbsp;&nbsp;" +
            "PSS/PC <select name=PSSPCID><option value=></option>\n");
            sql = new SqlCommand("SELECT EmployeeLogin,EmployLName FROM LungEmployees WHERE Prefixe in ('PSS','PCC') AND Inactive = 0 ORDER BY EmployLName,EmployFName", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                Response.Write("<option value='" + rs[0] + "'");
                if (PSSPCID == (String)rs[0]) Response.Write(" Selected");
                Response.Write(">" + rs[1] + "</option>");
            }
            rs.Close();
            Response.Write("<option value=PRE-TX");
            if (PSSPCID == "PRE-TX") Response.Write(" Selected");
            Response.Write(">PRE-TX</option><option value=POST-TX");
            if (PSSPCID == "POST-TX") Response.Write(" Selected");
            Response.Write(">POST-TX</option></select>&nbsp;&nbsp;Status <select name=done><option value=0>Active<option value=1");
            if (done == 1) Response.Write(" selected");
            Response.Write(">Done</select>&nbsp;&nbsp;<input type=submit value=Submit></td>" +
            "<td width=150 align=right><input type=button value=Print onclick='window.print();'></input></td></tr></table></form>\n" +
            "<form action=\"recReqs.aspx?update=1&done="+done+"&ordBy="+ordBy+"\" method=post>\n");
            if (userJob == "Nurse")
            {
                Response.Write("<input type=submit value=Save>");
                if (Request["update"] == "1") Response.Write(" <font color=purple><b>Save Successful!</b></font>");
            }
            Response.Write("<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr bgcolor=lightyellow>" +
            "<td align=center><b>STAT</td>" +
            "<td align=center><b>Name</td>" +
            "<td align=center><b>MRN</td>" +
            "<td align=center><b><a href=\"recReqs.aspx?done="+done+"&ordBy=ReqDt,PatientName,isnull(replace(left(DocType,5),'Other',DocTypeOth),DocType),isnull(replace(left(DocSrc,5),'Other',DocSrcOth),DocSrc),UpdDt desc\"><font color=purple>Requested</a></td>" +
            "<td align=center><b><a href=\"recReqs.aspx?done="+done+"&ordBy=isnull(replace(left(DocType,5),'Other',DocTypeOth),DocType),isnull(replace(left(DocSrc,5),'Other',DocSrcOth),DocSrc),ReqDt,PatientName,UpdDt desc\"><font color=purple>Type</a></td>" +
            "<td align=center><b><a href=\"recReqs.aspx?done="+done+"&ordBy=isnull(replace(left(DocSrc,5),'Other',DocSrcOth),DocSrc),isnull(replace(left(DocType,5),'Other',DocTypeOth),DocType),ReqDt,PatientName,UpdDt desc\"><font color=purple>Source</a></td>" +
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
            
            sqlr = "SELECT r.*,MRN='U'+Replace(d.HospitalNum,'-',''),PatientName=d.LastName+', '+d.FirstName+' '+d.MiddleName" +
            " FROM RecReqs r,PatientDemographic d" +
            " WHERE r.PatientID = d.PatientID" +
            " AND r.Done = " + done + sqld +
            " ORDER BY " + ordBy;
            if (Request["update"] == "1")
            {
                sql = new SqlCommand(sqlr,conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    reqId = (int)rs["ReqID"];
                    if (Request["purge"+reqId] == "on") sqls = "DELETE FROM RecReqs";
                    else
                    {
                        sqls = "UPDATE RecReqs SET PSSReqDt = " + function.sqlDt(Request["PSSReqDt"+reqId]) +
                        ",RecDt = " + function.sqlDt(Request["recDt"+reqId]) +
                        ",Comment = '" + function.sqlStr(Request["comment"+reqId]) + "'";
                        if (Request["stat"+reqId] == "on") sqls = sqls + ",stat = 1";
                        else sqls = sqls + ",stat = 0";
                        if (Request["unavail"+reqId] == "on") sqls = sqls + ",Unavail = 1";
                        else sqls = sqls + ",Unavail = 0";
                        if (Request["done"+reqId] == "on") sqls = sqls + ",Done = 1";
                        else sqls = sqls + ",Done = 0";
                    }
                    sql1 = new SqlCommand(sqls + " WHERE PatientID = " + rs["PatientID"] + " AND ReqID = " + reqId,conn_max1);
                    sql1.ExecuteNonQuery();
                }
                rs.Close();
            }
            sql = new SqlCommand(sqlr,conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                reqId = (int)rs["ReqID"];
                patientId = (int)rs["PatientID"];
                Response.Write("<tr bgcolor=" + bgColor + " valign=top>" +
                "<td align=center><input type=checkbox name=stat" + reqId);
                if ((bool)rs["stat"]) Response.Write(" checked");
                Response.Write("></td>" +
                "<td align=center>" + rs["PatientName"] + "</td>" +
                "<td align=center><a target=_blank href=default.aspx?tab=docs&page=lung/docs.aspx&ID=" + patientId + "&MRN=" + rs["MRN"] + ">" + rs["MRN"] + "</a></td>" +
                "<td align=center>" + function.trim12AM(rs["ReqDt"].ToString()) + "<br><font size=-2>" + rs["AddBy"] + "</td><td>");
                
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
                Response.Write("&nbsp;</td><td><input type=text name=PSSReqDt" + reqId + " size=9 onBlur=\"validate_date(this,'PSS Request Date')\" maxlength=10 value=" + function.trim12AM(rs["PSSReqDt"].ToString()) + "></td>" +
                "<td><input type=text name=recDt" + reqId + " size=9 onBlur=\"validate_date(this,'Received Date')\" maxlength=10 value=" + function.trim12AM(rs["RecDt"].ToString()) + "></td>" +
                "<td><textarea style='font:8pt Arial' rows=3 cols=50 name=comment" + reqId + ">" + rs["Comment"].ToString() + "</textarea></td><td nowrap align=center>");
                if (userJob == "Nurse")
                {
                    Response.Write("<a href='recReqMsg.aspx?ID=" + patientId + "&reqId=" + reqId + "'>Send Comment</a><br>" +
                    "<a href=\"docUpload.aspx?refUpload=1&ID=" + patientId + "&docId=&DocDt=" + function.trim12AM(rs["ReqDt"].ToString()) + "&DocType=" + rs["DocType"].ToString() + "&DocTypeOth=" + rs["DocTypeOth"].ToString()  + "&DocSrc=" + rs["DocSrc"].ToString() + "&DocSrcOth=" + rs["DocSrcOth"].ToString() + "&reqId=" + reqId + "\">Upload Doc</a>");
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
