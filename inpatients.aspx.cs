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
    public partial class inpatients : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String patientId = Request["ID"],  app = Request["app"],  oddColor = "#E0FFFF", evnColor = "white", bgColor = oddColor;
            String user_id = (String)Session["user_id"], conn_maxStr = (String)Session["conn_max"], RNName ="", unitCd="", MRN ;
            SqlCommand sql, sql1;
            SqlDataReader rs = null, rs1 = null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open(); 
            SqlConnection conn_max1 = new SqlConnection();
            conn_max1.ConnectionString = conn_maxStr;
            conn_max1.Open();

            Response.Write("<font color=#191995 size=3><b>Pre and Post Liver/Intestine Transplant Patients In House</b><br /> As of " + DateTime.Now + "</font>");
            Response.Write("<br><br></tr></table>\n<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>\n<tr><td align=center bgcolor=#dbdbdb><b>Patient Name</td><td align=center bgcolor=#dbdbdb><b>ABO</td><td align=center bgcolor=#dbdbdb><b>Listed MELD</td><td align=center bgcolor=#dbdbdb><b>UHospital Number</td><td align=center bgcolor=#dbdbdb><b>Patient Type</td><td align=center bgcolor=#dbdbdb><b>Organ</td><td align=center bgcolor=#dbdbdb><b>Patient Status</td><td align=center bgcolor=#dbdbdb><b>In House</td><td align=center bgcolor=#dbdbdb><b>Nurse Coordinator</td>");

            // display liver inpatients list
            sql = new SqlCommand("SELECT * " +
            " FROM max_adm.qLiverPatients" +
            " ORDER BY Organ, PatientStatus, LastName", conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                
                MRN = "U" + rs["HospitalNum"].ToString().Replace("-", "");
                unitCd = function.GetPatUnit(MRN, (String)Session["conn_mindU"]);

                if (unitCd.Length > 0)
                {

                    sql1 = new SqlCommand("SELECT EmployFName,EmployLName FROM qNurseEmail" +
                    " WHERE ReferralID = " + rs["ReferralID"] +
                    " ORDER BY EmployLName", conn_max1);
                    rs1 = sql1.ExecuteReader();
                    if (rs1.Read())
                    {
                        RNName = rs1["EmployFName"] + " " + rs1["EmployLName"].ToString();

                    }
                    rs1.Close();


                    Response.Write("<TR bgcolor=" + bgColor + "><TD align=center><A target=_top HREF=default.aspx?tab=demog&page=vbs/patient/summary.asp" +
                              "&ID=" + rs["PatientID"] + "&MRN=U" + rs["HospitalNum"] + "><FONT COLOR=PURPLE>" + rs["LastName"] + ", " + rs["FirstName"] + "</A></TD>");
                    Response.Write("<td align=center>" + rs["ABO"] + "&nbsp;</td>");
                    if (rs["Status"].ToString() == "Activated")
                    {
                        Response.Write("<td align=center>" + rs["MELDScore"] + "&nbsp;</td>");
                    }
                    else
                    { 
                        Response.Write("<td align=center>&nbsp;</td>"); 
                    }
                                     
                    Response.Write("<td align=center>" + MRN + "&nbsp;</td>");
                    Response.Write("<td align=center >" + rs["PatientType"] + "&nbsp;</td>");
                    Response.Write("<td align=center>" + rs["Organ"] + "&nbsp;</td>");
                    Response.Write("<td align=center>" + rs["PatientStatus"] + "&nbsp;</td>");
                    Response.Write("<td align=center>" + unitCd + "&nbsp;</td>");
                    Response.Write("<td align=center>" + RNName + "&nbsp;</td>");
                    Response.Write("</tr>\n");
                    if (bgColor == oddColor) bgColor = evnColor;
                    else bgColor = oddColor;
                }
                
            }
            Response.Write("</table>\n");

            rs.Close();


                       

            conn_max.Close();
            conn_max1.Close();
        }
    }
}