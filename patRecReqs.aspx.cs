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
    public partial class patRecReqs : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String patientId = Request["ID"], ordBy, sqls, sqlu = "", oddColor = "#E0FFFF", evnColor = "white", app = Request["app"], bgColor = oddColor;
            String conn_maxStr = (String)Session["conn_max"], userId = (String)Session["user_id"], userJob = function.GetEmployeeInfo("Job", userId, app, conn_maxStr);
            int  reqId;
            DateTime updDt = DateTime.Now;
            SqlCommand sql, sql1;
            SqlCommand sqli;
            SqlDataReader rs = null, rs1 = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>Records Requests</title></head>\n" + function.GetPatHdr(patientId, conn_maxStr) +
            "<table width=635 border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td width=33%><b>Liver Transplant Records Requests</td>");
            
            if (Request["ordBy"] == null) ordBy = "ReqDt,DocType,DocSrc,addDt desc";
            else ordBy = Request["ordBy"];

           
            Response.Write("</td></tr></table>\n" +
            "<form action=\"patRecReqs.aspx?update=1&ID=" + patientId + "&ordBy=" + ordBy + "\"  method=post>\n" +
            "<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr bgcolor=lightyellow>" +
            "<td align=center><b><a href=\"patRecReqs.aspx?ID=" + patientId + "&ordBy=ReqDt,DocType,DocSrc,addDt desc\"><font color=purple>Requested</a></td>" +
            "<td align=center><b><a href=\"patRecReqs.aspx?ID=" + patientId + "&ordBy=DocType,DocSrc,ReqDt,addDt desc\"><font color=purple>Type</a></td>" +
            "<td align=center><b><a href=\"patRecReqs.aspx?ID=" + patientId + "&ordBy=DocSrc,DocType,ReqDt,addDt desc\"><font color=purple>At/Source</a></td>" +
            "<td align=center><b>From/Date Range</td>" +
            "<td align=center><b>Coordinator</td>" +
            "<td align=center><b>Coord. Request Date</td>" +
            "<td align=center><b>Received Date</td>" +
            "<td align=center><b>Comments</td>" +
            "<td align=center><b>Unavail</td>" +
            "<td align=center><b>Done</td>" +
            "<td align=center><b>Delete</td>");
            Response.Write("</tr>\n");
            sqls = "SELECT * FROM max_adm.recordRequest WHERE CoordName IS NOT NULL AND PatientID = " + patientId + " ORDER BY " + ordBy;

            if (Request["update"] == "1")
            {
                sql = new SqlCommand(sqls, conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    reqId = (int)rs["ReqID"];
                    if (Request["purge" + reqId] == "on")
                        sqlu = "DELETE FROM max_adm.recordRequest";
                    else
                    {
                        sqlu = "UPDATE max_adm.recordRequest SET ";
                        sqlu = sqlu + "PSSReqDt = " + function.sqlDt(Request["PSSReqDt" + reqId]) +
                        ",RecDt = " + function.sqlDt(Request["recDt" + reqId]) +
                        ",DocType =  '" + function.sqlStr(Request["DocType" + reqId]) + "'" +
                        ",DocSrc =  '" + function.sqlStr(Request["DocSrc" + reqId]) + "'" +
                        
                        ",DateRange =  '" + function.sqlStr(Request["DateRange" + reqId]) + "'" +
                        ",Comment = '" + function.sqlStr(Request["comment" + reqId]) + "'";
                        if (Request["unavail" + reqId] == "on") sqlu = sqlu + ",Unavail = 1";
                        else sqlu = sqlu + ",Unavail = 0";
                        if (Request["done" + reqId] == "on") sqlu = sqlu + ",Done = 1";
                        else sqlu = sqlu + ",Done = 0";
                    }
                    sql1 = new SqlCommand(sqlu + " WHERE PatientID = " + patientId + " AND ReqID = " + reqId, conn_max1);
                    sql1.ExecuteNonQuery();
                }
                rs.Close();

                if (Request["nreqDt"].Length > 0)
                {
                    
                    sqli = new SqlCommand("INSERT INTO max_adm.recordRequest (PatientID,ReqDt,DocType,DocSrc,CoordName,DateRange,PSSReqDt,RecDt,Comment,addDt,addBy)" +
                    "VALUES (" + patientId + ",'" + Request["nreqDt"] + "','" + Request["ndocType"] + "','" + Request["ndocSrc"] + "','" +
                    Request["nCoordName"] + "','" + Request["nDateRange"] + "'," +
                    function.sqlDt(Request["nPSSReqDt"]) + "," + function.sqlDt(Request["nrecDt"]) + ",'" + function.sqlStr(Request["nComment"]) + "','" + updDt + "','" + userId + "')", conn_max);
                    
                    sqli.ExecuteNonQuery();
                }
            }

            Response.Write("<tr><td align=center><input type=text name=nreqDt size=8 onBlur=\"validate_date(this,'Request Date')\"></td>" );
            Response.Write("<td><input type=text  style='font:8pt Arial' name=ndocType size=20 maxlength=50></td>");
            Response.Write("<td><input type=text  style='font:8pt Arial' name=ndocSrc size=20 maxlength=50></td>");
            Response.Write("<td><input type=text  style='font:8pt Arial' name=nDateRange size=20 maxlength=500></td>");
            Response.Write("<td><select name=nCoordName><option>Maranda</option><option>Melche</option></select></td>");
            Response.Write("<td><input type=text name=nPSSReqDt size=8 onBlur=\"validate_date(this,'Request Date')\" maxlength=10 ></td>" +
               "<td><input type=text name=nrecDt size=8 onBlur=\"validate_date(this,'Received Date')\" maxlength=10 ></td>");
               
            Response.Write("<td><textarea style='font:8pt Arial' rows=3 cols=50 name=nComment></textarea></td>");
            Response.Write("<td>&nbsp;</td><td>&nbsp;</td><td>&nbsp;</td>\n");


            sql = new SqlCommand(sqls, conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                reqId = (int)rs["ReqID"];

                Response.Write("<tr bgcolor=" + bgColor + " valign=top><td align=center>" + function.trim12AM(rs["ReqDt"].ToString()) + "<br><font size=-2>" + rs["AddBy"] + "</td><td>");


                Response.Write("<input type=text style='font:8pt Arial' name=DocType" + reqId + " value = '" + rs["DocType"] + "' size=20 maxlength=50>");
                Response.Write("</a></td><td>");
                Response.Write("<input type=text style='font:8pt Arial' name=DocSrc" + reqId + " value = '" + rs["DocSrc"] + "' size=20 maxlength=50>");
                Response.Write("</td><td align=center><input type=text style='font:8pt Arial' name=DateRange" + reqId + " value = '" + rs["DateRange"] + "' size=20 maxlength=50></td>");
                Response.Write("<td align=center>" + rs["CoordName"] + "</td>");
                             
                
                Response.Write("<td><input type=text name=PSSReqDt" + reqId + " size=8 onBlur=\"validate_date(this,'Request Date')\" maxlength=10 value=" + function.trim12AM(rs["PSSReqDt"].ToString()) + "></td>" +
               "<td><input type=text name=recDt" + reqId + " size=8 onBlur=\"validate_date(this,'Received Date')\" maxlength=10 value=" + function.trim12AM(rs["RecDt"].ToString()) + "></td>" +
               "<td><textarea style='font:8pt Arial' rows=3 cols=50 name=comment" + reqId + ">" + rs["Comment"].ToString() + "</textarea></td>");
                

                Response.Write("<td align=center><input type=checkbox name=unavail" + reqId);
                if ((bool)rs["Unavail"]) Response.Write(" checked");
                Response.Write("></td><td align=center><input type=checkbox name=done" + reqId);
                if ((bool)rs["Done"]) Response.Write(" checked");
                Response.Write("></td>");
                if ((bool)rs["Done"]) Response.Write("<td align=center><input type=checkbox name=purge" + reqId + "></td>");
                else Response.Write("<td align=center>&nbsp;</td>");
                Response.Write("</tr>\n");
                if (bgColor == oddColor) bgColor = evnColor;
                else bgColor = oddColor;
            }
            rs.Close();
            conn_max.Close();
            conn_max1.Close();
            Response.Write("</table>");
            if ((userJob == "Nurse") || (userJob == "PCC")) Response.Write("<input type=submit value=Save>");
            Response.Write("</form></body></html>");
        }
    }
}
