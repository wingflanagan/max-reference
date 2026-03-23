using System;
using System.Collections;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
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
    public partial class emailFinancialNotif : System.Web.UI.Page
    {
        protected SqlConnection conn_max;
        protected void Page_Load(object sender, EventArgs e)
        {
            String MRN=Request["MRN"],patientId=Request["ID"],referralId=Request["Referral"],action=Request["action"],emails="",emailMsg,max1Url=(String)Session["max1Url"],conn_maxStr=(String)Session["conn_max"];
            int cnt=0;
            SqlCommand sql;
            SqlDataReader rs=null;
            conn_max = new SqlConnection();
            conn_max.ConnectionString = conn_maxStr;
            conn_max.Open();
            
            Response.Write("<link rel=stylesheet type=text/css href='max.css'/>\n" +
            "<html><body><head><title>Financial Counseling Notification</title></head>\n");
            
            if (action == "Preview Email")
            {
                sql = new SqlCommand("SELECT * FROM HeartEmailList WHERE List = 'Financial' ORDER BY Name",conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    if (Request["email"+rs["ListID"]] == "on")
                    {
                        if (emails.Length > 0) emails = emails + "; ";
                        emails = emails + (String)rs["Email"];
                    }
                }
                rs.Close();
                emailMsg = emailBody(action,MRN,patientId,referralId);
                Response.Write("<form action=emailFinancialNotif.aspx?MRN="+MRN+"&ID="+patientId+"&Referral="+referralId+" method=post>"+
                "<input type=submit name=action value='Send Email'><br><br>"+
                "<table cellpadding=2 cellspacing=0 style='font:10pt Arial'>"+
                "<tr valign=top><td><b>To:</td><td width=800>" + emails + "</td></tr>"+
                "<tr><td><b>Subject:</td><td>Heart Tx Financial Documents</td></tr></table><br>"+
                "<input type=hidden name=emails value='" + emails + "'><input type=hidden name=emailMsg value=\"" + emailMsg.Replace("\"","'") + "\">"+
                "<input type=hidden name=att1 value="+Request["att1"]+"><input type=hidden name=att2 value="+Request["att2"]+">"+
                emailMsg.Replace("\n","<br>")+
                "<p/><hr>Attachment 1<p/>"+emailAtt1(MRN,patientId,referralId)+
                "<p/><hr>Attachment 2<p/>"+emailAtt2(MRN,patientId,referralId));
            }
            else if (action == "Send Email")
            {
                function.SendMailAtt((String)Session["user_id"]+"@uw.edu",Request["emails"],(String)Session["user_id"]+"@uw.edu","Heart Tx Financial Documents",Request["emailMsg"],Request["att1"],Request["att2"],"","");
                Response.Write("<p><font color=purple><b>Email sent and you CCed!</b></font></p>");
            }
            else
            {
                Response.Write("<form action=emailFinancialNotif.aspx?MRN="+MRN+"&ID="+patientId+"&Referral="+referralId+" method=post>"+
                "<input type=submit name=action value='Preview Email'>"+
                "<table cellpadding=2 cellspacing=0 style='font:8pt Arial'>"+
                "<tr><td colspan=7 align=center>------- <a href="+max1Url+"\\vbs\\heart\\reports\\emailListUpd.asp?list=Financial target=_blank>Email List</a> -------</td></tr>");
                sql = new SqlCommand("SELECT * FROM HeartEmailList WHERE List = 'Financial' ORDER BY Name",conn_max);
                rs = sql.ExecuteReader();
                while (rs.Read())
                {
                    if (cnt == 7)
                    {
                        Response.Write("</tr><tr>");
                        cnt = 0;
                    }
                    Response.Write("<td><input type=checkbox checked name=email" + rs["ListID"] + ">" + rs["Name"] + "</td>");
                    ++cnt;
                }
                rs.Close();
                Response.Write("</table><p/>"+emailBody("",MRN,patientId,referralId));
            }
            conn_max.Close();
            Response.Write("</form></body></html>");
        }

        // emailBody
        protected String emailBody(String action,String MRN,String patientId,String referralId)
        {
            String timeStamp,att1,att2,htm="",att;
            if (action == "")
            {
                DateTime nowDt=DateTime.Now;
                timeStamp = nowDt.Year + nowDt.Month.ToString("00") + nowDt.Day.ToString("00") + nowDt.Hour.ToString("00") + nowDt.Minute.ToString("00") + nowDt.Second.ToString("00");
                att1 = "C:\\temp\\Procurement_"+MRN+"_"+timeStamp+".htm";
                att2 = "C:\\temp\\Charges_"+MRN+"_"+timeStamp+".htm";
                
                SqlCommand sql = new SqlCommand("SELECT * FROM PatientDemographic WHERE PatientID = " + patientId,conn_max);
                SqlDataReader rs = sql.ExecuteReader();
                rs.Read();
                htm = "<div bgcolor=white style='font:10pt Arial'>"+
                "<textarea style='font:10pt Arial' rows=5 cols=100 name=body1>"+
                "Attached are the heart procurement financial documents for "+rs["FirstName"]+" "+rs["LastName"]+" (U"+rs["HospitalNum"].ToString().Replace("-","") + ").</textarea>"+
                "<input type=hidden name=att1 value="+att1+"><input type=hidden name=att2 value="+att2+"></div>";
                rs.Close();
                
                att = emailAtt1(MRN,patientId,referralId);
                StreamWriter outHtm = new StreamWriter(att1);
                outHtm.WriteLine(att);
                outHtm.Close();
                htm = htm + "<hr>Attachment 1<p/>"+att;
                
                att = emailAtt2(MRN,patientId,referralId);
                outHtm = new StreamWriter(att2);
                outHtm.WriteLine(att);
                outHtm.Close();
                htm = htm + "<p/><hr>Attachment 2<p/>"+att;
            }
            else
            {
                htm = "<div bgcolor=white style='font:10pt Arial'>"+Request["body1"]+"</div>";
            }
            return htm;
        }

        // emailAtt1
        protected String emailAtt1(String MRN,String patientId,String referralId)
        {
            String patName,procType,transHosp,transUWMC,htm,checkmark="<b>X";
            SqlCommand sql = new SqlCommand("SELECT * FROM PatientDemographic WHERE PatientID = " + patientId,conn_max);
            SqlDataReader rs = sql.ExecuteReader();
            rs.Read();
            patName = rs["FirstName"]+" "+rs["LastName"];
            rs.Close();
            sql = new SqlCommand("SELECT t.*"+
            ",Surgeon=isnull(es.EmployFName,'')+' '+isnull(es.EmployLName,'')+', '+isnull(es.Prefixe,'')"+
            ",Surgeon1=isnull(es1.EmployFName,'')+' '+isnull(es1.EmployLName,'')+', '+isnull(es1.Prefixe,'')"+
            ",Nurse=isnull(en.EmployFName,'')+' '+isnull(en.EmployLName,'')+', '+isnull(en.Prefixe,'')"+
            ",Nurse1=isnull(en1.EmployFName,'')+' '+isnull(en1.EmployLName,'')+', '+isnull(en1.Prefixe,'')"+
            " FROM HeartTransplants t"+
            " LEFT JOIN HeartEmployees es ON t.ProcSurg = es.EmployeeLogin AND es.Title = 'Procurement Surgeon'"+
            " LEFT JOIN HeartEmployees es1 ON t.ProcSurg1 = es1.EmployeeLogin AND es1.Title = 'Procurement Surgeon'"+
            " LEFT JOIN HeartEmployees en ON t.ProcNurse = en.EmployeeLogin AND en.Title = 'Procurement Nurse'"+
            " LEFT JOIN HeartEmployees en1 ON t.ProcNurse1 = en1.EmployeeLogin AND en1.Title = 'Procurement Nurse'"+
            " WHERE t.ReferralID = " + referralId,conn_max);
            rs = sql.ExecuteReader();
            rs.Read();
            procType = rs["ProcType"].ToString();
            transHosp = rs["TransHosp"].ToString();
            transUWMC = rs["TransUWMC"].ToString();
            htm = "<div bgcolor=white style='font:10pt Arial'>"+
            "<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>"+
            "<tr><td width=160 align=center><b>Procurement Date</td><td width=160 align=center>"+function.trim12AM(rs["ProcDate"].ToString())+"</td><td width=160 align=center><b>UNOS ID / Match</td><td width=160 align=center>"+rs["LCadaverUNOSID"].ToString()+"</td></tr>"+
            "<tr><td align=center width=160><b>Recipient Hospital</td><td align=center width=160>UWMC</td><td align=center width=160><b>Donor Hospital</td><td align=center width=160>"+rs["DonorHosp"].ToString()+"<br>"+rs["DonorCityState"].ToString()+"</td></tr>"+
            "<tr bgcolor=grey><td align=center colspan=2><font color=white><b>If the recipient location is UWMC or CHRMC</td><td align=center colspan=2><font color=white><b>If the procurement is exported</td></tr>"+
            "<tr><td align=center width=160><b>Recipient</td><td align=center width=160>"+patName+"<br>"+MRN+"</td><td align=center width=160><b>Regional OPO</td><td align=center width=160>"+rs["LOPO"].ToString()+"</td></tr></table>"+
            "<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>"+
            "<tr><td width=326 colspan=2><b>LUNG</td><td width=326 colspan=2><b>HEART</td></tr>"+
            "<tr><td width=23 align=center>";
            htm = htm + "</td><td>32445 Lung Surgical</td><td width=23 align=center>";
            if (procType.IndexOf("33940 Heart") > -1) htm = htm + checkmark;
            htm = htm + "</td><td>33940 Heart Surgical</td></tr>"+
            "<tr><td width=23 align=center>";
            htm = htm + "</td><td>32445 Lung Procurement</td><td width=23 align=center>";
            if (procType.IndexOf("33940 Heart") > -1) htm = htm + checkmark;
            htm = htm + "</td><td>33940 Heart Procurement</td></tr>"+
            "<tr><td width=23 align=center></td><td>&nbsp;</td><td width=23 align=center></td><td>&nbsp;</td></tr>"+
            "<tr><td width=23 align=center>";
            if (procType.IndexOf("33930 Heart") > -1) htm = htm + checkmark;
            htm = htm + "</td><td>33930 Heart/Lung Surgical</td><td width=23 align=center></td><td></td></tr>"+
            "<tr><td width=23 align=center>";
            if (procType.IndexOf("33930 Heart") > -1) htm = htm + checkmark;
            htm = htm + "</td><td>33930 Heart/Lung Procurement</td><td width=23 align=center></td><td></td></tr></table>"+
            "<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>"+
            "<tr><td width=326 colspan=4></td><td width=160 align=center><b><font color=blue>XC TIME</td><td width=160 align=center><font color=blue>"+rs["CrossClampTime"].ToString()+"</td></tr>"+
            "<tr bgcolor=grey><td colspan=4 align=center><font color=white><b>Transportation to Donor Hospital</td><td align=center colspan=2><font color=white><b>Participants</td></tr>"+
            "<tr><td width=23 align=center>";
            if (transHosp == "First Call") htm = htm + checkmark;
            htm = htm + "</td><td>First Call</td><td width=23 align=center>";
            if (transHosp == "AMR") htm = htm + checkmark;
            htm = htm + "</td><td width=145>AMR</td><td colspan=2>"+rs["Surgeon"].ToString();
            if (rs["Surgeon1"].ToString().Length > 3) htm = htm + ", "+rs["Surgeon1"].ToString();
            htm = htm + "</td></tr><tr><td width=23 align=center>";
            if (transHosp == "AeroAir") htm = htm + checkmark;
            htm = htm + "</td><td>AeroAir</td><td width=23 align=center>";
            if (transHosp == "All American Town Car") htm = htm + checkmark;
            htm = htm + "</td><td>All American Town Car</td><td colspan=2>"+rs["Nurse"].ToString();
            if (rs["Nurse1"].ToString().Length > 3) htm = htm + ", "+rs["Nurse1"].ToString();
            htm = htm + "</td></tr><tr><td width=23 align=center>";
            if (rs["TransHospSpec"].ToString().Length > 0) htm = htm + checkmark;
            htm = htm + "</td><td colspan=3>"+rs["TransHospSpec"].ToString()+"&nbsp;</td><td colspan=2></td></tr>"+
            "<tr><td colspan=4 align=center bgcolor=grey><font color=white><b>Transportation Return to UWMC</td><td colspan=2></td></tr>"+
            "<tr><td width=23 align=center>";
            if (transUWMC == "First Call") htm = htm + checkmark;
            htm = htm + "</td><td>First Call</td><td width=23 align=center>";
            if (transUWMC == "AMR") htm = htm + checkmark;
            htm = htm + "</td><td width=145>AMR</td><td colspan=2></td></tr>"+
            "<tr><td width=23 align=center>";
            if (transUWMC == "AeroAir") htm = htm + checkmark;
            htm = htm + "</td><td>AeroAir</td><td width=23 align=center>";
            if (transUWMC == "All American Town Car") htm = htm + checkmark;
            htm = htm + "</td><td>All American Town Car</td><td colspan=2></td></tr>"+
            "<tr><td width=23 align=center>";
            if (rs["transUWMCSpec"].ToString().Length > 0) htm = htm + checkmark;
            htm = htm + "</td><td colspan=3>"+rs["transUWMCSpec"].ToString()+"&nbsp;</td><td colspan=2></td></tr></table></div>";
            rs.Close();
            return htm;
        }

        // emailAtt2
        protected String emailAtt2(String MRN,String patientId,String referralId)
        {
            String patName,procType,procSurg,procSurg1,htm,checkmark="<b>X";
            SqlCommand sql = new SqlCommand("SELECT * FROM PatientDemographic WHERE PatientID = " + patientId,conn_max);
            SqlDataReader rs = sql.ExecuteReader();
            rs.Read();
            patName = rs["FirstName"]+" "+rs["LastName"];
            rs.Close();
            sql = new SqlCommand("SELECT * FROM HeartTransplants WHERE ReferralID = " + referralId,conn_max);
            rs = sql.ExecuteReader();
            rs.Read();
            procType = rs["ProcType"].ToString();
            procSurg = rs["ProcSurg"].ToString();
            procSurg1 = rs["ProcSurg1"].ToString();
            htm = "<div bgcolor=white style='font:10pt Arial'>"+
            "<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>"+
            "<tr bgcolor=grey><td align=center colspan=4><font color=white><b>ORGAN PROCUREMENT CHARGE INITIATION&nbsp;&nbsp;DEPT 500041</td></tr>"+
            "<tr bgcolor=lightgrey><td align=center colspan=4>>>All sections of this form must be completed by the procuring provider<<<br>>>Please use 1 fee sheet per recipient hospital<<</td></tr>"+
            "<tr><td width=160 align=center><b>Procurement Date</td><td width=160 align=center>"+function.trim12AM(rs["ProcDate"].ToString())+"</td><td width=160 align=center><b>UNOS ID / Match</td><td width=160 align=center>"+rs["LCadaverUNOSID"].ToString()+"</td></tr>"+
            "<tr><td align=center width=160><b>Recipient Hospital</td><td align=center width=160>UWMC</td><td align=center width=160><b>Donor Hospital</td><td align=center width=160>"+rs["DonorHosp"].ToString()+"<br>"+rs["DonorCityState"].ToString()+"</td></tr>"+
            "<tr bgcolor=grey><td align=center colspan=2><font color=white><b>If the recipient location is UWMC or CHRMC</td><td align=center colspan=2><font color=white><b>If the procurement is exported</td></tr>"+
            "<tr><td align=center width=160><b>Recipient</td><td align=center width=160>"+patName+"<br>"+MRN+"</td><td align=center width=160><b>Regional OPO</td><td align=center width=160>"+rs["LOPO"].ToString()+"</td></tr>"+
            "<tr bgcolor=grey><td align=center colspan=4><font color=white><b>Attach available contact information for billing</td></tr></table>"+
            "<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>"+
            "<tr><td align=center colspan=4>Mark all procurements that apply, per recipient, or clearly mark destination of each organ</td></tr>"+
            "<tr><td width=23 align=center><td width=284>50298 v59.4 Kidney</td><td width=23 align=center>";
            if (procType.IndexOf("33940 Heart") > -1) htm = htm + checkmark;
            htm = htm + "</td><td width=310>33940 v59.8 Heart</td></tr>"+
            "<tr><td align=center></td><td>48550 v59.8 Pancreas</td><td align=center>";
            if (procType.IndexOf("33930 Heart") > -1) htm = htm + checkmark;
            htm = htm + "</td><td>33930 v59.8 Heart/Lung</td></tr>"+
            "<tr><td align=center></td><td>47133 v59.6 Liver</td><td align=center>";
            htm = htm + "</td><td>32850 v59.8 Single Lung</td></tr>"+
            "<tr><td align=center></td><td>44132 v59.8 Intestinal</td><td align=center>";
            htm = htm + "</td><td>32850 v59.8 Double Lung</td></tr>"+
            "<tr><td align=center></td><td>43999 v59.8 Stomach</td><td colspan=2></td></tr></table>"+
            "<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>"+
            "<tr><td width=23 align=center><td width=284><b>105 SOLID ORGAN</td><td width=23 align=center><b>X<td width=310><b>102 HEART/LUNG</td></tr>"+
            "<tr><td align=center></td><td>R. Bakthavatsalam, MD</td><td align=center>";
            if (procSurg == "berfield" || procSurg1 == "berfield") htm = htm + checkmark;
            htm = htm + "</td><td>Kathleen Berfield, MD</td></tr>"+
            "<tr><td align=center></td><td>Andre Dick, MD</td><td align=center>";
            if (procSurg == "ffarjah" || procSurg1 == "ffarjah") htm = htm + checkmark;
            htm = htm + "</td><td>Farhood Farjah, MD</td></tr>"+
            "<tr><td align=center></td><td>Jeff Halldorson, MD</td><td align=center>";
            if (procSurg == "chengam" || procSurg1 == "chengam") htm = htm + checkmark;
            htm = htm + "</td><td>Aaron Cheng, MD</td></tr>"+
            "<tr><td align=center></td><td>Patrick Healey, MD</td><td align=center>";
            if (procSurg == "genfra" || procSurg1 == "genfra") htm = htm + checkmark;
            htm = htm + "</td><td>Francisco Gensini, MD</td></tr>"+
            "<tr><td align=center></td><td>Jorge Reyes, MD</td><td align=center>";
            if (procSurg == "dzimpfer" || procSurg1 == "dzimpfer") htm = htm + checkmark;
            htm = htm + "</td><td>Daniel Zimpfer, MD</td></tr>"+
            "<tr><td colspan=2><td align=center>";
            if (procSurg == "jekeenan" || procSurg1 == "jekeenan") htm = htm + checkmark;
            htm = htm + "</td><td>Jeffrey Keenan, MD</td></tr>"+
            "<tr><td colspan=2><td align=center>";
            if (procSurg == "mkhors" || procSurg1 == "mkhors") htm = htm + checkmark;
            htm = htm + "</td><td>Maziar Khorsandi, MD</td></tr></table>"+
            "<table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>"+
            "<tr><td width=658>I certify that the services shown on this sheet were furnished by me personally or under my personal direction.<br><br>"+
            "<b>Procuring Provider Signature: ____________________________________&nbsp;&nbsp;UWP #: _________________<br><font size=1>&nbsp;</td></tr></table>"+
            "<table border=0 cellpadding=2 cellspacing=0 style='font:10pt Arial' bgcolor=lightgrey>"+
            "<tr><td align=center colspan=2><b>To be completed by Revenue Cycle Manager<br>&nbsp;</td></tr>"+
            "<tr><td width=329>Guarantor Name: _____________________________</td><td width=329>Contact Person: _____________________________</td></tr>"+
            "<tr><td>Mailing Address: _____________________________</td><td>Contact Phone: _____________________________</td></tr>"+
            "<tr><td>City: _________________________</td><td>Contact Email: _____________________________</td></tr>"+
            "<tr><td colspan=2>State: _____________________</td></tr>"+
            "<tr><td colspan=2>Postal Code: ____________<br>&nbsp;</td></tr>"+
            "<tr><td>___Will accept invoice/statement</td><td>Invoice Total: ______________</td></tr>"+	    																
            "<tr><td colspan=2>Other required billing information:</td></tr>"+
            "</table></div>";
            rs.Close();
            return htm;
        }
    }
}