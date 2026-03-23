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
    public partial class comList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String patientId=Request["ID"],MRN=Request["MRN"],app=Request["app"],comBegDt="",comEndDt="",ordBy="",msg,conn_maxStr=(String)Session["conn_max"],oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            String status,employeeId=function.GetEmployeeInfo("EmployeeId",(String)Session["user_id"],app,conn_maxStr),job=function.GetEmployeeInfo("Job",(String)Session["user_id"],app,conn_maxStr);
            DateTime minDt=DateTime.Now,maxDt=DateTime.Now;
            SqlCommand sql,sql1;
            SqlDataReader rs=null,rs1=null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            if (Request["process"] == "1")
            {
                if (Request["update"] == "1")
                {
            	    sql = new SqlCommand("UPDATE PatientDemographic" +
            	    " SET "+app+"PatientStatus = '" + Request["status"] + "'" +
            	    " WHERE PatientID = " + patientId,conn_max);
            	    sql.ExecuteNonQuery();
                }
            	Response.Write("<script language=javascript>\n" +
            	"function doProcess(){\nlocation.replace('comList.aspx?action=" + Request["action"] + "&ord=" + Request["ord"] + "&comBegDt=" + Request["comBegDt"] + "&comEndDt=" + Request["comEndDt"] + "&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + "');\n}\n" +
            	"</script>\n" +
            	"<body onLoad='javascript:doProcess();return false'>\n" +
            	"<p align=center><font face=arial size=2><b>Please wait...</b></font><br><br>\n" +
            	"<img src=wait.gif></p>\n" +
            	"</body>");
            	return;
            }
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX Communications</title></head>\n" + function.GetPatHdr(patientId,conn_maxStr));
            
            // get min & max communication dates
            sql = new SqlCommand("SELECT isnull(min(ComDate),getdate()),isnull(max(ComDate),getdate()) FROM qAllCommunications WHERE PatientID = '" + patientId + "'", conn_max);
            rs = sql.ExecuteReader();
            if (rs.Read())
            {
                minDt = (DateTime)rs[0];
                maxDt = (DateTime)rs[1];
            }
            rs.Close();
            comBegDt = minDt.ToString();
            comEndDt = maxDt.ToString();
            
            if (Request["action"] == "FromTo" || Request["action"] == "Order")
            {
                comBegDt = Request["comBegDt"].Trim();
                comEndDt = Request["comEndDt"].Trim();
                if (Request["action"] == "Order")
                {
                    if (Request["ord"] == "E") ordBy = "EmployLName,EmployFName,";              
                    else if (Request["ord"] == "T") ordBy = "Type,";
                }
            }
            comBegDt = function.trimTime(comBegDt);
            comEndDt = function.trimTime(comEndDt);
            
            // display communication hdr
            Response.Write("<form action=comList.aspx?process=1&update=1&action=FromTo&MRN=" + MRN + "&ID=" + patientId + "&app=" + app + " method=post name=ComDate>\n" +
            "<table border=0 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr><td><b>Patient Status <select name=status>");
            sql = new SqlCommand("SELECT "+app+"PatientStatus FROM PatientDemographic WHERE PatientID = " + patientId,conn_max);
            rs = sql.ExecuteReader();
            rs.Read();
            status = rs[0].ToString();
            rs.Close();
            sql = new SqlCommand("SELECT * FROM "+app+"PatientStatus ORDER BY Status",conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                Response.Write("<option");
                if (status == (String)rs[0]) Response.Write(" selected");
                Response.Write(">"+rs[0]+"</option>\n");
            }
            rs.Close();
            Response.Write("</select></td></tr><tr valign=top><td><b>Communications from <input type=text name=comBegDt size=8 onBlur=\"validate_date(this,'Start Date')\" value=" + comBegDt + "> " +
            "to <input type=text name=comEndDt size=8 onBlur=\"validate_date(this,'End Date')\" value=" + comEndDt + "></td>" +
            "<td><input type=submit value=Submit></td><td width=7></td><td>");
            if (employeeId.Length > 0) Response.Write("<input type=button value='Add Communication' OnClick=\"location.href='comUpd.aspx?ID=" + patientId +"&MRN=" + MRN + "&comId=&act=Add&app=" + app + "'\">");
            if (app != "vca")
            {
                Response.Write("</td><td width=15></td><td nowrap>");
                if (app == "heart") Response.Write("<input type=button value='Financial Clearance' OnClick=\"window.open('"+(String)Session["max1Url"]+"/vbs/heart/reports/emailFinClear.asp?ID=" + patientId + "')\"> ");
                else if (app == "lung")
                {
                    sql = new SqlCommand("SELECT * FROM LungWaiting wt" +
                    " WHERE wt.PatientID = " + patientId +
                    " AND wt.ReferralDate = (SELECT MAX(wu.ReferralDate) FROM WorkupLung wu WHERE wt.PatientID = wu.PatientID AND wu.Status != 'Inactive')" +
                    " AND IsNumeric(wt.LASScore) = 1" +
                    " AND Cast(wt.LASScore as float) > 50",conn_max);
                    rs = sql.ExecuteReader();
                    if (rs.Read()) Response.Write("<input type=button value='LAS>50' OnClick=\"window.open('"+(String)Session["max1Url"]+"/vbs/lung/reports/noteLASGtr50.asp?ID=" + patientId + "')\"> ");
                    rs.Close();
                }
                Response.Write("&nbsp;&nbsp;Calling Patient for Possible Tx?<input type=radio onClick=\"window.alert('Send Tx Early Alert and Enter Donor/Recipient Vital Info!')\" name=callingPat value=Yes>Yes&nbsp;&nbsp;" +
                "<input type=button value='Tx Early Alert' OnClick=\"window.open('"+(String)Session["max1Url"]+"/vbs/"+app+"/reports/emailTxEarlyAlert.asp?ID=" + patientId + "')\"> ");
                if (app == "lung") Response.Write("<input type=button value='Donor/Recipient Vital Info' OnClick=\"window.open('"+(String)Session["max1Url"]+"/vbs/lung/reports/txCmvStatus.asp?ID=" + patientId + "')\">");
                else Response.Write("<input type=button value='Donor/Recipient Vital Info' OnClick=\"window.open('"+(String)Session["max1Url"]+"/vbs/heart/reports/emailTxCmvStatus.asp?ID=" + patientId + "')\">");
            }
            Response.Write("</td></tr></table></form>\n" +
            "<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr bgcolor=lightyellow>" +
            "<td align=center><b><a href=comList.aspx?process=1&action=Order&ord=D&comBegDt="+comBegDt+"&comEndDt="+comEndDt+"&MRN="+MRN+"&ID="+patientId+"&app="+app+"><font color=purple>Date</a></td>" +
            "<td align=center><b><a href=comList.aspx?process=1&action=Order&ord=E&comBegDt="+comBegDt+"&comEndDt="+comEndDt+"&MRN="+MRN+"&ID="+patientId+"&app="+app+"><font color=purple>Employee</a></td>" +
            "<td align=center><b><a href=comList.aspx?process=1&action=Order&ord=T&comBegDt="+comBegDt+"&comEndDt="+comEndDt+"&MRN="+MRN+"&ID="+patientId+"&app="+app+"><font color=purple>Type</a></td>" +
            "<td align=center><b>Message</td><td align=center><b>Timestamp</td><td>&nbsp</td></tr>\n");
            
            // display communications
            sql = new SqlCommand("SELECT * FROM qAllCommunications" +
            " WHERE PatientID = " + patientId +
            " AND ComDate between '" + comBegDt + " 00:00:00' and '" + comEndDt + " 23:59:59'" +
            " ORDER BY " + ordBy + "ComDate desc,CreationDate desc", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                msg = rs["Message"].ToString();
                if ((String)rs["app"] == "lung" && msg.Length == 4000)
                {
                    sql1 = new SqlCommand("SELECT Message FROM LungCommunication WHERE ComID = " + (int)rs["ComID"],conn_max1);
                    rs1 = sql1.ExecuteReader();
                    if (rs1.Read()) msg = (String)rs1["Message"];
                    rs1.Close();
                }
                Response.Write("<tr bgcolor=" + bgColor + " valign=top><td>" + function.trimTime(rs["ComDate"].ToString()) + "</td>" +
                "<td nowrap>" + rs["EmployLName"].ToString() + ", " + rs["EmployFName"].ToString() + "</td>" +
                "<td nowrap>" + rs["Type"].ToString() + "</td>" +
                "<td>" + msg.Replace("\n","<br>") + "</td>" +
                "<td nowrap>" + rs["CreationDate"] + "</td><td nowrap>");
                if (employeeId == rs["EmployeeID"].ToString())
                {
                    Response.Write("<input type=button value='Edit' OnClick=\"location.href='comUpd.aspx?ID=" + patientId +"&MRN=" + MRN + "&comId="+rs["ComID"]+"&act=Send&app="+rs["app"]+"'\">");
                    if (rs["SendToORCA"].ToString().Length > 0) Response.Write("&nbsp;To ORCA on " + rs["SendToORCA"]);
                }
                Response.Write("&nbsp;</td></tr>\n");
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