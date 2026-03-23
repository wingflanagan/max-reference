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
    public partial class recReqUpd : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String patientId=Request["ID"],reqId=Request["reqId"],reqDt="",docType="",docTypeOth="",docSrc="",docSrcOth="",sqlt,PSSPCID="",begDt="",endDt="",PSSReqDt="",recDt="",comment="";
            String stat,conn_maxStr=(String)Session["conn_max"],userId=(String)Session["user_id"];
            bool docTypeFound=false,statb=false;
            DateTime updDt=DateTime.Now;
            SqlConnection conn_max;
            SqlCommand sql;
            SqlDataReader rs=null;
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            
            if (Request["processForm"] == "1")
            {
                if (Request["reqDt"].Length == 0)
                {
                    Response.Write("<p><font color=red><b>Must enter a Request Date.");
                    return;                
                }               
                else if (Request["docType"].Length == 0)
                {
                    Response.Write("<p><font color=red><b>Must enter a Type.");
                    return;                
                }
                if (Request["stat"] == "on") stat = "1";
                else stat = "0";
                if (reqId.Length == 0)
                {
                    sql = new SqlCommand("INSERT INTO RecReqs (PatientID,ReqDt,DocType,DocTypeOth,DocSrc,DocSrcOth,PSSPCID,BegDt,EndDt,PSSReqDt,RecDt,Comment,updBy,updDt,addBy,stat)" +
                    "VALUES (" + patientId + ",'" + Request["reqDt"] + "','" + Request["docType"] + "','" + Request["docTypeOth"] + "','" + Request["docSrc"] + "','" +
                    Request["docSrcOth"] + "','" + Request["PSSPCID"] + "'," + function.sqlDt(Request["begDt"]) + "," + function.sqlDt(Request["endDt"]) + "," +
                    function.sqlDt(Request["PSSReqDt"]) + "," + function.sqlDt(Request["recDt"]) + ",'" + function.sqlStr(Request["comment"]) + "','" + userId + "','" + updDt + "','" + userId + "'," + stat + ")", conn_max);
                    sql.ExecuteNonQuery();
                }
                else
                {
                    sql = new SqlCommand("UPDATE RecReqs SET " +
                    " ReqDt = '" + Request["reqDt"] + "'," +
                    " DocType = '" + Request["docType"] + "'," +
                    " DocTypeOth = '" + Request["docTypeOth"] + "'," +
                    " DocSrc = '" + Request["docSrc"] + "'," +
                    " DocSrcOth = '" + Request["docSrcOth"] + "'," +
                    " PSSPCID = '" + Request["PSSPCID"] + "'," +
                    " BegDt = " + function.sqlDt(Request["begDt"]) + "," +
                    " EndDt = " + function.sqlDt(Request["endDt"]) + "," +
                    " PSSReqDt = " + function.sqlDt(Request["PSSReqDt"]) + "," +
                    " RecDt = " + function.sqlDt(Request["recDt"]) + "," +
                    " Comment = '" + function.sqlStr(Request["comment"]) + "'," +
                    " updBy = '" + userId + "'," +
                    " updDt = '" + updDt + "'," +
                    " stat = " + stat +
                    " WHERE PatientID = " + patientId +
                    " AND ReqID = " + reqId, conn_max);
                    sql.ExecuteNonQuery();
                }
                Response.Redirect("patRecReqs.aspx?ID="+patientId);
            }
            if (reqId.Length > 0)
            {
                sql = new SqlCommand("SELECT * FROM RecReqs WHERE PatientID = " + patientId + " AND ReqID = " + reqId, conn_max);
                rs = sql.ExecuteReader();
                rs.Read();
                reqDt = function.trim12AM(rs["ReqDt"].ToString());
                docType = (String)rs["DocType"];
                docTypeOth = (String)rs["DocTypeOth"];
                docSrc = (String)rs["DocSrc"];
                docSrcOth = (String)rs["DocSrcOth"];
                PSSPCID = (String)rs["PSSPCID"];
                begDt = function.trim12AM(rs["BegDt"].ToString());
                endDt = function.trim12AM(rs["EndDt"].ToString());
                PSSReqDt = function.trim12AM(rs["PSSReqDt"].ToString());
                recDt = function.trim12AM(rs["RecDt"].ToString());
                comment = (String)rs["Comment"];
                statb = (bool)rs["stat"];
                rs.Close();
            }
            else reqDt = function.trimTime(updDt.ToString());
            
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX Communication</title></head>\n" + function.GetPatHdr(patientId,conn_maxStr) +
            "<form action=recReqUpd.aspx?processForm=1&ID="+patientId+"&reqId="+reqId+" METHOD=post>\n" +
            "<table border=0 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr><td align=right><b>Request Date:</td><td><input type=text name=reqDt size=9 onBlur=\"validate_date(this,'Document Date')\" maxlength=10 value=" + reqDt + "></td></tr>\n" +
            "<tr valign=top><td align=right><b>Type:</td><td><select name=docType onchange=\"DropDownChanged(this.value,'docTypeOth')\">\n" +
            "<option></option>\n");
            sql = new SqlCommand("SELECT t.TxDate" +
            " FROM PatientDemographic d," +
            " WorkupLung w," +
            " LungTransplants t" +
            " WHERE d.PatientID = " + patientId +
            " AND d.PatientID = w.PatientID" +
            " AND w.ReferralDate = (SELECT max(w1.ReferralDate) FROM WorkupLung w1 WHERE w.PatientID = w1.PatientID)" +
            " AND w.PatientID = t.PatientID" +
            " AND w.ReferralID = t.ReferralID", conn_max);
            rs = sql.ExecuteReader();
            if (rs.Read()) sqlt = "SELECT * FROM DocType ORDER BY Replace(DocType,'Other','zzOther')";
            else sqlt = "SELECT * FROM LungStudy ORDER BY Replace(Study,'Other','zzOther')";
            rs.Close();
            sql = new SqlCommand(sqlt, conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                Response.Write("<option value='" + rs[0] + "'");
                if (docType == (String)rs[0])
                {
                    Response.Write(" Selected");
                    docTypeFound = true;
                }
                Response.Write(">" + rs[0] + "</option>");
            }
            rs.Close();
            if (docType.Length > 0 && !docTypeFound) Response.Write("<option value='" + docType + "' selected>" + docType + "</option>\n");
            Response.Write("</select><br>\n" +
            "<input type=text name=docTypeOth id=docTypeOth maxlength=50 size=25 value='" + docTypeOth + "'");
            if (docType != "Other") Response.Write(" style=display:none");
            Response.Write("></td></tr>\n" +
            "<tr><td align=right><b>STAT:</td><td><input type=checkbox name=stat");
            if (statb) Response.Write(" checked");
            Response.Write("></td></tr>\n" +
            "<tr valign=top><td align=right><b>Source:</td><td><select name=docSrc onchange=\"DropDownChanged(this.value,'docSrcOth')\">\n" +
            "<option></option>\n");
            sql = new SqlCommand("SELECT * FROM DocSrc ORDER BY Replace(DocSrc,'Other','zzOther')", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                Response.Write("<option value='" + rs[0] + "'");
                if (docSrc == (String)rs[0]) Response.Write(" Selected");
                Response.Write(">" + rs[0] + "</option>");
            }
            rs.Close();
            Response.Write("</select><br>\n" +
            "<input type=text name=docSrcOth id=docSrcOth maxlength=50 size=20 value='" + docSrcOth + "'");
            if (docSrc != "Other") Response.Write(" style=display:none");            
            Response.Write("></td></tr>\n" +
            "<tr valign=top><td align=right><b>PSS/PC:</td><td><select name=PSSPCID><option></option>\n");
            sql = new SqlCommand("SELECT EmployeeLogin,EmployLName FROM LungEmployees WHERE Prefixe in ('PSS','PCC') AND Inactive = 0 ORDER BY EmployLName,EmployFName", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                Response.Write("<option value='" + rs[0] + "'");
                if (PSSPCID == (String)rs[0]) Response.Write(" Selected");
                Response.Write(">" + rs[1] + "</option>");
            }
            rs.Close();
            conn_max.Close();
            Response.Write("<option value=PRE-TX");
            if (PSSPCID == "PRE-TX") Response.Write(" Selected");
            Response.Write(">PRE-TX</option><option value=POST-TX");
            if (PSSPCID == "POST-TX") Response.Write(" Selected");
            Response.Write(">POST-TX</option></select></td></tr>\n" +
            "<tr><td align=right><b>Date Range:</td><td><input type=text name=begDt size=9 onBlur=\"validate_date(this,'Begin Date')\" maxlength=10 value=" + begDt + "> to " +
            "<input type=text name=endDt size=9 onBlur=\"validate_date(this,'End Date')\" maxlength=10 value=" + endDt + "></td></tr>\n" +
            "<tr><td align=right><b>PSS Request Date:</td><td><input type=text name=PSSReqDt size=9 onBlur=\"validate_date(this,'PSS Request Date')\" maxlength=10 value=" + PSSReqDt + "></td></tr>\n" +
            "<tr><td align=right><b>Received Date:</td><td><input type=text name=recDt size=9 onBlur=\"validate_date(this,'Received Date')\" maxlength=10 value=" + recDt + "></td></tr>\n" +
            "<tr valign=top><td align=right><b>Comments:</td><td><textarea style='font:10pt Arial' rows=3 cols=50 name=comment>" + comment + "</textarea></td></tr>\n" +
            "</table><input type=Submit value=Save></form></body></html>");
        }
    }
}
