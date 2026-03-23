using System;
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

namespace TxEpic.max.heart
{
    public partial class shingrix : System.Web.UI.Page
    {
        protected SqlConnection conn_max1;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request["process"] == "1")
            {
            	Response.Write("<script language=javascript>\n" +
            	"function doProcess(){\nlocation.replace('shingrix.aspx?Type=" + Request["Type"] + "&Status=" + Request["Status"] + "&page=" + Request["page"] + "&sortBy=" + Request["sortBy"] + "');\n}\n" +
            	"</script>\n" +
            	"<body onLoad='javascript:doProcess();return false'>\n" +
            	"<p align=center><font face=arial size=2><b>Please wait...</b></font><br><br>\n" +
            	"<img src=/wait.gif></p>\n" +
            	"</body>");
            	return;
            }
            String conn_maxStr=(String)Session["conn_max"],userId=(String)Session["user_id"],userJob,Type=Request["Type"],typeHdg=Type,Status=Request["Status"],sortBy=Request["sortBy"];
            String maxSql,sqlf="",sqlw="",sqli,MRN,dsa,pImmuniz,shingrix,status,oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            String rptTable = "#rpt_"+Session["user_id"]+"_"+DateTime.Now.Hour+"_"+DateTime.Now.Minute+"_"+DateTime.Now.Second;
            int done,patientId,rows=500,recs=0,page,nextPage,prevPage,rowBeg,rowEnd;
            DateTime inj2Dt,inj3Dt;
            SqlConnection conn_max;
            SqlCommand sql,sql1;
            SqlDataReader rs=null,rs1=null;
            SqlConnection conn_mindU;
            SqlCommand sqlm;
            SqlDataReader rsm=null;            
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            conn_mindU = new SqlConnection();
            conn_mindU.ConnectionString = (String)Session["conn_mindU"];
            conn_mindU.Open();
            function.LogAccess(userId,"heart",Request.ServerVariables["PATH_INFO"],null,null,conn_maxStr);
            userJob = function.GetEmployeeInfo("Job",userId,"heart",conn_maxStr);
            
            Response.Write("<html><body bgcolor=white style='font:10pt Arial'><head><title>Hep B Twinrix</title></head>" +
            "<form action=shingrix.aspx?process=1&Type=" + Type + "&sortBy=" + sortBy + " method=post>\n" +
            "<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr valign=baseline><td><b>Heart Transplants in Last 5 Years as of " + DateTime.Now + "</td>" +
            "<td width=30></td><td bgcolor=lightblue>Status:<select name=Status><option");
            if (Status == "Incomplete") Response.Write(" selected");
            Response.Write(" value=Incomplete>Incomplete<option");
            if (Status == "Complete") Response.Write(" selected");
            Response.Write(" value=Complete>Complete<option");
            if (Status == "Non-responder") Response.Write(" selected");
            Response.Write(" value=Non-responder>Non-responder<option");
            if (Status == "Done") Response.Write(" selected");
            Response.Write(" value=Done>Done<option");
            if (Status == "All") Response.Write(" selected");
            Response.Write(" value=All>All</select> " +
            "<input type=submit value=Submit></td><td width=50></td><td><input type=button value=Print onclick='window.print();'></input></td></tr></table></form>\n");
            if (Status == "Incomplete")
            {
                sqlf = " LEFT JOIN HeartShingrix r ON d.PatientID = r.PatientID AND r.Status != 'Complete' AND r.Done = 0";
                sqlw = sqlw + " AND NOT EXISTS (SELECT * FROM HeartShingrix r1 WHERE d.PatientID = r1.PatientID AND (r1.Status = 'Complete' OR r1.Done = 1))";
            }
            else if (Status == "Complete")
            {
                sqlf = " INNER JOIN HeartShingrix r ON d.PatientID = r.PatientID AND r.Status = 'Complete' AND r.Done = 0";
            }
            else if (Status == "Non-responder")
            {
                sqlf = " INNER JOIN HeartShingrix r ON d.PatientID = r.PatientID AND r.Status = 'Non-responder' AND r.Done = 0";
            }
            else if (Status == "Done")
            {
                sqlf = " INNER JOIN HeartShingrix r ON d.PatientID = r.PatientID AND r.Done = 1";
            }
            if (Status == "All")
            {
                sqlf = " LEFT JOIN HeartShingrix r ON d.PatientID = r.PatientID";
            }
            sql = new SqlCommand("CREATE TABLE " + rptTable + " (Name varchar(100),MRN char(8),PatientID int,age int,TxDate datetime,Inj1 datetime,Inj2Dt datetime,Inj2 datetime,Inj3Dt datetime,Inj3 datetime,Status varchar(50),Comment text,Done bit)", conn_max);
            sql.ExecuteNonQuery();
            sql1 = new SqlCommand("SELECT Name=d.LastName+', '+d.FirstName+' '+isnull(d.MiddleName,''),MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,age=cast(datediff(day,d.DOB,getdate())/365.25 as int),t.TxDate,r.Inj1,r.Inj2Dt,r.Inj2,r.Inj3Dt,r.Inj3,r.Status,r.Comment,Done=isnull(r.Done,0)" +
            " FROM PatientDemographic d" + sqlf +
            ",HeartTransplants t" +
            " WHERE d.HeartPatientStatus like 'Post Heart Transplant%'" + sqlw +
            " AND d.PatientID = t.PatientID" +
            " AND t.TxDate = (SELECT MAX(t1.TxDate) FROM HeartTransplants t1 WHERE t.PatientID = t1.PatientID)" +
            " AND datediff(month,t.TxDate,getdate()) < 60",conn_max1);
            rs1 = sql1.ExecuteReader();
            while (rs1.Read())
            {
                if ((bool)rs1["Done"]) done = 1;
                else done = 0;
                sql = new SqlCommand("INSERT INTO " + rptTable + " VALUES ('" + function.sqlStr(rs1["Name"].ToString()) + "','" + rs1["MRN"] + "'," + rs1["PatientID"] + "," + rs1["age"] + ",'" + rs1["TxDate"] + "'," +
                isBlank(rs1["Inj1"].ToString()) + "," + isBlank(rs1["Inj2Dt"].ToString()) + "," + isBlank(rs1["Inj2"].ToString()) + "," + isBlank(rs1["Inj3Dt"].ToString()) + "," + isBlank(rs1["Inj3"].ToString()) + ",'" +
                rs1["Status"] + "','" + function.sqlStr(rs1["Comment"].ToString()) + "'," + done + ")", conn_max);
                sql.ExecuteNonQuery();
            }
            rs1.Close();
            if (Request["page"].Length == 0) page = 0;
            else page = Convert.ToInt32(Request["page"]);            
            nextPage = page + 1;
            prevPage = page - 1;
            rowBeg = page * rows + 1;
            rowEnd = rowBeg + rows - 1;
            maxSql = "WITH rows AS " +
            "(SELECT row=Row_Number() Over(Order By " + sortBy + "),*" +
            " FROM " + rptTable + ")" +
            " SELECT * FROM rows" +
            " WHERE row between " + rowBeg + " and " + rowEnd;
            sql = new SqlCommand(maxSql+"+1",conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read()) ++recs;
            rs.Close();
            Response.Write("<form action=shingrix.aspx?update=1&Type=" + Type + "&Status=" + Status + "&page=" + page + "&sortBy=" + sortBy + " method=post>\n");
            if (userJob == "Nurse") Response.Write("<input type=submit value=Save>&nbsp;&nbsp;&nbsp;&nbsp;");
            if (page > 0) Response.Write(" <a href='shingrix.aspx?process=1&Type=" + Type + "&Status=" + Status + "&page=" + prevPage + "&sortBy=" + sortBy + "'><< Prev Page</a>&nbsp;&nbsp;&nbsp;");
            if (recs > rows) Response.Write("<a href='shingrix.aspx?process=1&Type=" + Type + "&Status=" + Status + "&page=" + nextPage + "&sortBy=" + sortBy + "'>Next Page >></a>\n");
            Response.Write("<TABLE BORDER=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n"+
            "<TR bgcolor=lightyellow valign=bottom><TD><B><a href='shingrix.aspx?process=1&Type=" + Type + "&Status=" + Status + "&sortBy=Name'>Name</a></TD>" +
            "<TD ALIGN=CENTER><B>MRN</TD><TD><B>Age</TD><TD><B><a href='shingrix.aspx?process=1&Type=" + Type + "&Status=" + Status + "&sortBy=TxDate desc,Name'>Tx<a></TD>"+
            "<TD ALIGN=CENTER NOWRAP><B>Next Appt</TD><TD ALIGN=CENTER NOWRAP><B>Injection 1</TD><TD ALIGN=CENTER NOWRAP><B><a href=\"shingrix.aspx?process=1&Type=" + Type + "&Status=" + Status + "&sortBy=inj2Dt,inj3Dt,Name\">Injection 2</a></TD>"+
            "<TD ALIGN=CENTER NOWRAP><B><a href=\"shingrix.aspx?process=1&Type=" + Type + "&Status=" + Status + "&sortBy=inj3Dt,Name\">Injection 3</a></TD><TD ALIGN=CENTER><B>DSA</TD>" +
            "<TD ALIGN=CENTER><B>Shingrix</TD><TD ALIGN=CENTER><B>Status</TD><TD ALIGN=CENTER><B>Comments</TD><TD ALIGN=CENTER><B>Done</TD></TR>\n");
            if (Request["update"] == "1")
            {
                sql = new SqlCommand(maxSql,conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    patientId = (int)rs["PatientID"];
                    if (Request["inj1" + patientId] != null)
                    {
                        sqli = "INSERT INTO HeartShingrix (PatientID,Inj1,Inj2Dt,Inj3Dt,Inj2,Inj3,Status,Comment,Done)" +
                        " VALUES (" + patientId + ",";
                        if (Request["inj1" + patientId].Length > 0)
                        {
                            inj2Dt = Convert.ToDateTime(Request["inj1" + patientId]).AddMonths(1);
                            inj3Dt = Convert.ToDateTime(Request["inj1" + patientId]).AddMonths(6);
                            sqli = sqli + "'" + Request["inj1" + patientId] + "','" + inj2Dt + "','" + inj3Dt + "',";
                        }
                        else sqli = sqli + "null,null,null,";
                        if (Request["inj2" + patientId] != null) sqli = sqli + function.sqlDt(Request["inj2" + patientId]) + ",";
                        else sqli = sqli + "null,";
                        if (Request["inj3" + patientId] != null) sqli = sqli + function.sqlDt(Request["inj3" + patientId]) + ",";
                        else sqli = sqli + "null,";
                        if (Request["done" + patientId] == "on") done = 1;
                        else done = 0;
                        sqli = sqli + "'" + Request["status" + patientId] + "','" +
                        function.sqlStr(Request["comment" + patientId]) + "'," + done + ")";
                        sql1 = new SqlCommand("DELETE FROM HeartShingrix WHERE PatientID = " + patientId, conn_max1);
                        sql1.ExecuteNonQuery();
                        sql1 = new SqlCommand(sqli, conn_max1);
                        sql1.ExecuteNonQuery();
                    }
                }
                rs.Close();
                Response.Redirect("shingrix.aspx?process=1&Type=" + Type + "&Status=" + Status + "&page=" + page + "&sortBy=" + sortBy);
            }
            sql = new SqlCommand(maxSql,conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                MRN = (String)rs["MRN"];
                patientId = (int)rs["PatientID"];
                status = rs["Status"].ToString();
                dsa = "";
                sql1 = new SqlCommand("SELECT BiopsyDt,BiopsyValue" +
                " FROM HeartBiopsies" +
                " WHERE PatientID = " + patientId +
                " AND BiopsyCode = 'DSA'" +
                " AND BiopsyDt > '" + rs["TxDate"] + "'" +
                " ORDER BY BiopsyDt desc", conn_max1);
                rs1 = sql1.ExecuteReader();
                if (rs1.Read()) dsa = function.trim12AM(rs1[0].ToString()) + ": " + rs1[1];
                rs1.Close();
                pImmuniz = "";
                shingrix = "";
                sql1 = new SqlCommand("SELECT distinct Immuniz,ImmunizDt,ImmunizDose FROM Immuniz" +
                " WHERE MRN = '" + MRN + "'" +
                " AND Immuniz like '%SHINGRIX%'" +
                " AND Status = 'Given'" +
                " ORDER BY Immuniz,ImmunizDt", conn_max1);
                rs1 = sql1.ExecuteReader();
                while (rs1.Read())
                {
                    if ((String)rs1["Immuniz"] != pImmuniz)
                    {
                        if (shingrix.Length > 0) shingrix = shingrix + "<br>";
                        shingrix = shingrix + rs1["Immuniz"] + ":";
                    }
                    shingrix = shingrix + "&nbsp;&nbsp;" + function.trimTime(rs1["ImmunizDt"].ToString());
                    if (rs1["ImmunizDose"].ToString().Length > 0) shingrix = shingrix + " (" + rs1["ImmunizDose"] + ")";
                    pImmuniz = rs1["Immuniz"].ToString();
                }
                rs1.Close();
                Response.Write("<TR VALIGN=TOP bgcolor=" + bgColor + "><TD>" + rs["Name"] + "</TD>" +
                "<TD><a target=_blank href=default.aspx?tab=demog&page=vbs/heart/patient/demographic.asp&ID=" + patientId + "&MRN=" + MRN + ">" + MRN + "</a></TD>" +
                "<TD>" + rs["age"] + "</TD><TD>" + function.trim12AM(rs["TxDate"].ToString()) + "</TD><TD nowrap>");
                sqlm = new SqlCommand("SELECT min(appt_start_dttm)" +
                " FROM appt_sch a,dd_code d" +
                " WHERE a.pat_no = '" + MRN + "'" +
                " AND a.appt_start_dttm > getdate()" +
                " AND a.rev_status = 'A'" +
                " AND a.appt_status = 'SCH'" +
                " AND a.appt_poc = d.code_value" +
                " AND d.attr_name = 'CAD-PV1-3.1'" +
                " AND upper(d.code_descr) like 'UWMC CARDI%'", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read() && rsm[0].ToString().Length > 0) Response.Write(rsm[0]);
                else Response.Write("&nbsp;");
                rsm.Close();
                Response.Write("</TD><TD><input type=text style='font:8pt Arial' name=inj1" + patientId + " size=8 onBlur=\"validate_date(this,'Injection 1')\" value=" + rs["Inj1"].ToString() + "></TD>");
                if (rs["Inj1"].ToString().Length == 0) Response.Write("<TD>&nbsp;</TD><TD>&nbsp;</TD>");
                else
                {
                    Response.Write("<TD><input type=text style='font:8pt Arial' name=inj2" + patientId + " size=8 onBlur=\"validate_date(this,'Injection 2')\" value=" + rs["Inj2"].ToString() + "><BR>&nbsp;" + function.trim12AM(rs["Inj2Dt"].ToString()) + "</TD>" +
                    "<TD><input type=text style='font:8pt Arial' name=inj3" + patientId + " size=8 onBlur=\"validate_date(this,'Injection 3')\" value=" + rs["inj3"].ToString() + "><BR>&nbsp;" + function.trim12AM(rs["Inj3Dt"].ToString()) + "</TD>");
                }
                Response.Write("<TD>" + dsa + "</TD><TD NOWRAP>" + shingrix + "</TD>" +
                "<TD><select name=status" + patientId + " style='font:8pt Arial'><option></option><option");
                if (status == "Complete") Response.Write(" selected");
                Response.Write(">Complete</option><option");
                if (status == "Revaccinate") Response.Write(" selected");
                Response.Write(">Revaccinate</option><option");
                if (status == "Non-responder") Response.Write(" selected");
                Response.Write(">Non-responder</option></select></TD>" +
                "<TD><textarea style='font:8pt Arial' rows=3 cols=40 name=comment" + patientId + ">" + rs["Comment"].ToString() + "</textarea></TD>" +
                "<TD ALIGN=CENTER><input type=checkbox name=Done" + patientId);
                if ((bool)rs["Done"]) Response.Write(" checked");
                Response.Write("></TD></TR>\n");
                if (bgColor == oddColor) bgColor = evnColor;
                else bgColor = oddColor;
            }
            rs.Close();
            Response.Write("</table>\n");
            if (userJob == "Nurse") Response.Write("<input type=submit value=Save>&nbsp;&nbsp;&nbsp;&nbsp;");
            if (page > 0) Response.Write(" <a href='shingrix.aspx?process=1&Type=" + Type + "&Status=" + Status + "&page=" + prevPage + "&sortBy=" + sortBy + "'><< Prev Page</a>&nbsp;&nbsp;&nbsp;");
            if (recs > rows) Response.Write("<a href='shingrix.aspx?process=1&Type=" + Type + "&Status=" + Status + "&page=" + nextPage + "&sortBy=" + sortBy + "'>Next Page >></a>\n");
            Response.Write("</form></body></html>");
            conn_max.Close();
            conn_max1.Close();
            conn_mindU.Close();
        }
        
        protected String isBlank(String val)
        {
            if (val.Length > 0) return "'" + val + "'";
            return "null";
        }
    }
}