<%Option Explicit%>
<html>
	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
<SCRIPT LANGUAGE="JavaScript">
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


<!-- Original:  Nannette Thacker -->
<!-- http://www.shiningstar.net -->
<!-- Begin
function checkNumeric(objName,minval, maxval,comma,period,hyphen)
{
	var numberfield = objName;
	if (chkNumeric(objName,minval,maxval,comma,period,hyphen) == false)
	{
		numberfield.select();
		numberfield.focus();
		return false;
	}
	else
	{
		return true;
	}
}

function chkNumeric(objName,minval,maxval,comma,period,hyphen)
{
// only allow 0-9 be entered, plus any values passed
// (can be in any order, and don't have to be comma, period, or hyphen)
// if all numbers allow commas, periods, hyphens or whatever,
// just hard code it here and take out the passed parameters
var checkOK = "0123456789" + comma + period + hyphen;
var checkStr = objName;
var allValid = true;
var decPoints = 0;
var allNum = "";

for (i = 0;  i < checkStr.value.length;  i++)
{
ch = checkStr.value.charAt(i);
for (j = 0;  j < checkOK.length;  j++)
if (ch == checkOK.charAt(j))
break;
if (j == checkOK.length)
{
allValid = false;
break;
}
if (ch != ",")
allNum += ch;
}
if (!allValid)
{
alertsay = "Please enter only these values \""
alertsay = alertsay + checkOK + "\" in the \"" + checkStr.name + "\" field."
alert(alertsay);
return (false);
}

// set the minimum and maximum
var chkVal = allNum;
var prsVal = parseInt(allNum);
if (chkVal != "" && !(prsVal >= minval && prsVal <= maxval))
{
alertsay = "Please enter a value greater than or "
alertsay = alertsay + "equal to \"" + minval + "\" and less than or "
alertsay = alertsay + "equal to \"" + maxval + "\" in the \"" + checkStr.name + "\" field."
alert(alertsay);
return (false);
}
}
//  End -->


</SCRIPT>






		<SCRIPT LANGUAGE="JavaScript">
		function emptyvalidation(entered, alertbox)
				{
		// Emptyfield Validation by Henrik Petersen / NetKontoret
		// Explained at www.echoecho.com/jsforms.htm
		// Please do not remove this line and the two lines above.
		with (entered)
		{
		if (value==null || value=="")
		{if (alertbox!="") {alert(alertbox);} return false;}
		else {return true;}
		}
		}

		function formvalidation(thisform)
		{
		with (thisform)
		{
		if (emptyvalidation(txtTxDate,"The Transplant Date is empty")==false) {txtTxDate.focus(); return false;};
		if (emptyvalidation(txtAdmitDate,"The Admission Date is empty")==false) {txtAdmitDate.focus(); return false;};
		}
		}
		function formvalidationOTx(thisform)
		{
		with (thisform)
		{
		if (emptyvalidation(txtTxDate,"The Transplant Date is empty")==false) {txtTxDate.focus(); return false;};
		}
		}

	</SCRIPT>

</head>

					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim maxnum
					Dim oConn
					Dim oRS1
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim objParm4
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim patType

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qHeartPagePatientInfoReferral"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.Form("txtRefID")&""&Request.QueryString ("Referral")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					If objRS2("PatientType") = "Outside Tx" Then patType = "OTx"
					%>


	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

		<tr>

				<td valign="top" width="850">
					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")&" "&Left(objRS2("MiddleName"),1)%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("HeartFullAccess")
					UserRS.Close
					Set UserRS=Nothing




' *******************************************************************************************************
' * Step2: Display the Organ Matching data of a selected Heart Recipient from scroll bar
' *******************************************************************************************************

				If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE HeartTransplants SET "

					'Add the value to the SQL string
					strSQL = strSQL & " TxDate = '" & Cstr(Request.Form("txtTxDate")) & "'"
					'strSQL = strSQL & ", CutTime = '"& Cstr(Request.Form("txtCutTime")) & "'"
					strSQL = strSQL & ", LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", WaitingDays = '"& Cstr(Request.Form("txtWaitingDays")) & "'"
					strSQL = strSQL & ", HeartType = 'Heart'"
					strSQL = strSQL & ", OtherTx = '"& Cstr(Request.Form("txtOtherTx")) & "'"
					strSQL = strSQL & ", OtherOrgan = '"& Cstr(Request.Form("txtOtherOrgan")) & "'"
					If Len(Request.Form("txtAdmitDate"))=0 Then
						strSQL = strSQL & ", AdmitDate = Null"
					Else
						strSQL = strSQL & ", AdmitDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtAdmitDate")) & "'"
					End If
					strSQL = strSQL & ", Transferred = '"& Cstr(Request.Form("txtTransferred")) & "'"
					strSQL = strSQL & ", Hosp90DaysPrior = '"& Cstr(Request.Form("txtHosp90DaysPrior")) & "'"
					If Len(Request.Form("txtOtherAdmitDate"))=0 Then
						strSQL = strSQL & ", OtherAdmitDate = Null"
					Else
						strSQL = strSQL & ", OtherAdmitDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtOtherAdmitDate")) & "'"
					End If

					strSQL = strSQL & ", Surgeon1ID = '" &Cstr(Request.Form("cboSurgeon1ID")) & "'"
					'If Request.Form("txtAttendingPresent") = 1 Then
					'strSQL = strSQL & ", AttendingPresent = 1 "
					'Else
					'strSQL = strSQL & ", AttendingPresent = 0 "
					'End If

					strSQL = strSQL & ", Surgeon2ID = '" &Cstr(Request.Form("cboSurgeon2ID")) & "'"
					'If Request.Form("txtScrubbed1") = 1 Then
					'strSQL = strSQL & ", Scrubbed1 = 1 "
					'Else
					'strSQL = strSQL & ", Scrubbed1 = 0 "
					'End If
					'strSQL = strSQL & ", Surgeon2ID2 = '" &Cstr(Request.Form("cboSurgeon2ID2")) & "'"
					'If Request.Form("txtScrubbed2") = 1 Then
					'strSQL = strSQL & ", Scrubbed2 = 1 "
					'Else
					'strSQL = strSQL & ", Scrubbed2 = 0 "
					'End If
					'strSQL = strSQL & ", Surgeon2ID3 = '" &Cstr(Request.Form("cboSurgeon2ID3")) & "'"
					'If Request.Form("txtScrubbed3") = 1 Then
					'strSQL = strSQL & ", Scrubbed3 = 1 "
					'Else
					'strSQL = strSQL & ", Scrubbed3 = 0 "
					'End If
					strSQL = strSQL & ", ResidentName = '"& Cstr(Request.Form("txtResidentName")) & "'"
					strSQL = strSQL & ", OtherSurgeon = '"& Cstr(Request.Form("txtOtherSurgeon")) & "'"

					If Len(Request.Form("txtcmHeight"))=0 Then
						strSQL = strSQL & ", TxHeight = Null"
					Else
						strSQL = strSQL & ", TxHeight = "& CInt(Request.Form("txtcmHeight"))
					End If


					If Len(Request.Form("txtkgWeight"))=0 Then
						strSQL = strSQL & ", TxWeight = Null"
					Else
						strSQL = strSQL & ", TxWeight = "& CDbl(Request.Form("txtkgWeight"))
					End If
					strSQL = strSQL & ", RecipientCat = '"& Cstr(Request.Form("txtRecipientCat")) & "'"
					strSQL = strSQL & ", MalignancyListTx = '"& Cstr(Request.Form("txtMalignancyListTx")) & "'"
					strSQL = strSQL & ", MalignancyType = '"& Cstr(Request.Form("txtMalignancyType")) & "'"
					strSQL = strSQL & ", MalignancySpecify = '"& Cstr(Request.Form("txtMalignancySpecify")) & "'"
					strSQL = strSQL & ", Gdd = '"& Request.Form("txtGdd") & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (TxID =" & Request.QueryString("Tx")&") "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE OtherProc SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", Attending1 = '"&Cstr(Request.Form("cboSurgeon1ID"))&"'"
					strSQL = strSQL & ", Attending2 = '"&Cstr(Request.Form("cboSurgeon2ID"))&"'"
					strSQL = strSQL & ", Residents = '"&Cstr(Request.Form("txtResidentName"))&"'"
					strSQL = strSQL & ", Assistant = '"&Cstr(Request.Form("txtOtherSurgeon"))&"'"
					'Set the Where clause
					strSQL = strSQL & " Where (PatientID="&Request.QueryString("ID")&" and ServiceDate='"&Request.Form("txtTxDate")&"') "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing




			End If
					Set objRS = oConn.Execute("SELECT PatientID FROM PreTxHeartClinical WHERE ReferralID = " & Request.QueryString("Referral"))
					If objRS.EOF Then
					  oConn.Execute("Insert into PreTxHeartClinical (PatientID, ReferralID) Values (" &CStr(Request.QueryString("ID")) & ", " &CStr(Request.QueryString("Referral")) & ")")
					End If
					objRS.Close
					Set objRS = Nothing
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qHeartTxClinical"
					objCmd3.CommandType = adCmdStoredProc
					objParm.Name = "IDTransplant"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")
					objCmd3.Parameters.Append objParm
					Set objRS = objCmd3.Execute
					%>
					<form onsubmit="return formvalidation<%=patType%>(this)" action="logistic.asp?Referral=<%=Request.QueryString ("Referral")&""&Request.Form("txtRefID")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=objRS("TxID")%>" method=post name=frmDisplay>
					<input type="hidden" name="Action" value="Update">
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td width=25%><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
						<%If Len(objRS2("DeathDate")) > 0 Then%>
							<td><p>Died: <font color="Red"><%=objRS2("DeathDate")%></font></p></td>
						<%End If%>
						<td align=right><input type=button value=Print onclick='window.print();'></input></td>
					</tr>
					</table>
					<hr>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td ><p><font face="Arial Black">Transplant(s) Perform</font></p></td>
							<td colspan=2 bgcolor="#dbdbdb"><font color="Purple">Date of Service<font color="Red">*</font>: <input type=text name=txtTxDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("TxDate")%>></td>
							<td colspan=2 bgcolor="#dbdbdb">Total waiting days: <input type=text name=txtWaitingDays maxlength=10 size=10 value=<%=objRS("WaitingDays")%>></td>
						</tr>
						<tr></tr>
						<tr><td width=25%></td>
							<td colspan="2" bgcolor="#dbdbdb" nowrap>Other organs transplanted?
							<input type=radio name=txtOtherTx value="Yes" <% If objRS("OtherTx")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtOtherTx value="No" <% If objRS("OtherTx")="No" Then Response.Write "CHECKED"%>> No</td>
							<td colspan="2" bgcolor="#dbdbdb">If Yes, what
							<Select name=txtOtherOrgan>
											<Option <% If objRS("OtherOrgan")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("OtherOrgan")="Liver" Then Response.Write "Selected"%>>Liver
											<Option <% If objRS("OtherOrgan")="Heart" Then Response.Write "Selected"%>>Heart
											<Option <% If objRS("OtherOrgan")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <% If objRS("OtherOrgan")="Pancreas" Then Response.Write "Selected"%>>Pancreas
											<Option <% If objRS("OtherOrgan")="Small bowel" Then Response.Write "Selected"%>>Small bowel
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Hospital Admission Date:<font color="Red">*</font>
							<input type=text name=txtAdmitDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("AdmitDate")%>></td>
							<td colspan="2"></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Was patient hospitalized during the last 90 days prior to tx?</td>
							<td colspan="2"><input type=radio name=txtHosp90DaysPrior value="Yes" <% If objRS("Hosp90DaysPrior")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtHosp90DaysPrior value="No" <% If objRS("Hosp90DaysPrior")="No" Then Response.Write "CHECKED"%>> No
							<input type=radio name=txtHosp90DaysPrior value="Unk" <% If objRS("Hosp90DaysPrior")="Unk" Then Response.Write "CHECKED"%>> Unk</td>


						</tr>

						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb">Was patient transferred from another hospital for tx?</td>
							<td ><input type=radio name=txtTransferred value="Yes" <% If objRS("Transferred")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtTransferred value="No" <% If objRS("Transferred")="No" Then Response.Write "CHECKED"%>> No</td>

						</tr>
						<tr></tr>
						<tr><td ></td>
							<td colspan="2" align="right" bgcolor="#dbdbdb">If Yes, date of admission to other hospital:</td><td><input type=text name=txtOtherAdmitDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("OtherAdmitDate")%>></td>
						</tr>
					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
							<td ><p><font face="Arial Black">Surgical Team</font></p></td>
							<td bgcolor="#dbdbdb" colspan=4><font color="Purple">Attending Surgeon:
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from HeartAttendings WHERE Surgeon = 'True' ORDER BY Name", Oconn, 1, 3
								%>
							<select name=cboSurgeon1ID ID="Select1">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Surgeon1ID")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" colspan=4>Assistant Surgeon:
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from HeartAttendings WHERE Surgeon = 'True' ORDER BY Name", Oconn, 1, 3
								%>
							<select name=cboSurgeon2ID ID="Select4">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Surgeon2ID")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<!--td colspan="2"><input type=checkbox name="txtScrubbed1" value=1 if objRS("Scrubbed1") then Response.Write "CHECKED" ID="Checkbox2">Assisted due to lack of qualified resident</td-->
						</tr>
						<tr></tr>
						<tr>
							<td width="25%"></td>
							<td bgcolor="#dbdbdb">Resident Name: <input type=text name="txtResidentName" maxlength=50 size=20 value="<%=objRS("ResidentName")%>" ID="Text1"></td>
						</tr>
						<tr>
							<td width="25%"></td>
							<td bgcolor="#dbdbdb">Other Name: <input type=text name="txtOtherSurgeon" maxlength=50 size=20 value="<%=objRS("OtherSurgeon")%>" ID="Text2"></td>
						</tr>
					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="25%"><p><font face="Arial Black">Recipient Info</font></p></td>
							<td bgcolor="#dbdbdb"><font color="Purple"><font color="Purple">Recipient Category:
							<Select name=txtRecipientCat>
											<Option <% If objRS("RecipientCat")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("RecipientCat")="Heart Transplant Alone" Then Response.Write "Selected"%>>Heart Transplant Alone
											<Option <% If objRS("RecipientCat")="Simultaneous Heart Lung" Then Response.Write "Selected"%>>Simultaneous Heart Lung
											<Option <% If objRS("RecipientCat")="Simultaneous Heart Liver" Then Response.Write "Selected"%>>Simultaneous Heart Liver
											<Option <% If objRS("RecipientCat")="Simultaneous Heart Kidney" Then Response.Write "Selected"%>>Simultaneous Heart Kidney
							</Select></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Height: <input type=text name=txtcmHeight size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%=objRS("TxHeight")%>>cm.</td>
							<td bgcolor="#dbdbdb"><font color="Purple">Weight: <input type=text name=txtkgWeight size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%If Len(objRS("TxWeight"))>0 Then Response.Write Round(objRS("TxWeight"),1)%>>kg.</td>
						</tr>
					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr valign=top><td width="25%"><p><font face="Arial Black">Risk Factors</font></p></td>
							<td width="25%" bgcolor="#dbdbdb"><font color="Purple">Malignancy between listing and tx</td>
							<td width="55%"><input type=radio name=txtMalignancyListTx value="Yes" <% If objRS("MalignancyListTx")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtMalignancyListTx value="No" <% If objRS("MalignancyListTx")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtMalignancyListTx value="Unk" <% If objRS("MalignancyListTx")="Unk" Then Response.Write "CHECKED"%>> Unk
							<br><font color="Purple">If Yes, type: </font><Select name=txtMalignancyType>
											<Option <% If objRS("MalignancyType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MalignancyType")="Skin Melanoma" Then Response.Write "Selected"%>>Skin Melanoma
											<Option <% If objRS("MalignancyType")="Skin Non-Melanoma" Then Response.Write "Selected"%>>Skin Non-Melanoma
											<Option  <% If objRS("MalignancyType")="CNS Tumor" Then Response.Write "Selected"%>>CNS Tumor
											<Option  <% If objRS("MalignancyType")="Genitourinary" Then Response.Write "Selected"%>>Genitourinary
											<Option  <% If objRS("MalignancyType")="Breast" Then Response.Write "Selected"%>>Breast
											<Option <% If objRS("MalignancyType")="Thyroid" Then Response.Write "Selected"%>>Thyroid
											<Option  <% If objRS("MalignancyType")="Tongue/Throat/Larynx" Then Response.Write "Selected"%>>Tongue/Throat/Larynx
											<Option  <% If objRS("MalignancyType")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("MalignancyType")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
											<Option  <% If objRS("MalignancyType")="Liver" Then Response.Write "Selected"%>>Liver
											<Option  <% If objRS("MalignancyType")="Other, specify" Then Response.Write "Selected"%>>Other, specify
											</Select>
							<font color="Purple">Specify:<input type=text name="txtMalignancySpecify" size=15 value="<%=objRS("MalignancySpecify")%>"></td>
						</tr>

					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr valign=top><td width="25%"><p><font face="Arial Black">Post-Tx Day 10 Graft Dysfunction Reboot Events</font></p></td>
							<td colspan=2><%=objRS("Gdr")%></td>
						</tr>
					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr valign=top><td width="25%"><p><font face="Arial Black">UW2019 Graft Dysfunction Definition</font></p></td><td colspan=2>
							<input type=radio name=txtGdd value="None" <% If objRS("Gdd")="None" Then Response.Write "CHECKED"%>> None
							<input type=radio name=txtGdd value="Inotropes" <% If objRS("Gdd")="Inotropes" Then Response.Write "CHECKED"%>> Inotropes
							<input type=radio name=txtGdd value="Temporary Mechanical Circulatory Support" <% If objRS("Gdd")="Temporary Mechanical Circulatory Support" Then Response.Write "CHECKED"%>> Temporary Mechanical Circulatory Support
							<input type=radio name=txtGdd value="ECMO" <% If objRS("Gdd")="ECMO" Then Response.Write "CHECKED"%>> ECMO
							<input type=radio name=txtGdd value="Death" <% If objRS("Gdd")="Death" Then Response.Write "CHECKED"%>> Death
						</td></tr>
					</table>
					<hr>
						<table border=0 cellpadding="0" cellspacing="0">
						<tr></tr>
						<tr>
							<td>
							<%If FullAccess And Not Session("readonly") Then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">&nbsp;
							<%end If%>
							</td>
                        	<td><button onclick="window.open('../reports/letterTxedMD.asp?Tx=<%=objRS("TxID")%>','_blank')">Letter to MD</button></td>
						</tr>
					</table>
					</form>
			<%
			objRS.Close
			Set objRS = Nothing
			Set objParm = Nothing
			Set objCmd3 = Nothing
			objRS2.Close
			Set objRS2 = Nothing
			Set objParm2 = Nothing
			Set objCmd2 = Nothing
			oConn.Close
			Set oConn = Nothing
			%>
			</p>
			</td>
			</tr>
		</table>
	</body>
</html>