<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">

<SCRIPT LANGUAGE="JavaScript">
function validateForm(theForm)
{
  if(theForm.name == "lkdSumry"){
    if(isNaN(theForm.mths.value) || theForm.mths.value < 6){
      alert("Months must be at least 6.");
      theForm.mths.focus();
      return false;
    }
  }
}
// The following functions were written by Tom Wittbrodt
// Copyright (c) 1998, 1999 Tom Wittbrodt
// License is granted if and only if this entire
// copyright notice is included.
function validate_date(date_field, desc) {
        if (!date_field.value)
                return true;
        var in_date = stripCharString(date_field.value," ");
        in_date = in_date.toUpperCase();
        var date_is_bad = 0;
        if (!allowInString(in_date,"/0123456789T+-"))
                date_is_bad = 1; // invalid characters in date
        if (!date_is_bad) {
                var has_rdi = 0;
                if (in_date.indexOf("T") >= 0){
                        has_rdi = 1;
                }
                if (!date_is_bad && has_rdi && (in_date.indexOf("T") != 0)) {
                        date_is_bad = 2; // relative date index character is not in first position
                }
                if (!date_is_bad && has_rdi && (in_date.length == 1)) {
                        var d = new Date();
						var return_month = parseInt(d.getMonth() + 1).toString();
						return_month = (return_month.length==1 ? "0" : "") + return_month;
						var return_date =  parseInt(d.getDate()).toString();
						return_date = (return_date.length==1 ? "0" : "") + return_date;
				        in_date = return_month + "/" + return_date + "/" + get_full_year(d);
                        has_rdi = 0; // date doesn't have rdi char anymore (will also cause failure of add'l rdi checks, which is a good thing)
                }
                if (!date_is_bad && has_rdi && (in_date.length > 1) && !(in_date.charAt(1) == "+" || in_date.charAt(1) == "-")) {
                        date_is_bad = 3; // length of rdi string is greater than 1 but second char is not "+" or "-"
                }
                if (!date_is_bad && has_rdi && isNaN(parseInt(in_date.substring(2,in_date.length),10))) {
                        date_is_bad = 4; // rdi value is not a number
                }
                if (!date_is_bad && has_rdi && (parseInt(in_date.substring(2,in_date.length),10) < 0)) {
                        date_is_bad = 5; // rdi value is not a positive integer
                }
                if (!date_is_bad && has_rdi) {
                        var d = new Date();
                        ms = d.getTime();
                        offset = parseInt(in_date.substring(2,in_date.length),10);
                        if(in_date.charAt(1) == "+") {
                                ms += (86400000 * offset);
                        } else {
                                ms -= (86400000 * offset);
                        }
                        d.setTime(ms);
						var return_month = parseInt(d.getMonth() + 1).toString();
						return_month = (return_month.length==1 ? "0" : "") + return_month;
						var return_date =  parseInt(d.getDate()).toString();
						return_date = (return_date.length==1 ? "0" : "") + return_date;
				        in_date = return_month + "/" + return_date + "/" + get_full_year(d);
                        has_rdi = 0;
                }
        }
        if (!date_is_bad) {
                var date_pieces = new Array();
                date_pieces = in_date.split("/");
                if (date_pieces.length == 2) {
                        var d = new Date();
                        in_date = in_date + "/" + get_full_year(d);
                        date_pieces = in_date.split("/");
                }
                if (date_pieces.length != 3 || parseInt(date_pieces[0],10) < 1 || parseInt(date_pieces[0],10) > 12
                                || parseInt(date_pieces[1],10) < 1 || parseInt(date_pieces[1],10) > 31
                                || (date_pieces[2].length != 2 && date_pieces[2].length != 4)) {
                        date_is_bad = 6;  // date is not in format of m[m]/d[d]/yy[yy]
                }
        }
        if (date_is_bad) {
                alert(desc + " must be in the format of mm/dd/yy, mm/dd/yyyy, t, t+n or t-n.");
                date_field.focus();
                return (false);
        }

        var ms = Date.parse(in_date);
        var d = new Date();
        d.setTime(ms);
		var return_date = d.toLocaleString();
		var return_month = parseInt(d.getMonth() + 1).toString();
		return_month = (return_month.length==1 ? "0" : "") + return_month;
		var return_date =  parseInt(d.getDate()).toString();
		return_date = (return_date.length==1 ? "0" : "") + return_date;
        return_date = return_month + "/" + return_date + "/" + get_full_year(d);
        date_field.value = return_date;
        return true;
}       // normalize the year to yyyy
function get_full_year(d) {
		var y = ""
		if (d.getFullYear() != null)
		{
			y = d.getFullYear();
			if (y < 1970) y+= 100;
		} else
		{
	        y = d.getYear();
	        if (y > 69  && y < 100) y += 1900;
	        if (y < 1000) y += 2000;
		}
        return y;
}
// The following functions were written by Gordon McComb
// More information can be found here: http://www.javaworld.com/javaworld/jw-02-1997/jw-02-javascript.html
function stripCharString (InString, CharString)  {
        var OutString="";
   for (var Count=0; Count < InString.length; Count++)  {
        var TempChar=InString.substring (Count, Count+1);
      var Strip = false;
      for (var Countx = 0; Countx < CharString.length; Countx++) {
        var StripThis = CharString.substring(Countx, Countx+1)
         if (TempChar == StripThis) {
                Strip = true;
            break;
         }
      }
      if (!Strip)
        OutString=OutString+TempChar;
   }
        return (OutString);
}
function allowInString (InString, RefString)  {
        if(InString.length==0) return (false);
        for (var Count=0; Count < InString.length; Count++)  {
        var TempChar= InString.substring (Count, Count+1);
      if (RefString.indexOf (TempChar, 0)==-1)
        return (false);
   }
   return (true);
}

</SCRIPT>


	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">




					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objCmd
					Dim objParm2
					Dim ObjRS2
					Dim objRSNurse
					Dim objParm
					Dim ObjRS
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					%>

				<tr>

				<td valign="top" width="597">

		<table border=0 cellpadding="0" cellspacing="0" width="100%">
                        <tr><form target="report" action="<%=Session("max2Url")%>rpt/lkdCallsRpt.aspx" method=post name=lkdCalls onSubmit="return validateForm(this)">
							<td  colspan="3" ><font face="Arial Black">LKD Initial Calls</font>
							between <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							</td>
							<td>
							<%If UserRS("DonorFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit2">
							<%end If%>
							</form></td>
						</tr>
						<tr><form target="report" action="listDonors.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Donors List by Status Ordered by Type</font></td>
							<td colspan="2" align="center">
							       <Select name=txtStatus>

											<Option >New Referral
											<Option >Proceeding
											<Option >Pending IDA review
											<Option >Pending MD review
											<Option >Pending RN review
											<Option >Pending donor response
											<Option >Pending financial review
											<Option >Pending med records
											<Option >Pending SCH review/approval
											<Option >On-hold
											<Option >On-hold (pending recipient clearance)
											<Option >On-hold (pending recipient referral)
											<Option >On-hold (pending NKR)
											<Option >Denied
											<Option >Withdrew
											<Option >Back-up
											<Option >Approved
											<Option >Post-donation
											<Option >Pending followup response
											<Option >Post-donation 12 days
											<Option >Post-donation 6 months
											<Option >Post-donation 1 year
											<Option >Post-donation 2 years
											<Option >Post-donation long term
											</Select>
								</td>

							<td>
							<%If UserRS("DonorFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit15">
							<%end If%>
							</form></td>
						</tr>
						<tr><form target="report" action="listKDonors.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Kidney Living Donors Pre-donation List</font></td>
							<td colspan="2" align="center">Recipients:<Select name=txtRecipient>
											<Option>
											<Option value="None Entered">None Entered
											<Option value="Children">Children's Hospital
											<Option value="UWMC">UWMC
											</Select>
								</td>
							<td>
							<%If UserRS("DonorFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit16">
							<%end If%>
							</form></td>
						</tr>
                        <tr><form target="report" action="listKPostDonors.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">Kidney Living Donors Post-donation List</font></td>
							<td colspan="2" align="center">Recipients:<Select name=txtRecipient>
											<Option>
											<Option value="UWMC">UWMC
											<Option value="Children">Children's Hospital
											<Option value="Other">Other
											</Select>
								<br />donated between: date<font color="Red">*</font> <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date<font color="Red">*</font>: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td>
							<%If UserRS("DonorFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit1">
							<%end If%>
							</form></td>
						</tr>

						<tr><form target="report" action="listDonorExchange.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td><font face="Arial Black">National Kidney Registry Pre-Tx List</font></td>
							<td colspan="2" align="center"></td>
							<td>
							<%If UserRS("DonorFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit18">
							<%end If%>
							</form></td>
						</tr>
							<tr><form target="report" action="listNKR.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form10">
							<td><font face="Arial Black">National Kidney Registry Post-Tx List</font></td>
							<td colspan="2" align="center"></td>
							<td>
							<%If UserRS("DonorFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit8">
							<%end If%>
							</form></td>
						</tr>
						<!--tr><form target="report" action="listLKDMonthly.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td  colspan="3" ><font face="Arial Black">LKD Volume Statistics</font></font>
							between <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							</td>
							<td>
							<%If UserRS("DonorFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit5">
							<%end If%>
							</form></td>
						</tr-->
						<tr><form target="report" action="listDaysInPhase.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td  colspan="3" ><font face="Arial Black">New Referral Outcomes Detail</font>
							referred between <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							</td>
							<td>
							<%If UserRS("DonorFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit4">
							<%end If%>
							</form></td>
						</tr>
						<tr><form target="report" action="<%=Session("max2Url")%>rpt/lkdSumryRpt.aspx" method=post name=lkdSumry onSubmit="return validateForm(this)">
							<td  colspan="3" ><font face="Arial Black">New Referral Outcomes Summary</font>
							referred within last <input type=text name=mths size=2 maxlength=2 value=11> months
							</td>
							<td>
							<%If UserRS("DonorFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit4">
							<%end If%>
							</form></td>
						</tr>
						<tr><form target="report" action="<%=Session("max2Url")%>rpt/lkdStatusRpt.aspx" method=post name=lkdStatus onSubmit="return validateForm(this)">
							<td  colspan="3" ><font face="Arial Black">LKD Funnel Status</font>
							between <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							</td>
							<td>
							<%If UserRS("DonorFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit4">
							<%end If%>
							</form></td>
						</tr>
						<tr><form target="report" action="listWithdrawal.asp" method=post name=frmDisplay>
							<td  colspan="3" ><font face="Arial Black">LKD Withdrawals</font>
							referred between <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							</td>
							<td>
							<%If UserRS("DonorFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit4">
							<%end If%>
							</form></td>
						</tr>
						<tr><form target="report" action="listDonorLOTPhase.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="4"><font face="Arial Black">LKD Length of Time in Phase: </font>
							<Select name="txtPhase">
											<Option value="NewReferral">New Referral
											<Option>Intake
											<Option value="WUSchedule">Work-up Scheduling
											<Option value="Workup">Work-up
											<Option value="MedEval">Medical Eval
											<Option value="SurgEval">Surgical Eval
											<Option >Selection
											<Option value="ORSchedule">OR Scheduling
											<Option value="Preop">Pre-op
											<Option>Donated
											</Select>
											</td>
						</tr>
						<tr>
							<td colspan="3" >
							        <table>
							        <tr><td>Select Donor Type:</td>
							            <td >Select Status:</td>
							         </tr>
							         <tr><td><input type=checkbox name="txtDonorAgreeDirected" value="Directed" >Directed
							        <br /><input type=checkbox name="txtDonorAgreeSCH" value="SCH" >SCH
							        <br /><input type=checkbox name="txtDonorAgreeNKR" value="NKR" >NKR
							        <br /><input type=checkbox name="txtDonorAgreeNondirected" value="Non-directed" >Non-directed
							        <br /><input type=checkbox name="txtDonorAgreeLocalLab" value="Local lab" >Local lab
							        <br /><input type=checkbox name="txtDonorAgreeOutsideLab" value="Outside lab" >Outside lab
							         <br /><input type=checkbox name="txtDonorAgreeOutsideEval" value="Outside eval" >Outside eval
								    </td>
							            <td><Select name="txtStatus" size="14" multiple="multiple">

											<Option value="'New Referral'">New Referral
											<Option value="'Proceeding'">Proceeding
											<Option value="'Pending IDA review'">Pending IDA review
											<Option value="'Pending MD review'">Pending MD review
											<Option value="'Pending RN review'">Pending RN review
											<Option value="'Pending donor response'">Pending donor response
											<Option value="'Pending financial review'">Pending financial review
											<Option value="'Pending med records'">Pending med records
											<Option value="'Pending SCH review/approval'">Pending SCH review/approval
											<Option value="'On-hold'">On-hold
											<Option value="'On-hold (pending recipient clearance)'">On-hold (pending recipient clearance)
											<Option value="'On-hold (pending recipient referral)'">On-hold (pending recipient referral)
											<Option value="'On-hold (pending NKR)'">On-hold (pending NKR)
											<Option value="'Denied'">Denied
											<Option value="'Withdrew'">Withdrew
											<Option value="'Back-up'">Back-up
											<Option value="'Approved'">Approved
											<Option value="'Post-donation'">Post-donation
											<Option value="'Pending followup response'">Pending followup response
											<Option value="'Post-donation 12 days'">Post-donation 12 days
											<Option value="'Post-donation 6 months'">Post-donation 6 months
											<Option value="'Post-donation 1 year'">Post-donation 1 year
											<Option value="'Post-donation 2 years'">Post-donation 2 years
											<Option value="'Post-donation long term'">Post-donation long term

											</Select>	</td>
							         </tr></table>

										<i>HOLD CTRL KEY TO SELECT MORE THAN ONE</i>
								</td>

							<td>
							<%If UserRS("DonorFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit27">
							<%end If%>
							</form></td>
						</tr>
						<tr><form target="report" action="listDonorFunnelPhase.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<td colspan="4"><font face="Arial Black">LKD Funnel Report by Phase</font></td>

						</tr>
						<tr>
							<td colspan="3" >
							        <table>
							        <tr><td>Select Donor Type:</td>
							            <td >Select Status:</td>
							         </tr>
							         <tr><td><input type=checkbox name="txtDonorAgreeDirected" value="Directed" >Directed
							        <br /><input type=checkbox name="txtDonorAgreeSCH" value="SCH" >SCH
							        <br /><input type=checkbox name="txtDonorAgreeNKR" value="NKR" >NKR
							        <br /><input type=checkbox name="txtDonorAgreeNondirected" value="Non-directed" >Non-directed
							        <br /><input type=checkbox name="txtDonorAgreeLocalLab" value="Local lab" >Local lab
							        <br /><input type=checkbox name="txtDonorAgreeOutsideLab" value="Outside lab" >Outside lab
							        <br /><input type=checkbox name="txtDonorAgreeOutsideEval" value="Outside eval" >Outside eval
								    </td>
							            <td><Select name="txtStatus" size="14" multiple="multiple">

											<Option value="'New Referral'">New Referral
											<Option value="'Proceeding'">Proceeding
											<Option value="'Pending IDA review'">Pending IDA review
											<Option value="'Pending MD review'">Pending MD review
											<Option value="'Pending RN review'">Pending RN review
											<Option value="'Pending donor response'">Pending donor response
											<Option value="'Pending financial review'">Pending financial review
											<Option value="'Pending med records'">Pending med records
											<Option value="'Pending SCH review/approval'">Pending SCH review/approval
											<Option value="'On-hold'">On-hold
											<Option value="'On-hold (pending recipient clearance)'">On-hold (pending recipient clearance)
											<Option value="'On-hold (pending recipient referral)'">On-hold (pending recipient referral)
											<Option value="'On-hold (pending NKR)'">On-hold (pending NKR)
											<Option value="'Denied'">Denied
											<Option value="'Withdrew'">Withdrew
											<Option value="'Back-up'">Back-up
											<Option value="'Approved'">Approved
											<Option value="'Post-donation'">Post-donation
											<Option value="'Pending followup response'">Pending followup response
											<Option value="'Post-donation 12 days'">Post-donation 12 days
											<Option value="'Post-donation 6 months'">Post-donation 6 months
											<Option value="'Post-donation 1 year'">Post-donation 1 year
											<Option value="'Post-donation 2 years'">Post-donation 2 years
											<Option value="'Post-donation long term'">Post-donation long term

											</Select>	</td>
							         </tr></table>

										<i>HOLD CTRL KEY TO SELECT MORE THAN ONE</i>
								</td>

							<td>
							<%If UserRS("DonorFullAccess") then%>
							<input type=submit name=btnSubmit value="View" ID="Submit28">
							<%end If%>
							</form></td>
						</tr>
					</table>
					<%
					UserRS.Close
					Set UserRS=Nothing
					oConn.Close
					Set oConn = Nothing%>
					</td>
			</tr>
		</table>
	</body>
</html>