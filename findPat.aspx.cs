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
    public partial class findPat : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String mySql = "", MRN = "", lName = "", fName = "", DOB = "", NCInitial = "", MDInitial = "", SocialWorker = "", Alert, donorFlag, KTxDate ="" , PTxDate ="" , LTxDate ="" ;
           
            int cnt = 0;
            SqlConnection conn_max, conn_max1, conn_max2;
            SqlCommand sql, sql1, sql2;
            SqlDataReader rs, rs1, rs2;

            if (Request["action"] != null)
            {
                MRN = Request["MRN"];
                lName = Request["lName"].Trim();
                fName = Request["fName"].Trim();
            }
            if (Request["action"] == "query")
            {
                Response.Write("<script language=javascript>\n" +
                "function doProcess(){location.replace(\"findPat.aspx?action=rpt&MRN=" + MRN + "&lName=" + lName + "&fName=" + fName + "\");}\n" +
                "</script>\n" +
                "<body onLoad='javascript:doProcess();return false'>\n" +
                "<p align=center><font face=arial size=2><b>Please wait...</b></font><br><br>\n" +
                "<img src=wait.gif></p>\n" +
                "</body>");
                Response.End();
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
                "<TD class=listHdr>RN</TD>" +
                "<TD class=listHdr>MD</TD>" +
                "<TD class=listHdr>SW</TD>" +
                "<TD class=listHdr>Flag</TD>" +
              //"<TD class=listHdr>KP LTFU</TD>" + 
                "<TD class=listHdr>K TxDate</TD>" +
                "<TD class=listHdr>P TxDate</TD>" +
                "<TD class=listHdr>L TxDate</TD></TR>\n");

                if (MRN.Length > 0)
                    mySql = " AND replace(HospitalNum,'-','') = '" + MRN.Replace("-","").Replace("U","").Replace(" ","") + "'";
                else
                {
                    if (lName.Length > 0) mySql = mySql + " AND LastName like '" + lName.Replace("'","''") + "%'";
                    if (fName.Length > 0) mySql = mySql + " AND FirstName like '" + fName.Replace("'","''") + "%'";
                }
                if (!(bool)Session["IDFullAccess"]) mySql = mySql + " AND (KPLPatient=1 OR LiverTumorPatient=1) ";
                
                conn_max = new SqlConnection();
                conn_max.ConnectionString = (String)Session["conn_max"];
                conn_max.Open();
                conn_max1 = new SqlConnection();
                conn_max1.ConnectionString = (String)Session["conn_max"];
                conn_max1.Open();
                conn_max2 = new SqlConnection();
                conn_max2.ConnectionString = (String)Session["conn_max"];
                conn_max2.Open();

                if ((bool)Session["DonorFullAccess"])
                {
                    sql = new SqlCommand("SELECT * FROM qAllPatients WHERE 1=1" + mySql + " ORDER BY LastName,FirstName", conn_max);
                    rs = sql.ExecuteReader();
                }
                else
                {
                    sql = new SqlCommand("SELECT * FROM qAllPatients WHERE PatientType<>'Donor'" + mySql + " ORDER BY LastName,FirstName", conn_max);
                    rs = sql.ExecuteReader();
                }
                
                while (rs.Read())
                {
                    if (rs["PatientType"].ToString() == "Donor") donorFlag = "&donor=1";
                    else donorFlag = "";

                    if ((bool)Session["IDFullAccess"])
                    {
                        Response.Write("<TR><TD class=list><A target=_top HREF=default.aspx?tab=demog&page=vbs/patient/summary.asp" +
                        donorFlag + "&ID=" + rs["PatientID"] + "&MRN=U" + rs["HospitalNum"] + "><FONT COLOR=PURPLE>" + rs["LastName"] + ", " + rs["FirstName"] + " " + rs["MiddleName"] + "</A></TD>");
                    }
                    else if ((bool)Session["DonorFullAccess"] || rs["PatientType"].ToString() != "Donor")
                    {
                        Response.Write("<TR><TD class=list><A target=_top HREF=default.aspx?tab=demog&page=vbs/patient/summary.asp" +
                        donorFlag + "&ID=" + rs["PatientID"] + "&MRN=U" + rs["HospitalNum"] + "><FONT COLOR=PURPLE>" + rs["LastName"] + ", " + rs["FirstName"] + " " + rs["MiddleName"] + "</A></TD>");
                    }
                    else 
                    {
                        Response.Write("<TR><TD class=list>" + rs["LastName"] + ", " + rs["FirstName"] + " " + rs["MiddleName"] + "</TD>");
                    }

                    DOB = rs["DOB"].ToString();
                    Response.Write("<TD class=list>" + rs["PatientType"] + "</TD>" +
                    "<TD class=list>U" + rs["HospitalNum"] + "</TD>" +
                    "<TD class=list>" + DOB.Substring(0, DOB.IndexOf(" ")) + "</TD><TD class=list>" + rs["PatientStatus"] + "</TD>" +
                    
                    "" );

                    mySql = "SELECT EmployFInitial=left(EmployFName,1),EmployMInitial,EmployLInitial=left(EmployLName,1),SWInitial,HepInitials,NephInitials " +
                            " FROM qNurseEmail WHERE Status<>'Inactive' and Status<>'Died' and PatientID = " + rs["PatientID"] +
                            " ORDER BY ReferralDate ";
                    sql1 = new SqlCommand(mySql, conn_max1);
                    rs1 = sql1.ExecuteReader();
                    int cnt1 = 0;
                    NCInitial = "";
                    MDInitial = "";
                    SocialWorker = "";
                    while (rs1.Read())
                    {
                        SocialWorker = SocialWorker +"  "+ rs1["SWInitial"].ToString() ;
                        NCInitial = NCInitial +"  "+ rs1["EmployFInitial"].ToString() + rs1["EmployMInitial"].ToString() + rs1["EmployLInitial"].ToString() ;
                        MDInitial = MDInitial + "  " + rs1["HepInitials"].ToString() + " " + rs1["NephInitials"].ToString();
                        ++cnt1;
                    }

                    
                    Response.Write("<TD class=list>" + NCInitial + "</TD>" +
                         "<TD class=list>" + MDInitial + "</TD>" +
                         "<TD class=list>" + SocialWorker + "</TD>");
                   
                    rs1.Close();
                   
                    if (rs["FlagStartDate"].ToString().Length > 0 && rs["FlagEndDate"].ToString().Length > 0)
                    {
                        if ((DateTime)rs["FlagStartDate"] <= DateTime.Now && (DateTime)rs["FlagEndDate"] >= DateTime.Now)
                        {
                            if (rs["Alert"].ToString().Length > 0) Alert = "; " + rs["Alert"];
                            else Alert = "";
                            Response.Write("<TD class=list>" + rs["Flag"] + Alert + "</TD>");
                        }
                        else Response.Write("<TD class=list>" + rs["Alert"] + "</TD>");

                    }
                    else Response.Write("<TD class=list>" + rs["Alert"] + "</TD>");

                    //Response.Write("<TD class=list>" + rs["KPFUStatus"] + "</TD>");

                    mySql = "SELECT KidneyType, PancreasType, LiverType, TxDate, PatientID " +
                            " FROM Transplants WHERE PatientID = " + rs["PatientID"] +
                            " ORDER BY TxDate ";
                    sql2 = new SqlCommand(mySql, conn_max2);
                    KTxDate = "";
                    PTxDate = "";
                    LTxDate = "";
                    rs2 = sql2.ExecuteReader();
                    
                    while (rs2.Read())
                    {
                        if (rs2["KidneyType"].ToString().Length > 0) KTxDate = function.trimTime(rs2["TxDate"].ToString());
                        if (rs2["PancreasType"].ToString().Length > 0) PTxDate = function.trimTime(rs2["TxDate"].ToString());
                        if (rs2["LiverType"].ToString().Length > 0) LTxDate = function.trimTime(rs2["TxDate"].ToString());
                    }

                    Response.Write("<TD class=list>" + KTxDate + "</TD>" +
                         "<TD class=list>" + PTxDate + "</TD>" +
                         "<TD class=list>" + LTxDate + "</TD></TR>");

                    rs2.Close();
                    ++cnt;
                }
                rs.Close();
                conn_max.Close();
                conn_max1.Close();
                conn_max2.Close();
                if (cnt == 0) Response.Write("<TR><TD class=list colspan=8 align=center>No Patients Found</TD></TR>\n");
                Response.Write("</TABLE>\n");
            }
            if (Request["action"] == "rpt" && (bool)Session["FullAccess"])
            {
                String max1Url = (String)Session["max1Url"];
                Response.Write("<p>Add <a href=" + max1Url + "vbs/patient/addPatient.asp>new Patient</a>.</p>");
                //if ((bool)Session["DonorFullAccess"]) Response.Write("<p>Or add <a href=" + max1Url + "vbs/patient/donorIntake.asp>new Living Kidney Donor Referral</a> with Initial Screening.</p>");
                if ((bool)Session["DonorFullAccess"]) Response.Write("<p>Or add <a href=" + max1Url + "vbs/patient/donorIntakeLiver.asp>new Living Liver Donor Referral</a> with Initial Screening.</p>");
                //if ((bool)Session["LiverTumorFullAccess"]) Response.Write("<p>Or add <a href=" + max1Url + "vbs/livertumor/addPatientLiverTumor.asp>new Liver Tumor Patient</a> with intake screen.</p>");
                //if ((bool)Session["IDFullAccess"]) Response.Write("<p>Or add <a href="+max1Url+"vbs/ID/addPatientID.asp>new Infectious Disease Patient</a>.</p>");
            }
            Response.Write("</CENTER></BODY></HTML>");
        }
    }
}