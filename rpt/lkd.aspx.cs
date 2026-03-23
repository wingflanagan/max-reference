using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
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
    public partial class lkd : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!(bool)Session["DonorFullAccess"])
            {
                Response.Write("<b>NOT AUTHORIZED</b>");
                return;
            }
            String max1Url=(String)Session["max1Url"],userId = (String)Session["user_id"],sp3="&nbsp;&nbsp;&nbsp;";
            if (max1Url.Length == 0) max1Url = "/";
            
            Response.Write("<HTML><BODY BGCOLOR=WHITE><TABLE BORDER=0 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>"+
            "<tr bgcolor=#E0FFFF valign=baseline><form target=report action=lkdCallsRpt.aspx method=post>" +
            "<td colspan=2><b><select name=txtOrgan>"+
            "<option value=''>All"+
            "<option value='Kidney'>Kidney"+
            "<option value='Liver'>Liver"+
            "<option value='Unknown'>Unknown"+
            "</select> Living Donor Initial Calls</b> between <input type=text name=txtStart size=9 onBlur=\"validate_date(this,'Begin Date')\" maxlength=10> "+
            "and <input type=text name=txtEnd size=9 onBlur=\"validate_date(this,'End Date')\" maxlength=10></td>"+
            "<td><input type=submit value=View></form></td></tr>"+
            "<tr valign=baseline><form target=report action="+max1Url+"vbs/reports/listDonors.asp?ID= method=post>"+
            "<td colspan=2><b>Pre-donation List by Current Status</b>"+sp3+
            "<select name=txtStatus>"+
            "<option>New Referral"+
            "<option>Proceeding"+
            "<option>Pending donor response" +
            "<option>Pending followup response" +
            "<option>Pending IDA review"+
            "<option>Pending med records" +
            "<option>Pending MD review"+
            "<option>Pending PCP" +
            "<option>Pending RN review" +
            "<option>Pending SCH review/approval"+
            "<option>Pending SW review" +
            "<option>On-hold"+
            "<option>On-hold (pending recipient clearance)"+
            "<option>On-hold (pending recipient referral)"+
            "<option>On-hold (pending NKR)"+
            "<option>On-hold per SCH" +
            "<option>Denied" +
            "<option>Withdrew"+
            "<option>Back-up"+
            "<option>Back-up/PCP records received" +
            "<option>Approved"+
            "<option>Post-donation"+
            "</select></td>"+
            "<td><input type=submit value=View></form></td></tr>"+
            "<tr bgcolor=#E0FFFF valign=baseline><form target=report action=" + max1Url + "vbs/reports/listKDonors.asp method=post>" +
            "<td colspan=2><b>Kidney Living Donors Pre-Donation List</b>"+sp3+
            "Recipients: <select name=recipients>"+
            "<option value='All'>All"+
            "<option value='UWMC'>UWMC"+
            "<option value='SCH'>SCH"+
            "<option value='None'>None"+
            "</select></td>" +
            "<td><input type=submit value=View></form></td></tr>");
            if ((userId == "ynguyen6") || (userId == "mpeccoud"))
            {
            Response.Write("<tr  valign=baseline><form target=report action="+max1Url+"vbs/reports/listKPostDonorsSSN.asp?ID= method=post>");
            }
            else
            { 
                Response.Write("<tr  valign=baseline><form target=report action="+max1Url+"vbs/reports/listKPostDonors.asp?ID= method=post>");
            }

            Response.Write("<td colspan=2><b>Kidney Living Donors Post-Donation List</b>"+sp3+
            "Recipients: <select name=txtRecipient>"+
            "<option value='UWMC'>UWMC"+
            "<option value='Children'>SCH"+
            "</select> between <input type=text name=txtStart size=9 onBlur=\"validate_date(this,'Begin Date')\" maxlength=10> "+
            "and <input type=text name=txtEnd size=9 onBlur=\"validate_date(this,'End Date')\" maxlength=10></td>"+
            "<td><input type=submit value=View></form></td></tr>"+
            "<tr bgcolor=#E0FFFF valign=baseline><form target=report action=" + max1Url + "vbs/reports/donorsWithoutMRNs.asp?organ=Kidney method=post>" +
            "<td colspan=2><font color=red><b>Kidney Living Donors Missing MRN</b></font></td>"+
            "<td><input type=submit value=View></form></td></tr>"+
            "<tr bgcolor=#E0FFFF valign=baseline><form target=report action=" + max1Url + "vbs/reports/listDonorExchange.asp?ID= method=post>" +
            "<td colspan=2><b>Donor Exchange Pre-Donation List</b></td>"+
            "<td><input type=submit value=View></form></td></tr>"+
            "<tr valign=baseline><form target=report action=" + max1Url + "vbs/reports/listInternalSwap.asp?ID= method=post>" +
            "<td colspan=2><b>Internal Swap Donor Pre-Donation List</b></td>" +
            "<td><input type=submit value=View></form></td></tr>" +
            "<tr bgcolor=#E0FFFF valign=baseline><form target=report action="+max1Url+"vbs/reports/listNKR.asp?ID= method=post>"+
            "<td colspan=2><b>National Kidney Registry Post-Donation List</b></td>"+
            "<td><input type=submit value=View></form></td></tr>"+
            "<tr valign=baseline><form target=report action="+max1Url+"vbs/reports/listDaysInPhase.asp?ID= method=post>"+
            "<td colspan=2><b>New Referral Outcomes Detail</b> referred between <input type=text name=txtStart size=9 onBlur=\"validate_date(this,'Begin Date')\" maxlength=10> "+
            "and <input type=text name=txtEnd size=9 onBlur=\"validate_date(this,'End Date')\" maxlength=10></td>"+
            "<td><input type=submit value=View></form></td></tr>"+
            "<tr bgcolor=#E0FFFF valign=baseline><form target=report action=lkdSumryRpt.aspx method=post>"+
            "<td colspan=2><b>New Referral Outcomes Summary</b> referred within last <input type=text name=mths size=2 maxlength=2 value=11> months</td>"+
            "<td><input type=submit value=View></form></td></tr>"+
            "<tr valign=baseline><form target=report action=lkdStatusRpt.aspx method=post>"+
            "<td colspan=2><b>LKD Funnel Status</b> between <input type=text name=txtStart size=9 onBlur=\"validate_date(this,'Begin Date')\" maxlength=10> "+
            "and <input type=text name=txtEnd size=9 onBlur=\"validate_date(this,'End Date')\" maxlength=10></td>"+
            "<td><input type=submit value=View></form></td></tr>"+
            "<tr bgcolor=#E0FFFF valign=baseline><form target=report action="+max1Url+"vbs/reports/listWithdrawal.asp?ID= method=post>"+
            "<td colspan=2><b>LKD Withdrawals and Denials</b> referred between <input type=text name=txtStart size=9 onBlur=\"validate_date(this,'Begin Date')\" maxlength=10> "+
            "and <input type=text name=txtEnd size=9 onBlur=\"validate_date(this,'End Date')\" maxlength=10></td>"+
            "<td><input type=submit value=View></form></td></tr>"+
            "<tr bgcolor=#E0FFFF valign=baseline><form target=report action=" + max1Url + "vbs/reports/listDonorsPreDonation.asp?ID= method=post>" +
            "<td colspan=2><b>Pre-Donation/UW Recipient Tracking List</b></td>" +
            "<td><input type=submit value=View></form></td></tr>" +
            "<tr bgcolor=#E0FFFF valign=baseline><form target=report action=" + max1Url + "vbs/reports/listDonorsPreDonationSCH.asp?ID= method=post>" +
            "<td colspan=2><b>Pre-Donation/Children's Recipient Tracking List</b></td>" +
            "<td><input type=submit value=View></form></td></tr>" +
            "<!--tr valign=top><form target=report action="+max1Url+"vbs/reports/listDonorLOTPhase.asp?ID= method=post>"+
            "<td><b>LKD Length of Time in Phase</b><br><br>"+
            "Donor Type:<br>"+
            "<input type=checkbox name=txtDonorAgreeDirected value='Directed'>Directed<br>"+
            "<input type=checkbox name=txtDonorAgreeSCH value='SCH'>SCH<br>"+
            "<input type=checkbox name=txtDonorAgreeNKR value='NKR'>NKR<br>"+
            "<input type=checkbox name=txtDonorAgreeNondirected value='Non-directed'>Non-Directed<br>"+
            "<input type=checkbox name=txtDonorAgreeLocalLab value='Local lab'>Local Lab<br>"+
            "<input type=checkbox name=txtDonorAgreeOutsideLab value='Outside lab'>Outside Lab<br>"+
            "<input type=checkbox name=txtDonorAgreeOutsideEval value='Outside eval'>Outside Eval</td>"+
            "<td><select name=txtPhase>"+
            "<option value='NewReferral'>New Referral"+
            "<option>Intake"+
            "<option value='WUSchedule'>Work-up Scheduling"+
            "<option value='Workup'>Work-up"+
            "<option value='MedEval'>Medical Eval"+
            "<option value='SurgEval'>Surgical Eval"+
            "<option>Selection"+
            "<option value='ORSchedule'>OR Scheduling"+
            "<option value='Preop'>Pre-Op"+
            "<option>Donated"+
            "</select><br><br>"+
            "Status:<br>"+
            "<select name=txtStatus size=14 multiple=multiple>"+
            "<option value=\"'New Referral'\">New Referral"+
            "<option value=\"'Proceeding'\">Proceeding"+
            "<option value=\"'Pending IDA review'\">Pending IDA review"+
            "<option value=\"'Pending MD review'\">Pending MD review"+
            "<option value=\"'Pending RN review'\">Pending RN review"+
            "<option value=\"'Pending donor response'\">Pending donor response"+
            "<option value=\"'Pending financial review'\">Pending financial review"+
            "<option value=\"'Pending med records'\">Pending med records"+
            "<option value=\"'Pending SCH review/approval'\">Pending SCH review/approval"+
            "<option value=\"'Pending SW review'\">Pending SW review" +
            "<option value=\"'On-hold'\">On-hold"+
            "<option value=\"'On-hold (pending recipient clearance)'\">On-hold (pending recipient clearance)"+
            "<option value=\"'On-hold (pending recipient referral)'\">On-hold (pending recipient referral)"+
            "<option value=\"'On-hold (pending NKR)'\">On-hold (pending NKR)"+
            "<option value=\"'Denied'\">Denied"+
            "<option value=\"'Withdrew'\">Withdrew"+
            "<option value=\"'Back-up'\">Back-up"+
            "<option value=\"'Back-up/PCP records received'\">Back-up/PCP records received" +
            "<option value=\"'Approved'\">Approved"+
            "<option value=\"'Post-donation'\">Post-donation"+
            "<option value=\"'Pending followup response'\">Pending followup response"+
            "<option value=\"'Post-donation 12 days'\">Post-donation 12 days"+
            "<option value=\"'Post-donation 6 months'\">Post-donation 6 months"+
            "<option value=\"'Post-donation 1 year'\">Post-donation 1 year"+
            "<option value=\"'Post-donation 2 years'\">Post-donation 2 years"+
            "<option value=\"'Post-donation long term'\">Post-donation long term"+
            "</select><br>(Hold Ctrl key to select multiple.)<br>&nbsp</td>"+
            "<td><input type=submit value=View></form></td></tr-->"+
            "<!--tr bgcolor=#E0FFFF valign=top><form target=report action="+max1Url+"vbs/reports/listDonorFunnelPhase.asp?ID= method=post>"+
            "<td><b>LKD Funnel Report by Phase</b><br><br>"+
            "Donor Type:<br>"+
            "<input type=checkbox name=txtDonorAgreeDirected value='Directed'>Directed<br>"+
            "<input type=checkbox name=txtDonorAgreeSCH value='SCH'>SCH<br>"+
            "<input type=checkbox name=txtDonorAgreeNKR value='NKR'>NKR<br>"+
            "<input type=checkbox name=txtDonorAgreeNondirected value='Non-directed'>Non-Directed<br>"+
            "<input type=checkbox name=txtDonorAgreeLocalLab value='Local lab'>Local Lab<br>"+
            "<input type=checkbox name=txtDonorAgreeOutsideLab value='Outside lab'>Outside Lab<br>"+
            "<input type=checkbox name=txtDonorAgreeOutsideEval value='Outside eval'>Outside Eval</td>"+
            "<td>Status:<br>"+
            "<select name=txtStatus size=14 multiple=multiple>"+
            "<option value=\"'New Referral'\">New Referral"+
            "<option value=\"'Proceeding'\">Proceeding"+
            "<option value=\"'Pending IDA review'\">Pending IDA review"+
            "<option value=\"'Pending MD review'\">Pending MD review"+
            "<option value=\"'Pending RN review'\">Pending RN review"+
            "<option value=\"'Pending donor response'\">Pending donor response"+
            "<option value=\"'Pending financial review'\">Pending financial review"+
            "<option value=\"'Pending med records'\">Pending med records"+
            "<option value=\"'Pending SCH review/approval'\">Pending SCH review/approval"+
            "<option value=\"'Pending SW review'\">Pending SW review" +
            "<option value=\"'On-hold'\">On-hold"+
            "<option value=\"'On-hold (pending recipient clearance)'\">On-hold (pending recipient clearance)"+
            "<option value=\"'On-hold (pending recipient referral)'\">On-hold (pending recipient referral)"+
            "<option value=\"'On-hold (pending NKR)'\">On-hold (pending NKR)"+
            "<option value=\"'Denied'\">Denied"+
            "<option value=\"'Withdrew'\">Withdrew"+
            "<option value=\"'Back-up'\">Back-up"+
            "<option value=\"'Back-up/PCP records received'\">Back-up/PCP records received" +
            "<option value=\"'Approved'\">Approved" +
            "<option value=\"'Post-donation'\">Post-donation"+
            "<option value=\"'Pending followup response'\">Pending followup response"+
            "<option value=\"'Post-donation 12 days'\">Post-donation 12 days"+
            "<option value=\"'Post-donation 6 months'\">Post-donation 6 months"+
            "<option value=\"'Post-donation 1 year'\">Post-donation 1 year"+
            "<option value=\"'Post-donation 2 years'\">Post-donation 2 years"+
            "<option value=\"'Post-donation long term'\">Post-donation long term"+
            "</select><br>(Hold Ctrl key to select multiple.)</td>"+
            "<td><input type=submit value=View></form></td></tr-->"+
            "</TABLE></BODY></HTML>");
        }
    }
}