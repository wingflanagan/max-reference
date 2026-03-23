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
    public partial class patTaskReqs : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String patientId = Request["ID"], referralId = Request["Referral"], ordBy, sqls, sqlu = "", oddColor = "#E0FFFF", evnColor = "white", app = Request["app"], bgColor = oddColor;
            String conn_maxStr = (String)Session["conn_max"], userId = (String)Session["user_id"], userJob = function.GetEmployeeInfo("Job", userId, app, conn_maxStr);
            int reqId;
            DateTime updDt = DateTime.Now, upReqDt;
            SqlCommand sql, sql1;
            SqlCommand sqli;
            SqlDataReader rs = null, rs1 = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            SqlConnection conn_max1 = new SqlConnection();
            SqlConnection conn_maxi = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            conn_maxi.ConnectionString = conn_maxStr;
            conn_maxi.Open();
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>Records Requests</title></head>\n" + function.GetPatHdr(patientId, conn_maxStr));
            
            sql = new SqlCommand("SELECT Organ FROM Workup w WHERE  w.ReferralID = " + referralId, conn_max);
            rs = sql.ExecuteReader();
            rs.Read();
            if (rs["Organ"].ToString() == "Liver")
            {
                Response.Write("<br><br>FOR KIDNEY PRE-TRANSPLANT TEAM USE");
                rs.Close();
            }
            else
            {
                rs.Close();

                Response.Write("<table width=635 border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
                "<tr valign=baseline><td width=33%><b>KP Transplant Student Task Requests</td>");

                if (Request["ordBy"] == null) ordBy = "ReqDt desc,DocType";
                else ordBy = Request["ordBy"];


                Response.Write("</td></tr></table>\n");

                Response.Write("<form action=\"patTaskReqs.aspx?update=1&ID=" + patientId + "&Referral=" + referralId + "&ordBy=" + ordBy + "\"  method=post>\n");
                if ((userJob == "Nurse") || (userJob == "PCC"))
                {
                    Response.Write("<input type=submit value=Save>");
                    if (Request["update"] == "1") Response.Write(" <font color=purple><b>Save Successful!</b></font>");
                }

                Response.Write("<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
                "<tr bgcolor=lightyellow>" +
                "<td align=center><b><a href=\"patTaskReqs.aspx?ID=" + patientId + "&Referral=" + referralId + "&ordBy=ReqDt,DocType\"><font color=purple>Requested</a></td>" +
                "<td align=center><b><a href=\"patTaskReqs.aspx?ID=" + patientId + "&Referral=" + referralId + "&ordBy=DocType,ReqDt\"><font color=purple>Type</a></td>" +
                "<td align=center><b>RN Comments</td>" +
                "<td align=center><b>Student Comments</td>" +
                "<td align=center><b>Completed Date<font color=red>*</font></td>" +
                "<td align=center><b>Contact NC</td>" +
                "<td align=center><b>Remove</td>");
                Response.Write("</tr>\n");

                sqls = "SELECT r.*,e.Email,w.ReferralID,NCName=e.EmployFName+' '+e.EmployLName ,MRN='U'+Replace(d.HospitalNum,'-',''),PatientName=d.LastName+', '+d.FirstName+' '+d.MiddleName" +
                " FROM max_adm.recordRequest r,PatientDemographic d, Workup w, Employees e" +
                " WHERE r.PatientID = d.PatientID" +
                " AND r.PatientID = w.PatientID" +
                " AND  w.ReferralID = " + referralId +
                " AND w.NurseCoordID = e.EmployeeID " +
                " AND r.CoordName IS NULL " +
                " ORDER BY " + ordBy;

                if (Request["update"] == "1")
                {
                    sql = new SqlCommand(sqls, conn_max);
                    rs = sql.ExecuteReader();
                    while (rs.Read())
                    {
                        reqId = (int)rs["ReqID"];

                        if (Request["recDt" + reqId].Length > 0)
                        {
                            sqlu = "UPDATE max_adm.recordRequest SET ";
                            sqlu = sqlu + "RecDt = " + function.sqlDt(Request["recDt" + reqId]) + ",DocType =  '" + function.sqlStr(Request["DocType" + reqId]) + "'" +
                            ",DocSrc =  '" + function.sqlStr(Request["DocSrc" + reqId]) + "'" +
                            ",RepeatMonth =  '" + Request["repeatMonth" + reqId] + "'" +
                            ",Comment = '" + function.sqlStr(Request["comment" + reqId]) + "'";
                            if (Request["done" + reqId] == "on") sqlu = sqlu + ",Done = 1";
                            else sqlu = sqlu + ",Done = 0";

                            sql1 = new SqlCommand(sqlu + " WHERE PatientID = " + patientId + " AND ReqID = " + reqId, conn_max1);
                            sql1.ExecuteNonQuery();

                            if (!(rs["RepeatMonth"] is DBNull) && (int)rs["RepeatMonth"]>0)
                            {
                                upReqDt = (DateTime)rs["ReqDt"];

                                sqli = new SqlCommand("INSERT INTO max_adm.recordRequest (PatientID,ReqDt,DocType,DocSrc,RepeatMonth,addDt,addBy)" +
                                "VALUES (" + rs["PatientID"] + ",'" + upReqDt.AddMonths((int)rs["RepeatMonth"]) + "','" + rs["DocType"] + "','" + function.sqlStr(rs["DocSrc"].ToString()) + "'," + rs["RepeatMonth"] + ",'" +
                                 updDt + "','" + rs["NCName"] + "')", conn_maxi);

                                sqli.ExecuteNonQuery();
                            }
                        }
                        else
                        {
                            sqlu = "UPDATE max_adm.recordRequest SET ";
                            sqlu = sqlu + "DocType =  '" + function.sqlStr(Request["DocType" + reqId]) + "'" +
                            ",DocSrc =  '" + function.sqlStr(Request["DocSrc" + reqId]) + "'" +
                            ",RepeatMonth =  '" + Request["repeatMonth" + reqId] + "'" +
                            ",Comment = '" + function.sqlStr(Request["comment" + reqId]) + "'";
                            if (Request["done" + reqId] == "on") sqlu = sqlu + ",Done = 1";
                            else sqlu = sqlu + ",Done = 0";

                            sql1 = new SqlCommand(sqlu + " WHERE PatientID = " + patientId + " AND ReqID = " + reqId, conn_max1);
                            sql1.ExecuteNonQuery();
                        }
                    }
                    rs.Close();

                    if (Request["nreqDt"].Length > 0)
                    {
                        sql = new SqlCommand("SELECT NCName=e.EmployFName+' '+e.EmployLName FROM Workup w, Employees e WHERE w.NurseCoordID = e.EmployeeID AND w.ReferralID = " + referralId, conn_max);
                        rs = sql.ExecuteReader();
                        rs.Read();

                        sqli = new SqlCommand("INSERT INTO max_adm.recordRequest (PatientID,ReqDt,DocType,DocSrc,RepeatMonth,Comment,addDt,addBy)" +
                        "VALUES (" + patientId + ",'" + Request["nreqDt"] + "','" + Request["ndocType"] + "','" + function.sqlStr(Request["ndocSrc"].ToString()) + "','" + Request["nrepeatMonth"] + "','" +
                        function.sqlStr(Request["nComment"]) + "','" + updDt + "','" + rs["NCName"] + "')", conn_maxi);

                        sqli.ExecuteNonQuery();

                        rs.Close();
                    }

                }

                Response.Write("<tr><td align=center><input type=text name=nreqDt size=8 onBlur=\"validate_date(this,'Request Date')\"></td>");

                Response.Write("<td><select name=ndocType><option></option><option>Dental Clearance</option><option>Fin Scanning: listing auth.</option><option>Fin Scanning: extension auth.</option><option>Labs External: Renal Panel</option><option>Labs Internal: Renal Panel</option><option>Weight Monitoring</option></select>");

                Response.Write("<br><i><font size=-2>repeat in:");
                Response.Write("<input type=radio name=nrepeatMonth value=1 >1 mo");
                Response.Write("<input type=radio name=nrepeatMonth value=2 >2 mos");
                Response.Write("<input type=radio name=nrepeatMonth value=3 >3 mos");
                Response.Write("<input type=radio name=nrepeatMonth value=6 >6 mos");

                Response.Write("</font></i></td>");

                Response.Write("<td><textarea style='font:8pt Arial' rows=3 cols=25 name=ndocSrc maxlength=50></textarea></td>");
                Response.Write("<td><textarea style='font:8pt Arial' rows=3 cols=50 name=nComment></textarea></td>");
                Response.Write("<td  align=center>&nbsp;</td>");

                Response.Write("<td>&nbsp;</td><td>&nbsp;</td>\n");

                sql = new SqlCommand(sqls, conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    reqId = (int)rs["ReqID"];

                    Response.Write("<tr bgcolor=" + bgColor + " valign=top><td align=center>" + function.trim12AM(rs["ReqDt"].ToString()) + "</td>");

                    Response.Write("<td align=center><select name=DocType" + reqId + " >");
                    Response.Write("<option");
                    if (rs["DocType"].ToString() == "Dental Clearance")
                    {
                        Response.Write(" Selected");

                    }
                    Response.Write(">Dental Clearance</option>");
                    Response.Write("<option");
                    if (rs["DocType"].ToString() == "Fin Scanning: listing auth.")
                    {
                        Response.Write(" Selected");

                    }
                    Response.Write(">Fin Scanning: listing auth.</option>");
                    Response.Write("<option");
                    if (rs["DocType"].ToString() == "Fin Scanning: extension auth.")
                    {
                        Response.Write(" Selected");

                    }
                    Response.Write(">Fin Scanning: extension auth.</option>");
                    Response.Write("<option");
                    if (rs["DocType"].ToString() == "Labs External: Renal Panel")
                    {
                        Response.Write(" Selected");

                    }
                    Response.Write(">Labs External: Renal Panel</option>");
                    Response.Write("<option");
                    if (rs["DocType"].ToString() == "Labs Internal: Renal Panel")
                    {
                        Response.Write(" Selected");

                    }
                    Response.Write(">Labs Internal: Renal Panel</option>");
                    Response.Write("<option");
                    if (rs["DocType"].ToString() == "Weight Monitoring")
                    {
                        Response.Write(" Selected");

                    }
                    Response.Write(">Weight Monitoring</option>");
                    Response.Write("</select>");

                    Response.Write("<br><i><font size=-2>repeat in:");
                    Response.Write("<input type=radio name=repeatMonth" + reqId + " value=1 ");
                    if ((int)rs["RepeatMonth"] == 1) Response.Write(" checked");
                    Response.Write(">1 mo");
                    Response.Write("<input type=radio name=repeatMonth" + reqId + " value=2 ");
                    if ((int)rs["RepeatMonth"] == 2) Response.Write(" checked");
                    Response.Write(">2 mos");
                    Response.Write("<input type=radio name=repeatMonth" + reqId + " value=3 ");
                    if ((int)rs["RepeatMonth"] == 3) Response.Write(" checked");
                    Response.Write(">3 mos");
                    Response.Write("<input type=radio name=repeatMonth" + reqId + " value=6 ");
                    if ((int)rs["RepeatMonth"] == 6) Response.Write(" checked");
                    Response.Write(">6 mos");
                    Response.Write("</font></i>");

                    Response.Write("</td>");

                    Response.Write("<td><textarea style='font:8pt Arial' rows=3 cols=25 maxlength=50 name=DocSrc" + reqId + ">" + rs["DocSrc"].ToString() + "</textarea>");
                    Response.Write("</td><td><textarea style='font:8pt Arial' rows=3 cols=50 name=comment" + reqId + ">" + rs["Comment"].ToString() + "</textarea></td>");
                    if (!(rs["RecDt"] is DBNull)) Response.Write("<input type=hidden name=recDt" + reqId + " value=''><td align=center>" + function.trim12AM(rs["RecDt"].ToString()) + "</td>");
                    else Response.Write("<td align=center><input type=text name=recDt" + reqId + " size=8 onBlur=\"validate_date(this,'Completed Date')\" maxlength=10 value=" + function.trim12AM(rs["RecDt"].ToString()) + "></td>");

                    Response.Write("<td align=center><a href=\"mailto:" + rs["Email"] + "?subject=Student Task Update in MAX&body=Update on the student task: " + rs["DocType"] + ", entered on " + function.trim12AM(rs["ReqDt"].ToString()) + " for patient " + rs["PatientName"] + " " + rs["MRN"] + ": " + rs["Comment"] + "\" >open email</a></td>");

                    Response.Write("<td align=center><input type=checkbox name=done" + reqId);
                    if ((bool)rs["Done"]) Response.Write(" checked");
                    Response.Write("></td>");

                    Response.Write("</tr>\n");
                    if (bgColor == oddColor) bgColor = evnColor;
                    else bgColor = oddColor;
                }
                rs.Close();
                
                Response.Write("</table>");
                Response.Write("<font color=red>*: if Task is set to repeat, once a Completed Date is entered, a new Task will automatically be created</font><br><br>");

                if ((userJob == "Nurse") || (userJob == "PCC")) Response.Write("<input type=submit value=Save>");
                Response.Write("</form></body></html>");
            }
            conn_max.Close();
            conn_max1.Close();
            conn_maxi.Close();
        }
    }
}
