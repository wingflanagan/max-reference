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
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim myMail
					Dim strSQL1
					Dim strSQL3
					Dim strSQL4
					Dim strSQL5
					Dim objCmd5
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim objParm4
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput,sql,rs,attEmail
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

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
					objParm2.Value = Request.QueryString("Referral")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					%>
			<tr>

				<td valign="top" width="597">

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
' * Step1: Display the Outcome data of a selected recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxHeartClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", ABOCheck1 = '"& Cstr(Request.Form("txtABOCheck1")) & "'"
					strSQL = strSQL & ", ABOCheck2 = '"& Cstr(Request.Form("txtABOCheck2")) & "'"
					strSQL = strSQL & ", WaitlistComment = '"& Cstr(newstr(Request.Form("txtWaitlistComment"))) & "'"
					'strSQL = strSQL & ", ResearchComment = '"& Cstr(newstr(Request.Form("txtResearchComment"))) & "'"
					strSQL = strSQL & ", VAD30Day = '" &Cstr(Request.Form("txtVAD30Day")) & "' "
					If Request.Form("txtNotifySelectCriteria") = 1 Then
					strSQL = strSQL & ", NotifySelectCriteria = 1 "
					End If

					If Request.Form("txtNotifyPtAcknowlgt") = 1 Then
					strSQL = strSQL & ", NotifyPtAcknowlgt = 1 "
					End If
					strSQL = strSQL & ", VADComment = '"& newstr(Request.Form("txtVADComment")) & "'"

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


			'Wait list activities
					'Set required variables
					adCmdText = 1

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from HeartWaitList where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					Do While not objRS1.EOF
					  If Len(Request.Form("txtStartDate"&objRS1("WaitListID"))) = 0 Then
					    oConn.Execute("DELETE FROM HeartWaitList WHERE WaitListID = " & objRS1("WaitListID"))
					  Else
						'Start building the SQL string to update insurance table
						strSQL = "UPDATE HeartWaitList SET "

						'Add the value to the SQL string
						strSQL = strSQL & " StartDate = '"& Cstr(Request.Form("txtStartDate"&objRS1("WaitListID")))&"'"

						If Len(Request.Form("txtStopDate"&objRS1("WaitListID")))=0 Then
							strSQL = strSQL & ", StopDate = Null"
						Else
							strSQL = strSQL & ", StopDate = '"& Cstr(Request.Form("txtStopDate"&objRS1("WaitListID")))&"'"
						End If

						If Len(Request.Form("txtSentDate"&objRS1("WaitListID")))>0 Then
							strSQL = strSQL & ", SentDate = '"& Cstr(Request.Form("txtSentDate"&objRS1("WaitListID")))&"'"
						End If
						strSQL = strSQL & ", UNOSStatus = '"& Cstr(Request.Form("txtUNOSStatus"&objRS1("WaitListID")))&"'"
						strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS1("WaitListID"))))&"'"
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
					  objRS1.MoveNext
					Loop


					If Len(Request.Form("txtNewStartDate"))>0 Then

						Set objRS3 = oConn.Execute("SELECT a.AttendingEmail" & _
				    	" FROM WorkupHeart w,HeartAttendings a" & _
				    	" WHERE ReferralID = " & Request.QueryString("Referral") & _
				    	" AND w.SurgeonUPIN = a.UPIN")
						If Not objRS3.EOF Then attEmail = "," & objRS3(0)
						objRS3.Close
					    Set objRS3 = Nothing

					    'If activated for the first time Email FC councelors
						Set objRS3 =  Server.CreateObject("ADODB.Recordset")
				    	objRS3.Open "Select* from HeartWaitList where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

						If objRS3.EOF then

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

							myMail.TextBody=objRS2("LastName")&", "&objRS2("FirstName")&" U"&objRS2("HospitalNum")&" listed for heart transplant on "&Request.Form("txtNewStartDate")

							myMail.To="eleyj@uw.edu,leahf@uw.edu,ewilson@uw.edu,hpresto2@uw.edu" & attEmail

							myMail.Send

							set myMail=nothing


						End If

						objRS3.Close
					    Set objRS3 = Nothing

						'Start building the SQL string
						strInsert = "Insert into HeartWaitList (ReferralID, StartDate"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", '" & Cstr(Request.Form("txtNewStartDate"))&"' "

						If Len(Request.Form("txtNewStopDate"))>0 Then
						strInsert = strInsert & ", StopDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewStopDate"))&"' "
						End If

						If Len(Request.Form("txtNewSentDate"))>0 Then
						strInsert = strInsert & ", SentDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSentDate"))&"' "
						End If

						strInsert = strInsert & ", UNOSStatus"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewUNOSStatus"))&"' "

						strInsert = strInsert & ", Comments"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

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


					End If
					objRS1.Close
					Set objRS1 = Nothing
					Set objRS1 = oConn.Execute("SELECT * FROM HeartWaitException WHERE ReferralID = " & Request.QueryString("Referral") & " ORDER BY ExcDate desc")
					Do While Not objRS1.EOF
					    If Len(Request.Form("ExcDate"&objRS1("ExcID"))) = 0 Then
					    	oConn.Execute("DELETE FROM HeartWaitException WHERE ReferralID = " & Request.QueryString("Referral") & " AND ExcID = " & objRS1("ExcID"))
					    Else
							oConn.Execute("UPDATE HeartWaitException SET" & _
							" ExcDate = '" & Request.Form("ExcDate"&objRS1("ExcID")) & "'" & _
							",ExcComment = '" & newstr(Request.Form("ExcComment"&objRS1("ExcID"))) & "'" & _
							" WHERE ReferralID = " & Request.QueryString("Referral") & " AND ExcID = " & objRS1("ExcID"))
					    End If
					    objRS1.MoveNext
					Loop
					objRS1.Close
					Set objRS1 = Nothing
					If Len(Request.Form("ExcDate")) > 0 Then
					    oConn.Execute("INSERT INTO HeartWaitException (ReferralID,ExcDate,ExcComment)" & _
					    " VALUES (" & Request.QueryString("Referral") & ",'" & Request.Form("ExcDate") & "','" & newstr(Request.Form("ExcComment")) & "')")
					End If
				End If

' *******************************************************************************************************
' * Step1: Update Referral status in Workup table of each referral for the patient
' *******************************************************************************************************

				Set objCmd = Server.CreateObject("ADODB.command")
				Set objParm = Server.CreateObject("ADODB.Parameter")
				Set objRS = Server.CreateObject("ADODB.recordset")

				Set objCmd.ActiveConnection = oConn
				objCmd.CommandText = "qHeartUpdateStatus"
				objCmd.CommandType = adCmdStoredProc

				objParm.Name = "ID"
				objParm.Type = adInteger
				objParm.Direction = adParamInput
				objParm.Value = Request.QueryString("ID")
				objCmd.Parameters.Append objParm

				Set objRS = objCmd.Execute

				adCmdText = 1

				Do While not objRS.EOF
					strSQL3 = "Select * from qHeartWUWaitlist Where ReferralID =" & objRS("ReferralID") &" order by StartDate desc"
				Set objRS3 = Server.CreateObject("ADODB.Recordset")
				objRS3.Open strSQL3, Oconn, 1, 3


			' *******************************************************************************************************
			' *  Update transplant table with a failure date if the event graft loss occured
			' *******************************************************************************************************

		If Len(objRS("HeartType"))>0 then
				strSQL4 = "Select * from Events Where PatientID =" & Request.QueryString ("ID") &" and Type='Heart graft loss' and EventDate>'"&objRS("TxDate")&"' "
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, Oconn, 1, 3

				If objRS4.EOF then
					strSQL5 = "UPDATE HeartTransplants set Failure= Null Where TxID =" & objRS("TxID") &" "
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
					strSQL5 = "UPDATE HeartTransplants set Failure= '"&objRS4("EventDate")&"' Where TxID =" & objRS("TxID") &" "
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
						strSQL = "UPDATE WorkupHeart SET Status = 'Died'"
					ElseIf 	objRS("Decision")="Denied"  or not Len(objRS("Transferred"))=0 Then
						strSQL = "UPDATE WorkupHeart SET Status = 'Inactive'"
					ElseIf 	not Len(objRS("Failure"))=0 Then
						strSQL = "UPDATE WorkupHeart SET Status = 'Graft Failure'"
					ElseIf not Len(objRS("TxDate"))=0 Then
						strSQL = "UPDATE WorkupHeart SET Status = 'Transplanted'"
					ElseIf not objRS3.EOF and not Len(objRS3("StopDate"))=0 Then
						strSQL = "UPDATE WorkupHeart SET Status = 'In Workup'"
					ElseIf not objRS3.EOF and not Len(objRS3("StartDate"))=0 Then
						strSQL = "UPDATE WorkupHeart SET Status = 'Activated'"
					Else
						strSQL = "UPDATE WorkupHeart SET Status = 'In Workup'"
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
				objRS.Close
				Set objRS = Nothing
				Set objParm = Nothing
				Set objCmd = Nothing



' *******************************************************************************************************
' * Step2: Display the UNOSActiv list of a selected patient from scrollbar
' *******************************************************************************************************




					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qHeartPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

			If Request.Form("Action") = "Update" Then
				If objRS("Status")="Activated" then
					sql = "SELECT w1.ReferralID FROM HeartWaitList w1" & _
					" WHERE w1.ReferralID = " & Request.QueryString("Referral") & _
					" AND w1.UNOSStatus = 'Status 7'" & _
					" AND w1.StopDate is null" & _
					" AND w1.StartDate = (SELECT max(w2.StartDate) FROM HeartWaitList w2 WHERE w1.ReferralID = w2.ReferralID)"
					Set rs = oConn.Execute(sql)
					If Not rs.EOF Then
					  oConn.Execute("UPDATE PatientDemographic SET HeartPatientStatus = 'Status 7' WHERE PatientID = " & Request.QueryString("ID"))
					Else
					  oConn.Execute("UPDATE PatientDemographic SET HeartPatientStatus = 'Active - Heart List' WHERE PatientID = " & Request.QueryString("ID"))
					End If
					rs.Close
					Set rs = Nothing
				End If
				oConn.Execute("UPDATE HeartWaitList"&_
				" SET StatusSortSeq = 0"&_
				" WHERE ReferralID = " & Request.QueryString("Referral") & _
				" AND UNOSStatus like '%1A%'"&_
				" AND WaitListID = (SELECT max(w1.WaitListID) FROM HeartWaitList w1 WHERE HeartWaitList.ReferralID = w1.ReferralID)")
				oConn.Execute("UPDATE HeartWaitList"&_
				" SET StatusSortSeq = 1"&_
				" WHERE ReferralID = " & Request.QueryString("Referral") & _
				" AND UNOSStatus not like '%1A%'"&_
				" AND WaitListID = (SELECT max(w1.WaitListID) FROM HeartWaitList w1 WHERE HeartWaitList.ReferralID = w1.ReferralID)")
			End If
					%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td>Organ: <font color="Red"><%=objRS("Organ")%></td>
						<td align=right>Referred: <font color="Red"><%=objRS("ReferralDate")%></td>
					</tr>
					</table>
					<hr>
					<%
					Set objRS4 = oConn.Execute("EXEC qHeartWaitList @IDReferral = " & Request.QueryString("Referral"))
					Set objRS3 = oConn.Execute("Select * from max_adm.qHeartFirstListed where ReferralID = " & Request.QueryString("Referral"))
					%>
					<form action="unosActiv.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
					<input type="hidden" name="Action" value="Update">
					<b>UNOS Activation Activities</b>
					<Table border=1 cellpadding="1" cellspacing="0" width="100%">
							<tr><td bgcolor="#dbdbdb" width="19%" align="center">Start Date</td>
								<td bgcolor="#dbdbdb" width="18%" align="center">End Date</td>
								<td bgcolor="#dbdbdb" width="14%" align="center">UNOS Status</td>
								<td bgcolor="#dbdbdb" width="49%" align="center">Reason of End</td>
								<td bgcolor="#dbdbdb" width="18%" align="center">Letter Sent</td>
								<td bgcolor="#dbdbdb" width="18%" align="center">Patient Letter</td>
								<td bgcolor="#dbdbdb" width="18%" align="center">Provider Letter</td>
							</tr>
							<tr>
								<td align="center"><input type=text name=txtNewStartDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 ></td>
								<td align="center"><input type=text name=txtNewStopDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 ></td>

								<td align="center"><Select name=txtNewUNOSStatus >
											<Option>
											<Option>Status 1
											<Option>Status 1e
											<Option>Status 2
											<Option>Status 2e
											<Option>Status 3
											<Option>Status 3e
											<Option>Status 4
											<Option>Status 4e
											<Option>Status 5
											<Option>Status 6
											<Option>Status 7
											</Select></td>
								<td align="center"><input type=text name=txtNewComments maxlength=250 size=40></td>
                                <td align="center"><input type=text name=txtNewSentDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 ></td>
							    <td></td>
							    <td></td>
							</tr>
							<%Do While not objRS4.EOF%>
							<tr>
								<td align="center"><input type=text name="txtStartDate<%=objRS4("WaitListID")%>" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS4("StartDate")%>"></td>
								<td align="center"><input type=text name="txtStopDate<%=objRS4("WaitListID")%>" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS4("StopDate")%>"></td>

								<td align="center"><Select name="txtUNOSStatus<%=objRS4("WaitListID")%>" >
											<Option <% If objRS4("UNOSStatus")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("UNOSStatus")="Status 1" Then Response.Write "Selected"%>>Status 1
											<Option <% If objRS4("UNOSStatus")="Status 1e" Then Response.Write "Selected"%>>Status 1e
											<Option <% If objRS4("UNOSStatus")="Status 2" Then Response.Write "Selected"%>>Status 2
											<Option <% If objRS4("UNOSStatus")="Status 2e" Then Response.Write "Selected"%>>Status 2e
											<Option <% If objRS4("UNOSStatus")="Status 3" Then Response.Write "Selected"%>>Status 3
											<Option <% If objRS4("UNOSStatus")="Status 3e" Then Response.Write "Selected"%>>Status 3e
											<Option <% If objRS4("UNOSStatus")="Status 4" Then Response.Write "Selected"%>>Status 4
											<Option <% If objRS4("UNOSStatus")="Status 4e" Then Response.Write "Selected"%>>Status 4e
											<Option <% If objRS4("UNOSStatus")="Status 5" Then Response.Write "Selected"%>>Status 5
											<Option <% If objRS4("UNOSStatus")="Status 6" Then Response.Write "Selected"%>>Status 6
											<Option <% If objRS4("UNOSStatus")="Status 7" Then Response.Write "Selected"%>>Status 7
											</Select></td>
								<td align="center"><input type=text name="txtComments<%=objRS4("WaitListID")%>" size=40 maxlength=250 value="<%=objRS4("Comments")%>"></td>
                                <%if Len(objRS4("SentDate"))>0 then  %>
                                <td align="center"><%=objRS4("SentDate")%></td>
                                <%else %>
                                <td align="center"><input type=text name="txtSentDate<%=objRS4("WaitListID")%>" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS4("SentDate")%>" ></td>
								<%end if
                                If objRS4("UNOSStatus") = "Status 7" Then%>
									<td nowrap><a href="../reports/LetterStatus7Patient.asp?WaitID=<%=objRS4("WaitListID")%>" target="report">Status 7</a></td>
								    <td></td>
                                <%ElseIf objRS4("StartDate") = objRS3("FirstListed") Then%>
								    <td><a href="../reports/LetterListedPatient.asp?WaitID=<%=objRS4("WaitListID")%>" target="report">Listed</a></td>
								    <td><a href="../reports/LetterListedMD.asp?WaitID=<%=objRS4("WaitListID")%>" target="report">Listed</a></td>
								<%Else%>
								    <td></td>
								    <td></td>
                               	<%End If%>
								</tr>
								<%objRS4.MoveNext
							Loop
							objRS4.Close
							Set objRS4 = Nothing
							objRS3.Close
							Set objRS3 = Nothing%>
						</table>
					<br>
					<b>Exceptions</b>
					<Table border=1 cellpadding="1" cellspacing="0">
							<tr><td bgcolor="#dbdbdb" align="center">Date</font></td>
								<td bgcolor="#dbdbdb" align="center">Comments</td>
							</tr>
							<tr valign=top>
								<td align="center"><input type=text name=ExcDate onBlur="validate_date(this,'Date')" maxlength=10 size=10></td>
								<td><textarea rows=4 cols=75 style="font:10pt Arial" name=ExcComment></textarea></td>
							</tr>
							<%Set objRS3 = oConn.Execute("SELECT * FROM HeartWaitException WHERE ReferralID = " & Request.QueryString("Referral") & " ORDER BY ExcDate desc")
							Do While not objRS3.EOF%>
								<tr valign=top>
								<td align="center"><input type=text name="ExcDate<%=objRS3("ExcID")%>" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS3("ExcDate")%>"></td>
								<td><textarea rows=4 cols=75 style="font:10pt Arial" name="ExcComment<%=objRS3("ExcID")%>"><%=objRS3("ExcComment")%></textarea></td>
								</tr>
								<%objRS3.MoveNext
							Loop
							objRS3.Close
							Set objRS3 = Nothing%>
						</table>
					<br>
					<b>Patient Letters:</b>&nbsp;&nbsp;<a href="../reports/LetterNotCandidatePatient.asp?ReferralID=<%=Request.QueryString("Referral")%>" target="report"><u>Not Candidate</u></a>&nbsp;&nbsp;
					<a href="../reports/LetterDeferredPatient.asp?ReferralID=<%=Request.QueryString("Referral")%>" target="report"><u>Deferred</u></a>&nbsp;&nbsp;
					<a href="../reports/LetterReactivatedPatient.asp?ReferralID=<%=Request.QueryString("Referral")%>" target="report"><u>Reactivated</u></a>&nbsp;&nbsp;
					<a href="../reports/LetterStatusChangePatient.asp?ReferralID=<%=Request.QueryString("Referral")%>" target="report"><u>Status Change</u></a>&nbsp;&nbsp;
					<a href="../reports/LetterUnosStatusChangePatient.asp?ReferralID=<%=Request.QueryString("Referral")%>" target="report"><u>UNOS Status Change</u></a>
					<hr>
					<b>ABO Verified By:</b> <input type=text name="txtABOCheck1" size=20 value="<%=objRS("ABOCheck1")%>"> and <input type=text name="txtABOCheck2" size=20 value="<%=objRS("ABOCheck2")%>">
					<hr>
					<table border=0 cellpadding=2 cellspacing=0 style="font:10pt Arial">
					<tr><td><b>30 Day VAD Time Available:</td>
					<td><input type=radio name=txtVAD30Day value=Yes <%If objRS("VAD30Day")="Yes" Then Response.Write "CHECKED"%>>Yes
					<input type=radio name=txtVAD30Day value=No <%If objRS("VAD30Day")="No" Then Response.Write "CHECKED"%>>No
					<input type=radio name=txtVAD30Day value=NA <%If objRS("VAD30Day")="NA" Then Response.Write "CHECKED"%>>N/A
					&nbsp;&nbsp;&nbsp;Comments:<input type=text name="txtVADComment" size=50 value="<%=objRS("VADComment")%>"></td></tr>
					</table>
					<hr>
					<table border=0 cellpadding=2 cellspacing=0 style="font:10pt Arial">
					<tr valign=top><td><b>Waiting List Comments:</td><td><textarea rows=3 cols=65 name="txtWaitlistComment" style="font:10pt Arial"><%=objRS("WaitlistComment")%></textarea>
					<br><%docUpload "Heart Tx Surgical Plan"%>
					</td></tr>
					</table>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td>
							<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
							<%end If%>
							</td>
						</tr>
					</table>
					</form>
					<%
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
			Else%>
			<p>Not available</p>
		<%End If

		Sub docUpload(docType)
			Set rs = oConn.Execute("SELECT DocID,DocSrc,DocDt,updDt,updBy" & _
			" FROM Docs" & _
			" WHERE PatientID = " & Request.QueryString("ID") & _
			" AND DocType = '" & docType & "'" & _
			" ORDER BY updDt desc")
			If Not rs.EOF Then
				Response.Write "&nbsp;&nbsp;<a href=" & Session("max2url") & "lung/docDownload.aspx?ID=" & Request.QueryString("ID") & "&docId=" & rs("DocID") & " target=doc><u>Doc uploaded " & rs("updDt") & " by " & rs("updBy") & "</u></a>" & _
				"&nbsp;&nbsp;<a href='" & Session("max2url") & "lung/docUpload.aspx?refUpload=1&ID=" & Request.QueryString("ID") & "&docId=" & rs("DocID") & "&DocDt=" & rs("DocDt") & "&docType=" & docType & "&docSrc=" & rs("DocSrc") & "'><font size=1 color=black><u>amend</u></font></a>"
			Else
				Response.Write "&nbsp;&nbsp;<a href='" & Session("max2url") & "lung/docUpload.aspx?refUpload=1&ID=" & Request.QueryString("ID") & "&docId=&DocDt=" & Date & "&docType=" & docType & "&docSrc='><font size=1><u>upload doc</u></font></a>"
			End If
			rs.Close
			Set rs = Nothing
		End Sub
		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		oConn.Close
		Set oConn = Nothing
		%>
		</p>
		</td></tr>
		</table>
	</body>
</html>