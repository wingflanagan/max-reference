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
    public partial class pgdData : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            String patientId=Request["ID"],referralId=Request["Referral"],txId=Request["Tx"],sqld;
            String conn_maxStr=(String)Session["conn_max"],userJob=function.GetEmployeeInfo("Job",(String)Session["user_id"],"lung",conn_maxStr);
            int reviewId;
            SqlCommand sql;
            SqlDataReader rs=null;
            SqlConnection conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>MAX PGD Data</title></head>\n" + function.GetPatHdr(patientId,conn_maxStr) +
            "<form action=pgdData.aspx?ID="+patientId+"&Referral="+referralId+"&Tx="+txId+"&update=1 method=post>\n" +
            "<p/><table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>\n" +
            "<tr bgcolor=lightyellow><td align=center><b>PGD Data</td><td align=center><b>On Admit</td><td align=center><b>24 Hours</td><td align=center><b>48 Hours</td><td align=center><b>72 Hours</td></tr>\n");
            
            if (Request["update"] == "1")
            {
                sql = new SqlCommand("UPDATE LungPgdData SET" +
                " PaO2 = '" + Request["PaO2"] + "'" +
                ",PaO224 = '" + Request["PaO224"] + "'" +
                ",PaO248 = '" + Request["PaO248"] + "'" +
                ",PaO272 = '" + Request["PaO272"] + "'" +
                ",FiO2 = '" + Request["FiO2"] + "'" +
                ",FiO224 = '" + Request["FiO224"] + "'" +
                ",FiO248 = '" + Request["FiO248"] + "'" +
                ",FiO272 = '" + Request["FiO272"] + "'" +
                ",BilInf = " + toBit(Request["BilInf"]) +
                ",BilInf24 = " + toBit(Request["BilInf24"]) +
                ",BilInf48 = " + toBit(Request["BilInf48"]) +
                ",BilInf72 = " + toBit(Request["BilInf72"]) +
                ",ECLS = " + toBit(Request["ECLS"]) +
                ",ECLS24 = " + toBit(Request["ECLS24"]) +
                ",ECLS48 = " + toBit(Request["ECLS48"]) +
                ",ECLS72 = " + toBit(Request["ECLS72"]) +
                ",Grade = '" + Request["Grade"] + "'" +
                ",Grade24 = '" + Request["Grade24"] + "'" +
                ",Grade48 = '" + Request["Grade48"] + "'" +
                ",Grade72 = '" + Request["Grade72"] + "'" +
                ",Vasop = '" + Request["Vasop"] + "'" +
                ",Vasop24 = '" + Request["Vasop24"] + "'" +
                ",Vasop48 = '" + Request["Vasop48"] + "'" +
                ",Vasop72 = '" + Request["Vasop72"] + "'" +
                " WHERE PatientID = " + patientId +
                " AND ReferralID = " + referralId +
                " AND TxID = " + txId,conn_max);
                sql.ExecuteNonQuery();
            }
            sqld = "SELECT * FROM LungPgdData" +
            " WHERE PatientID = " + patientId +
            " AND ReferralID = " + referralId +
            " AND TxID = " + txId;
            sql = new SqlCommand(sqld,conn_max);
            rs = sql.ExecuteReader();
            if (!rs.Read())
            {
                rs.Close();
                sql = new SqlCommand("INSERT INTO LungPgdData (PatientID,ReferralId,TxID) VALUES ("+Request["ID"]+","+Request["Referral"]+","+Request["Tx"]+")", conn_max);
                sql.ExecuteNonQuery();            
            }
            else rs.Close();
            sql = new SqlCommand(sqld,conn_max);
            rs = sql.ExecuteReader();
            rs.Read();
            Response.Write("<tr><td nowrap align=center>PaO2</td>" +
            "<td><input type=text style='font:10pt Arial' name=PaO2 value='" + rs["PaO2"] + "' size=4 maxlength=10 onkeyup=\"this.value=this.value.replace(/[^0-9\\.]/g,'')\"></td>" +
            "<td><input type=text style='font:10pt Arial' name=PaO224 value='" + rs["PaO224"] + "' size=4 maxlength=10 onkeyup=\"this.value=this.value.replace(/[^0-9\\.]/g,'')\"></td>" +
            "<td><input type=text style='font:10pt Arial' name=PaO248 value='" + rs["PaO248"] + "' size=4 maxlength=10 onkeyup=\"this.value=this.value.replace(/[^0-9\\.]/g,'')\"></td>" +
            "<td><input type=text style='font:10pt Arial' name=PaO272 value='" + rs["PaO272"] + "' size=4 maxlength=10 onkeyup=\"this.value=this.value.replace(/[^0-9\\.]/g,'')\"></td></tr>\n" +
            "<tr><td align=center>FiO2</td>" +
            "<td><input type=text style='font:10pt Arial' name=FiO2 value='" + rs["FiO2"] + "' size=4 maxlength=10 onkeyup=\"this.value=this.value.replace(/[^0-9\\.]/g,'')\"></td>" +
            "<td><input type=text style='font:10pt Arial' name=FiO224 value='" + rs["FiO224"] + "' size=4 maxlength=10 onkeyup=\"this.value=this.value.replace(/[^0-9\\.]/g,'')\"></td>" +
            "<td><input type=text style='font:10pt Arial' name=FiO248 value='" + rs["FiO248"] + "' size=4 maxlength=10 onkeyup=\"this.value=this.value.replace(/[^0-9\\.]/g,'')\"></td>" +
            "<td><input type=text style='font:10pt Arial' name=FiO272 value='" + rs["FiO272"] + "' size=4 maxlength=10 onkeyup=\"this.value=this.value.replace(/[^0-9\\.]/g,'')\"></td></tr>\n" +
            "<tr><td align=center>Bilateral Infiltrates</td>" +
            "<td align=center><input type=checkbox name=BilInf" + toChk((bool)rs["BilInf"]) + "></td>" +
            "<td align=center><input type=checkbox name=BilInf24" + toChk((bool)rs["BilInf24"]) + "></td>" +
            "<td align=center><input type=checkbox name=BilInf48" + toChk((bool)rs["BilInf48"]) + "></td>" +
            "<td align=center><input type=checkbox name=BilInf72" + toChk((bool)rs["BilInf72"]) + "></td></tr>\n" +
            "<tr><td align=center>ECLS</td>" +
            "<td align=center><input type=checkbox name=ECLS" + toChk((bool)rs["ECLS"]) + "></td>" +
            "<td align=center><input type=checkbox name=ECLS24" + toChk((bool)rs["ECLS24"]) + "></td>" +
            "<td align=center><input type=checkbox name=ECLS48" + toChk((bool)rs["ECLS48"]) + "></td>" +
            "<td align=center><input type=checkbox name=ECLS72" + toChk((bool)rs["ECLS72"]) + "></td></tr>\n" +
            "<tr><td align=center>PGD Grade</td>" +
            "<td align=center><select name=Grade><option></option><option value=0");
            if (rs["Grade"].ToString() == "0") Response.Write(" selected");
            Response.Write(">0</option><option value=1");
            if (rs["Grade"].ToString() == "1") Response.Write(" selected");
            Response.Write(">1</option><option value=2");
            if (rs["Grade"].ToString() == "2") Response.Write(" selected");
            Response.Write(">2</option><option value=3");
            if (rs["Grade"].ToString() == "3") Response.Write(" selected");
            Response.Write(">3</option></select></td>" +
            "<td align=center><select name=Grade24><option></option><option value=0");
            if (rs["Grade24"].ToString() == "0") Response.Write(" selected");
            Response.Write(">0</option><option value=1");
            if (rs["Grade24"].ToString() == "1") Response.Write(" selected");
            Response.Write(">1</option><option value=2");
            if (rs["Grade24"].ToString() == "2") Response.Write(" selected");
            Response.Write(">2</option><option value=3");
            if (rs["Grade24"].ToString() == "3") Response.Write(" selected");
            Response.Write(">3</option></select></td>" +
            "<td align=center><select name=Grade48><option></option><option value=0");
            if (rs["Grade48"].ToString() == "0") Response.Write(" selected");
            Response.Write(">0</option><option value=1");
            if (rs["Grade48"].ToString() == "1") Response.Write(" selected");
            Response.Write(">1</option><option value=2");
            if (rs["Grade48"].ToString() == "2") Response.Write(" selected");
            Response.Write(">2</option><option value=3");
            if (rs["Grade48"].ToString() == "3") Response.Write(" selected");
            Response.Write(">3</option></select></td>" +
            "<td align=center><select name=Grade72><option></option><option value=0");
            if (rs["Grade72"].ToString() == "0") Response.Write(" selected");
            Response.Write(">0</option><option value=1");
            if (rs["Grade72"].ToString() == "1") Response.Write(" selected");
            Response.Write(">1</option><option value=2");
            if (rs["Grade72"].ToString() == "2") Response.Write(" selected");
            Response.Write(">2</option><option value=3");
            if (rs["Grade72"].ToString() == "3") Response.Write(" selected");
            Response.Write(">3</option></select></td></tr>\n" +
            "<tr><td align=center>Cumulative Vasopressor Index</td>" +
            "<td><input type=text style='font:10pt Arial' name=Vasop value='" + rs["Vasop"] + "' size=4 maxlength=10 onkeyup=\"this.value=this.value.replace(/[^0-9\\.]/g,'')\"></td>" +
            "<td><input type=text style='font:10pt Arial' name=Vasop24 value='" + rs["Vasop24"] + "' size=4 maxlength=10 onkeyup=\"this.value=this.value.replace(/[^0-9\\.]/g,'')\"></td>" +
            "<td><input type=text style='font:10pt Arial' name=Vasop48 value='" + rs["Vasop48"] + "' size=4 maxlength=10 onkeyup=\"this.value=this.value.replace(/[^0-9\\.]/g,'')\"></td>" +
            "<td><input type=text style='font:10pt Arial' name=Vasop72 value='" + rs["Vasop72"] + "' size=4 maxlength=10 onkeyup=\"this.value=this.value.replace(/[^0-9\\.]/g,'')\"></td></tr></table>\n");
            rs.Close();
            if (userJob == "Nurse")
            {
                Response.Write("<input type=submit value=Save>");
                if (Request["update"] == "1") Response.Write("&nbsp;&nbsp;&nbsp;<font color=purple><b>Save Successful!</b></font>");
            }
            Response.Write("</form></body></html>");
            conn_max.Close();
        }
        
        // toChk
        protected String toChk(bool val)
        {
            if (val) return " checked";
            else return "";
        }
        
        // toBit
        protected int toBit(String val)
        {
            if (val == "on") return 1;
            else return 0;
        }
    }
}