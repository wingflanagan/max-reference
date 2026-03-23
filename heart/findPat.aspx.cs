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

namespace TxEpic.max.heart
{
    public partial class findPat : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String mySql = "", MRN = "", lName = "", fName = "", Alert;
            int cnt = 0;
            SqlConnection conn_max, conn_max1;
            SqlCommand sql, sql1;
            SqlDataReader rs, rs1;

            if (Request["action"] != null)
            {
                if (Request["action"] == "add")
                {
                    Response.Redirect(Session["max1Url"]+"/vbs/heart/patient/addPatient.asp?Action=Get Data&txtHospitalNum=" + Request["txtHospitalNum"].Trim());
                    return;
                }
                MRN = Request["MRN"].ToUpper();
                lName = Request["lName"].Trim();
                fName = Request["fName"].Trim();

                if (Request["action"] == "query")
                {
                    Response.Write("<script language=javascript>\n" +
                    "function doProcess(){location.replace(\"findPat.aspx?action=rpt&MRN=" + MRN + "&lName=" + lName + "&fName=" + fName + "\");}\n" +
                    "</script>\n" +
                    "<body onLoad='javascript:doProcess();return false'>\n" +
                    "<p align=center><font face=arial size=2><b>Please wait...</b></font><br><br>\n" +
                    "<img src=/wait.gif></p>\n" +
                    "</body>");
                    return;
                }
            }
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<HTML><HEAD><TITLE>MAX Find Patient</TITLE></HEAD>\n" +
            "<BODY OnLoad='document.findPat.lName.focus()' bgcolor=white>\n" +
            "<FORM Name=findPat ACTION=findPat.aspx?action=query METHOD=Post>\n" +
            "<BR><B>Enter UWMC MRN: <INPUT Name=MRN Value='" + MRN + "' TYPE=text SIZE=8> U####### or #######\n" +
            "<P>Or Enter Last Name: <INPUT Name=lName Value=\"" + lName + "\" TYPE=text SIZE=12> and/or First Name: <INPUT Name=fName Value=\"" + fName + "\" TYPE=text SIZE=8></P></B>\n" +
            "<P><INPUT TYPE=Submit VALUE=Submit></P></FORM>\n");

            if (Request["action"] == "rpt" && (MRN.Length > 0 || lName.Length > 0 || fName.Length > 0))
            {
                Response.Write("<TABLE class=list><TR>\n" +
                "<TD class=listHdr>Name</TD>" +
                "<TD class=listHdr>Type</TD>" +
                "<TD class=listHdr>MRN</TD>" +
                "<TD class=listHdr>DOB</TD>" +
                "<TD class=listHdr>Status</TD>" +
                "<TD class=listHdr>MD</TD>" +
                "<TD class=listHdr>Flag</TD></TR>\n");

                if (MRN.Length > 0)
                    mySql = " AND replace(HospitalNum,'-','') = '" + MRN.Replace("-","").Replace("U","").Replace(" ","") + "'";
                else
                {
                    if (lName.Length > 0) mySql = mySql + " AND LastName like '" + lName.Replace("'","''") + "%'";
                    if (fName.Length > 0) mySql = mySql + " AND FirstName like '" + fName.Replace("'","''") + "%'";
                }
                conn_max = new SqlConnection();
                conn_max.ConnectionString = (String)Session["conn_max"];
                conn_max.Open();
                conn_max1 = new SqlConnection();
                conn_max1.ConnectionString = (String)Session["conn_max"];
                conn_max1.Open();

                sql = new SqlCommand("SELECT * FROM qAllPatients WHERE HeartPatient=1" + mySql + " ORDER BY LastName,FirstName", conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    Response.Write("<TR><TD class=list><A target=_top HREF=default.aspx?tab=demog&page=vbs/heart/patient/demographic.asp&ID=" +
                    rs["PatientID"] + "&MRN=U" + rs["HospitalNum"] + "><FONT COLOR=PURPLE>" + rs["LastName"] + ", " + rs["FirstName"] + " " + rs["MiddleName"] + "</A></TD>" +
                    "<TD class=list>" + rs["PatientType"] + "</TD>" +
                    "<TD class=list>U" + rs["HospitalNum"] + "</TD>" +
                    "<TD class=list>" + function.trimTime(rs["DOB"].ToString()) + "</TD>" +
                    "<TD class=list>" + rs["HeartPatientStatus"] + "</TD>");

                    sql1 = new SqlCommand("SELECT Name " +
                    " FROM qHeartNurseEmail WHERE PatientID = " + rs["PatientID"] +
                    " ORDER BY ReferralDate desc",conn_max1);
                    rs1 = sql1.ExecuteReader();
                    if (rs1.Read()) Response.Write("<TD class=list>" + rs1["Name"] + "</TD>");
                    else Response.Write("<TD class=list></TD>");
                    rs1.Close();
                    if (rs["FlagStartDate"].ToString().Length > 0 && rs["FlagEndDate"].ToString().Length > 0)
                    {
                        if ((DateTime)rs["FlagStartDate"] <= DateTime.Now && (DateTime)rs["FlagEndDate"] >= DateTime.Now)
                        {
                            if (rs["Alert"].ToString().Length > 0) Alert = "; " + rs["Alert"];
                            else Alert = "";
                            Response.Write("<TD class=list>" + rs["Flag"] + Alert + "</TD></TR>\n");
                        }
                    }
                    else Response.Write("<TD class=list>" + rs["Alert"] + "</TD></TR>\n");
                    ++cnt;
                }
                rs.Close();
                conn_max.Close();
                conn_max1.Close();
                if (cnt == 0) Response.Write("<TR><TD class=list colspan=8 align=center>No Patients Found</TD></TR>\n");
                Response.Write("</TABLE>\n");
            }
            if (Request["action"] == "rpt" && (bool)Session["HeartFullAccess"])
            {
                Response.Write("<FORM Name=findPat ACTION=findPat.aspx?action=add METHOD=Post>\n" +
                "<b>Add new patient:</b> U<input type=text name=txtHospitalNum size=8 maxlength=7> ####### "+
                "<input type=submit name=btnSubmit value='&nbsp;go!&nbsp;'></FORM>");
            }
            Response.Write("</CENTER></BODY></HTML>");
        }
    }
}