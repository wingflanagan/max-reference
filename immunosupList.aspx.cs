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
    public partial class immunosupList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request["process"] == "1")
            {
            	Response.Write("<script language=javascript>\n" +
                "function doProcess(){\nlocation.replace('immunosupList.aspx?list=" + Request["list"] + "&sort=" + Request["sort"] + "&Attending=" + Request["Attending"] + "&Fellow=" + Request["Fellow"] + "&GroupReview=" + Request["GroupReview"] + "&NurseCoord=" + Request["NurseCoord"] + "&immunoMonths=" + Request["immunoMonths"] + "');\n}" +
            	"</script>\n" +
            	"<body onLoad='javascript:doProcess();return false'>\n" +
            	"<p align=center><font face=arial size=2><b>Please wait...</b></font><br><br>\n" +
            	"<img src=wait.gif></p>\n" +
            	"</body>");
            	return;
            }
            String list = Request["list"], sort = Request["sort"], Attending = Request["Attending"], Fellow = Request["Fellow"], GroupReview = Request["GroupReview"], NurseCoord = Request["NurseCoord"], immunoMonths = Request["immunoMonths"], qImmunoReview = "", qImmunoRef = "", qSort = "", midInit, apptLoc, PtStatus;
            String mySql,sqld="",MRN,LastUpdDate="",TxOrgan="",fNurseCoord="a.NurseCoord",letterNoImmunoChange="",app="",origin,immunoLevels,labNums="",labCodes="",unitNum,livergoal="",delim,result,employeeName;
            String max1Url = (String)Session["max1Url"], conn_maxStr = (String)Session["conn_max"], user_id = (String)Session["user_id"], userJob, userPrefixe, bgColor = "", MDFlagColor="";
            DateTime nowDt = DateTime.Now; 
            int monthsBack = 2;
            bool labsFound = true;
            SqlConnection conn_max,conn_max1;
            SqlCommand sql,sql1;
            SqlDataReader rs=null,rs1=null;
            SqlConnection conn_mindU,conn_mindH;
            SqlCommand sqlm;
            SqlDataReader rsm = null;
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            
            if (Request["add"] == "1")
            {
                sql = new SqlCommand("SELECT PatientID FROM ImmunoReview"+
                " WHERE PatientID = "+Request["ID"]+
                " AND LabDate = '"+Request["LabDate"]+"'",conn_max);
                rs = sql.ExecuteReader();
                if (rs.Read())
                {
                    mySql = "UPDATE ImmunoReview"+
                    " SET Removed = 0,Removed"+list+" = 0,nDone=0"+
                    " WHERE PatientId = "+Request["ID"]+
                    " AND LabDate = '"+Request["LabDate"]+"'"+
                    " AND Origin = '"+Request["LabOrigin"]+"'";
                }
                else
                {
                    mySql = "INSERT INTO ImmunoReview (PatientID,LabDate,Origin,Removed,RemovedLiver,RemovedKP,RemovedLung,RemovedHeart,RemovedVCA)"+
                    " VALUES ("+Request["ID"]+",'"+Request["LabDate"]+"','"+Request["LabOrigin"]+"',0,0,0,0,0,0)";
                }
                rs.Close();
                sql = new SqlCommand(mySql,conn_max);
                sql.ExecuteNonQuery();
                conn_max.Close();
                Response.Redirect("immunosupList.aspx?process=1&list=" + list);
            }
            conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();
            conn_mindU = new SqlConnection();
            conn_mindU.ConnectionString = (string)Session["conn_mindU"];
            conn_mindU.Open();
            conn_mindH = new SqlConnection();
            conn_mindH.ConnectionString = (string)Session["conn_mindH"];
            conn_mindH.Open();
            if (Attending == null) Attending = "";
            if (Fellow == null) Fellow = "";
            if (GroupReview == null) GroupReview = "";
            if (NurseCoord == null) NurseCoord = "";
            if (immunoMonths == null) immunoMonths = "";
           
            if (list == "kp")
            {
                qImmunoReview = "qImmunoReviewKP";
                qImmunoRef = "max_adm.qImmunoKPRef";
                LastUpdDate = "LastKPDate";
                TxOrgan = "Kidney-Pancreas";
                fNurseCoord = "b.NurseCoord";
                labCodes = "'CSA','CSPR','TACRO','FK506','SIROL','REVERS','MPA','LEFLUR','RLEFM','CMVQNR','CMQNR','UBKQNR','BKVQNR','CULT','CRE','K'";
                labNums = "37,38,39,166,40,45,42,43,44,214,7,1";
                if (sort == null || sort == "") qSort = "b.TxDate desc,a.LastName,a.FirstName,a.LabDate";
                if (sort == "1") qSort = "a.LastName,a.FirstName,a.LabDate";
                if (sort == "2") qSort = "b.TxDate desc,a.LastName,a.FirstName,a.LabDate";
                if (sort == "3") qSort = "a.LabDate desc,a.LastName,a.FirstName";
            }
            else if (list == "liver")
            {
                qImmunoReview = "qImmunoReviewL";
                qImmunoRef = "max_adm.qImmunoLRef";
                LastUpdDate = "LastLDate";
                TxOrgan = "Liver";
                letterNoImmunoChange = "reports/letterLNoImmunoChange.asp?";
                labCodes = "'CSA','CSPR','TACRO','FK506','SIROL'";
                labNums = "37,38,39";
            }
            else if (list == "heart")
            {
                qImmunoReview = "qImmunoReviewHeart";
                qImmunoRef = "max_adm.qImmunoHeartRef";
                LastUpdDate = "LastHeartDate";
                letterNoImmunoChange = "heart/reports/letterImmuno.asp?Chg=0&";
                TxOrgan = "Heart";
                app = "heart";
                labCodes = "'SIROL','CSA','CSPR','TACRO','FK506','MPA','ATPLVL','IMMFCN','REVERS'";
                labNums = "37,38,39,40,46,166,213";
            }
            else if (list == "lung")
            {
                qImmunoReview = "qImmunoReviewLung";
                qImmunoRef = "max_adm.qImmunoLungRef";
                LastUpdDate = "LastLungDate";
                letterNoImmunoChange = "lung/reports/letterImmuno.asp?Chg=0&";
                TxOrgan = "Lung";
                app = "lung";
                labCodes = "'CMVQNR','CMQNR','EBVQNR','EBQNR','CSA','CSPR','ATPLVL','IMMFCN','LEFLUR','RLEFM','MPA','SIROL','TACRO','FK506'";
                labNums = "37,38,39,40,42,45,46,165";
            }
            else if (list == "vca")
            {
                qImmunoReview = "qImmunoReviewVCA";
                qImmunoRef = "max_adm.qImmunoVCARef";
                LastUpdDate = "LastVCADate";
                letterNoImmunoChange = "vca/reports/letterImmuno.asp?Chg=0&";
                TxOrgan = "VCA";
                app = "vca";
                labCodes = "'CMVQNR','CMQNR','EBVQNR','EBQNR','CSA','CSPR','ATPLVL','IMMFCN','LEFLUR','RLEFM','MPA','SIROL','TACRO','FK506'";
                labNums = "37,38,39,40,42,45,46,165";
            }
            userJob=function.GetEmployeeInfo("Job",user_id,app,conn_maxStr);
            userPrefixe=function.GetEmployeeInfo("Prefixe",user_id,app,conn_maxStr);
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX Immunosup Review List</title></head>\n");
            
            // display last upd minutes
            sql = new SqlCommand("SELECT datediff(mi,"+LastUpdDate+",getdate()) FROM ImmunoReviewDate",conn_max);
            rs = sql.ExecuteReader();
            rs.Read();
            Response.Write("<font size=3><b>"+TxOrgan+" Post-Tx Immunosuppression Review</b></font><br>Labs as of "+rs[0]+" min ago (updates every 30 min)<p/>");
            rs.Close();
            
            // get user config
            sql = new SqlCommand("SELECT * FROM UserConfig WHERE UserLogin = '"+user_id+"'",conn_max);
            rs = sql.ExecuteReader();
            rs.Read();
            if (list != "lung")
            {
                if (Attending.Length > 0) Attending = Attending.Replace("1", "");
                else if (Fellow.Length > 0) Fellow = Fellow.Replace("1", "");
                else if (GroupReview.Length > 0) GroupReview = GroupReview.Replace("1", "");
                else if (NurseCoord.Length > 0) NurseCoord = NurseCoord.Replace("1", "");
                else if (rs["immunoAttending_" + list].ToString().Length > 0) Attending = (String)rs["immunoAttending_" + list];
                else if ((list == "kp") && (rs["immunoFellow_" + list].ToString().Length > 0)) Fellow = (String)rs["immunoFellow_" + list];
                else if ((list == "liver") && (rs["immunoGroupReview_" + list].ToString().Length > 0)) GroupReview = (String)rs["immunoGroupReview_" + list];
                else if (rs["immunoNurseCoord_" + list].ToString().Length > 0) NurseCoord = (String)rs["immunoNurseCoord_" + list];
            }
            if (immunoMonths == "") immunoMonths = rs["immunoMonths"].ToString();
            rs.Close();
            
            Response.Write("<table border=0 cellpadding=1 cellspacing=0 style='font:10pt Arial'>\n");
            if (list != "lung")
            {
                Response.Write("<tr><td align=right>Attending:</td><td><SELECT onchange='location.href=this.options[this.selectedIndex].value;'>\n" +
                "<OPTION VALUE=immunosupList.aspx?process=1&list=" + list + "&sort=" + sort + "&Attending=1>--- Select ---</OPTION>\n");
                Response.Write("<OPTION ");
                if (Attending.Length == 0) Response.Write("SELECTED ");
                Response.Write("VALUE=immunosupList.aspx?process=1&list=" + list + "&sort=" + sort + "&Attending=1>All</OPTION>\n");

                // display Attendings
                sql = new SqlCommand("SELECT distinct b.Name" +
                " FROM " + qImmunoReview + " a," + qImmunoRef + " b" +
                " WHERE a.PatientID = b.PatientID" +
                " AND b.TxDate = (SELECT max(c.TxDate) FROM " + qImmunoRef + " c WHERE b.PatientID = c.PatientID)" +
                " UNION" +
                " SELECT distinct b.Name" +
                " FROM " + qImmunoReview + " a,qImmunoReview b" +
                " WHERE a.PatientID = b.PatientID" +
                " AND b.ReferralDate = (SELECT max(c.ReferralDate) FROM qImmunoReview c WHERE b.PatientID = c.PatientID)" +
                " AND NOT EXISTS (SELECT * FROM " + qImmunoRef + " d WHERE b.PatientID = d.PatientID)" +
                " ORDER BY b.Name", conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    if (rs["Name"].ToString().Length > 0)
                    {
                        Response.Write("<OPTION ");
                        if ((String)rs["Name"] == Attending) Response.Write("SELECTED ");
                        Response.Write("VALUE='immunosupList.aspx?process=1&list=" + list + "&sort=" + sort + "&Attending=" + rs["Name"] + "'>" + rs["Name"] + "</OPTION>\n");
                    }
                }
                rs.Close();
                Response.Write("</SELECT></td></tr>\n");
            }
            if (list == "kp")
            {
                Response.Write("<tr><td align=right>Fellow:</td><td><SELECT onchange='location.href=this.options[this.selectedIndex].value;'>\n" +
                "<OPTION VALUE=immunosupList.aspx?process=1&sort=" + sort + "&list=" + list + "&Fellow=1>--- Select ---</OPTION>\n");
                Response.Write("<OPTION ");
                if (Fellow.Length == 0) Response.Write("SELECTED ");
                Response.Write("VALUE=immunosupList.aspx?process=1&sort=" + sort + "&list=" + list + "&Fellow=1>All</OPTION>\n");
                
                Response.Write("<OPTION ");
                if ("Alawieh" == Fellow) Response.Write("SELECTED ");
                Response.Write("VALUE='immunosupList.aspx?process=1&sort=" + sort + "&list=" + list + "&Fellow=Alawieh'>Alawieh</OPTION>\n");
                Response.Write("</SELECT></td></tr>\n");
            }
            if (list == "liver")
            {
                Response.Write("<tr><td align=right>Group Review:</td><td><SELECT onchange='location.href=this.options[this.selectedIndex].value;'>\n" +
                "<OPTION VALUE=immunosupList.aspx?process=1&list=" + list + "&GroupReview=1>--- Select ---</OPTION>\n");
                Response.Write("<OPTION ");
                if (GroupReview.Length == 0) Response.Write("SELECTED ");
                Response.Write("VALUE=immunosupList.aspx?process=1&list=" + list + "&GroupReview=1>All</OPTION>\n");
                Response.Write("<OPTION ");
                if ("Hepatologist" == GroupReview) Response.Write("SELECTED ");
                Response.Write("VALUE='immunosupList.aspx?process=1&list=" + list + "&GroupReview=Hepatologist'>Hepatologist</OPTION>\n");
                Response.Write("<OPTION ");
                if ("Liver Surgeon" == GroupReview) Response.Write("SELECTED ");
                Response.Write("VALUE='immunosupList.aspx?process=1&list=" + list + "&GroupReview=Liver Surgeon'>Liver Surgeon</OPTION>\n");                
                Response.Write("</SELECT></td></tr>\n");
            }
            if (list != "lung")
            {
                Response.Write("<tr><td align=right>Nurse Coord:</td><td><SELECT onchange='location.href=this.options[this.selectedIndex].value;'>\n" +
                "<OPTION VALUE=immunosupList.aspx?process=1&list=" + list + "&sort=" + sort + "&NurseCoord=1>--- Select ---</OPTION>\n");
                Response.Write("<OPTION ");
                if (NurseCoord.Length == 0) Response.Write("SELECTED ");
                Response.Write("VALUE=immunosupList.aspx?process=1&list=" + list + "&sort=" + sort + "&NurseCoord=1>All</OPTION>\n");

                // display Nurse Coordinators
                sql = new SqlCommand("SELECT distinct " + fNurseCoord +
                " FROM " + qImmunoReview + " a," + qImmunoRef + " b" +
                " WHERE a.PatientID = b.PatientID" +
                " AND b.TxDate = (SELECT max(c.TxDate) FROM " + qImmunoRef + " c WHERE b.PatientID = c.PatientID)" +
                " UNION" +
                " SELECT distinct " + fNurseCoord +
                " FROM " + qImmunoReview + " a,qImmunoReview b" +
                " WHERE a.PatientID = b.PatientID" +
                " AND b.ReferralDate = (SELECT max(c.ReferralDate) FROM qImmunoReview c WHERE b.PatientID = c.PatientID)" +
                " AND NOT EXISTS (SELECT * FROM " + qImmunoRef + " d WHERE b.PatientID = d.PatientID)" +
                " ORDER BY " + fNurseCoord, conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    if (rs["NurseCoord"].ToString().Length > 0)
                    {
                        Response.Write("<OPTION ");
                        if ((String)rs["NurseCoord"] == NurseCoord) Response.Write("SELECTED ");
                        Response.Write("VALUE='immunosupList.aspx?process=1&list=" + list + "&sort=" + sort + "&NurseCoord=" + rs["NurseCoord"] + "'>" + rs["NurseCoord"] + "</OPTION>\n");
                    }
                }
                rs.Close();

                if (list == "kp")
                {
                    Response.Write("<OPTION ");
                    if (NurseCoord == "Colette/Lauren") Response.Write("SELECTED ");
                    Response.Write("VALUE='immunosupList.aspx?process=1&list=" + list + "&sort=" + sort + "&NurseCoord=Colette/Lauren'>Colette/Lauren</OPTION>\n");

                    Response.Write("<OPTION ");
                    if (NurseCoord == "Colette/Lauren/Huimin") Response.Write("SELECTED ");
                    Response.Write("VALUE='immunosupList.aspx?process=1&list=" + list + "&sort=" + sort + "&NurseCoord=Colette/Lauren/Huimin'>Colette/Lauren/Huimin</OPTION>\n");

                    Response.Write("<OPTION ");
                    if (NurseCoord == "Chris/Janette") Response.Write("SELECTED ");
                    Response.Write("VALUE='immunosupList.aspx?process=1&list=" + list + "&sort=" + sort + "&NurseCoord=Chris/Janette'>Chris/Janette</OPTION>\n");

                }

                if (list == "kp") sql = new SqlCommand("UPDATE UserConfig SET immunoAttending_" + list + " = '" + Attending + "',immunoFellow_" + list + " = '" + Fellow + "',immunoNurseCoord_" + list + " = '" + NurseCoord + "' WHERE UserLogin = '" + user_id + "'", conn_max);
                else if (list == "liver") sql = new SqlCommand("UPDATE UserConfig SET immunoAttending_" + list + " = '" + Attending + "',immunoGroupReview_" + list + " = '" + GroupReview + "',immunoNurseCoord_" + list + " = '" + NurseCoord + "' WHERE UserLogin = '" + user_id + "'", conn_max);
                else sql = new SqlCommand("UPDATE UserConfig SET immunoAttending_" + list + " = '" + Attending + "',immunoNurseCoord_" + list + " = '" + NurseCoord + "' WHERE UserLogin = '" + user_id + "'", conn_max);
                sql.ExecuteNonQuery();
                Response.Write("</SELECT></td></tr>\n");
            }
            if (app != "")
            {
                if (immunoMonths.Length > 0)
                {
                    monthsBack = Convert.ToInt32(immunoMonths);
                    if (monthsBack < 1) monthsBack = 2;
                }
                sql = new SqlCommand("UPDATE UserConfig SET immunoMonths = "+monthsBack+" WHERE UserLogin = '"+user_id+"'",conn_max);
                sql.ExecuteNonQuery();
                Response.Write("<tr valign=baseline><td align=right>Labs:</td><td><form action=immunosupList.aspx?process=1&list="+list+" method=post>\n" +
                "<input type=text name=immunoMonths size=1 maxlength=2 value="+monthsBack+" onkeyup='this.onchange();' onchange='this.value=this.value.replace(/[^\\d\\.]*/gi,\"\").replace(/^(0|\\.)/,\"\");'> Months <input type=submit value=Back> from today</form></td></tr>\n");
            }
            Response.Write("</table>\n");
            Response.Write("<form action=immunosupList.aspx?update=1&list=" + list + " method=post><div style='font:8pt Arial'>\n");
            if (list == "liver" && userJob == "MD") Response.Write("<input type=hidden name=Action value=Save><input type=submit name=btnSubmit value=Save>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;");
            if (userJob == "Nurse") Response.Write("<input type=hidden name=Action value=Save><input type=submit name=btnSubmit value=Save>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;");
            if (app == "" || app == "heart") Response.Write("<button style='background-color:#d3d3d3;color:#d3d3d3;border:2px solid black' onclick='return false;'><font size=1>&nbsp;</font></button>&nbsp;Pending Internal Labs (refrain from review until finalized)");
            if (app == "") Response.Write(" <button style='background-color:#F3D5D5;color:#F3D5D5;border:2px solid black' onclick='return false;'><font size=1>&nbsp;</font></button>&nbsp;Priority review");
            if (app == "" && list == "liver") Response.Write(" <button style='background-color:#D8CEF6;color:#D8CEF6;border:2px solid black' onclick='return false;'><font size=1>&nbsp;</font></button>&nbsp;Currently pregnant patient");
            Response.Write("</div>\n<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'><tr bgcolor=lightyellow><td align=center><b>Remove</td>");
            if (list == "kp") Response.Write("<td align=center><a target=_top href=" + app + "/default.aspx?tab=immun&page=immunosupList.aspx_sort=1&list=" + list + "><b>Patient Name</a></td>");
            else Response.Write("<td align=center><b>Patient Name</td>");

            if (list == "kp") Response.Write("<td align=center><a target=_top href=" + app + "/default.aspx?tab=immun&page=immunosupList.aspx_sort=2&list=" + list + "><b>Last Transplant</a></td>");
            Response.Write("<td align=center><b>In House</td>" +
            "<td align=center><b>MRN</td>");
            if (list == "kp") Response.Write("<td align=center><a target=_top href=" + app + "/default.aspx?tab=immun&page=immunosupList.aspx_sort=3&list=" + list + "><b>Lab Date</a></td>");
            else Response.Write("<td align=center><b>Lab Date</td>");
            Response.Write("<td align=center><b>Origin</td>" +
            "<td align=center><b>Immuno Levels</td>");
            if (list == "kp") Response.Write("<td align=center><b>Last Seen Date</td>");
            if (list == "kp" || list == "lung" || list == "vca") Response.Write("<td align=center><b>Appointment Date</td>");
            if (list != "lung" && list != "vca") Response.Write("<td align=center><b>Nurse Coord</td><td align=center><b>UW Attending</td>");
            if (list == "kp") Response.Write("<td align=center><b>Renal Fellow</td>");
            if (list == "liver" || list == "heart") Response.Write("<td align=center><b>MD to Review</td>");
            Response.Write("<td align=center><b>MD Reviewed</td>" +
            "<td align=center><b>Attending's Order</td>" +
            "<td align=center><b>Comments</td></tr>\n");
            
            if (list == "kp")
            {
                if (Attending.Length > 0)
                {
                    sqld = " AND b.Name = '" + Attending + "' ";
                    mySql = "SELECT distinct a.*,b.NurseCoord,b.Name,b.Fellow,b.TxDate" +
                    " FROM max_adm.qImmunoReviewKPAttending a,max_adm.qImmunoKPRef b" +
                    " WHERE a.PatientID = b.PatientID" + sqld +
                    " AND b.TxDate = (SELECT max(c.TxDate) FROM max_adm.qImmunoKPRef c WHERE b.PatientID = c.PatientID)" +
                    " UNION" +
                    " SELECT distinct a.*,b.NurseCoord,b.Name,b.Fellow,a.TxDate" +
                    " FROM max_adm.qImmunoReviewKPAttending a,qImmunoReview b" +
                    " WHERE a.PatientID = b.PatientID" + sqld +
                    " AND b.ReferralDate = (SELECT max(c.ReferralDate) FROM qImmunoReview c WHERE b.PatientID = c.PatientID)" +
                    " AND NOT EXISTS (SELECT * FROM max_adm.qImmunoKPRef d WHERE b.PatientID = d.PatientID)" +
                    " ORDER BY " + qSort;
                }
                else if (Fellow.Length > 0)
                {
                    sqld = " AND b.Fellow = '" + Fellow + "' AND a.ReviewDate IS NULL ";
                    mySql = "SELECT distinct a.*,b.NurseCoord,b.Name,b.Fellow,b.TxDate" +
                    " FROM qImmunoReviewKP a,max_adm.qImmunoKPRef b" +
                    " WHERE a.PatientID = b.PatientID" + sqld +
                    " AND b.TxDate = (SELECT max(c.TxDate) FROM max_adm.qImmunoKPRef c WHERE b.PatientID = c.PatientID)" +
                    " UNION" +
                    " SELECT distinct a.*,b.NurseCoord,b.Name,b.Fellow,a.TxDate" +
                    " FROM qImmunoReviewKP a,qImmunoReview b" +
                    " WHERE a.PatientID = b.PatientID" + sqld +
                    " AND b.ReferralDate = (SELECT max(c.ReferralDate) FROM qImmunoReview c WHERE b.PatientID = c.PatientID)" +
                    " AND NOT EXISTS (SELECT * FROM max_adm.qImmunoKPRef d WHERE b.PatientID = d.PatientID)" +
                    " ORDER BY " + qSort;
                }
                else if (NurseCoord == "Colette/Lauren")
                {
                    if (sort == null || sort == "") qSort = "a.LastName,a.FirstName,a.LabDate";

                     mySql = "SELECT distinct a.*,b.NurseCoord,b.Name,b.Fellow,b.TxDate" +
                    " FROM qImmunoReviewKP a,max_adm.qImmunoKPRef b" +
                    " WHERE a.PatientID = b.PatientID " +
                    " AND b.NurseCoord in ('Colette Kaimakis','Lauren Stapleton') " +
                    " AND b.TxDate = (SELECT max(c.TxDate) FROM max_adm.qImmunoKPRef c WHERE b.PatientID = c.PatientID)" +
                    " UNION" +
                    " SELECT distinct a.*,b.NurseCoord,b.Name,b.Fellow,a.TxDate" +
                    " FROM qImmunoReviewKP a,qImmunoReview b" +
                    " WHERE a.PatientID = b.PatientID " +
                    " AND b.NurseCoord in ('Colette Kaimakis','Lauren Stapleton') " +
                    " AND b.ReferralDate = (SELECT max(c.ReferralDate) FROM qImmunoReview c WHERE b.PatientID = c.PatientID)" +
                    " AND NOT EXISTS (SELECT * FROM max_adm.qImmunoKPRef d WHERE b.PatientID = d.PatientID)" +
                    " ORDER BY " + qSort;
                }
                else if (NurseCoord == "Colette/Lauren/Huimin")
                {
                    if (sort == null || sort == "") qSort = "a.LastName,a.FirstName,a.LabDate";

                    mySql = "SELECT distinct a.*,b.NurseCoord,b.Name,b.Fellow,b.TxDate" +
                    " FROM qImmunoReviewKP a,max_adm.qImmunoKPRef b" +
                    " WHERE a.PatientID = b.PatientID " +
                    " AND b.NurseCoord in ('Colette Kaimakis','Lauren Stapleton','Huimin Chen') " +
                    " AND b.TxDate = (SELECT max(c.TxDate) FROM max_adm.qImmunoKPRef c WHERE b.PatientID = c.PatientID)" +
                    " UNION" +
                    " SELECT distinct a.*,b.NurseCoord,b.Name,b.Fellow,a.TxDate" +
                    " FROM qImmunoReviewKP a,qImmunoReview b" +
                    " WHERE a.PatientID = b.PatientID " +
                    " AND b.NurseCoord in ('Colette Kaimakis','Lauren Stapleton') " +
                    " AND b.ReferralDate = (SELECT max(c.ReferralDate) FROM qImmunoReview c WHERE b.PatientID = c.PatientID)" +
                    " AND NOT EXISTS (SELECT * FROM max_adm.qImmunoKPRef d WHERE b.PatientID = d.PatientID)" +
                    " ORDER BY " + qSort;
                }

                else if (NurseCoord == "Chris/Janette")
                {
                    if (sort == null || sort == "") qSort = "a.LastName,a.FirstName,a.LabDate";

                    mySql = "SELECT distinct a.*,b.NurseCoord,b.Name,b.Fellow,b.TxDate" +
                   " FROM qImmunoReviewKP a,max_adm.qImmunoKPRef b" +
                   " WHERE a.PatientID = b.PatientID " +
                   " AND b.NurseCoord in ('Chris Lee','Janette Morantes') " +
                   " AND b.TxDate = (SELECT max(c.TxDate) FROM max_adm.qImmunoKPRef c WHERE b.PatientID = c.PatientID)" +
                   " UNION" +
                   " SELECT distinct a.*,b.NurseCoord,b.Name,b.Fellow,a.TxDate" +
                   " FROM qImmunoReviewKP a,qImmunoReview b" +
                   " WHERE a.PatientID = b.PatientID " +
                   " AND b.NurseCoord in ('Chris Lee','Janette Morantes') " +
                   " AND b.ReferralDate = (SELECT max(c.ReferralDate) FROM qImmunoReview c WHERE b.PatientID = c.PatientID)" +
                   " AND NOT EXISTS (SELECT * FROM max_adm.qImmunoKPRef d WHERE b.PatientID = d.PatientID)" +
                   " ORDER BY " + qSort;
                }

                else if (NurseCoord.Length > 0)
                {
                    if (sort == null || sort == "") qSort = "a.LastName,a.FirstName,a.LabDate";

                    sqld = " AND " + fNurseCoord + " = '" + NurseCoord + "'";
                    mySql = "SELECT distinct a.*,b.NurseCoord,b.Name,b.Fellow,b.TxDate" +
                    " FROM qImmunoReviewKP a,max_adm.qImmunoKPRef b" +
                    " WHERE a.PatientID = b.PatientID" + sqld +
                    " AND b.TxDate = (SELECT max(c.TxDate) FROM max_adm.qImmunoKPRef c WHERE b.PatientID = c.PatientID)" +
                    " UNION" +
                    " SELECT distinct a.*,b.NurseCoord,b.Name,b.Fellow,a.TxDate" +
                    " FROM qImmunoReviewKP a,qImmunoReview b" +
                    " WHERE a.PatientID = b.PatientID" + sqld +
                    " AND b.ReferralDate = (SELECT max(c.ReferralDate) FROM qImmunoReview c WHERE b.PatientID = c.PatientID)" +
                    " AND NOT EXISTS (SELECT * FROM max_adm.qImmunoKPRef d WHERE b.PatientID = d.PatientID)" +
                    " ORDER BY " + qSort;
                }
                else
                {
                    mySql = "SELECT distinct a.*,b.NurseCoord,b.Name,b.Fellow,b.TxDate" +
                    " FROM qImmunoReviewKP a,max_adm.qImmunoKPRef b" +
                    " WHERE a.PatientID = b.PatientID" +
                    " AND b.TxDate = (SELECT max(c.TxDate) FROM max_adm.qImmunoKPRef c WHERE b.PatientID = c.PatientID)" +
                    " UNION" +
                    " SELECT distinct a.*,b.NurseCoord,b.Name,b.Fellow,a.TxDate" +
                    " FROM qImmunoReviewKP a,qImmunoReview b" +
                    " WHERE a.PatientID = b.PatientID" +
                    " AND b.ReferralDate = (SELECT max(c.ReferralDate) FROM qImmunoReview c WHERE b.PatientID = c.PatientID)" +
                    " AND NOT EXISTS (SELECT * FROM max_adm.qImmunoKPRef d WHERE b.PatientID = d.PatientID)" +
                    " ORDER BY " + qSort ;
                }
            }
            else if (list == "liver")
            {
                if (Attending.Length > 0) sqld = " AND isnull(b.Name,'(unassigned)') = '" + Attending + "'";
                else if (GroupReview == "Hepatologist") sqld = " AND (a.ImmunoMD IS NULL OR a.ImmunoMD in ('','Hepatologist','Nephrologist/Hepatologist'))";
                else if (GroupReview == "Liver Surgeon") sqld = " AND (a.ImmunoMD IS NULL OR a.ImmunoMD in ('','Liver Surgeon','Reyes','Nephrologist/Liver Surgeon'))";
                else if (NurseCoord.Length > 0) sqld = " AND " + fNurseCoord + " = '" + NurseCoord + "'";

                mySql = "SELECT distinct a.*,b.Name,a.ImmunoMD" +
                " FROM " + qImmunoReview + " a left join Attendings b ON a.SurgeonUPIN = b.UPIN" +
                " WHERE a.ReferralDate = (SELECT max(w.ReferralDate) FROM Workup w WHERE a.PatientID = w.PatientID AND w.NurseCoordID in ('171','569') AND w.Status in ('Transplanted','Graft Failure','In Workup'))" + sqld +
                " ORDER BY a.LastName,a.FirstName,a.LabDate";
            }
            else
            {
                if (Attending.Length > 0) sqld = " AND isnull(b.Name,'(unassigned)') = '" + Attending + "'";
                else if (NurseCoord.Length > 0) sqld = " AND " + fNurseCoord + " = '" + NurseCoord + "'";
                sqld = sqld + " AND a.LabDate >= '" + DateTime.Now.AddMonths(-monthsBack) + "'";

                mySql = "SELECT distinct a.*,b.Name" +
                " FROM " + qImmunoReview + " a left join " + list + "Attendings b ON a.SurgeonUPIN = b.UPIN" +
                " WHERE a.ReferralDate = (SELECT max(w.ReferralDate) FROM Workup" + list + " w WHERE a.PatientID = w.PatientID AND w.Status in ('Transplanted','Graft Failure'))" + sqld +
                " ORDER BY a.LastName,a.LabDate";
            }
            if (Request["update"] == "1")
            {
                employeeName = function.GetEmployeeInfo("EmployFName",user_id,app,conn_maxStr)+" "+function.GetEmployeeInfo("EmployLName",user_id,app,conn_maxStr);
                sql = new SqlCommand(mySql,conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    if (Request["txtRemoved" + rs["ReviewID"]] == "1")
                    {
                        sql1 = new SqlCommand("UPDATE ImmunoReview SET Removed" + list + " = 1,RemovedDate = '" + nowDt + "',RemovedBy = '" + employeeName.Replace("'", "''") + " " + nowDt + "'" +
                        " WHERE ReviewID = "+rs["ReviewID"],conn_max1);
                        sql1.ExecuteNonQuery();
                        sql1 = new SqlCommand("UPDATE ImmunoReview SET Removed = 1" +
                        " WHERE ReviewID = "+rs["ReviewID"] +
                        " AND RemovedKP = 1 AND RemovedLiver = 1 AND RemovedHeart = 1 AND RemovedLung = 1 AND RemovedVCA = 1",conn_max1);
                        sql1.ExecuteNonQuery();
                    }
                    if (Request["txtComments" + rs["ReviewID"]] != null)
                    {
                        sql1 = new SqlCommand("UPDATE ImmunoReview SET Comments = '"+function.sqlStr(Request["txtComments" + rs["ReviewID"]])+"' WHERE ReviewID = "+rs["ReviewID"],conn_max1);
                        sql1.ExecuteNonQuery();
                    }                    
                }
                rs.Close();
                conn_max.Close();
                conn_max1.Close();
                conn_mindU.Close();
                conn_mindH.Close();
                Response.Redirect("immunosupList.aspx?process=1&list=" + list);
            }
            sql = new SqlCommand(mySql,conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                MRN = "U" + rs["HospitalNum"].ToString().Replace("-", "");
                PtStatus = rs["PatientStatus"].ToString();
                origin = rs["Origin"].ToString().Trim();
                labsFound = true;
                bgColor = "white";
                MDFlagColor = "white";
                if (list == "kp" && rs["MDImmunoFlag"].ToString() == "red") MDFlagColor = "#F3D5D5";
                if (list == "kp" && rs["MDImmunoFlag"].ToString() == "green") MDFlagColor = "#D5F3D8";
                if (list == "liver" && rs["MDImmunoFlag"].ToString() == "red") MDFlagColor = "#F3D5D5";
                if (list == "liver" && rs["MDImmunoFlag"].ToString() == "purple") MDFlagColor = "#D8CEF6";
                immunoLevels = "";
                delim = "";
                if (rs["Middlename"].ToString().Length > 0) midInit = rs["Middlename"].ToString().Substring(0,1);
                else midInit = "";
                
                if (origin == "External" || origin.Length == 0)
                {
                    // get external immuno levels
                    origin = "External";
                    sql1 = new SqlCommand("SELECT * FROM qLabValues " +
                    " WHERE PatientID = '" + rs["PatientID"] + "'" +
                    " AND LabNum in (" + labNums + ")" +
                    " AND LabDate = '" + rs["LabDate"] + "'", conn_max1);
                    rs1 = sql1.ExecuteReader();
                    while (rs1.Read())
                    {
                        immunoLevels = immunoLevels + delim + rs1["LabType"] + ": " + rs1["LabValue"];
                        delim = "<br>";
                    }
                    rs1.Close();
                }
                else
                {
                    // see if labs exist
                    mySql = "SELECT b.collect_dttm" +
                    " FROM pat_id i1,pat_id i2,lab_batt b" +
                    " WHERE i1.id = '" + MRN + "'" +
                    " AND i1.ent_id = i2.ent_id" +
                    " AND i2.id = b.pat_no " +
                    " AND b.result_status in ('F','P')" +
                    " AND b.collect_dttm = '" + rs["LabDate"] + "'";
                    if (origin == "HMC") sqlm = new SqlCommand(mySql, conn_mindH);
                    else sqlm = new SqlCommand(mySql, conn_mindU);
                    rsm = sqlm.ExecuteReader();
                    if (!rsm.Read()) labsFound = false;
                    rsm.Close();

                    if (labsFound)
                    {
                        // get internal immuno levels
                        mySql = "SELECT DISTINCT mcode=trim(m.mcode),b.result_status,r.result,result_txt=trim(t.lab_result_txt)" +
                        " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" +
                        " LEFT JOIN lab_result_txt t" +
                        " ON r.pat_no = t.pat_no" +
                        " AND r.lab_result_seq = t.lab_result_seq" +
                        " AND t.lab_result_txt_order = 0" +
                        " AND t.note_no = 0," +
                        " mcode m" +
                        " WHERE i1.id = '" + MRN + "'" +
                        " AND i1.ent_id = i2.ent_id" +
                        " AND i2.id = b.pat_no " +
                        " AND b.result_status in ('F','P')" +
                        " AND b.collect_dttm = '" + rs["LabDate"] + "'" +
                        " AND b.pat_no = r.pat_no" +
                        " AND b.lab_batt_seq = r.lab_batt_seq" +
                        " AND r.test_mcode_seq = m.mcode_seq" +
                        " AND m.mcode in (" + labCodes + ")";
                        if (origin == "HMC") sqlm = new SqlCommand(mySql, conn_mindH);
                        else sqlm = new SqlCommand(mySql, conn_mindU);
                        rsm = sqlm.ExecuteReader();
                        while (rsm.Read())
                        {
                            result = "";
                            if ((String)rsm["result_status"] == "P")
                            {
                                result = "Pending";
                                if (app == "" || app == "heart") bgColor = "#d3d3d3";
                            }
                            if (rsm["result"].ToString().Length > 0) result = result + " " + rsm["result"].ToString();
                            else result = result + " " + rsm["result_txt"].ToString();
                            if (result.Length > 0)
                            {
                                immunoLevels = immunoLevels + delim + rsm["mcode"] + ":" + result;
                                delim = "<br>";
                            }
                        }
                        rsm.Close();
                    }
                }

                

                // get room number
                sqlm = new SqlCommand("SELECT trim(isnull(t.unit_cd,'')),sv.hosp_id" +
                " FROM patient p,sv_ip s,transfer t left join service sv on t.svc_cd = sv.svc_cd" +
                " WHERE p.pat_no = '" + MRN + "'" +
                " AND p.pat_no = s.pat_no" +
                " AND s.pat_no = t.pat_no" +
                " AND s.sv_seq = t.sv_seq" +
                " AND isnull(s.disch_dt,'') = ''" +
                " AND isnull(t.eff_thru_dttm,'') = ''" +
                " AND t.last_trans = 'y'", conn_mindU);
                rsm = sqlm.ExecuteReader();
                if (rsm.Read()) unitNum = rsm[1].ToString() + " " + rsm[0].ToString();
                else unitNum = "";
                rsm.Close();

                // getLiverGoal
                    livergoal = "";
                    sql1 = new SqlCommand("SELECT Med1,Med1Goal,Med2,Med2Goal,Med3,Med3Goal" + 
                    " FROM ImmunoMaintPlan" +
                    " WHERE PatientID = '" + rs["PatientID"] + "'" +
                    " ORDER BY StartMaintPlan desc", conn_max1);
                    rs1 = sql1.ExecuteReader();
                    if (rs1.Read())
                    {
                        if (rs1["Med1Goal"].ToString().Length > 0) livergoal =  "<i>" + rs1["Med1"] + " goal : " + rs1["Med1Goal"];
                        if (rs1["Med2Goal"].ToString().Length > 0) livergoal =  "<i>" + livergoal + ", " + rs1["Med2"] + " goal: " + rs1["Med2Goal"];
                        if (rs1["Med3Goal"].ToString().Length > 0) livergoal =  "<i>" + livergoal + ", " + rs1["Med3"] + " goal: " + rs1["Med3Goal"];
                     }
                   rs1.Close();
                
                if (origin != "External" && !labsFound && rs["LabStatus"].ToString() == "P" && rs["NoChange"].ToString().Length == 0)
                {
                    /*
                    sql1 = new SqlCommand("UPDATE ImmunoReview SET Removed"+list+" = 1,RemovedDate = '" + nowDt + "',RemovedBy = 'MAX " + nowDt + "'" +
                    " WHERE ReviewID = "+rs["ReviewID"],conn_max1);
                    sql1.ExecuteNonQuery();
                    sql1 = new SqlCommand("UPDATE ImmunoReview SET Removed = 1" +
                    " WHERE ReviewID = "+rs["ReviewID"] +
                    " AND RemovedKP = 1 AND RemovedLiver = 1 AND RemovedHeart = 1 AND RemovedLung = 1 AND RemovedVCA = 1",conn_max1);
                    sql1.ExecuteNonQuery();
                    */
                }
                else
                {
                    Response.Write("<tr bgcolor=" + bgColor + ">" );
                    if (user_id == "myeager") Response.Write("<td>&nbsp;</td>");
                    else Response.Write("<td align=center><input type=checkbox name=txtRemoved" + rs["ReviewID"] + " value=1></td>");
                    if (list == "kp") Response.Write("<td align=center bgcolor=" + MDFlagColor + " ><a target=_top href=" + app + "/default.aspx?tab=immunp&page=immunosup.aspx&app=" + app + "&list=" + list + "&sort=" + sort + "&ID=" + rs["PatientID"] + "&MRN=" + MRN + ">" + rs["Lastname"] + ", " + rs["Firstname"] + " " + midInit + "</a><br><font size=-6>" + rs["PatientStatus"] + "</font></td><td align=center><font size=-6>" + rs["KidneyType"] + " " + function.trimTime(rs["TxDate"].ToString()) + "&nbsp;</font></td>");
                    else Response.Write("<td align=center bgcolor=" + MDFlagColor + "><a target=_top href=" + app + "/default.aspx?tab=immunp&page=immunosup.aspx&app=" + app + "&list=" + list + "&ID=" + rs["PatientID"] + "&MRN=" + MRN + ">" + rs["Lastname"] + ", " + rs["Firstname"] + " " + midInit + "</a></td>");
                    Response.Write("<td align=center>" + unitNum + "&nbsp;</td>" +
                    "<td align=center>" + MRN + "</td>" +
                    "<td align=center>" + function.trim12AM(rs["LabDate"].ToString()) + "</td>" +
                    "<td align=center>" + origin + "</td>" );
                    if (list == "liver") Response.Write("<td align=center>" + immunoLevels + "<br><font color=green>" + livergoal + "&nbsp;</font></td>");
                    else Response.Write("<td align=center>" + immunoLevels + "&nbsp;</td>");
                    if (list == "kp")
                    {
                        // get previous completed appt date
                        sqlm = new SqlCommand("SELECT max(appt_start_dttm) FROM appt_sch" +
                        " WHERE pat_no = '" + MRN + "'" +
                        " AND appt_poc in ('046','079','536','538','535','545','564','565','534','544','537')" +
                        " AND appt_start_dttm <= getdate()" +
                        " AND rev_status = 'A'" +
                        " AND appt_status in ('AR','COM')", conn_mindU);
                        rsm = sqlm.ExecuteReader();
                        if (rsm.Read() && rsm[0].ToString().Length > 0) Response.Write("<td align=center>" + rsm[0] + "</td>");
                        else Response.Write("<td align=center>&nbsp;</td>");
                        rsm.Close();
                    }
                    if (list == "kp" || list == "lung" || list == "vca")
                    {
                        // get scheduled appt date
                        if (list == "kp") apptLoc = "'046','079','536','538','535','545','564','565','534','544','537'";
                        else if (list == "lung") apptLoc = "'034','041','406','554','555'";
                        else apptLoc = "'046','056'";
                        sqlm = new SqlCommand("SELECT min(appt_start_dttm) FROM appt_sch" +
                        " WHERE pat_no = '" + MRN + "'" +
                        " AND appt_poc in (" + apptLoc + ")" +
                        " AND appt_start_dttm > getdate()" +
                        " AND rev_status = 'A'" +
                        " AND appt_status = 'SCH'", conn_mindU);
                        rsm = sqlm.ExecuteReader();
                        if (rsm.Read() && rsm[0].ToString().Length > 0) Response.Write("<td align=center>" + rsm[0] + "</td>");
                        else Response.Write("<td align=center>&nbsp;</td>");
                        rsm.Close();
                    }

                    if (list != "lung" && list != "vca") Response.Write("<td align=center>" + rs["NurseCoord"].ToString() + "&nbsp;</td><td align=center>" + rs["Name"].ToString() + "&nbsp;</td>");
                    if (list == "kp") Response.Write("<td align=center>" + rs["Fellow"] + "&nbsp;</td>");
                    if (list == "liver" || list == "heart") Response.Write("<td align=center>" + rs["ImmunoMD"].ToString() + "&nbsp;</td>");
                    Response.Write("<td align=center>" + rs["MDReview"].ToString() + "<br>" + rs["ReviewDate"] + "&nbsp;</td>" +
                    "<td align=center>");

                    if (rs["NoChange"].ToString() == "False")
                    {
                        if (list == "lung" || list == "vca") Response.Write("New Order");
                        else Response.Write("Change Dose");
                        if ((list == "kp") && rs["MDReview"].ToString() == "Rasha Alawieh, MD" && rs["Agree"].ToString() == "True") Response.Write("<br><font color=green>MD Agreed</font>");
                        if (rs["SirolOrder"].ToString().Length > 0) Response.Write("<br>Sirol: " + rs["SirolOrder"]);
                        if (rs["EverolOrder"].ToString().Length > 0) Response.Write("<br>Everol: " + rs["EverolOrder"]);
                        if (rs["CSAOrder"].ToString().Length > 0) Response.Write("<br>CSA: " + rs["CSAOrder"]);
                        if (rs["TacroOrder"].ToString().Length > 0) Response.Write("<br>Tacro: " + rs["TacroOrder"]);
                        if (rs["MMFOrder"].ToString().Length > 0)
                        {
                            if (list == "heart") Response.Write("<br>Antimetabolite: " + rs["MMFOrder"]);
                            else Response.Write("<br>MMF: " + rs["MMFOrder"]);
                        }
                    }
                    else if (rs["NoChange"].ToString() == "True")
                    {
                        Response.Write("No Change");
                        if ((list == "kp") && rs["MDReview"].ToString() == "Rasha Alawieh, MD" && rs["Agree"].ToString() == "True") Response.Write("<br><font color=green>MD Agreed</font>");
                        if (list != "kp" && (PtStatus.IndexOf("Post Kidney") == -1) && (userJob == "Nurse" || user_id == "gibbok" )) Response.Write("<br><a href=" + max1Url + "vbs/" + letterNoImmunoChange + "ID=" + rs["PatientID"] + "&Review=" + rs["ReviewID"] + " target=report>Patient Letter</a>");
                    }
                    Response.Write("&nbsp;</td>");
                    if (list == "kp" || list == "liver" || list == "vca")
                    {
                        if (rs["MDReview"].ToString().Length > 0) Response.Write("<td>" + rs["Comments"].ToString() + "<br>" + rs["Addendum"].ToString() + "<br>" + rs["OtherComment"].ToString() + "&nbsp;</td></tr>\n");
                        else Response.Write("<td>" + rs["Addendum"].ToString() + "<br><textarea style='font:8pt Arial' rows=2 cols=50 maxlength=1000 name=txtComments" + rs["ReviewID"] + ">" + rs["Comments"].ToString() + "</textarea><br>" + rs["OtherComment"].ToString() + "&nbsp;</td></tr>\n");
                    }
                    else
                    {
                        if (rs["MDReview"].ToString().Length > 0) Response.Write("<td>" + rs["Comments"].ToString() + "<br>" + rs["Addendum"].ToString() + "&nbsp;</td></tr>\n");
                        else Response.Write("<td>" + rs["Addendum"].ToString() + "<textarea style='font:8pt Arial' rows=2 cols=50 maxlength=1000 name=txtComments" + rs["ReviewID"] + ">" + rs["Comments"].ToString() + "</textarea></td></tr>\n");
                    }
                 }
            }
            rs.Close();
            Response.Write("</table>");
            if (list == "liver" && userJob == "MD") Response.Write("<input type=hidden name=Action value=Save><input type=submit name=btnSubmit value=Save>");
            if (userJob == "Nurse") Response.Write("<input type=hidden name=Action value=Save><input type=submit name=btnSubmit value=Save>");
            Response.Write("</form></body></html>");
            conn_max.Close();
            conn_max1.Close();
            conn_mindU.Close();
            conn_mindH.Close();
        }
    }
}