<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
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


	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">


					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim UNOSID
					Dim TxOrgan
					TxOrgan=""
					UNOSID=""
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim strSQL3
					Dim strSQL4
					Dim strSQL5
					Dim oRS1
					Dim objCmd5
					Dim objParm
					Dim objRSNC
					Dim NumListingRec
					NumListingRec = 0
					Dim objParm1
					Dim objParm2
					Dim objParm4
					Dim adCmdText
					Dim blnCriticalError
					Dim myMail
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Dim EPTSAge
					Dim EPTSDiabetes
					Dim EPTSPriorTx
					Dim EPTSDialysis
					Dim EPTSRaw
					Dim EPTSScore
					Dim conn_mind
					Dim sql
					Dim MRN
					Dim MindRS
					Dim MindRS1
					Dim result
					result=""
					Dim RHresult
					RHresult=""
					Dim Antiresult
					Antiresult=""
					Dim ABOdate
					ABOdate=""
					Dim result2
					result2=""
					Dim ABOdate2
					ABOdate2=""
					Dim conn_mindh
					Dim ABOMindResult
					Dim ABOMindResult2
					Dim AntiMindResult
					Dim RhMindResult
					Dim SCSummaryDate
					SCSummaryDate=""
					Dim icount
					icount = 0

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfoReferral"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("Referral")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select Count(WaitlistID) as numRec from WaitList where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					NumListingRec = objRS1("numRec")

					objRS1.Close
					Set objRS1 = Nothing
					%>
			<tr>

				<td valign="top" width="597">

					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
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

					FullAccess= UserRS("FullAccess")

					Set objRSNC =  Server.CreateObject("ADODB.Recordset")
					objRSNC.Open "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3



' *******************************************************************************************************
' * Step1: Display the Outcome data of a selected recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" and not objRS2("PatientType")="Outside Tx" Then

			If Request.Form("Action") = "Update" and Request.Form("btnSubmit") = "Save"  Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to insert regulation of form signed
					If Request.Form("txtNotifyExpandForm") = 1 Then
					    If len(Request.Form("txtNotifyExpandFormDate"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Expanded Donor Consent Form','"&Cstr(Request.Form("txtNotifyExpandFormDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "
                        Else
                        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Expanded Donor Consent Form','"&Date&"', '"& Cstr(UserRS("UserName"))&"'  "
                        End If

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					End If
					If Request.Form("txtNotifyHRiskDonorForm") = 1 Then
					    If len(Request.Form("txtNotifyHRiskDonorFormDate"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'High Risk Donor Acknowledgement Form','"&Cstr(Request.Form("txtNotifyHRiskDonorFormDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "
                        Else
                        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'High Risk Donor Acknowledgement Form','"&Date&"', '"& Cstr(UserRS("UserName"))&"'  "
                        End If

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					End If

					If Request.Form("txtNotifyHCVForm") = 1 Then
					    If len(Request.Form("txtNotifyHCVFormDate"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'HCV Donor Consent Form','"&Cstr(Request.Form("txtNotifyHCVFormDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "
                        Else
                        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'HCV Donor Consent Form','"&Date&"', '"& Cstr(UserRS("UserName"))&"'  "
                        End If

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					End If

					If Request.Form("txtNotifyA2KDonorForm") = 1 Then
					    If len(Request.Form("txtNotifyA2KDonorFormDate"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'A2/A2B Kidney Donor Acknowledgement Form','"&Cstr(Request.Form("txtNotifyA2KDonorFormDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "
                        Else
                        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'A2/A2B Kidney Donor Acknowledgement Form','"&Date&"', '"& Cstr(UserRS("UserName"))&"'  "
                        End If

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					End If
					If Request.Form("txtNotifyKDPI85KDonorForm") = 1 Then
					    If len(Request.Form("txtNotifyKDPI85KDonorFormDate"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'KDPI>85 Acknowledgement Form','"&Cstr(Request.Form("txtNotifyKDPI85KDonorFormDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "
                        Else
                        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'KDPI>85 Acknowledgement Form','"&Date&"', '"& Cstr(UserRS("UserName"))&"'  "
                        End If

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					End If
					If Request.Form("txtNotifyMultiListing") = 1 Then
					    If len(Request.Form("txtNotifyMultiListingDate"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Multi listing','"&Cstr(Request.Form("txtNotifyMultiListingDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "
                        Else
                        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Multi listing','"&Date&"', '"& Cstr(UserRS("UserName"))&"'  "
                        End If

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					End If
					If Request.Form("txtNotifySelectCriteria") = 1 Then
					    If len(Request.Form("txtNotifySelectCriteriaDate"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Selection Criteria','"&Cstr(Request.Form("txtNotifySelectCriteriaDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "
						Else
						strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Selection Criteria','"&Date&"', '"& Cstr(UserRS("UserName"))&"'  "
						End If

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					End If
					If Request.Form("txtNotifySubstAbuse") = 1 Then
					    If len(Request.Form("txtNotifySubstAbuseDate"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Substance Abuse','"&Cstr(Request.Form("txtNotifySubstAbuseDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "
                        Else
                        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Substance Abuse','"&Date&"', '"& Cstr(UserRS("UserName"))&"'  "
                        End If

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					End If
					If Request.Form("txtNotifyPtAcknowlgt") = 1 Then
					    If len(Request.Form("txtNotifyPtAcknowlgtDate"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Patient Acknowledgement','"&Cstr(Request.Form("txtNotifyPtAcknowlgtDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "
                        Else
                        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Patient Acknowledgement','"&Date&"', '"& Cstr(UserRS("UserName"))&"'  "
                        End If

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					End If
					If Request.Form("txtNotifyUNOSLetter") = 1 Then
					    If len(Request.Form("txtNotifyUNOSLetterDate"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'UNOS Patient Info letter','"&Cstr(Request.Form("txtNotifyUNOSLetterDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "
                        Else
                        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'UNOS Patient Info letter','"&Date&"', '"& Cstr(UserRS("UserName"))&"'  "
                        End If

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					End If
					If Request.Form("txtNotifyABOiAcknowledgmt") = 1 Then
					    If len(Request.Form("txtNotifyABOiAcknowledgmtDate"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'ABO Incompatible Patient Acknowlgt','"&Cstr(Request.Form("txtNotifyABOiAcknowledgmtDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "
                        Else
                        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'ABO Incompatible Patient Acknowlgt','"&Date&"', '"& Cstr(UserRS("UserName"))&"'  "
                        End If

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					End If
					If Request.Form("txtNotifySRTRData") = 1 Then
					    If len(Request.Form("txtNotifySRTRDataDate"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'SRTR Data sent','"&Cstr(Request.Form("txtNotifySRTRDataDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "
                        Else
                        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'SRTR Data sent','"&Date&"', '"& Cstr(UserRS("UserName"))&"'  "
                        End If

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					End If
					If Request.Form("txtNotifyUNOSDelisted") = 1 Then
					    If len(Request.Form("txtNotifyUNOSDelistedDate"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'UNOS Delisting Notification','"&Cstr(Request.Form("txtNotifyUNOSDelistedDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "
                        Else
                        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'UNOS Delisting Notification','"&Date&"', '"& Cstr(UserRS("UserName"))&"'  "
                        End If

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					End If
					If Request.Form("txtNotifyUNOSTumorFax") = 1 Then
					    If len(Request.Form("txtNotifyUNOSTumorFaxDate"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'UNOS Pathology Notification','"&Cstr(Request.Form("txtNotifyUNOSTumorFaxDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "
                        Else
                        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'UNOS Pathology Notification','"&Date&"', '"& Cstr(UserRS("UserName"))&"'  "
                        End If

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					End If
					If Request.Form("txtNotifyUNOSTumorFax") = 2 Then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'UNOS Pathology Notification', 'N/A'  "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					End If
					If Len(Request.Form("txtABOCheck1"))>0 and Len(Request.Form("txtABOCheck2"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Listing ABO check','"&Date&"', '"& Cstr(newstr(Request.Form("txtABOCheck1")))&" and "& Cstr(Request.Form("txtABOCheck2"))&"'  "


						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing
					ElseIf Len(Request.Form("txtABOCheck1"))>0  then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Listing ABO check','"&Date&"', '"& Cstr(newstr(Request.Form("txtABOCheck1")))&"'   "


						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					ElseIf Len(Request.Form("txtABOCheck2"))>0  then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Listing ABO check','"&Date&"', '"& Cstr(newstr(Request.Form("txtABOCheck2")))&"'   "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					End If

					'Set required variables
					adCmdText = 1
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxLClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					If Len(Request.Form("txtStartExceptMELD"))=0 Then
						strSQL = strSQL & ", StartExceptMELD = Null"
					Else
						strSQL = strSQL & ", StartExceptMELD = '"&Cstr(Request.Form("txtStartExceptMELD"))& "'"
					End If


					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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
					strSQL = "UPDATE PreTxKPClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					If Len(Request.Form("txtEPTSScore"))=0 Then
						strSQL = strSQL & ", EPTSScore = Null"
					Else
						strSQL = strSQL & ", EPTSScore = "& CInt(Request.Form("txtEPTSScore"))
					End If

					If Len(Request.Form("txtGFRQualDate"))=0 Then
						strSQL = strSQL & ", GFRQualDate = Null"
					Else
						strSQL = strSQL & ", GFRQualDate = '"& Cstr(Request.Form("txtGFRQualDate"))&"'"
					End If

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtABOCheck1"))>0 then
					strSQL = strSQL & ", ABOCheck1 = '"& Cstr(newstr(Request.Form("txtABOCheck1"))) & "'"
					End If
					If Len(Request.Form("txtABOCheck2"))>0 then
					strSQL = strSQL & ", ABOCheck2 = '"& Cstr(newstr(Request.Form("txtABOCheck2"))) & "'"
					End If
					If Request.Form("txtNotifyMultiListing") = 1 Then
					strSQL = strSQL & ", NotifyMultiListing = 1 "
					    If len(Request.Form("txtNotifyMultiListingDate"))>0 then
					    strSQL = strSQL & ", NotifyMultiListingBy = '"& Cstr(UserRS("UserName"))&" "&Cstr(Request.Form("txtNotifyMultiListingDate"))&"'"
					    Else
					    strSQL = strSQL & ", NotifyMultiListingBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					    End If
					End If
					If Request.Form("txtNotifySelectCriteria") = 1 Then
					strSQL = strSQL & ", NotifySelectCriteria = 1 "
					    If Len(Request.Form("txtNotifySelectCriteriaDate"))>0 then
    					strSQL = strSQL & ", NotifySelectCriteriaBy = '"& Cstr(UserRS("UserName"))&" "&Cstr(Request.Form("txtNotifySelectCriteriaDate"))&"'"
					    Else
					    strSQL = strSQL & ", NotifySelectCriteriaBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					    End If
					End If
					If Request.Form("txtNotifySubstAbuse") = 1 Then
					strSQL = strSQL & ", NotifySubstAbuse = 1 "
					    If Len(Request.Form("txtNotifySubstAbuseDate"))>0 then
					    strSQL = strSQL & ", NotifySubstAbuseBy = '"& Cstr(UserRS("UserName"))&" "&Cstr(Request.Form("txtNotifySubstAbuseDate"))&"'"
					    Else
					    strSQL = strSQL & ", NotifySubstAbuseBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					    ENd If
					End If
					If Request.Form("txtNotifyBehavioralAgrmt") = 1 Then
					strSQL = strSQL & ", NotifyBehavioralAgrmt = 1 "
					    If Len(Request.Form("txtNotifyBehavioralAgrmtDate"))>0 then
					    strSQL = strSQL & ", NotifyBehavioralAgrmtBy = '"& Cstr(UserRS("UserName"))&" "&Cstr(Request.Form("txtNotifyBehavioralAgrmtDate"))&"'"
					    Else
					    strSQL = strSQL & ", NotifyBehavioralAgrmtBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					    End If
					End If


					If Request.Form("txtNotifyABOIncompatible") = 1 Then
					strSQL = strSQL & ", NotifyABOIncompatible = 1 "
					    If Len(Request.Form("txtNotifyABOIncompatibleDate"))>0 Then
					    strSQL = strSQL & ", NotifyABOIncompatibleBy = '"& Cstr(UserRS("UserName"))&" "&Cstr(Request.Form("txtNotifyABOIncompatibleDate"))&"'"
					    Else
					    strSQL = strSQL & ", NotifyABOIncompatibleBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					    End If
					End If

					If Request.Form("txtNotifyPtAcknowlgt") = 1 Then
					strSQL = strSQL & ", NotifyPtAcknowlgt = 1 "
					    If Len(Request.Form("txtNotifyPtAcknowlgtDate"))>0 Then
					    strSQL = strSQL & ", NotifyPtAcknowlgtBy = '"& Cstr(UserRS("UserName"))&" "&Cstr(Request.Form("txtNotifyPtAcknowlgtDate"))&"'"
					    Else
					    strSQL = strSQL & ", NotifyPtAcknowlgtBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					    End If
					End If
					If Request.Form("txtNotifyUNOSLetter") = 1 Then
					strSQL = strSQL & ", NotifyUNOSLetter = 1 "
					    If Len(Request.Form("txtNotifyUNOSLetterDate"))>0 then
					    strSQL = strSQL & ", NotifyUNOSLetterBy = '"& Cstr(UserRS("UserName"))&" "&Cstr(Request.Form("txtNotifyUNOSLetterDate"))&"'"
					    Else
					    strSQL = strSQL & ", NotifyUNOSLetterBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					    End If
					End If
					If Request.Form("txtNotifyABOiAcknowledgmt") = 1 Then
					strSQL = strSQL & ", NotifyABOiAcknowledgmt = 1 "
					    If Len(Request.Form("txtNotifyABOiAcknowledgmtDate"))>0 then
					    strSQL = strSQL & ", NotifyABOiAcknowledgmtBy = '"& Cstr(UserRS("UserName"))&" "&Cstr(Request.Form("txtNotifyABOiAcknowledgmtDate"))&"'"
					    ELse
					    strSQL = strSQL & ", NotifyABOiAcknowledgmtBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					    End IF
					End If
					If Request.Form("txtNotifySRTRData") = 1 Then
					strSQL = strSQL & ", NotifySRTRData = 1 "
					    If Len(Request.Form("txtNotifySRTRDataDate"))>0 then
					    strSQL = strSQL & ", NotifySRTRDataBy = '"& Cstr(UserRS("UserName"))&" "&Cstr(Request.Form("txtNotifySRTRDataDate"))&"'"
					    Else
					    strSQL = strSQL & ", NotifySRTRDataBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					    End If
					End If
					If Request.Form("txtNotifyUNOSDelisted") = 1 Then
					strSQL = strSQL & ", NotifyUNOSDelisted = 1 "
					    If len(Request.Form("txtNotifyUNOSDelistedDate"))>0 then
					    strSQL = strSQL & ", NotifyUNOSDelistedBy = '"& Cstr(UserRS("UserName"))&" "&Cstr(Request.Form("txtNotifyUNOSDelistedDate"))&"'"
					    Else
					    strSQL = strSQL & ", NotifyUNOSDelistedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					    End If
					End If
					If Request.Form("txtNotifyUNOSTumorFax") = 1 Then
					strSQL = strSQL & ", NotifyUNOSTumorFax = 1 "
					    If Len(Request.Form("txtNotifyUNOSTumorFaxDate"))>0 then
					    strSQL = strSQL & ", NotifyUNOSTumorFaxBy = '"& Cstr(UserRS("UserName"))&" "&Cstr(Request.Form("txtNotifyUNOSTumorFaxDate"))&"'"
					    Else
					    strSQL = strSQL & ", NotifyUNOSTumorFaxBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					    End If
					End If
					If Request.Form("txtNotifyUNOSTumorFax") = 2 Then
					strSQL = strSQL & ", NotifyUNOSTumorFax = 0 "
					End If
					If Request.Form("txtNotifyExpandForm") = 1 Then
					strSQL = strSQL & ", NotifyExpandForm = 1 "
					    If Len(Request.Form("txtNotifyExpandFormDate"))>0 then
					    strSQL = strSQL & ", NotifyExpandFormBy = '"& Cstr(UserRS("UserName"))&" "&Cstr(Request.Form("txtNotifyExpandFormDate"))&"'"
					    Else
					    strSQL = strSQL & ", NotifyExpandFormBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					    End If
					End If
					If Request.Form("txtNotifyHRiskDonorForm") = 1 Then
					strSQL = strSQL & ", NotifyHRiskDonorForm = 1 "
					    If Len(Request.Form("txtNotifyHRiskDonorFormDate"))>0 then
					    strSQL = strSQL & ", NotifyHRiskDonorFormBy = '"& Cstr(UserRS("UserName"))&" "&Cstr(Request.Form("txtNotifyHRiskDonorFormDate"))&"'"
					    Else
					    strSQL = strSQL & ", NotifyHRiskDonorFormBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					    End If
					End If
					If Request.Form("txtNotifyHCVFormSent") = 1 Then
					strSQL = strSQL & ", NotifyHCVFormSent = 1 "
					    If Len(Request.Form("txtNotifyHCVFormSentDate"))>0 then
					    strSQL = strSQL & ", NotifyHCVFormSentBy = '"& Cstr(UserRS("UserName"))&" "&Cstr(Request.Form("txtNotifyHCVFormSentDate"))&"'"
					    Else
					    strSQL = strSQL & ", NotifyHCVFormSentBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					    End If
					End If

					If Request.Form("txtNotifyHCVForm") = 1 Then
					strSQL = strSQL & ", NotifyHCVForm = 1 "
					    If Len(Request.Form("txtNotifyHCVFormDate"))>0 then
					    strSQL = strSQL & ", NotifyHCVFormBy = '"& Cstr(UserRS("UserName"))&" "&Cstr(Request.Form("txtNotifyHCVFormDate"))&"'"
					    Else
					    strSQL = strSQL & ", NotifyHCVFormBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					    End If
					End If

					If Request.Form("txtNotifyA2KDonorForm") = 1 Then
					strSQL = strSQL & ", NotifyA2KDonorForm = 1 "
					    If Len(Request.Form("txtNotifyA2KDonorFormDate"))>0 then
					    strSQL = strSQL & ", NotifyA2KDonorFormBy = '"& Cstr(UserRS("UserName"))&" "&Cstr(Request.Form("txtNotifyA2KDonorFormDate"))&"'"
					    Else
					    strSQL = strSQL & ", NotifyA2KDonorFormBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					    End If
					End If

					strSQL = strSQL & ", A2KDonorComment = '"& Cstr(newstr(Request.Form("txtA2KDonorComment")))&"'"
					strSQL = strSQL & ", A2KDonorTiter = '"& Cstr(Request.Form("txtA2KDonorTiter"))&"'"
					strSQL = strSQL & ", A2KDonorTiterDateRange = '"& Cstr(Request.Form("txtA2KDonorTiterDateRange"))&"'"

					If Request.Form("txtNotifyKDPI85KDonorForm") = 1 Then
					strSQL = strSQL & ", NotifyKDPI85KDonorForm = 1 "
					    If Len(Request.Form("txtNotifyKDPI85KDonorFormDate"))>0 then
					    strSQL = strSQL & ", NotifyKDPI85KDonorFormBy = '"& Cstr(UserRS("UserName"))&" "&Cstr(Request.Form("txtNotifyKDPI85KDonorFormDate"))&"'"
					    Else
					    strSQL = strSQL & ", NotifyKDPI85KDonorFormBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					    End If
					End If
					If Request.Form("txtNotifyMDDischargeFax") = 1 Then
					strSQL = strSQL & ", NotifyMDDischargeFax = 1 "
					strSQL = strSQL & ", NotifyMDDischargeFaxBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If


					If Request.Form("txtToFCListingClear") = 1 Then
					strSQL = strSQL & ", ToFCListingClear = 1 "
					    If Len(Request.Form("txtToFCListingClearDate"))>0 then
					    strSQL = strSQL & ", ToFCListingClearBy = '"& Cstr(UserRS("UserName"))&" "&Cstr(Request.Form("txtToFCListingClearDate"))&"'"
					    strSQL = strSQL & ", ToFCListingClearDate = '"&Cstr(Request.Form("txtToFCListingClearDate"))&"'"
					    Else
					    strSQL = strSQL & ", ToFCListingClearBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					    strSQL = strSQL & ", ToFCListingClearDate = '"&Date&"'"
					    End If
					End If

					If Request.Form("txtOneVisitorPoilcy") = 1 Then
					strSQL = strSQL & ", OneVisitorPoilcy = 1 "
					    If Len(Request.Form("txtOneVisitorPoilcyDate"))>0 then
					    strSQL = strSQL & ", OneVisitorPoilcyBy = '"& Cstr(UserRS("UserName"))&" "&Cstr(Request.Form("txtOneVisitorPoilcyDate"))&"'"
					    strSQL = strSQL & ", OneVisitorPoilcyDate = '"&Cstr(Request.Form("txtOneVisitorPoilcyDate"))&"'"
					    Else
					    strSQL = strSQL & ", OneVisitorPoilcyBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					    strSQL = strSQL & ", OneVisitorPoilcyDate = '"&Date&"'"
					    End If
					End If

					If Request.Form("txtChipCandidate") = 1 Then
					strSQL = strSQL & ", ChipCandidate = 1 "
					Else
					strSQL = strSQL & ", ChipCandidate = 0 "
					End If

					If Len(Request.Form("txtNKRDate"))=0 Then
							strSQL = strSQL & ", NKRDate = Null"
						Else
							strSQL = strSQL & ", NKRDate = '"& Cstr(Request.Form("txtNKRDate"))&"'"

						End If
					If Len(Request.Form("txtNKRStopDate"))=0 Then
							strSQL = strSQL & ", NKRStopDate = Null"
						Else
							strSQL = strSQL & ", NKRStopDate = '"& Cstr(Request.Form("txtNKRStopDate"))&"'"

						End If
					strSQL = strSQL & ", NKRNote = '"& Cstr(Request.Form("txtNKRNote"))&"'"
					strSQL = strSQL & ", SickerThanMELD = '"& Cstr(newstr(Request.Form("txtSickerThanMELD")))&"'"

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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

            'Add a communication when UNOS Delisted checked

			If Request.Form("txtNotifyUNOSDelisted") = 1 Then
				    Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select * from Employees where EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3

					if not 	objRS3.EOF then
					Set objRS4 = Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select TxID,  ReferralID, LiverType, IntestineType, KidneyType From Transplants Where ReferralID="&Request.QueryString("Referral")&" " , oConn, 1, 3
					If not objRS4.EOF then
					If Len(objRS4("LiverType"))>0 then
					    Set objRS5 = Server.CreateObject("ADODB.Recordset")
					    objRS5.Open "Select LCadaverUNOSID From TxLClinical Where TxID="&objRS4("TxID")&" " , oConn, 1, 3
					    UNOSID=objRS5("LCadaverUNOSID")
					    TxOrgan="liver"
					    objRS5.Close
					    Set objRS5 = Nothing
					ElseIf Len(objRS4("IntestineType"))>0 then
					    Set objRS5 = Server.CreateObject("ADODB.Recordset")
					    objRS5.Open "Select ICadaverUNOSID From TxIClinical Where TxID="&objRS4("TxID")&" " , oConn, 1, 3
					    UNOSID=objRS5("ICadaverUNOSID")
					    TxOrgan="intestine"
					    objRS5.Close
					    Set objRS5 = Nothing
					Else
					    Set objRS5 = Server.CreateObject("ADODB.Recordset")
					    objRS5.Open "Select KCadaverUNOSID, KLivingUNOSID From TxKClinical Where TxID="&objRS4("TxID")&" " , oConn, 1, 3
					    UNOSID = objRS5("KCadaverUNOSID")&" "&objRS5("KLivingUNOSID")
					    TxOrgan = "kidney"
					    objRS5.Close
					    Set objRS5 = Nothing
					End If
					End If

					'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date() & "' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objRS3("EmployeeID")) & "' "

					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Action' "

					if objRS4.EOF  then
					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Patient has been delisted with UNOS.' "
					else
					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Patient has been delisted from "&TxOrgan&" waitlist with Donor UNOS ID "&UNOSID&".' "
				    End If

					'Create the command object
					Set objCmd1 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = strInsert &") "& strValues &")"
					objCmd1.CommandType = adCmdText

					'Execute the command
					objCmd1.Execute

					'Close and dereference database objects
					Set objCmd1 = Nothing

					objRS4.Close
					Set objRS4 = Nothing
					End If

					objRS3.Close
					Set objRS3 = Nothing

			End IF

			'Add a communication when UNOS Patholigy report faxed checked

			If Request.Form("txtNotifyUNOSTumorFax") = 1 Then
				    Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select * from Employees where EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3

					if not 	objRS3.EOF then


					'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date() & "' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objRS3("EmployeeID")) & "' "

					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Action' "

					strInsert = strInsert & ", Message"
					strValues = strValues &", 'UNOS Tumor Information faxed.' "


					'Create the command object
					Set objCmd1 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = strInsert &") "& strValues &")"
					objCmd1.CommandType = adCmdText

					'Execute the command
					objCmd1.Execute

					'Close and dereference database objects
					Set objCmd1 = Nothing

					End If

					objRS3.Close
					Set objRS3 = Nothing

			End IF

			'Add a communication when SRTR DATA checked

			If Request.Form("txtNotifySRTRData") = 1 Then
				Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select * from Employees where EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3

					if not 	objRS3.EOF then


					'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date() & "' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objRS3("EmployeeID")) & "' "

					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Action' "

					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Patient has received current SRTR Data.' "


					'Create the command object
					Set objCmd1 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = strInsert &") "& strValues &")"
					objCmd1.CommandType = adCmdText

					'Execute the command
					objCmd1.Execute

					'Close and dereference database objects
					Set objCmd1 = Nothing

					End If

					objRS3.Close
					Set objRS3 = Nothing

			End IF

			'Add a communication when Discharge Report faxed to MD checked

			If Request.Form("txtNotifyMDDischargeFax") = 1 Then
				Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select * from Employees where EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3

					if not 	objRS3.EOF then


					'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date() & "' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objRS3("EmployeeID")) & "' "

					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Action' "

					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Fax Discharge Summary/Path report to MD.' "


					'Create the command object
					Set objCmd1 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = strInsert &") "& strValues &")"
					objCmd1.CommandType = adCmdText

					'Execute the command
					objCmd1.Execute

					'Close and dereference database objects
					Set objCmd1 = Nothing

					End If

					objRS3.Close
					Set objRS3 = Nothing

			End IF

			If Request.Form("txtToFCListingClear") = 1 Then
				Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select * from Employees where EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3

					if not 	objRS3.EOF then


					'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					If Len(Request.Form("txtToFCListingClearDate"))>0 then
					strValues = strValues &", '"&Request.Form("txtToFCListingClearDate") & "' "
					else
					strValues = strValues &", '"&Date() & "' "
					End if

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objRS3("EmployeeID")) & "' "

					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Financial' "

					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Request to financial to obtain auth. to list for liver transplant.' "


					'Create the command object
					Set objCmd1 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = strInsert &") "& strValues &")"
					objCmd1.CommandType = adCmdText

					'Execute the command
					objCmd1.Execute

					'Close and dereference database objects
					Set objCmd1 = Nothing

					End If

					objRS3.Close
					Set objRS3 = Nothing

			End IF


			'Add a communication when recertification date is entered on liver pre tx

			If Len(Request.Form("txtNewRecertDate"))>0 Then
				Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select * from Employees where EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3

					if not 	objRS3.EOF then


					'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date() & "' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objRS3("EmployeeID")) & "' "

					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Action' "

					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Recert MELD of "&Cstr(Request.Form("txtNewMELDScore"))&". Labs due "&Cstr(Request.Form("txtNewRecertDate")) &"' "


					'Create the command object
					Set objCmd1 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = strInsert &") "& strValues &")"
					objCmd1.CommandType = adCmdText

					'Execute the command
					objCmd1.Execute

					'Close and dereference database objects
					Set objCmd1 = Nothing

					End If

					objRS3.Close
					Set objRS3 = Nothing

			End IF

			'Add a communication when MELD update Letter sent date is entered on liver pre tx

			If Len(Request.Form("txtNewMeldUpdateDate"))>0 Then
				Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select * from Employees where EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3

					if not 	objRS3.EOF then


					'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date() & "' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objRS3("EmployeeID")) & "' "

					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Letter sent' "

					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Recert letter sent.' "


					'Create the command object
					Set objCmd1 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = strInsert &") "& strValues &")"
					objCmd1.CommandType = adCmdText

					'Execute the command
					objCmd1.Execute

					'Close and dereference database objects
					Set objCmd1 = Nothing

					End If

					objRS3.Close
					Set objRS3 = Nothing

			End IF

			'Wait list activities
					'Set required variables
					adCmdText = 1

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from WaitList where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					Do While not objRS1.EOF

						If Len(Request.Form("txtStartDate"&objRS1("WaitListID")))>0 then

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE WaitList SET "

						'Add the value to the SQL string
						strSQL = strSQL & " StartDate = '"& Cstr(Request.Form("txtStartDate"&objRS1("WaitListID")))&"'"

						If Len(Request.Form("txtRecertDate"&objRS1("WaitListID")))=0 Then
							strSQL = strSQL & ", RecertDate = Null"
						Else
							strSQL = strSQL & ", RecertDate = '"& Cstr(Request.Form("txtRecertDate"&objRS1("WaitListID")))&"'"
						End If
						If Len(Request.Form("txtStopDate"&objRS1("WaitListID")))=0 Then
							strSQL = strSQL & ", StopDate = Null"
						Else
							strSQL = strSQL & ", StopDate = '"& Cstr(Request.Form("txtStopDate"&objRS1("WaitListID")))&"'"
						End If

						If Len(Request.Form("txtSentDate"&objRS1("WaitListID")))>0 Then
							strSQL = strSQL & ", SentDate = '"& Cstr(Request.Form("txtSentDate"&objRS1("WaitListID")))&"'"
						End If

						If objRS2("Organ")="Liver" then
							strSQL = strSQL & ", UNOSStatus = '"& Cstr(Request.Form("txtUNOSStatus"&objRS1("WaitListID")))&"'"
						    If Len(Request.Form("txtMeldUpdateDate"&objRS1("WaitListID")))>0 Then
							strSQL = strSQL & ", MeldUpdateDate = '"& Cstr(Request.Form("txtMeldUpdateDate"&objRS1("WaitListID")))&"'"
						    End If
						    If  objRSNC("Job")="Nurse"   then
						    If Len(Request.Form("txtRNReviewDate"&objRS1("WaitListID")))>0 Then
							strSQL = strSQL & ", RNReviewDate = '"& Cstr(Request.Form("txtRNReviewDate"&objRS1("WaitListID")))&"'"
						    End If
						    End If
						Else
							If Request.Form("txtKPStatus"&objRS1("WaitListID"))="Status 7" Then
							strSQL = strSQL & ", UNOSStatus = 'On hold'"
							Else
							strSQL = strSQL & ", UNOSStatus = ''"
							End If

							strSQL = strSQL & ", KPStatus = '"& Cstr(Request.Form("txtKPStatus"&objRS1("WaitListID")))&"'"
						End If

						strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS1("WaitListID"))))&"'"
						If Len(Request.Form("txtMELDScore"&objRS1("WaitListID")))=0 Then
							strSQL = strSQL & ", MELDScore = Null"
						Else
							strSQL = strSQL & ", MELDScore = "& Cstr(Request.Form("txtMELDScore"&objRS1("WaitListID")))
						End If
						'Set the Where clause
						strSQL = strSQL & " Where (WaitListID =" & objRS1("WaitListID")&") "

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

						If Len(Request.Form("txtSentDate"&objRS1("WaitListID")))>0 Then
						 strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Waitlist Activity letter','"&Request.Form("txtSentDate"&objRS1("WaitListID"))&"', '"& Cstr(UserRS("UserName"))&"'  "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

						End If


						If Len(Request.Form("txtMeldUpdateDate"&objRS1("WaitListID")))>0 Then
						        Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					            objRS3.Open "Select * from Employees where EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3

					            if not 	objRS3.EOF then


					            'Start building the SQL string
					            strInsert = "Insert into Communication (PatientID "
					            strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					            'Add the value if present
					            strInsert = strInsert & ", ComDate"
					            strValues = strValues &", '"&Date() & "' "

					            strInsert = strInsert & ", EmployeeID"
					            strValues = strValues &", '"& Cstr(objRS3("EmployeeID")) & "' "

					            strInsert = strInsert & ", Type"
					            strValues = strValues &", 'Letter sent' "

					            strInsert = strInsert & ", Message"
					            strValues = strValues &", 'Recert letter sent.' "


					            'Create the command object
					            Set objCmd1 = Server.CreateObject("ADODB.Command")

					            'Set the command object properties
					            Set objCmd1.ActiveConnection = oConn
					            objCmd1.CommandText = strInsert &") "& strValues &")"
					            objCmd1.CommandType = adCmdText

					            'Execute the command
					            objCmd1.Execute

					            'Close and dereference database objects
					            Set objCmd1 = Nothing

					            End If

					            objRS3.Close
					            Set objRS3 = Nothing

						End If

					objRS1.MoveNext
					Loop

					objRS1.Close
					Set objRS1 = Nothing


					If Len(Request.Form("txtNewStartDate"))>0 Then



						Set objRS3 =  Server.CreateObject("ADODB.Recordset")
				    	objRS3.Open "Select* from WaitList where (ReferralID =" & Request.QueryString("Referral")&") order by StartDate desc", oConn, 1, 3

						If objRS3.EOF then

						    Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        	objRS4.Open "Select* from PreTxClinical where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

            				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
			                objRS1.Open "Select * from max_adm.Regulations where RegulType='Psycho Social Pre-tx Eval' and RegulDate<='"&Request.Form("txtNewStartDate")&"' and  (PatientID =" & Request.QueryString("ID")&")  order by RegulDate desc", oConn, 1, 3
                             Dim PsychoSocialDate
                             PsychoSocialDate=""

							 If not objRS1.EOF then
							         PsychoSocialDate=objRS1("RegulDate")
							 End If

							 objRS1.Close
					         Set objRS1 = Nothing

					         Set objRS1 =  Server.CreateObject("ADODB.Recordset")
			                 objRS1.Open "Select * from max_adm.Regulations where RegulType='Nutrition Pre-tx Eval' and RegulDate<='"&Request.Form("txtNewStartDate")&"' and  (PatientID =" & Request.QueryString("ID")&")  order by RegulDate desc", oConn, 1, 3
 	                            Dim NutritionDate
                             NutritionDate=""

							 If not objRS1.EOF then
							         NutritionDate=objRS1("RegulDate")
							 End If

							 objRS1.Close
					         Set objRS1 = Nothing




					         Set objRS1 =  Server.CreateObject("ADODB.Recordset")
			                 objRS1.Open "Select * from max_adm.Regulations where RegulType='First ABO draw' and RegulDate<='"&Request.Form("txtNewStartDate")&"' and  (PatientID =" & Request.QueryString("ID")&")  order by RegulDate desc", oConn, 1, 3
 	                            Dim FirstABODate
                             FirstABODate=""

							 If not objRS1.EOF then
							         FirstABODate=objRS1("RegulDate")
							 End If

							 objRS1.Close
					         Set objRS1 = Nothing


					         Set objRS1 =  Server.CreateObject("ADODB.Recordset")
			                 objRS1.Open "Select * from max_adm.Regulations where RegulType='Second ABO draw' and RegulDate<='"&Request.Form("txtNewStartDate")&"' and  (PatientID =" & Request.QueryString("ID")&")  order by RegulDate desc", oConn, 1, 3
 	                            Dim SecABODate
                             SecABODate=""

							 If not objRS1.EOF then
							         SecABODate=objRS1("RegulDate")
							 End If

							 objRS1.Close
					         Set objRS1 = Nothing

					         If objRS2("Organ")="Liver" then

					                 Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					                 objRS1.Open "Select * from max_adm.Regulations where RegulType='Liver Selection Committee summary to EMR' and RegulDate<='"&Request.Form("txtNewStartDate")&"' and  (PatientID =" & Request.QueryString("ID")&")  order by RegulDate desc", oConn, 1, 3
 	                                 If not objRS1.EOF then
							                 SCSummaryDate=objRS1("RegulDate")
							         End If
        							 objRS1.Close
					                 Set objRS1 = Nothing

					         Elseif objRS2("Organ")="Intestine" then
					                Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					                 objRS1.Open "Select * from max_adm.Regulations where RegulType='Intestine Selection Committee summary to EMR' and RegulDate<='"&Request.Form("txtNewStartDate")&"' and  (PatientID =" & Request.QueryString("ID")&")  order by RegulDate desc", oConn, 1, 3
 	                                 If not objRS1.EOF then
							                 SCSummaryDate=objRS1("RegulDate")
							         End If
        							 objRS1.Close
					                 Set objRS1 = Nothing
					         Else
					                 Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					                 objRS1.Open "Select * from max_adm.Regulations where RegulType='KP Selection Committee summary to EMR' and RegulDate<='"&Request.Form("txtNewStartDate")&"' and  (PatientID =" & Request.QueryString("ID")&")  order by RegulDate desc", oConn, 1, 3
 	                                 If not objRS1.EOF then
							                 SCSummaryDate=objRS1("RegulDate")
							         End If
        							 objRS1.Close
					                 Set objRS1 = Nothing
					          End If

					         Set objRS1 =  Server.CreateObject("ADODB.Recordset")
			                 objRS1.Open "Select * from max_adm.Regulations where RegulType='Surgeon talk' and RegulDate<='"&Request.Form("txtNewStartDate")&"' and  (PatientID =" & Request.QueryString("ID")&") order by RegulDate desc ", oConn, 1, 3
 	                            Dim SurgEvalDate
                             SurgEvalDate=""

							 If not objRS1.EOF then
							         SurgEvalDate=objRS1("RegulDate")
							 End If

							 objRS1.Close
					         Set objRS1 = Nothing

						 'alert message to user first
                    	If Request.Form("txtNewUNOSStatus")<>"Status 1" and (IsNull(objRS4("ABODate")) or IsNull(objRS4("ABODateAgain")) or IsNull(objRS4("ABOCheck1")) or IsNull(objRS4("ABOCheck2")) or IsNull(objRS4("NotifySelectCriteriaBy")) or IsNull(objRS4("NotifyPtAcknowlgtBy")) or IsNull(objRS4("NotifyMultiListingBy")) or len(objRS4("ABOCheck1"))=0 or len(objRS4("ABOCheck2"))=0 or len(objRS4("NotifySelectCriteriaBy"))=0 or len(objRS4("NotifyPtAcknowlgtBy"))=0 or len(objRS4("NotifyMultiListingBy"))=0 or len(PsychoSocialDate)=0 or len(NutritionDate)=0 or len(SurgEvalDate)=0) then
            					        %>
		                                <script language="javascript">
		                                alert("Missing Regulatory Information! Cannot start Listing.");

		                                </script>
		                                <%
		                                 objRS4.Close
					                      Set objRS4 = Nothing
            		    Else

						 'Email Kay when patients listed for the first time to check regulatory items





					                    Set myMail=CreateObject("CDO.Message")
							            myMail.Subject="MAX: "&objRS2("Organ")&" Transplant Listing"
							            myMail.From=Session("user_id")&"@u.washington.edu"
							            myMail.Cc=Session("user_id")&"@u.washington.edu"

							            myMail.Configuration.Fields.Item _
							            ("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							            'Name or IP of Remote SMTP Server
							            myMail.Configuration.Fields.Item _
							            ("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							            'Server port (typically 25)
							            myMail.Configuration.Fields.Item _
							            ("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							            myMail.Configuration.Fields.Update

							            myMail.HTMLBody=objRS2("LastName")&", "&objRS2("FirstName")&" U"&objRS2("HospitalNum")&" listed for "&objRS2("Organ")&" transplant on "&Request.Form("txtNewStartDate")&"<br>"
							            myMail.HTMLBody=myMail.HTMLBody &"<br>1st ABO date: "&FirstABODate&"<br>"
							            myMail.HTMLBody=myMail.HTMLBody &"2nd ABO date: "&SecABODate&"<br>"
							            myMail.HTMLBody=myMail.HTMLBody &"UNOS ABO 1st Checked: "&objRS4("ABOCheck1")&"<br>"
							            myMail.HTMLBody=myMail.HTMLBody &"UNOS ABO 2nd Checked: "&objRS4("ABOCheck2")&"<br>"
							            myMail.HTMLBody=myMail.HTMLBody &"Selection Criteria Signed: "&objRS4("NotifySelectCriteriaBy")&"<br>"
							            myMail.HTMLBody=myMail.HTMLBody &"Patient Acknowledgement Signed: "&objRS4("NotifyPtAcknowlgtBy")&"<br>"
							            myMail.HTMLBody=myMail.HTMLBody &"Multi Listing Signed: "&objRS4("NotifyMultiListingBy")&"<br>"
							            myMail.HTMLBody=myMail.HTMLBody &"Psycho Social Pre-Tx Eval Date: "&PsychoSocialDate&"<br>"
							            myMail.HTMLBody=myMail.HTMLBody &"Nutritionist Pre-Tx Eval Date: "&NutritionDate&"<br>"
							            myMail.HTMLBody=myMail.HTMLBody &"Surgical Eval Date: "&SurgEvalDate&"<br>"
							            myMail.HTMLBody=myMail.HTMLBody &"Selection Summary Uploaded to EMR Date: "&SCSummaryDate&"<br>"

							            If objRS2("Organ")="Liver" then
							                 myMail.To="mpeccoud@u.washington.edu; kwicks@u.washington.edu;dianar@u.washington.edu;  kpesce@u.washington.edu; ajfernan@u.washington.edu; sturde@uw.edu; kbambha@u.washington.edu; winniehu@u.washington.edu"

							            Else
							                 myMail.To="mpeccoud@u.washington.edu; kwicks@u.washington.edu; kamis@u.washington.edu"

							            End If



							            myMail.Send

							            set myMail=nothing

							            objRS4.Close
					                      Set objRS4 = Nothing


					    'if liver patient, check if living donors are active and email LDLT team about activation of recipient
						If objRS2("Organ")="Liver" then
						        Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				    	        objRS4.Open "Select DonorPatientID from LivingDonors Inner Join  dbo.Workup ON dbo.LivingDonors.DonorPatientID = dbo.Workup.PatientID where  Workup.Status = 'In Workup' and  (livingDonors.PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

						          If not objRS4.EOF then

						          Set myMail=CreateObject("CDO.Message")
							        myMail.Subject="MAX: Recent Transplant Listing with Live Liver Donors"
							        myMail.From=Session("user_id")&"@u.washington.edu"
							        myMail.Cc=Session("user_id")&"@u.washington.edu"

							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							        'Name or IP of Remote SMTP Server
							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							        'Server port (typically 25)
							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							        myMail.Configuration.Fields.Update

							        myMail.TextBody=objRS2("LastName")&", "&objRS2("FirstName")&" U"&objRS2("HospitalNum")&" listed for liver transplant on "&Request.Form("txtNewStartDate")&" and has live liver donor(s)"

							        myMail.To="kbambha@medicine.washington.edu;sturde@uw.edu;boyerjen@u.washington.edu;gibbok@u.washington.edu; winniehu@u.washington.edu; lisajuan@u.washington.edu"
							        myMail.Send

							        set myMail=nothing

						          End If


						End if

						'EBVfollow up
						 If objRS2("Organ")="Liver" then
						    Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				    	    objRS4.Open "Select EBVIgG from IDClinical where  EBVIgG='Negative' and  (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

						    If not objRS4.EOF then
						        'Start building the SQL string to update insurance table
						        strSQL = "UPDATE PatientDemographic SET "

						        'Add the value to the SQL string
						        If Len(objRS2("Alert"))> 0 then

						         strSQL = strSQL & " Alert = '"&Cstr(objRS2("Alert"))&". Pt is EBV negative, notify Transplant ID when called for transplant.'"
                                Else
						        strSQL = strSQL & " Alert = 'Pt is EBV negative, notify Transplant ID when called for transplant.'"
                                End If

								'Set the Where clause
						        strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "

						        'Create the command object
						        Set objCmd3 = Server.CreateObject("ADODB.Command")

						        'Set the command object properties
						        Set objCmd3.ActiveConnection = oConn
						        objCmd3.CommandText = strSQL
						        objCmd3.CommandType = adCmdText

						        'Execute the command
						        objCmd3.Execute
						        Set objCmd3 = Nothing

						         'Start building the SQL string to update insurance table
						        strSQL = "UPDATE IDClinical SET "

						        'Add the value to the SQL string
						         strSQL = strSQL & "EBVPostTxTreat = 'Yes'"


								'Set the Where clause
						        strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "

						        'Create the command object
						        Set objCmd3 = Server.CreateObject("ADODB.Command")

						        'Set the command object properties
						        Set objCmd3.ActiveConnection = oConn
						        objCmd3.CommandText = strSQL
						        objCmd3.CommandType = adCmdText

						        'Execute the command
						        objCmd3.Execute
						        Set objCmd3 = Nothing

						    End If

						    objRS4.Close
					        Set objRS4 = Nothing
					       End If

					          'Start building the SQL string
						strInsert = "Insert into WaitList (ReferralID, StartDate"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", '" & Cstr(Request.Form("txtNewStartDate"))&"' "

						If Len(Request.Form("txtNewRecertDate"))>0 Then
						strInsert = strInsert & ", RecertDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRecertDate"))&"' "
						End If

						If Len(Request.Form("txtNewStopDate"))>0 Then
						strInsert = strInsert & ", StopDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewStopDate"))&"' "
						End If

						If Len(Request.Form("txtNewSentDate"))>0 Then
						strInsert = strInsert & ", SentDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSentDate"))&"' "
						End If

						If objRS2("Organ")="Liver"  then
							strInsert = strInsert & ", UNOSStatus"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewUNOSStatus"))&"' "

							If Len(Request.Form("txtNewMeldUpdateDate"))>0 Then
						    strInsert = strInsert & ", MeldUpdateDate"
						    strValues = strValues &", '" & Cstr(Request.Form("txtNewMeldUpdateDate"))&"' "
						    End If

						    If objRSNC("Job")="Nurse"  then
						    If Len(Request.Form("txtNewRNReviewDate"))>0 Then
						    strInsert = strInsert & ", RNReviewDate"
						    strValues = strValues &", '" & Cstr(Request.Form("txtNewRNReviewDate"))&"' "
						    End If
						    End If

						Else
							If Request.Form("txtNewKPStatus")="Status 7" then
							strInsert = strInsert & ", UNOSStatus"
							strValues = strValues &", 'On hold' "
							Else
							strInsert = strInsert & ", UNOSStatus"
							strValues = strValues &", '' "

							End If

							strInsert = strInsert & ", KPStatus"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewKPStatus"))&"' "
						End If

						strInsert = strInsert & ", Comments"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

						If Len(Request.Form("txtNewMELDScore"))>0 Then
						strInsert = strInsert & ", MELDScore"
						strValues = strValues &", " & Cstr(Request.Form("txtNewMELDScore"))
						End If

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing



					 End If

					'New active date but not for the first time
					Else

					    'Email Liver financial counselor if previous status 7 moves to active status
					    If (objRS3("UNOSStatus")="Status 7" and Request.Form("txtNewUNOSStatus")="MELD-Na Score") then

					        Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Recent Transplant Listing"
							myMail.From=Session("user_id")&"@u.washington.edu"
							myMail.Cc=Session("user_id")&"@u.washington.edu"

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							myMail.TextBody=objRS2("LastName")&", "&objRS2("FirstName")&" U"&objRS2("HospitalNum")&" actively listed for transplant on "&Request.Form("txtNewStartDate")

							myMail.To="dianar@u.washington.edu;kpesce@u.washington.edu; ajfernan@u.washington.edu"
							myMail.Send

							set myMail=nothing


					    End If



					      'Start building the SQL string
						strInsert = "Insert into WaitList (ReferralID, StartDate"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", '" & Cstr(Request.Form("txtNewStartDate"))&"' "

						If Len(Request.Form("txtNewRecertDate"))>0 Then
						strInsert = strInsert & ", RecertDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRecertDate"))&"' "
						End If

						If Len(Request.Form("txtNewStopDate"))>0 Then
						strInsert = strInsert & ", StopDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewStopDate"))&"' "
						End If

						If Len(Request.Form("txtNewSentDate"))>0 Then
						strInsert = strInsert & ", SentDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSentDate"))&"' "
						End If

						If objRS2("Organ")="Liver"  then
							strInsert = strInsert & ", UNOSStatus"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewUNOSStatus"))&"' "

							If Len(Request.Form("txtNewMeldUpdateDate"))>0 Then
						    strInsert = strInsert & ", MeldUpdateDate"
						    strValues = strValues &", '" & Cstr(Request.Form("txtNewMeldUpdateDate"))&"' "
						    End If

						     If objRSNC("Job")="Nurse"  then
						    If Len(Request.Form("txtNewRNReviewDate"))>0 Then
						    strInsert = strInsert & ", RNReviewDate"
						    strValues = strValues &", '" & Cstr(Request.Form("txtNewRNReviewDate"))&"' "
						    End If
						    End If

						Else
							If Request.Form("txtNewKPStatus")="Status 7" then
							strInsert = strInsert & ", UNOSStatus"
							strValues = strValues &", 'On hold' "
							Else
							strInsert = strInsert & ", UNOSStatus"
							strValues = strValues &", '' "

							End If

							strInsert = strInsert & ", KPStatus"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewKPStatus"))&"' "
						End If

						strInsert = strInsert & ", Comments"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

						If Len(Request.Form("txtNewMELDScore"))>0 Then
						strInsert = strInsert & ", MELDScore"
						strValues = strValues &", " & Cstr(Request.Form("txtNewMELDScore"))
						End If

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

					     'Email Financial Counselor when new active listed for KP transplant

						If Request.Form("txtNewKPStatus")="Active" and Len(Request.Form("txtNewStartDate"))>0 then

						    Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Recent Transplant Listing"
							myMail.From=Session("user_id")&"@u.washington.edu"
							myMail.Cc=Session("user_id")&"@u.washington.edu"

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							myMail.TextBody=objRS2("LastName")&", "&objRS2("FirstName")&" U"&objRS2("HospitalNum")&" listed for transplant on "&Request.Form("txtNewStartDate")

							myMail.To="kpesce@uw.edu; brianab@u.washington.edu; jharder@u.washington.edu; zorneb@u.washington.edu; ajfernan@u.washington.edu; kamis@u.washington.edu"
							myMail.Send

							set myMail=nothing

						End If


					 End If

						 objRS3.Close
					    Set objRS3 = Nothing



			End if











						If Len(Request.Form("txtNewSentDate"))>0 Then
						       strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						        strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Waitlist Activity letter','"&Request.Form("txtNewSentDate")&"', '"& Cstr(UserRS("UserName"))&"'  "

						        'Create the command object
						        Set objCmd3 = Server.CreateObject("ADODB.Command")

						        'Set the command object properties
						        Set objCmd3.ActiveConnection = oConn
						        objCmd3.CommandText = strInsert &") "& strValues &")"
						        objCmd3.CommandType = adCmdText

						        'Execute the command
						        objCmd3.Execute

						        'Close and dereference database objects
						        Set objCmd3 = Nothing
						End If

						If Len(Request.Form("txtNewStopDate"))=0 and Request.Form("txtNewUNOSStatus")="Status 1" then


					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into Reminder (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the reminder at 7 days
					strInsert = strInsert & ", ReminderDate"
					strValues = strValues &", '"& Cstr(DateAdd("y",7, Request.Form("txtNewStartDate")))& "'  "
					strInsert = strInsert & ", Reminder"
					strValues = strValues &", 'Reassessment of Status to UNOS for Status 1' "


					strInsert = strInsert & ", ReminderFor"
					strValues = strValues &", '"&Cstr(objRS2("EmployFName")&" "&objRS2("EmployLName"))&"' "

					'Create the command object
					Set objCmd4 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = strInsert &") "& strValues &")"
					objCmd4.CommandType = adCmdText

					'Execute the command
					objCmd4.Execute

					'Close and dereference database objects
					Set objCmd4 = Nothing

						End If


					'End If




				End If



				If Request.Form("Action") = "UpdateMELDException" Then

					'Set required variables
					adCmdText = 1
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxLClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", HCCCriteria = '" &Cstr(Request.Form("txtHCCCriteria")) & "'"
					If Len(Request.Form("txtMELD22Date"))=0 Then
						strSQL = strSQL & ", MELD22Date = Null"
					Else
						strSQL = strSQL & ", MELD22Date = '"&Cstr(Request.Form("txtMELD22Date"))& "'"
					End If
					If Request.Form("txtCheckMELD25") = 1 Then
					strSQL = strSQL & ", CheckMELD25 = 1 "
					Else
					strSQL = strSQL & ", CheckMELD25 = 0 "
					End If
					If Request.Form("txtCheckMELD28") = 1 Then
					strSQL = strSQL & ", CheckMELD28 = 1 "
					Else
					strSQL = strSQL & ", CheckMELD28 = 0 "
					End If
					If Len(Request.Form("txtTumor1Size"))=0 Then
						strSQL = strSQL & ", Tumor1Size = Null"
					Else
						strSQL = strSQL & ", Tumor1Size = "& CDbl(Request.Form("txtTumor1Size"))
					End If
					If Len(Request.Form("txtTumor2Size"))=0 Then
						strSQL = strSQL & ", Tumor2Size = Null"
					Else
						strSQL = strSQL & ", Tumor2Size = "& CDbl(Request.Form("txtTumor2Size"))
					End If
					If Len(Request.Form("txtTumor3Size"))=0 Then
						strSQL = strSQL & ", Tumor3Size = Null"
					Else
						strSQL = strSQL & ", Tumor3Size = "& CDbl(Request.Form("txtTumor3Size"))
					End If

					strSQL = strSQL & ", HCCComment = '" &Cstr(newstr(Request.Form("txtHCCComment"))) & "'"
					strSQL = strSQL & ", ExceptionDx = '" &Cstr(Request.Form("txtExceptionDx")) & "'"
					strSQL = strSQL & ", OtherExceptionDx = '" &Cstr(newstr(Request.Form("txtOtherExceptionDx"))) & "'"
					If Request.Form("txtExceptionReminder") = 1 Then
					strSQL = strSQL & ", ExceptionReminder = 1 "
					Else
					strSQL = strSQL & ", ExceptionReminder = 0 "
					End If
					If Len(Request.Form("txtRequestMELD"))=0 Then
						strSQL = strSQL & ", RequestMELD = Null"
					Else
						strSQL = strSQL & ", RequestMELD = "& Int(Request.Form("txtRequestMELD"))
					End If

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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


' *******************************************************************************************************
' * Step1: Update Referral status in Workup table of each referral for the patient
' *******************************************************************************************************

				Set objCmd = Server.CreateObject("ADODB.command")
				Set objParm = Server.CreateObject("ADODB.Parameter")
				Set objRS = Server.CreateObject("ADODB.recordset")

				Set objCmd.ActiveConnection = oConn
				objCmd.CommandText = "qUpdateStatus"
				objCmd.CommandType = adCmdStoredProc

				objParm.Name = "ID"
				objParm.Type = adInteger
				objParm.Direction = adParamInput
				objParm.Value = Request.QueryString("ID")
				objCmd.Parameters.Append objParm

				Set objRS = objCmd.Execute

				adCmdText = 1

				strSQL1 = "Select * from qTransplantDonor Where LDonorPatientID =" & Request.QueryString ("ID") &" or  KDonorPatientID =" & Request.QueryString ("ID") &""
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
				objRS1.Open strSQL1, Oconn, 1, 3

				Do While not objRS.EOF
					strSQL3 = "Select * from qWUWaitlist Where ReferralID =" & objRS("ReferralID") &" order by StartDate desc"
				Set objRS3 = Server.CreateObject("ADODB.Recordset")
				objRS3.Open strSQL3, Oconn, 1, 3

			' *******************************************************************************************************
			' *  Update transplant table with a failure date if the event graft loss occured
			' *******************************************************************************************************

		If Len(objRS("KidneyType"))>0 then
				strSQL4 = "Select * from Events Where PatientID =" & Request.QueryString ("ID") &" and (Type='Kidney graft loss') and EventDate>'"&objRS("TxDate")&"' "
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, Oconn, 1, 3

				If objRS4.EOF then
					strSQL5 = "UPDATE Transplants set Failure= Null Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					'objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing
				Else
					strSQL5 = "UPDATE Transplants set Failure= '"&objRS4("EventDate")&"' Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					'objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing

				End If

					objRS4.Close
					Set objRS4 = Nothing
		End If
		If Len(objRS("PancreasType"))>0 then
				strSQL4 = "Select * from Events Where PatientID =" & Request.QueryString ("ID") &" and (Type='Pancreas graft loss') and EventDate>'"&objRS("TxDate")&"' "
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, Oconn, 1, 3

				If objRS4.EOF then
					strSQL5 = "UPDATE Transplants set Failure= Null Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					'objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing
				Else
					strSQL5 = "UPDATE Transplants set Failure= '"&objRS4("EventDate")&"' Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					'objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing

				End If

					objRS4.Close
					Set objRS4 = Nothing
		End If
		If Len(objRS("LiverType"))>0 then
				strSQL4 = "Select * from Events Where PatientID =" & Request.QueryString ("ID") &" and Type='Liver graft loss' and EventDate>'"&objRS("TxDate")&"' "
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, Oconn, 1, 3

				If objRS4.EOF then
					strSQL5 = "UPDATE Transplants set Failure= Null Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					'objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing
				Else
					strSQL5 = "UPDATE Transplants set Failure= '"&objRS4("EventDate")&"' Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					'objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing

				End If

					objRS4.Close
					Set objRS4 = Nothing
		End If
		If Len(objRS("IntestineType"))>0 then
				strSQL4 = "Select * from Events Where PatientID =" & Request.QueryString ("ID") &" and Type='Intestine graft loss' and EventDate>'"&objRS("TxDate")&"' "
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, Oconn, 1, 3

				If objRS4.EOF then
					strSQL5 = "UPDATE Transplants set Failure= Null Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					'objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing
				Else
					strSQL5 = "UPDATE Transplants set Failure= '"&objRS4("EventDate")&"' Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					'objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing

				End If

					objRS4.Close
					Set objRS4 = Nothing
		End If


					If not Len(objRS("DeathDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Died'"
					ElseIf 	objRS("Decision")="Denied"  or not Len(objRS("Transferred"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Inactive'"
					ElseIf 	not Len(objRS("Failure"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Graft Failure'"
					ElseIf not Len(objRS("TxDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Transplanted'"
					ElseIf (not objRS1.EOF and objRS("Organ")="Liver") or (not objRS1.EOF and objRS("Organ")="Kidney") Then
						strSQL = "UPDATE Workup SET Status = 'Donated'"
					ElseIf not objRS3.EOF and not Len(objRS3("StopDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'In Workup'"
					ElseIf not objRS3.EOF and not Len(objRS3("StartDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Activated'"
					Else
						strSQL = "UPDATE Workup SET Status = 'In Workup'"
					End If

					'Set the Where clause
					strSQL = strSQL & " Where ReferralID =" & objRS("ReferralID") &" "
					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strSQL
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

				objRS3.Close
				Set objRS3 = Nothing


				objRS.MoveNext
				Loop
				objRS1.Close
				Set objRS1 = Nothing

				objRS.Close
				Set objRS = Nothing
				Set objParm = Nothing
				Set objCmd = Nothing


' *******************************************************************************************************
' * Step2: Display the UNOSActiv list of a selected patient from scrollbar
' *******************************************************************************************************

                    Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

                    Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select PatientID from PreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into PreTxClinical (PatientID, ReferralID) Values (" &CStr(Request.QueryString("ID")) & ", " &CStr(Request.QueryString("Referral")) & ")"

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

								'Start building the SQL string
								strInsert = "Insert into PreTxLClinical (ReferralID) Values (" &CStr(Request.QueryString("Referral")) & ")"

								'Create the command object
								Set objCmd = Server.CreateObject("ADODB.Command")

								'Set the command object properties
								Set objCmd.ActiveConnection = oConn
								objCmd.CommandText = strInsert
								objCmd.CommandType = adCmdText

								'Execute the command
								objCmd.Execute
								'Close and dereference database objects
								Set objCmd = Nothing

					End If
					oRS1.Close
					Set oRS1 = Nothing

					objRS.Requery



		%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="unosActiv.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("WLastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">

					<%Set objCmd4 = Server.CreateObject("ADODB.command")
					Set objParm4 = Server.CreateObject("ADODB.Parameter")
					Set objRS4 = Server.CreateObject("ADODB.recordset")

					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = "qWaitList"
					objCmd4.CommandType = adCmdStoredProc

					objParm4.Name = "IDReferral"
					objParm4.Type = adInteger
					objParm4.Direction = adParamInput
					objParm4.Value = Request.QueryString("Referral")

					objCmd4.Parameters.Append objParm4

					Set objRS4 = objCmd4.Execute


					%>

					<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>

					<br /><font face="Arial Black">UNOS Activation Activities</font>
					<%If objRS("Organ")="Liver"  Then%>
					&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<font face="Arial Black">MELD Score Exceptions Start Date: <input type=text name="txtStartExceptMELD" size=8 onBlur="validate_date(this,'Exception Start Date')" maxlength=10 value="<%=objRS("StartExceptMELD")%>" ></font>
					<%end if %>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td bgcolor="#dbdbdb" width="19%" align="center">Start Date <font color="Red">*</font></td>

								<%If objRS("Organ")="Liver"  Then%>
								<td bgcolor="#dbdbdb" width="18%" align="center">Recertification Date</td>
								<td bgcolor="#dbdbdb" width="18%" align="center">End Date</td>
								<td bgcolor="#dbdbdb" width="14%" align="center">UNOS Status</td>
								<td bgcolor="#dbdbdb" width="10%" align="center">Score</td>
								<td bgcolor="#dbdbdb" width="49%" align="center">Reason of End</td>

								<td bgcolor="#dbdbdb" width="18%" align="center">Waitlist Activity Letter Sent Date</td>
								<td bgcolor="#dbdbdb" width="18%" align="center">MELD Update Letter Sent Date</td>
								<td bgcolor="#dbdbdb" width="18%" align="center">RN Review Labs Date</td>
								<%Else%>
								<td bgcolor="#dbdbdb" width="18%" align="center">End Date</td>
								<td bgcolor="#dbdbdb" width="14%" align="center">UNOS Status</td>
								<td bgcolor="#dbdbdb" width="49%" align="center">Reason of End</td>

								<td bgcolor="#dbdbdb" width="18%" align="center">Letter Sent Date</td>
								<%End If%>


							</tr>
							<tr>
								<td align="center"><input type=text name=txtNewStartDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 ></td>
								<%If objRS("Organ")="Liver" Then%>
								<td align="center"><input type=text name=txtNewRecertDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 ID="Text3"></td>
								<td align="center"><input type=text name=txtNewStopDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 ID="Text1"></td>
								<td align="center"><Select name=txtNewUNOSStatus >
											<Option>MELD-Na Score
											<Option>Status 1
											<Option>MELD Score
											<Option>Status 7
											<option>
											</Select></td>
								<td align="center"><input type=text name=txtNewMELDScore maxlength=5 size=5></td>
								<td align="center"><input type=text name=txtNewComments maxlength=250 size=40></td>

								<td align="center"><input type=text name=txtNewSentDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 ID="Text12"></td>
								<td align="center"><input type=text name=txtNewMeldUpdateDate onBlur="validate_date(this,'Meld update Date')" maxlength=10 size=10 ID="Text13"></td>
								<td align="center"><input type=text name=txtNewRNReviewDate onBlur="validate_date(this,'Meld update Date')" maxlength=10 size=10 ID="Text15"></td>
								<%Else%>
								<td align="center"><input type=text name=txtNewStopDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 ID="Text2"></td>

								<td align="center"><Select name=txtNewKPStatus >
											<Option value="">
											<Option value="Active">Active
											<Option value="Urgent">Urgent
											<Option value="Status 7">Status 7
											</Select></td>

								<td align="center"><input type=text name=txtNewComments maxlength=250 size=40></td>

								<td align="center"><input type=text name=txtNewSentDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 ID="Text11"></td>
								<%End If%>
							</tr>
						<%if NumListingRec<=10 or Request.Form("btnSubmit")= "See Prior Activity" then %>
							<%Do While not objRS4.EOF%>
							<tr>
								<td align="center"><input type=text name="txtStartDate<%=objRS4("WaitListID")%>" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS4("StartDate")%>"></td>
								<%If objRS("Organ")="Liver"   Then%>
								<td align="center"><input type=text name="txtRecertDate<%=objRS4("WaitListID")%>" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS4("RecertDate")%>" ID="Text4"></td>
								<td align="center"><input type=text name="txtStopDate<%=objRS4("WaitListID")%>" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS4("StopDate")%>" ID="Text5"></td>
								<td align="center"><Select name="txtUNOSStatus<%=objRS4("WaitListID")%>" >
											<Option <% If objRS4("UNOSStatus")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("UNOSStatus")="Status 1" Then Response.Write "Selected"%>>Status 1
											<Option <% If objRS4("UNOSStatus")="MELD Score" Then Response.Write "Selected"%>>MELD Score
											<Option <% If objRS4("UNOSStatus")="MELD-Na Score" Then Response.Write "Selected"%>>MELD-Na Score
											<Option <% If objRS4("UNOSStatus")="Status 7" Then Response.Write "Selected"%>>Status 7
											</Select></td>
								<td align="center"><input type=text name="txtMELDScore<%=objRS4("WaitListID")%>" size=5 maxlength=5 value="<%=objRS4("MELDScore")%>"></td>
                                <td align="center"><input type=text name="txtComments<%=objRS4("WaitListID")%>" size=40 maxlength=250 value="<%=objRS4("Comments")%>"></td>
								    <%if Len(objRS4("SentDate"))>0 then %>
								    <td align="center"><%=objRS4("SentDate")%></td>
								    <%else %>
								    <td align="center"><input type=text name="txtSentDate<%=objRS4("WaitListID")%>" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS4("SentDate")%>" ID="Text14"></td>
								    <%end if %>
								    <%if Len(objRS4("MeldUpdateDate"))>0 then %>
								    <td align="center"><%=objRS4("MeldUpdateDate")%></td>
								    <%else %>
								    <td align="center"><input type=text name="txtMeldUpdateDate<%=objRS4("WaitListID")%>" size=10 onBlur="validate_date(this,'Meld Update Date')" maxlength=10 value="<%=objRS4("MeldUpdateDate")%>" ID="Text8"></td>
								    <%end if %>
								    <%if Len(objRS4("RNReviewDate"))>0 then %>
								    <td align="center"><%=objRS4("RNReviewDate")%></td>
								    <%elseIf objRSNC("Job")="Nurse"  then %>
								    <td align="center"><input type=text name="txtRNReviewDate<%=objRS4("WaitListID")%>" size=10 onBlur="validate_date(this,'Meld Update Date')" maxlength=10 value="<%=objRS4("RNReviewDate")%>" ID="Text16"></td>
								    <%else %>
								    <td>&nbsp;</td>
								    <%end if %>
								<%Else%>
								<td align="center"><input type=text name="txtStopDate<%=objRS4("WaitListID")%>" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS4("StopDate")%>" ID="Text6"></td>

								<td align="center"><Select name="txtKPStatus<%=objRS4("WaitListID")%>" >
											<Option value=""<% If objRS4("KPStatus")="" Then Response.Write "Selected"%>>
											<Option value="Active"<% If objRS4("KPStatus")="Active" Then Response.Write "Selected"%>>Active
											<Option value="Urgent"<% If objRS4("KPStatus")="Urgent" Then Response.Write "Selected"%>>Urgent
											<Option value="Status 7"<% If objRS4("KPStatus")="Status 7" Then Response.Write "Selected"%>>Status 7
											</Select></td>

								<td align="center"><input type=text name="txtComments<%=objRS4("WaitListID")%>" size=40 maxlength=250 value="<%=objRS4("Comments")%>"></td>

								     <%if Len(objRS4("SentDate"))>0 then %>
								    <td align="center"><%=objRS4("SentDate")%><br /><a href="mailto:jharder@uw.edu; zorneb@uw.edu?subject=You have a message in MAX &body=On <%=objRS4("StartDate")%> patient <%=objRS("Firstname")&" "&objRS("Lastname")%> U<%=Replace(Replace(objRS("HospitalNum"), "#", "''"), CHR(34), "&pound;")%> is <%If objRS4("KPStatus")="Status 7" Then Response.Write "Status 7" else response.write "active"%> on the Kidney Waiting List">open email</a></td>
								    <%else %>
								    <td align="center"><input type=text name="txtSentDate<%=objRS4("WaitListID")%>" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS4("SentDate")%>" ID="Text7"><br /><a href="mailto:jharder@uw.edu; zorneb@uw.edu?subject=You have a message in MAX &body=On <%=objRS4("StartDate")%> patient <%=objRS("Firstname")&" "&objRS("Lastname")%> U<%=Replace(Replace(objRS("HospitalNum"), "#", "''"), CHR(34), "&pound;")%> is <%If objRS4("KPStatus")="Status 7" Then Response.Write "Status 7" else response.write "active"%> on the Kidney Waiting List">open email</a></td>
								    <%end if %>


								<%End If%>
							</tr>
							<%objRS4.MoveNext
							Loop%>

						<%else %>
						      <%Do While not objRS4.EOF and icount < 10  %>
							  <tr>
								<td align="center"><input type=text name="txtStartDate<%=objRS4("WaitListID")%>" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS4("StartDate")%>"></td>
								<%If objRS("Organ")="Liver"   Then%>
								<td align="center"><input type=text name="txtRecertDate<%=objRS4("WaitListID")%>" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS4("RecertDate")%>" ID="Text17"></td>
								<td align="center"><input type=text name="txtStopDate<%=objRS4("WaitListID")%>" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS4("StopDate")%>" ID="Text18"></td>
								<td align="center"><Select name="txtUNOSStatus<%=objRS4("WaitListID")%>" >
											<Option <% If objRS4("UNOSStatus")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("UNOSStatus")="Status 1" Then Response.Write "Selected"%>>Status 1
											<Option <% If objRS4("UNOSStatus")="MELD Score" Then Response.Write "Selected"%>>MELD Score
											<Option <% If objRS4("UNOSStatus")="MELD-Na Score" Then Response.Write "Selected"%>>MELD-Na Score
											<Option <% If objRS4("UNOSStatus")="Status 7" Then Response.Write "Selected"%>>Status 7
											</Select></td>
								<td align="center"><input type=text name="txtMELDScore<%=objRS4("WaitListID")%>" size=5 maxlength=5 value="<%=objRS4("MELDScore")%>"></td>
                                <td align="center"><input type=text name="txtComments<%=objRS4("WaitListID")%>" size=40 maxlength=250 value="<%=objRS4("Comments")%>"></td>
								    <%if Len(objRS4("SentDate"))>0 then %>
								    <td align="center"><%=objRS4("SentDate")%></td>
								    <%else %>
								    <td align="center"><input type=text name="txtSentDate<%=objRS4("WaitListID")%>" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS4("SentDate")%>" ID="Text19"></td>
								    <%end if %>
								    <%if Len(objRS4("MeldUpdateDate"))>0 then %>
								    <td align="center"><%=objRS4("MeldUpdateDate")%></td>
								    <%else %>
								    <td align="center"><input type=text name="txtMeldUpdateDate<%=objRS4("WaitListID")%>" size=10 onBlur="validate_date(this,'Meld Update Date')" maxlength=10 value="<%=objRS4("MeldUpdateDate")%>" ID="Text20"></td>
								    <%end if %>
								    <%if Len(objRS4("RNReviewDate"))>0 then %>
								    <td align="center"><%=objRS4("RNReviewDate")%></td>
								    <%elseIf objRSNC("Job")="Nurse"  then %>
								    <td align="center"><input type=text name="txtRNReviewDate<%=objRS4("WaitListID")%>" size=10 onBlur="validate_date(this,'Meld Update Date')" maxlength=10 value="<%=objRS4("RNReviewDate")%>" ID="Text21"></td>
								    <%else %>
								    <td>&nbsp;</td>
								    <%end if %>
								<%Else%>
								<td align="center"><input type=text name="txtStopDate<%=objRS4("WaitListID")%>" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS4("StopDate")%>" ID="Text22"></td>

								<td align="center"><Select name="txtKPStatus<%=objRS4("WaitListID")%>" >
											<Option value=""<% If objRS4("KPStatus")="" Then Response.Write "Selected"%>>
											<Option value="Active"<% If objRS4("KPStatus")="Active" Then Response.Write "Selected"%>>Active
											<Option value="Urgent"<% If objRS4("KPStatus")="Urgent" Then Response.Write "Selected"%>>Urgent
											<Option value="Status 7"<% If objRS4("KPStatus")="Status 7" Then Response.Write "Selected"%>>Status 7
											</Select></td>

								<td align="center"><input type=text name="txtComments<%=objRS4("WaitListID")%>" size=40 maxlength=250 value="<%=objRS4("Comments")%>"></td>

								     <%if Len(objRS4("SentDate"))>0 then %>
								    <td align="center"><%=objRS4("SentDate")%><br /><a href="mailto:jharder@uw.edu; zorneb@uw.edu?subject=You have a message in MAX &body=On <%=objRS4("StartDate")%> patient <%=objRS("Firstname")&" "&objRS("Lastname")%> U<%=Replace(Replace(objRS("HospitalNum"), "#", "''"), CHR(34), "&pound;")%> is <%If objRS4("KPStatus")="Status 7" Then Response.Write "Status 7" else response.write "active"%> on the Kidney Waiting List">open email</a></td>
								    <%else %>
								    <td align="center"><input type=text name="txtSentDate<%=objRS4("WaitListID")%>" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS4("SentDate")%>" ID="Text23"><br /><a href="mailto:jharder@uw.edu; zorneb@uw.edu?subject=You have a message in MAX &body=On <%=objRS4("StartDate")%> patient <%=objRS("Firstname")&" "&objRS("Lastname")%> U<%=Replace(Replace(objRS("HospitalNum"), "#", "''"), CHR(34), "&pound;")%> is <%If objRS4("KPStatus")="Status 7" Then Response.Write "Status 7" else response.write "active"%> on the Kidney Waiting List">open email</a></td>
								    <%end if %>


								<%End If%>
							</tr>
							<%
							icount = icount + 1
							objRS4.MoveNext
							Loop%>
						<%end if %>
						</table>

						<%if NumListingRec >10 then %>
					    <input type=submit name=btnSubmit value="See Prior Activity">
				    	<%end if %>

						<font size=1>Please update Risk Factors when making a change in UNOS status</font>
						<%objRS4.Close
						Set objRS4 = Nothing
						Set objParm4 = Nothing
						Set objCmd4 = Nothing
						%>



					<hr>

					<%If objRS("Organ")="Liver" or objRS("Organ")="Intestine" Then%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr></tr>
						<tr><td ><font face="Arial Black" >ABO verified by: </font>
						<%If LEN(objRS("ABOCheck1"))>0 then%>
						<%=objRS("ABOCheck1")%>
						<%Else%>
						<input type=text name="txtABOCheck1" size=20 value="<%=objRS("ABOCheck1")%>" ID="Text9">
						<%End IF%>
						and
						<%If LEN(objRS("ABOCheck2"))>0 then%>
						<%=objRS("ABOCheck2")%>
						<%Else%>
						<input type=text name="txtABOCheck2" size=20 value="<%=objRS("ABOCheck2")%>" ID="Text10">
						<%End IF%>
						</td>
						<td><i>Type of letters</i></td>
						</tr>
						<%If objRS("Organ")="Liver" then%>
						<tr><td with=25%>
						<font face="Arial Black" >Policies Received</font></td>
						<td with=75%><a href="../reports/LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=Recert" target="report">Recertification</a></td>
						</tr>
						<%ElseIf objRS("Organ")="Intestine" then%>
						<tr><td with=25%>
						<font face="Arial Black" >Policies Received</font></td>
						<td ></td>
						</tr>
						<%end If%>
						<tr><td><%if objRS("NotifyMultiListing") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyMultiListing" value=1 ID="Checkbox2">
						<%end If%>
						Multiple Listing <%if Len(objRS("NotifyMultiListingBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyMultiListingBy")&")</i></font>" else response.write "<font size=-2><input type=text name=txtNotifyMultiListingDate onBlur=validate_date(this,'Date') maxlength=10 size=10 >"%></td>
						<td with=75%><a href="../reports/LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=List" target="report">Listing</a></td>
						</tr>

						<tr><td><%if objRS("NotifySelectCriteria") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifySelectCriteria" value=1 ID="Checkbox3">
						<%end If%>
						Selection Criteria <%if Len(objRS("NotifySelectCriteriaBy"))>0 or Len(objRS("NotifySelectCriteriaMailed"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifySelectCriteriaBy")&") "&objRS("NotifySelectCriteriaMailed")&"</i></font>" else response.write "<font size=-2><input type=text name=txtNotifySelectCriteriaDate onBlur=validate_date(this,'Date') maxlength=10 size=10 ></font>"%></td>
						<td with=75%><a href="../reports/LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=ListABOi" target="report">Listing ABO Incompatible</a></td>

						</tr>

						<tr><td><%if objRS("NotifySubstAbuse") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifySubstAbuse" value=1 ID="Checkbox4">
						<%end If%>
						Substance Abuse	<%if Len(objRS("NotifySubstAbuseBy"))>0 or Len(objRS("NotifySubstAbuseMailed"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifySubstAbuseBy")&") "&objRS("NotifySubstAbuseMailed")&"</i></font>" else response.write "<font size=-2><input type=text name=txtNotifySubstAbuseDate onBlur=validate_date(this,'Date') maxlength=10 size=10 >"%></td>
						<td with=75%><a href="../reports/LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=Status7" target="report">Status 7</a></td>
						</tr>

						<tr><td><%if objRS("NotifyBehavioralAgrmt") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyBehavioralAgrmt" value=1 ID="Checkbox18">
						<%end If%>
						Behavioral Agreement <%if Len(objRS("NotifyBehavioralAgrmtBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyBehavioralAgrmtBy")&")</i></font>" else response.write "<font size=-2><input type=text name=txtNotifyBehavioralAgrmtDate onBlur=validate_date(this,'Date') maxlength=10 size=10 >"%></td>
						<td with=75%><a href="../reports/LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=Relist" target="relist">Re-listing</a></td>
						</tr>

						<tr><td><%if objRS("NotifyPtAcknowlgt") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyPtAcknowlgt" value=1 ID="Checkbox5">
						<%end If%>
						Patient Acknowledgement	<%if Len(objRS("NotifyPtAcknowlgtBy"))>0 or Len(objRS("NotifyPtAcknowlgtMailed"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyPtAcknowlgtBy")&") "&objRS("NotifyPtAcknowlgtMailed")&"</i></font>" else response.write "<font size=-2><input type=text name=txtNotifyPtAcknowlgtDate onBlur=validate_date(this,'Date') maxlength=10 size=10 >"%></td>
						<td with=75%><a href="../reports/LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=Delist" target="report">Delisting</a></td>
						</tr>

						<tr><td><%if objRS("NotifyUNOSLetter") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyUNOSLetter" value=1 ID="Checkbox6">
						<%end If%>
						UNOS Patient Information Letter	<%if Len(objRS("NotifyUNOSLetterBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyUNOSLetterBy")&")</i></font>" else response.write "<font size=-2><input type=text name=txtNotifyUNOSLetterDate onBlur=validate_date(this,'Date') maxlength=10 size=10 >"%></td>
						<%If objRS("Organ")="Liver" then%>
						<td with=75%><a href="../reports/LetterAPTiming.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="relist">AP Timing to Provider</a></td>
						<%else %>
						<td ></td>
						<%end if %>
						</tr>
						<tr><td><%if objRS("NotifyExpandForm") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyExpandForm" value=1 ID="Checkbox10">
						<%end If%>
						Expanded Donor Consent Form	<%if Len(objRS("NotifyExpandFormBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyExpandFormBy")&")</i></font>" else response.write "<font size=-2><input type=text name=txtNotifyExpandFormDate onBlur=validate_date(this,'Date') maxlength=10 size=10 >"%></td>

						</tr>
						<tr><td>

						<%if objRS("NotifyHRiskDonorForm") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyHRiskDonorForm" value=1 ID="Checkbox11">
						<%end If%>
						High Risk Donor Acknowledgement Form  <%if Len(objRS("NotifyHRiskDonorFormBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyHRiskDonorFormBy")&")</i></font>"else response.write "<font size=-2><input type=text name=txtNotifyHRiskDonorFormDate onBlur=validate_date(this,'Date') maxlength=10 size=10 ></font>"%>
						<br />
						<%if objRS("NotifyHCVFormSent") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyHCVFormSent" value=1 ID="Checkbox23">
						<%end If%>
						HCV Donor Consent Form SENT <%if Len(objRS("NotifyHCVFormSentBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyHCVFormSentBy")&")</i></font>"else response.write "<font size=-2><input type=text name=txtNotifyHCVFormSentDate onBlur=validate_date(this,'Date') maxlength=10 size=10 ></font>"%>
						<br />
						<%if objRS("NotifyHCVForm") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyHCVForm" value=1 ID="Checkbox24">
						<%end If%>
						HCV Donor Consent Form SIGNED <%if Len(objRS("NotifyHCVFormBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyHCVFormBy")&")</i></font>"else response.write "<font size=-2><input type=text name=txtNotifyHCVFormDate onBlur=validate_date(this,'Date') maxlength=10 size=10 ></font>"%>


						</td>
						<td><%if objRS("NotifyUNOSDelisted") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyUNOSDelisted" value=1 ID="Checkbox14">
						<%end If%>
						UNOS Delisting Notification sent	<%if Len(objRS("NotifyUNOSDelistedBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyUNOSDelistedBy")&")</i></font>"else response.write "<font size=-2><input type=text name=txtNotifyUNOSDelistedDate onBlur=validate_date(this,'Date') maxlength=10 size=10 >"%>
						<br />
						<a href="UNOSDelistingForm.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">UNOS Delisting Form</a>
						</td>

						</tr>
						<tr><td><%if objRS("NotifyABOIncompatible") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyABOIncompatible" value=1 ID="Checkbox19">
						<%end If%>
						Eligible to receive ABOi liver <%if Len(objRS("NotifyABOIncompatibleBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyABOIncompatibleBy")&")</i></font>"else response.write "<font size=-2><input type=text name=txtNotifyABOIncompatibleDate onBlur=validate_date(this,'Date') maxlength=10 size=10 ></font>"%>
						<br />
						<%if objRS("NotifyABOiAcknowledgmt") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyABOiAcknowledgmt" value=1 ID="Checkbox21">
						<%end If%>
						ABO Incompatible Acknowledgement <%if Len(objRS("NotifyABOiAcknowledgmtBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyABOiAcknowledgmtBy")&")</i></font>"else response.write "<font size=-2><input type=text name=txtNotifyABOiAcknowledgmtDate onBlur=validate_date(this,'Date') maxlength=10 size=10 ></font>"%>
						</td>
						<td><%if objRS("NotifyUNOSTumorFax") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyUNOSTumorFax" value=1 ID="Checkbox12">
						<%end If%>
						UNOS Tiedi Pathology Notification sent	<%if Len(objRS("NotifyUNOSTumorFaxBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyUNOSTumorFaxBy")&")</i></font>"else response.write "<font size=-2><input type=text name=txtNotifyUNOSTumorFaxDate onBlur=validate_date(this,'Date') maxlength=10 size=10 ></font>"%>
						<br><%if  objRS("NotifyUNOSTumorFax")=0 then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyUNOSTumorFax" value=2 ID="Checkbox15">
						<%end If%>
						N/A UNOS Tiedi Pathology Notification</td>
						</tr>
						<tr><td><%if objRS("NotifySRTRData") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifySRTRData" value=1 ID="Checkbox20">
						<%end If%>
						SRTR Data	<%if Len(objRS("NotifySRTRDataBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifySRTRDataBy")&")</i></font>"else response.write "<font size=-2><input type=text name=txtNotifySRTRDataDate onBlur=validate_date(this,'Date') maxlength=10 size=10 ></font>"%></td>
						<td><%if objRS("NotifyMDDischargeFax") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyMDDischargeFax" value=1 ID="Checkbox17">
						<%end If%>
						Discharge Summary/Path report faxed	<%if Len(objRS("NotifyMDDischargeFaxBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyMDDischargeFaxBy")&")</i></font>"%>
						</td>
						</tr>


						<tr><td><%if objRS("ToFCListingClear") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtToFCListingClear" value=1 ID="Checkbox25">
						<%end If%>
						Chart to FC for listing clearance	<%if Len(objRS("ToFCListingClearBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("ToFCListingClearBy")&")</i></font>"else response.write "<font size=-2><input type=text name=txtToFCListingClearDate onBlur=validate_date(this,'Date') maxlength=10 size=10 ></font>"%></td>
						<td></td>
						</tr>
						<tr><td><%if objRS("OneVisitorPoilcy") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtOneVisitorPoilcy" value=1 ID="Checkbox26">
						<%end If%>
						Patient aware of COVID-19 One Visitor Policy	<%if Len(objRS("OneVisitorPoilcyBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("OneVisitorPoilcyBy")&")</i></font>"else response.write "<font size=-2><input type=text name=txtOneVisitorPoilcyDate onBlur=validate_date(this,'Date') maxlength=10 size=10 ></font>"%></td>
						<td></td>
						</tr>

						</table>
					<%else%>
					   <table>
					   <tr>
					    <td colspan="4"><font face="Arial Black" >UNOS GFR Qualifying Date: </font><input type=text name=txtGFRQualDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("GFRQualDate")%>></td>
					   </tr>
					   <tr><td colspan="4"><hr /></td></tr>
					    <tr>
					        <td width="25%"><font face="Arial Black" >Blood Type: </font> <%=objRS("ABO") %></td>
					        <td width="35%"> <%If Len(objRS("FirstDialysis"))>0 then %>
						    	 <font face="Arial Black" >Dialysis Start Date: </font> <%=objRS("FirstDialysis") %>
					      	    <%end if %> </td>
					      	<%
					      	If len(objRS("Diabetes"))>0 then

					      	Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate from Transplants where ReferralID ='"&Request.QueryString("Referral")&"'  ", Oconn, 1, 3
							If not objRS4.EOF then
							EPTSAge=Datediff("d",objRS2("DOB"),objRS4("TxDate"))/365.25
							If Len(objRS("FirstDialysis"))>0 then
					      	                    EPTSDialysis = Datediff("d",objRS("FirstDialysis"),objRS4("TxDate"))/365.25
					      	                Else
					      	                     EPTSDialysis = 0
					      	                End If
							Else
							EPTSAge=Datediff("d",objRS2("DOB"),date())/365.25

							If Len(objRS("FirstDialysis"))>0 then
					      	                    EPTSDialysis = Datediff("d",objRS("FirstDialysis"),date())/365.25
					      	                Else
					      	                     EPTSDialysis = 0
					      	                End If
							End IF
					      	objRS4.Close
							Set objRS4 = Nothing

					      	                if EPTSAge<=25 then
					        	                EPTSAge = 0
					      	                Else
					      	                    EPTSAge = EPTSAge-25
					      	                End If
					      	                If objRS("Diabetes")="No" then
					      	                    EPTSDiabetes = 0
					      	                Else
					      	                    EPTSDiabetes = 1
					      	                End IF
					      	                If objRS("PreviousTx")="Yes" then
					      	                    EPTSPriorTx = 1
					      	                Else
					      	                    EPTSPriorTx = 0
					      	                End If



					      	                EPTSRaw =   0.047*EPTSAge - 0.015*EPTSDiabetes*EPTSAge + _
					      	                            0.398*EPTSPriorTx - 0.237*EPTSDiabetes*EPTSPriorTx + _
					      	                            0.315*Log(EPTSDialysis+1) - 0.099*EPTSDiabetes*Log(EPTSDialysis+1) + _
					      	                            1.262*EPTSDiabetes

					      	                If   EPTSDialysis = "0" then
					      	                    EPTSRaw = EPTSRaw + 0.130 - 0.348*EPTSDiabetes
					      	                End If

					      	'find EPTS score from the EPTS mapping table
					      	Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from EPTSMapping where MaxEPTS >="&EPTSRaw&"  order by EPTSScore", Oconn, 1, 3

						    If not objRS4.EOF then
						    EPTSScore = objRS4("EPTSScore")
						    End If

						    'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							Else

							    EPTSScore=""

							End If

					      	%>
					        <td width="25%" align="right"><font face="Arial Black" >EPTS Score: </font><input type="hidden" name=txtEPTSScore  maxlength=5 size=2 value="<%=EPTSScore%>"><%=EPTSScore%>%</td>
					        <td width="15%"><font face="Arial Black" >CPRA: </font> <%=objRS("CPRA") %></td>
					    </tr>
					   </table>


					   	 <hr />


						<font face="Arial Black" >National Kidney Registry </font>
						<br />Date listed: <input type=text name=txtNKRDate onBlur="validate_date(this,'NKRDate')" maxlength=10 size=10 value="<%=objRS("NKRDate")%>">
						Date delisted: <input type=text name=txtNKRStopDate onBlur="validate_date(this,'NKRStopDate')" maxlength=10 size=10 value="<%=objRS("NKRStopDate")%>">
						<input type=checkbox name="txtChipCandidate" value=1 <%if objRS("ChipCandidate") then Response.Write "CHECKED"%>>CHIP Candidate
						<br />Note/Alias#: <input type=text name=txtNKRNote  maxlength=50 size=30 value="<%=objRS("NKRNote")%>">
						<a href="../reports/LetterNKR.asp?Referral=<%=Request.QueryString("Referral")%>" target="report">Letter to Inform Patient</a>
						<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="120%">
						<tr></tr>
						<tr><td colspan="2"><font face="Arial Black" >ABO verified by: </font>
						<%If LEN(objRS("ABOCheck1"))>0 then%>
						<%=objRS("ABOCheck1")%>
						<%Else%>
						<input type=text name="txtABOCheck1" size=20 value="<%=objRS("ABOCheck1")%>">
						<%End IF%>
						and
						<%If LEN(objRS("ABOCheck2"))>0 then%>
						<%=objRS("ABOCheck2")%>
						<%Else%>
						<input type=text name="txtABOCheck2" size=20 value="<%=objRS("ABOCheck2")%>">
						<%End IF%>
						</td>

						</tr>
						<tr>
						<td  with=25%><font face="Arial Black" >Policies Received</font></td>
						<td with=75%><i>Type of letters</i></td>
						</tr>
						<tr><td><%if objRS("NotifyMultiListing") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyMultiListing" value=1 >
						<%end If%>
						Multiple Listing <%if Len(objRS("NotifyMultiListingBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyMultiListingBy")&")</i></font>" else response.write "<font size=-2><input type=text name=txtNotifyMultiListingDate onBlur=validate_date(this,'Date') maxlength=10 size=10 >"%></td>
						<td ><a href="../reports/LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=List" target="report">Listing</a></td>
						</tr>

						<tr><td><%if objRS("NotifySelectCriteria") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifySelectCriteria" value=1 >
						<%end If%>
						Selection Criteria <%if Len(objRS("NotifySelectCriteriaBy"))>0 or Len(objRS("NotifySelectCriteriaMailed"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifySelectCriteriaBy")&") "&objRS("NotifySelectCriteriaMailed")&"</i></font>" else response.write "<font size=-2><input type=text name=txtNotifySelectCriteriaDate onBlur=validate_date(this,'Date') maxlength=10 size=10 ></font>"%></td>
						<td with=75%><a href="../reports/LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=List20" target="report">Listing with GFR>20</a></td>
						</tr>

						<tr><td><%if objRS("NotifySubstAbuse") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifySubstAbuse" value=1 >
						<%end If%>
						Substance Abuse	<%if Len(objRS("NotifySubstAbuseBy"))>0 or Len(objRS("NotifySubstAbuseMailed"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifySubstAbuseBy")&") "&objRS("NotifySubstAbuseMailed")&"</i></font>" else response.write "<font size=-2><input type=text name=txtNotifySubstAbuseDate onBlur=validate_date(this,'Date') maxlength=10 size=10 >"%></td>
						<td with=75%><a href="../reports/LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=ListStatus7" target="report">Listing Status 7</a></td>
						</tr>

						<tr><td><%if objRS("NotifyPtAcknowlgt") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyPtAcknowlgt" value=1 >
						<%end If%>
						Patient Acknowledgement	<%if Len(objRS("NotifyPtAcknowlgtBy"))>0 or Len(objRS("NotifyPtAcknowlgtMailed"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyPtAcknowlgtBy")&") "&objRS("NotifyPtAcknowlgtMailed")&"</i></font>" else response.write "<font size=-2><input type=text name=txtNotifyPtAcknowlgtDate onBlur=validate_date(this,'Date') maxlength=10 size=10 >"%></td>
						<td with=75%><a href="../reports/LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=Status7" target="report">Status 7</a></td>
						</tr>

						<tr><td><%if objRS("NotifyUNOSLetter") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyUNOSLetter" value=1 >
						<%end If%>
						UNOS Patient Information Letter	<%if Len(objRS("NotifyUNOSLetterBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyUNOSLetterBy")&")</i></font>" else response.write "<font size=-2><input type=text name=txtNotifyUNOSLetterDate onBlur=validate_date(this,'Date') maxlength=10 size=10 >"%></td>
						<td with=75%><a href="../reports/LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=Relist" target="relist">Re-Activation</a></td>
						</tr>

						<tr><td><%if objRS("NotifyExpandForm") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyExpandForm" value=1 ID="Checkbox7">
						<%end If%>
						Expanded Donor Consent Form	<%if Len(objRS("NotifyExpandFormBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyExpandFormBy")&")</i></font>" else response.write "<font size=-2><input type=text name=txtNotifyExpandFormDate onBlur=validate_date(this,'Date') maxlength=10 size=10 >"%></td>
						<td with=75%><a href="../reports/LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=Delist" target="report">Delisting</a></td>
						</tr>
						<tr><td><%if objRS("NotifyHRiskDonorForm") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyHRiskDonorForm" value=1 ID="Checkbox8">
						<%end If%>
						High Risk Donor Acknowledgement Form  <%if Len(objRS("NotifyHRiskDonorFormBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyHRiskDonorFormBy")&")</i></font>"else response.write "<font size=-2><input type=text name=txtNotifyHRiskDonorFormDate onBlur=validate_date(this,'Date') maxlength=10 size=10 >"%></td>
						<td with=75%><a href="../reports/LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=Transfer" target="report">Delisting after Transfer Time</a></td>
						</tr>

						<tr><td><%if objRS("NotifyA2KDonorForm") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyA2KDonorForm" value=1 ID="Checkbox1">
						<%end If%>
						A2/A2B Kidney Donor Acknowledgement Form	<%if Len(objRS("NotifyA2KDonorFormBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyA2KDonorFormBy")&")</i></font>"else response.write "<font size=-2><input type=text name=txtNotifyA2KDonorFormDate onBlur=validate_date(this,'Date') maxlength=10 size=10 >"%>
						<br>A2/A2B Comment:<input type=text name=txtA2KDonorComment  maxlength=500 size=35 value="<%=objRS("A2KDonorComment")%>">
						<br>Titer:<input type=text name=txtA2KDonorTiter  maxlength=50 size=3 value="<%=objRS("A2KDonorTiter")%>">   Date Range:<input type=text name=txtA2KDonorTiterDateRange  maxlength=500 size=20 value="<%=objRS("A2KDonorTiterDateRange")%>">  </td>
						<td with=75%>
						<a href="../reports/LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=TransferPostTx" target="report">Delisting after Post-Tx</a>
						<br><a href="../reports/LetterFromUNOSActiv.asp?Referral=<%=Request.QueryString("Referral")%>&Type=TransferWT" target="report">Wait Time Transfer</a>
						<br><a href="../reports/LetterCoverFaxHLA.asp?Referral=<%=Request.QueryString("Referral")%>" target="report">HLA Discarding Fax</a></td>
						</tr>

						<tr><td><%if objRS("NotifyKDPI85KDonorForm") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyKDPI85KDonorForm" value=1 ID="Checkbox22">
						<%end If%>
						KDPI>85 Acknowledgement Form	<%if Len(objRS("NotifyKDPI85KDonorFormBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyKDPI85KDonorFormBy")&")</i></font>"else response.write "<font size=-2><input type=text name=txtNotifyKDPI85KDonorFormDate onBlur=validate_date(this,'Date') maxlength=10 size=10 >"%></td>
						<td with=75%><a href="../reports/LetterCoverFax2HLA.asp?Referral=<%=Request.QueryString("Referral")%>" target="report">HLA Deceased Fax</a></td>
						</tr>

						<tr><td><%if objRS("NotifySRTRData") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifySRTRData" value=1 ID="Checkbox13">
						<%end If%>
						SRTR Data	<%if Len(objRS("NotifySRTRDataBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifySRTRDataBy")&")</i></font>"else response.write "<font size=-2><input type=text name=txtNotifySRTRDataDate onBlur=validate_date(this,'Date') maxlength=10 size=10 ></font>"%></td>
						<td><%if objRS("NotifyUNOSDelisted") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyUNOSDelisted" value=1 ID="Checkbox9">
						<%end If%>
						UNOS Delisting Notification sent <%if Len(objRS("NotifyUNOSDelistedBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyUNOSDelistedBy")&")</i></font>"else response.write "<font size=-2><input type=text name=txtNotifyUNOSDelistedDate onBlur=validate_date(this,'Date') maxlength=10 size=10 >"%></td>
						</tr>
						<tr><td><%if objRS("OneVisitorPoilcy") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtOneVisitorPoilcy" value=1 ID="Checkbox27">
						<%end If%>
						Patient aware of COVID-19 One Visitor Policy	<%if Len(objRS("OneVisitorPoilcyBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("OneVisitorPoilcyBy")&")</i></font>"else response.write "<font size=-2><input type=text name=txtOneVisitorPoilcyDate onBlur=validate_date(this,'Date') maxlength=10 size=10 ></font>"%></td>

						<td><%if objRS("NotifyMDDischargeFax") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtNotifyMDDischargeFax" value=1 ID="Checkbox16">
						<%end If%>
						Discharge Summary/Path report faxed	<%if Len(objRS("NotifyMDDischargeFaxBy"))>0 then response.Write "<font size=-2><i>(by "&objRS("NotifyMDDischargeFaxBy")&")</i></font>"%>
						</td>
						</tr>

					</table>
					<%end if%>

					<%If objRS("Organ")="Liver" then%>

						<b>If patient is sicker than MELD, indicate here:</b> <textarea rows=3 cols=60 name=txtSickerThanMELD><%=objRS("SickerThanMELD")%></textarea>
						<%end if %>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr><td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
							<td><form target="report" action="activeSheet.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type=submit name=btnSubmit value="Activation Sheet"></form></td>
						</tr><hr>
					</table>
					<%If objRS("Organ")="Liver"  Then%>
					<font face="Arial Black">MELD Score Exceptions</font>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<form action="unosActiv.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="UpdateMELDException">

						<tr>
							<td colspan="4" bgcolor="#dbdbdb">Does the candidate meet HCC criteria as specified in Policy 3.6.4.4?</td>
							<td colspan="2"><input type=radio name=txtHCCCriteria value="Yes" <% If objRS("HCCCriteria")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtHCCCriteria value="No" <% If objRS("HCCCriteria")="No" Then Response.Write "CHECKED"%>> No
								</td>
						</tr>
						<tr></tr>
						<tr>
							<td width="19%"  bgcolor="#dbdbdb">Date MELD 6:</td>
							<td width="14%"><input type=text name="txtMELD22Date" onBlur="validate_date(this,'Date MELD 22')" maxlength=10 size=10 value="<%=objRS("MELD22Date")%>"></td>
							<td width="15%" bgcolor="#dbdbdb">MELD 6 on:</td>
							<td width="20%"><%If len(objRS("MELD22Date"))>0 then response.write DateAdd("m",3,objRS("MELD22Date"))%><input type=checkbox name="txtCheckMELD25" value=1 <%if objRS("CheckMELD25") then response.write "Checked" %>></td>
							<td width="16%" bgcolor="#dbdbdb">MELD 28 on:</td>
							<td width="16%"><%If len(objRS("MELD22Date"))>0 then response.write DateAdd("m",6,objRS("MELD22Date"))%><input type=checkbox name="txtCheckMELD28" value=1 <%if objRS("CheckMELD28") then response.write "Checked" %>></td>
						</tr>
						<tr></tr>
						<tr>
							<td width="19%"  bgcolor="#dbdbdb">Tumor 1 size:</td>
							<td width="14%"><input type=text name="txtTumor1Size" size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=5 value="<%=objRS("Tumor1Size")%>">cm.</td>
							<td width="15%" bgcolor="#dbdbdb">Tumor 2 size:</td>
							<td width="20%"><input type=text name="txtTumor2Size" size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=5 value="<%=objRS("Tumor2Size")%>">cm.</td>
							<td width="16%" bgcolor="#dbdbdb">Tumor 3 size:</td>
							<td width="16%"><input type=text name="txtTumor3Size" size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=5 value="<%=objRS("Tumor3Size")%>">cm.</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">MELD Exception Comments</td>
							<td colspan="4"><input type=text name="txtHCCComment" maxlength=250 size=55 value="<%=objRS("HCCComment")%>"></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">Other Special Cases</td>
							<td colspan="4"><Select name=txtExceptionDx >
											<Option <% If objRS("ExceptionDx")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ExceptionDx")="Familial amyloidosis" Then Response.Write "Selected"%>>Familial amyloidosis
											<Option <% If objRS("ExceptionDx")="HCC (not meeting 3.6.4.4 criteria)" Then Response.Write "Selected"%>>HCC (not meeting 3.6.4.4 criteria)
											<Option <% If objRS("ExceptionDx")="Hepatopulmonary syndrome" Then Response.Write "Selected"%>>Hepatopulmonary syndrome
											<Option <% If objRS("ExceptionDx")="Portopulmonary hypertension" Then Response.Write "Selected"%>>Portopulmonary hypertension
											<Option <% If objRS("ExceptionDx")="Primary oxaluria" Then Response.Write "Selected"%>>Primary oxaluria
											<Option <% If objRS("ExceptionDx")="Other specify" Then Response.Write "Selected"%>>Other Specify
											</Select></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">Other special diagnosis</td>
							<td colspan="4"><input type=text name="txtOtherExceptionDx" size=55 maxlength=250 value="<%=objRS("OtherExceptionDx")%>"></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Request MELD</td>
							<td ><input type=text name="txtRequestMELD" size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=5 value="<%=objRS("RequestMELD")%>"></td>
							<td colspan="3" bgcolor="#dbdbdb" align="right">Check for a reminder every 3 months for MELD/PELD Score Exception Application Form</td>
							<td ><input type=checkbox name=txtExceptionReminder value=1 <%if objRS("ExceptionReminder") then Response.Write "CHECKED"%>></td>
						</tr>
						</table>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
							<td><form target="report" action="reportMELD25Due.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type=submit name=btnSubmit value="All MELD 6-28 Due"></form></td>


						</tr><hr>
					</table>
					<%End If%>
				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing

' *******************************************************************************************************
' * Step2: Display the outcome data of a selected donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" or objRS2("PatientType")="Outside Tx" Then%>
			<p>Not available</p>
		<%End If

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		UserRS.Close
		Set UserRS=Nothing
		objRSNC.Close
		Set objRSNC = Nothing

		conn_mind.Close
		Set conn_mind = Nothing

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>
