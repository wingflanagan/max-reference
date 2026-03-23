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

namespace TxEpic.max.rpt
{
    public partial class staffTBDue : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String conn_maxStr=(String)Session["conn_max"],daysDue,oddColor="#E0FFFF",evnColor="white",bgColor=oddColor;
            SqlCommand sql;
            SqlDataReader rs=null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            function.LogAccess((String)Session["user_id"],"kpl",Request.ServerVariables["PATH_INFO"],null,null,conn_maxStr);

            Response.Write("<html><body bgcolor=white style='font:10pt Arial'><head><title>Staff TB Tests Due</title></head><center>\n" +
            "<b><font size=+1>UWMC Transplant Services</font><br>Staff TB Tests Due Before " + function.trimTime(DateTime.Now.AddDays(30).ToString()) + "</b><p/>" +
            "<TABLE BORDER=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>" +
            "<TR BGCOLOR=lightyellow><TD ALIGN=CENTER><B>Name</TD><TD ALIGN=CENTER><B>Staff ID</TD><TD ALIGN=CENTER><B>Email</TD><TD ALIGN=CENTER><B>Supervisor</TD><TD ALIGN=CENTER><B>Department</TD><TD ALIGN=CENTER><B>Last TB Test</TD><TD ALIGN=CENTER><B>TB Test Due</TD><TD ALIGN=CENTER><B>Days</TD></TR>\n");
            
            sql = new SqlCommand("SELECT Name=LastName+', '+FirstName,StaffID,Email,Department,Supervisor,TBLast,TBDue=DateAdd(yy,1,TBLast),days=DateDiff(dd,getdate(),DateAdd(yy,1,TBLast))" +
            " FROM Staff" +
            " WHERE Inactive = 0" +
            " AND TBLast is not null" +
            " AND DateDiff(dd,getdate(),DateAdd(yy,1,TBLast)) < 31" +
            " ORDER BY days,Name",conn_max);
            rs = sql.ExecuteReader();
            while (rs.Read())
            {
                if ((int)rs["days"] < 0) daysDue = "<font color=red>" + -(int)rs["days"] + " overdue";
                else daysDue = "<font color=purple>" + rs["days"] + " due";
                Response.Write("<TR BGCOLOR=" + bgColor + "><TD>" + rs["Name"] + "</TD>" +
                "<TD><a target=_blank href='\\staff.aspx?StaffID=" + rs["StaffID"] + "'>" + rs["StaffID"] + "</a></TD>" +
                "<TD>" + rs["Email"] + "&nbsp;</TD>" +
                "<TD>" + rs["Supervisor"] + "</TD>" +
                "<TD>" + rs["Department"] + "</TD>" +
                "<TD ALIGN=CENTER>" + function.trimTime(rs["TBLast"].ToString()) + "</TD><TD ALIGN=CENTER>" + function.trimTime(rs["TBDue"].ToString()) + "</TD><TD ALIGN=CENTER>" + daysDue + "</TD></TR>\n");
            	if (bgColor == oddColor) bgColor = evnColor;
            	else bgColor = oddColor;
            }
            rs.Close();
            conn_max.Close();
            Response.Write("</TABLE></center></body></html>");
            conn_max.Close();
        }
    }
}