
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

// End script hiding -->

</script>


	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			

					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRSSW
					Dim objRSMD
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
					Dim oRS1
					Dim objRSNurse
					Dim objRSAll
					Dim strSQL3
					Dim objRSPCC
					Dim objRSFC
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objRSCr
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim objParm4
					Dim strSQL4
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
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
					objCmd2.CommandText = "qpagePatientInfoReferral"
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
					UserRS.Close
					Set UserRS=Nothing
		
			
' *******************************************************************************************************
' * Step2: Display the workup of a selected K/P Recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor"  and (objRS2("Organ")="Kidney" or objRS2("Organ")="Pancreas" or objRS2("Organ")="Pancreas Islet" or objRS2("Organ")="Kidney&Pancreas" or objRS2("Organ")="Kidney&Pancreas Islet") Then
				If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Workup SET "

					'Add the value to the SQL string
					strSQL = strSQL & " WLastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ", DirectRef = '" &Cstr(Request.Form("txtRefDirected"))&"' "
					strSQL = strSQL & ", SurgeonUPIN = '" &Cstr(Request.Form("cboUPIN")) & "'"
					If objRS2("PatientType")="General Nephrology" or Request.Form("txtNephrologyOnly")=1 Then
					strSQL = strSQL & ", NephrologyOnly = 1 "
					strSQL = strSQL & ", HepatologyOnly = 0 "
					Else
					strSQL = strSQL & ", NephrologyOnly = 0 "
					End If
					
					If Len(Request.Form("cboNurseID"))=0 Then
						strSQL = strSQL & ", NurseCoordID = Null"
					Else
						strSQL = strSQL & ", NurseCoordID = " &Cstr(Request.Form("cboNurseID")) & " "
					End If
					If Len(Request.Form("txtVerifyInsByDate"))=0 Then
						strSQL = strSQL & ", VerifyInsByDate = Null"
					Else strSQL = strSQL & ", VerifyInsByDate = '" &Cstr(Request.Form("txtVerifyInsByDate")) & "' "
					End If
					strSQL = strSQL & ", HasLRD = '" &Cstr(Request.Form("txtLRD")) & "' "
					strSQL = strSQL & ", Via = '" &Cstr(Request.Form("txtVia")) & "'"
					If Len(Request.Form("cboEmployeeID"))=0 Then
						strSQL = strSQL & ", EmployeeID = Null "
					Else strSQL = strSQL & ", EmployeeID = " &Cstr(Request.Form("cboEmployeeID")) & " "
					End If
					strSQL = strSQL & ", ReferralReason = '" &Cstr(newstr(Request.Form("txtReason"))) & "'"
					strSQL = strSQL & ", SocialWorker = '" &Cstr(Request.Form("cboSW")) & "'"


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
					strSQL = "UPDATE WorkupKP SET "

					'Add the value to the SQL string
					strSQL = strSQL & " KPLastChange = '"& Cstr(Date) & "' "
					
					If Request.Form("txtRecordsDeliverNA")=1 Then
					strSQL = strSQL & ", RecordsDeliverNA = 1 "
					Else strSQL = strSQL & ", RecordsDeliverNA = 0 "
					End If
					If Len(Request.Form("txtRecordsDeliverDate"))=0 Then
						strSQL = strSQL & ", RecordsDeliverDate = Null"
					Else
					strSQL = strSQL & ", RecordsDeliverDate = '"& Cstr(Request.Form("txtRecordsDeliverDate")) & "'"
					End If
					If Len(Request.Form("cboRecordsDeliverID"))=0 Then
						strSQL = strSQL & ", RecordsDeliverID = Null"
					Else
					strSQL = strSQL & ", RecordsDeliverID = " &Cstr(Request.Form("cboRecordsDeliverID")) & " "
					End If
					strSQL = strSQL & ", RecordsDeliverNote = '" &Cstr(newstr(Request.Form("txtRecordsDeliverNote"))) & "' "
					
					If Request.Form("txtRecordsReviewNA")=1 Then
					strSQL = strSQL & ", RecordsReviewNA = 1 "
					Else strSQL = strSQL & ", RecordsReviewNA = 0 "
					End If
					If Len(Request.Form("txtRecordsReviewDate"))=0 Then
						strSQL = strSQL & ", RecordsReviewDate = Null"
					Else
					strSQL = strSQL & ", RecordsReviewDate = '"& Cstr(Request.Form("txtRecordsReviewDate")) & "'"
					End If
					If Len(Request.Form("cboRecordsReviewID"))=0 Then
						strSQL = strSQL & ", RecordsReviewID = Null"
					Else
					strSQL = strSQL & ", RecordsReviewID = " &Cstr(Request.Form("cboRecordsReviewID")) & " "
					End If
					strSQL = strSQL & ", RecordsReviewNote = '" &Cstr(newstr(Request.Form("txtRecordsReviewNote"))) & "' "
					
										
					If Request.Form("txteHealthNA")=1 Then
					strSQL = strSQL & ", eHealthNA = 1 "
					Else strSQL = strSQL & ", eHealthNA = 0 "
					End If
					If Len(Request.Form("txteHealthDate"))=0 Then
						strSQL = strSQL & ", eHealthDate = Null"
					Else
					strSQL = strSQL & ", eHealthDate = '"& Cstr(Request.Form("txteHealthDate")) & "'"
					End If
					If Len(Request.Form("cboeHealthID"))=0 Then
						strSQL = strSQL & ", eHealthID = Null"
					Else
					strSQL = strSQL & ", eHealthID = " &Cstr(Request.Form("cboeHealthID")) & " "
					End If
					strSQL = strSQL & ", eHealthNote = '" &Cstr(newstr(Request.Form("txteHealthNote"))) & "' "
					
					
					If Request.Form("txtReminderCallNA")=1 Then
					strSQL = strSQL & ", ReminderCallNA = 1 "
					Else strSQL = strSQL & ", ReminderCallNA = 0 "
					End If
					If Len(Request.Form("txtReminderCallDate"))=0 Then
						strSQL = strSQL & ", ReminderCallDate = Null"
					Else
					strSQL = strSQL & ", ReminderCallDate = '"& Cstr(Request.Form("txtReminderCallDate")) & "'"
					End If
					If Len(Request.Form("cboReminderCallID"))=0 Then
						strSQL = strSQL & ", ReminderCallID = Null"
					Else
					strSQL = strSQL & ", ReminderCallID = " &Cstr(Request.Form("cboReminderCallID")) & " "
					End If
					strSQL = strSQL & ", ReminderCallNote = '" &Cstr(newstr(Request.Form("txtReminderCallNote"))) & "' "
					
					
					
					If Request.Form("txtwaitlistNA")=1 Then
					strSQL = strSQL & ", waitlistNA = 1 "
					Else strSQL = strSQL & ", waitlistNA = 0 "
					End If
					If Len(Request.Form("txtwaitlistDate"))=0 Then
						strSQL = strSQL & ", waitlistDate = Null"
					Else
					strSQL = strSQL & ", waitlistDate = '"& Cstr(Request.Form("txtwaitlistDate")) & "'"
					End If
					If Len(Request.Form("cbowaitlistID"))=0 Then
						strSQL = strSQL & ", waitlistID = Null"
					Else
					strSQL = strSQL & ", waitlistID = " &Cstr(Request.Form("cbowaitlistID")) & " "
					End If
					strSQL = strSQL & ", waitlistNote = '" &Cstr(newstr(Request.Form("txtwaitlistNote"))) & "' "
					
					
					If Request.Form("txtPCCConsultNA")=1 Then
					strSQL = strSQL & ", PCCConsultNA = 1 "
					Else strSQL = strSQL & ", PCCConsultNA = 0 "
					End If
					If Len(Request.Form("txtPCCConsultDate"))=0 Then
						strSQL = strSQL & ", PCCConsultDate = Null"
					Else
					strSQL = strSQL & ", PCCConsultDate = '"& Cstr(Request.Form("txtPCCConsultDate")) & "'"
					End If
					If Len(Request.Form("cboPCCConsultID"))=0 Then
						strSQL = strSQL & ", PCCConsultID = Null"
					Else
					strSQL = strSQL & ", PCCConsultID = " &Cstr(Request.Form("cboPCCConsultID")) & " "
					End If
					strSQL = strSQL & ", PCCConsultNote = '" &Cstr(newstr(Request.Form("txtPCCConsultNote"))) & "' "
					
					
					If Request.Form("txtTestsNA")=1 Then
					strSQL = strSQL & ", TestsNA = 1 "
					Else strSQL = strSQL & ", TestsNA = 0"
					End If
					If Len(Request.Form("txtTestsDate"))=0 Then
						strSQL = strSQL & ", TestsDate = Null"
					Else
					strSQL = strSQL & ", TestsDate = '"& Cstr(Request.Form("txtTestsDate")) & "'"
					End If
					If Len(Request.Form("cboTestsID"))=0 Then
						strSQL = strSQL & ", TestsID = Null"
					Else
					strSQL = strSQL & ", TestsID = " &Cstr(Request.Form("cboTestsID")) & " "
					End If
					strSQL = strSQL & ", TestsNote = '" &Cstr(newstr(Request.Form("txtTestsNote"))) & "' "
					
					If Request.Form("txtClinicNA")=1 Then
					strSQL = strSQL & ", ClinicNA = 1 "
					Else strSQL = strSQL & ", ClinicNA = 0 "
					End If
					If Len(Request.Form("txtClinicDate"))=0 Then
						strSQL = strSQL & ", ClinicDate = Null"
					Else
					strSQL = strSQL & ", ClinicDate = '"& Cstr(Request.Form("txtClinicDate")) & "'"
					End If
					If Len(Request.Form("txtClinicAppointDate"))=0 Then
						strSQL = strSQL & ", ClinicAppointDate = Null"
					Else
					strSQL = strSQL & ", ClinicAppointDate = '"& Cstr(Request.Form("txtClinicAppointDate")) & "'"
					End If
					strSQL = strSQL & ", ClinicAppointStart = '"& Cstr(Request.Form("txtClinicAppointStart")) & "'"
					strSQL = strSQL & ", ClinicAppointEnd  = '"& Cstr(Request.Form("txtClinicAppointEnd")) & "'"

					If Len(Request.Form("cboClinicID"))=0 Then
						strSQL = strSQL & ", ClinicID = Null"
					Else
					strSQL = strSQL & ", ClinicID = " &Cstr(Request.Form("cboClinicID")) & " "
					End If
					strSQL = strSQL & ", ClinicNote = '" &Cstr(newstr(Request.Form("txtClinicNote"))) & "' "
					strSQL = strSQL & ", ClinicSurgeonUPIN = '" &Cstr(Request.Form("cboClinicSurgeonUPIN")) & "'"
					If Request.Form("txtTeamVisit")=1 Then
					strSQL = strSQL & ", TeamVisit = 1 "
					Else strSQL = strSQL & ", TeamVisit = 0 "
					End If

                    If Request.Form("txtOfferedNA")=1 Then
					strSQL = strSQL & ", OfferedNA = 1 "
					Else strSQL = strSQL & ", OfferedNA = 0 "
					End If
					If Len(Request.Form("txtOfferedDate"))=0 Then
						strSQL = strSQL & ", OfferedDate = Null"
					Else
					strSQL = strSQL & ", OfferedDate = '"& Cstr(Request.Form("txtOfferedDate")) & "'"
					End If
					If Len(Request.Form("txtOfferedAppointDate"))=0 Then
						strSQL = strSQL & ", OfferedAppointDate = Null"
					Else
					strSQL = strSQL & ", OfferedAppointDate = '"& Cstr(Request.Form("txtOfferedAppointDate")) & "'"
					End If
					
					If Len(Request.Form("cboOfferedID"))=0 Then
						strSQL = strSQL & ", OfferedID = Null"
					Else
					strSQL = strSQL & ", OfferedID = " &Cstr(Request.Form("cboOfferedID")) & " "
					End If
					strSQL = strSQL & ", OfferedNote = '" &Cstr(newstr(Request.Form("txtOfferedNote"))) & "' "
					
					
					If Request.Form("txtRegNA")=1 Then
					strSQL = strSQL & ", RegNA = 1 "
					Else strSQL = strSQL & ", RegNA = 0 "
					End If
					If Len(Request.Form("txtRegDate"))=0 Then
						strSQL = strSQL & ", RegDate = Null"
					Else
					strSQL = strSQL & ", RegDate = '"& Cstr(Request.Form("txtRegDate")) & "'"
					End If
					If Len(Request.Form("cboRegID"))=0 Then
						strSQL = strSQL & ", RegID = Null"
					Else
					strSQL = strSQL & ", RegID = " &Cstr(Request.Form("cboRegID")) & " "
					End If
					strSQL = strSQL & ", RegNote = '" &Cstr(newstr(Request.Form("txtRegNote"))) & "' "

					
                    If Request.Form("txtAuthNA")=1 Then
					strSQL = strSQL & ", AuthNA = 1 "
					Else strSQL = strSQL & ", AuthNA = 0 "
					End If
					If Len(Request.Form("txtAuthDate"))=0 Then
						strSQL = strSQL & ", AuthDate = Null"
					Else
					strSQL = strSQL & ", AuthDate = '"& Cstr(Request.Form("txtAuthDate")) & "'"
					End If
					If Len(Request.Form("cboAuthID"))=0 Then
						strSQL = strSQL & ", AuthID = Null"
					Else
					strSQL = strSQL & ", AuthID = " &Cstr(Request.Form("cboAuthID")) & " "
					End If
					strSQL = strSQL & ", AuthNote = '" &Cstr(newstr(Request.Form("txtAuthNote"))) & "' "
					
					
					If Request.Form("txtPatientLetterNA")=1 Then
					strSQL = strSQL & ", PatientLetterNA = 1 "
					Else strSQL = strSQL & ", PatientLetterNA = 0 "
					End If
					If Len(Request.Form("txtPatientLetterDate"))=0 Then
						strSQL = strSQL & ", PatientLetterDate = Null"
					Else
					strSQL = strSQL & ", PatientLetterDate = '"& Cstr(Request.Form("txtPatientLetterDate")) & "'"
					End If
					If Len(Request.Form("cboPatientLetterID"))=0 Then
						strSQL = strSQL & ", PatientLetterID = Null"
					Else
					strSQL = strSQL & ", PatientLetterID = " &Cstr(Request.Form("cboPatientLetterID")) & " "
					End If
					strSQL = strSQL & ", PatientLetterNote = '" &Cstr(newstr(Request.Form("txtPatientLetterNote"))) & "' "
					
					
					If Request.Form("txtMDsLetterNA")=1 Then
					strSQL = strSQL & ", MDsLetterNA = 1 "
					Else strSQL = strSQL & ", MDsLetterNA = 0"
					End If
					If Len(Request.Form("txtMDsLetterDate"))=0 Then
						strSQL = strSQL & ", MDsLetterDate = Null"
					Else
					strSQL = strSQL & ", MDsLetterDate = '"& Cstr(Request.Form("txtMDsLetterDate")) & "'"
					End If
					If Len(Request.Form("cboMDsLetterID"))=0 Then
						strSQL = strSQL & ", MDsLetterID = Null"
					Else
					strSQL = strSQL & ", MDsLetterID = " &Cstr(Request.Form("cboMDsLetterID")) & " "
					End If
					strSQL = strSQL & ", MDsLetterNote = '" &Cstr(newstr(Request.Form("txtMDsLetterNote"))) & "' "
					
					
					
					
					If Request.Form("txtFaxRefNotificationNA")=1 Then
					strSQL = strSQL & ", FaxRefNotificationNA = 1 "
					Else strSQL = strSQL & ", FaxRefNotificationNA = 0 "
					End If
					If Len(Request.Form("txtFaxRefNotificationDate"))=0 Then
						strSQL = strSQL & ", FaxRefNotificationDate = Null"
					Else
					strSQL = strSQL & ", FaxRefNotificationDate = '"& Cstr(Request.Form("txtFaxRefNotificationDate")) & "'"
					End If
					If Len(Request.Form("cboFaxRefNotificationID"))=0 Then
						strSQL = strSQL & ", FaxRefNotificationID = Null"
					Else
					strSQL = strSQL & ", FaxRefNotificationID = " &Cstr(Request.Form("cboFaxRefNotificationID")) & " "
					End If
					strSQL = strSQL & ", FaxRefNotificationNote = '" &Cstr(newstr(Request.Form("txtFaxRefNotificationNote"))) & "' "
					
					
					If Request.Form("txtAcknowNeedNone")=1 Then
					strSQL = strSQL & ", AcknowNeedNone = 1 "
					Else strSQL = strSQL & ", AcknowNeedNone = 0 "
					End If
					
					If Request.Form("txtAcknowNeedHP")=1 Then
					strSQL = strSQL & ", AcknowNeedHP = 1 "
					Else strSQL = strSQL & ", AcknowNeedHP = 0 "
					End If
					
					If Request.Form("txtAcknowNeedVascular")=1 Then
					strSQL = strSQL & ", AcknowNeedVascular = 1 "
					Else strSQL = strSQL & ", AcknowNeedVascular = 0 "
					End If
					
					If Request.Form("txtAcknowNeedLabs")=1 Then
					strSQL = strSQL & ", AcknowNeedLabs = 1 "
					Else strSQL = strSQL & ", AcknowNeedLabs = 0 "
					End If
					
					If Request.Form("txtAcknowNeedCXR")=1 Then
					strSQL = strSQL & ", AcknowNeedCXR = 1 "
					Else strSQL = strSQL & ", AcknowNeedCXR = 0 "
					End If
					
					If Request.Form("txtAcknowNeedEKG")=1 Then
					strSQL = strSQL & ", AcknowNeedEKG = 1 "
					Else strSQL = strSQL & ", AcknowNeedEKG = 0 "
					End If
					
					If Request.Form("txtAcknowNeedPath")=1 Then
					strSQL = strSQL & ", AcknowNeedPath = 1 "
					Else strSQL = strSQL & ", AcknowNeedPath = 0 "
					End If
					
										
					If Request.Form("txtNotSeenDeclined")=1 Then
					strSQL = strSQL & ", NotSeenDeclined = 1 "
					Else strSQL = strSQL & ", NotSeenDeclined = 0 "
					End If
					
					If Request.Form("txtNotSeenWrong")=1 Then
					strSQL = strSQL & ", NotSeenWrong = 1 "
					Else strSQL = strSQL & ", NotSeenWrong = 0 "
					End If
					
					If Request.Form("txtNotSeenInsurance")=1 Then
					strSQL = strSQL & ", NotSeenInsurance = 1 "
					Else strSQL = strSQL & ", NotSeenInsurance = 0 "
					End If
					
					If Request.Form("txtNotSeenUnreached")=1 Then
					strSQL = strSQL & ", NotSeenUnreached = 1 "
					Else strSQL = strSQL & ", NotSeenUnreached = 0 "
					End If
					
					
					If Request.Form("txtPatientNotSeenNA")=1 Then
					strSQL = strSQL & ", PatientNotSeenNA = 1 "
					Else strSQL = strSQL & ", PatientNotSeenNA = 0 "
					End If
					If Len(Request.Form("txtPatientNotSeenDate"))=0 Then
						strSQL = strSQL & ", PatientNotSeenDate = Null"
					Else
					strSQL = strSQL & ", PatientNotSeenDate = '"& Cstr(Request.Form("txtPatientNotSeenDate")) & "'"
					End If
					If Len(Request.Form("cboPatientNotSeenID"))=0 Then
						strSQL = strSQL & ", PatientNotSeenID = Null"
					Else
					strSQL = strSQL & ", PatientNotSeenID = " &Cstr(Request.Form("cboPatientNotSeenID")) & " "
					End If
					strSQL = strSQL & ", PatientNotSeenNote = '" &Cstr(newstr(Request.Form("txtPatientNotSeenNote"))) & "' "
					
					If Request.Form("txtRescheduleNA")=1 Then
					strSQL = strSQL & ", RescheduleNA = 1 "
					Else strSQL = strSQL & ", RescheduleNA = 0 "
					End If
					If Len(Request.Form("txtRescheduleDate"))=0 Then
						strSQL = strSQL & ", RescheduleDate = Null"
					Else
					strSQL = strSQL & ", RescheduleDate = '"& Cstr(Request.Form("txtRescheduleDate")) & "'"
					End If
					If Len(Request.Form("cboRescheduleID"))=0 Then
						strSQL = strSQL & ", RescheduleID = Null"
					Else
					strSQL = strSQL & ", RescheduleID = " &Cstr(Request.Form("cboRescheduleID")) & " "
					End If
					strSQL = strSQL & ", RescheduleNote = '" &Cstr(newstr(Request.Form("txtRescheduleNote"))) & "' "
					If Len(Request.Form("txtRescheduleFromDate"))=0 Then
						strSQL = strSQL & ", RescheduleFromDate = Null"
					Else
					strSQL = strSQL & ", RescheduleFromDate = '"& Cstr(Request.Form("txtRescheduleFromDate")) & "'"
					End If
					
					If Request.Form("txtPatientCancel")=1 Then
					strSQL = strSQL & ", PatientCancel = 1 "
					Else strSQL = strSQL & ", PatientCancel = 0 "
					End If
					
					If Request.Form("txtMDCancel")=1 Then
					strSQL = strSQL & ", MDCancel = 1 "
					Else strSQL = strSQL & ", MDCancel = 0 "
					End If
					
					If Request.Form("txtLateCancel")=1 Then
					strSQL = strSQL & ", LateCancel = 1 "
					Else strSQL = strSQL & ", LateCancel = 0 "
					End If
					
					If Request.Form("txtNoShow")=1 Then
					strSQL = strSQL & ", NoShow = 1 "
					Else strSQL = strSQL & ", NoShow = 0 "
					End If
					
					If Request.Form("txtAvailableNA")=1 Then
					strSQL = strSQL & ", AvailableNA = 1"
					Else strSQL = strSQL & ", AvailableNA = 0 "
					End If
					If Len(Request.Form("txtAvailableDate"))=0 Then
						strSQL = strSQL & ", AvailableDate = Null"
					Else
					strSQL = strSQL & ", AvailableDate = '"& Cstr(Request.Form("txtAvailableDate")) & "'"
					End If
					If Len(Request.Form("txtAvailableAppointDate"))=0 Then
						strSQL = strSQL & ", AvailableAppointDate = Null"
					Else
					strSQL = strSQL & ", AvailableAppointDate = '"& Cstr(Request.Form("txtAvailableAppointDate")) & "'"
					End If

					If Len(Request.Form("cboAvailableID"))=0 Then
						strSQL = strSQL & ", AvailableID = Null"
					Else
					strSQL = strSQL & ", AvailableID = " &Cstr(Request.Form("cboAvailableID")) & " "
					End If
					strSQL = strSQL & ", AvailableNote = '" &Cstr(newstr(Request.Form("txtAvailableNote"))) & "' "

					If Request.Form("txtAvailable2NA")=1 Then
					strSQL = strSQL & ", Available2NA = 1"
					Else strSQL = strSQL & ", Available2NA = 0 "
					End If
					If Len(Request.Form("txtAvailable2Date"))=0 Then
						strSQL = strSQL & ", Available2Date = Null"
					Else
					strSQL = strSQL & ", Available2Date = '"& Cstr(Request.Form("txtAvailable2Date")) & "'"
					End If
					If Len(Request.Form("txtAvailable2AppointDate"))=0 Then
						strSQL = strSQL & ", Available2AppointDate = Null"
					Else
					strSQL = strSQL & ", Available2AppointDate = '"& Cstr(Request.Form("txtAvailable2AppointDate")) & "'"
					End If

					If Len(Request.Form("cboAvailable2ID"))=0 Then
						strSQL = strSQL & ", Available2ID = Null"
					Else
					strSQL = strSQL & ", Available2ID = " &Cstr(Request.Form("cboAvailable2ID")) & " "
					End If
					strSQL = strSQL & ", Available2Note = '" &Cstr(newstr(Request.Form("txtAvailable2Note"))) & "' "
					
					If Request.Form("txtAvailable3NA")=1 Then
					strSQL = strSQL & ", Available3NA = 1"
					Else strSQL = strSQL & ", Available3NA = 0 "
					End If
					If Len(Request.Form("txtAvailable3Date"))=0 Then
						strSQL = strSQL & ", Available3Date = Null"
					Else
					strSQL = strSQL & ", Available3Date = '"& Cstr(Request.Form("txtAvailable3Date")) & "'"
					End If
					If Len(Request.Form("cboAvailable3ID"))=0 Then
						strSQL = strSQL & ", Available3ID = Null"
					Else
					strSQL = strSQL & ", Available3ID = " &Cstr(Request.Form("cboAvailable3ID")) & " "
					End If
					strSQL = strSQL & ", Available3Note = '" &Cstr(newstr(Request.Form("txtAvailable3Note"))) & "' "


					
					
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

					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select ReferralID from PreTxKPClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					If oRS1.EOF Then

								'Start building the SQL string
								strInsert = "Insert into PreTxKPClinical (ReferralID) Values (" &CStr(Request.QueryString("Referral")) & ")"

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


					'Start building the SQL string to update table
					strSQL = "UPDATE PreTxKPClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					If Len(Request.Form("txtCrClear"))=0 Then
						strSQL = strSQL & ", CrClear = Null"
					Else
						strSQL = strSQL & ", CrClear = "& CDbl(Request.Form("txtCrClear"))
					End If
					If Len(Request.Form("txtPRAClass1"))=0 Then
						strSQL = strSQL & ", PRAClass1 = Null"
					Else
						strSQL = strSQL & ", PRAClass1 = "& CLng(Request.Form("txtPRAClass1"))
					End If
					If Len(Request.Form("txtPRAClass2"))=0 Then
						strSQL = strSQL & ", PRAClass2 = Null"
					Else
						strSQL = strSQL & ", PRAClass2 = "& CLng(Request.Form("txtPRAClass2"))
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

					

					'Set required variables
					adCmdText = 1

					
				End If


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qWorkupKP"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select ReferralID from WorkupKP Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into WorkupKP (ReferralID) Values (" &CStr(Request.QueryString("Referral")) & ")"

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

					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select ReferralID from PreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into PreTxClinical (ReferralID, PatientID) Values (" &CStr(Request.QueryString("Referral")) & ", " &CStr(Request.QueryString("ID")) & ")"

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
					
					
					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="30%"><form action="KPWorkup.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%End If%>
							</td>
							<td width="30%"><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td width="30%"><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" width="40%">Is Referral directed to specific attending?</td>
							<td width="30%"><input type=radio name=txtRefDirected value=Yes <% If objRS("DirectRef")="Yes" Then Response.Write "CHECKED"%> > Yes
							<input type=radio name=txtRefDirected  value=No <% If objRS("DirectRef")="No" Then Response.Write "CHECKED"%> > No</td>

							<td  bgcolor="#dbdbdb" width="10%">Attending: </td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
								%>
							<td width="22%"><select name=cboUPIN>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("SurgeonUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							'objRS3.Close
							'Set objRS3 = Nothing

							%>

							</select></td>
						</tr>
						<tr></tr>
						<tr>
								<td bgcolor="#dbdbdb">Nurse assigned to patient:</td>
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Job='Nurse' and Inactive=0 Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td ><select name=cboNurseID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option value="<%=objRSNurse("EmployeeID")%>" <% If objRS("NurseCoordID")=objRSNurse("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSNurse("EmployFName")&" "& objRSNurse("EmployLName")%></option>
							<%
							objRSNurse.MoveNext
							Loop


							%>
							</select></td>
							<td bgcolor="#dbdbdb" >Has Living Donor? </td>
							<td  ><input type=radio name=txtLRD value=Yes <% If objRS("HasLRD")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtLRD value=No <% If objRS("HasLRD")="No" Then Response.Write "CHECKED"%>> No</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Social Worker assigned to patient:</td>
							<%Set objRSSW =  Server.CreateObject("ADODB.Recordset")
							objRSSW.Open "Select * from Employees Where Job='SW' Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td ><select name=cboSW>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
											Do While Not objRSSW.EOF%>
											<option value="<%=objRSSW("EmployFName")&" "& objRSSW("EmployLName")%>" <% If objRS("SocialWorker")=objRSSW("EmployFName")&" "& objRSSW("EmployLName") Then Response.Write "Selected"%>>
											<%=objRSSW("EmployFName")&" "& objRSSW("EmployLName")%></option>
											<%
											objRSSW.MoveNext
											Loop

											'Close and dereference database objects
											objRSSW.Close
											Set objRSSW = Nothing

							%>
							</select></td>
							<td colspan="2" bgcolor="#dbdbdb" >Nephrology clinic only? 
							<input type=checkbox name=txtNephrologyOnly value=1 <% If objRS("NephrologyOnly") Then Response.Write "CHECKED"%> ></td>
							
						</tr>
						
					</table>
					<hr>
					<table  border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb">Done</td>
							<td  align="center" bgcolor="#dbdbdb">Task</td>
							<td ></td>
							<td  align="center" bgcolor="#dbdbdb">Date done*</td>
							<td ></td>
							<td  align="center" bgcolor="#dbdbdb">Staff</td>
							<td ></td>
							<td  align="center" bgcolor="#dbdbdb">Comments</td>
							<td></td>
						</tr>
						<tr>
							<td  align="center" width="10%"><font face="Wingdings" size="+2">ü</font></td>

							<td  width="30%">Referral received via <Select name="txtVia" >
											<Option <% If objRS("Via")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Via")="Fax" Then Response.Write "Selected"%>>Fax
											<Option <% If objRS("Via")="Mail" Then Response.Write "Selected"%>>Mail
											<Option <% If objRS("Via")="Patient Call" Then Response.Write "Selected"%>>Patient Call
											<Option <% If objRS("Via")="EPIC" Then Response.Write "Selected"%>>EPIC
											<Option <% If objRS("Via")="Physician Call" Then Response.Write "Selected"%>>Physician Call
											<Option <% If objRS("Via")="Renal Clinic" Then Response.Write "Selected"%>>Renal Clinic
											<Option <% If objRS("Via")="Liver Tumor Clinic" Then Response.Write "Selected"%>>Liver Tumor Clinic
											<Option <% If objRS("Via")="Hepatology Clinic" Then Response.Write "Selected"%>>Hepatology Clinic
											<Option <% If objRS("Via")="Pre-OLT Clinic" Then Response.Write "Selected"%>>Pre-OLT Clinic
											<Option <% If objRS("Via")="K Tx Clinic" Then Response.Write "Selected"%>>K Tx Clinic
											</Select></td>
							<td width="2%"></td>
							<td width="10%" align="center"><%=objRS("ReferralDate")%></td>
							<td width="2%"></td>
							<td width="15%" align="center">
								<%Set objRSAll =  Server.CreateObject("ADODB.Recordset")
							objRSAll.Open "Select * from Employees  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name=cboEmployeeID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("EmployeeID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<%'Close and dereference database objects
											objRSAll.Close
										set	objRSAll = Nothing %>
							<td width="2%"></td>
							<td width="27%" ><input size=40 maxlength=250  name=txtReason value="<%=objRS("ReferralReason")%>"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("FaxRefNotificationDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtFaxRefNotificationNA value=1 <% If objRS("FaxRefNotificationNA") Then Response.Write "CHECKED"%> ID="Checkbox61">N/A
												<%End If%></td>
							<td  bgcolor="#dbdbdb" >Sent Referral Confirmation Fax to Referring MD</td>
							<td ></td>
							<td  align="center"><input type=text name=txtFaxRefNotificationDate size=9 maxlength=10 onBlur="validate_date(this,'Date')"  value="<%=objRS("FaxRefNotificationDate")%>" ID="Text165"></td>
							<td ></td>
							<td>
							<%Set objRSAll =  Server.CreateObject("ADODB.Recordset")
							objRSAll.Open "Select * from Employees where job='PCC' Order by EmployLName, EmployFName", Oconn, 1, 3	
							%>
							<select name=cboFaxRefNotificationID ID="Select54">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("FaxRefNotificationID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop


							%>
							</select></td>
							<td ></td>
							<td >
							Information still needed:
							<input type=checkbox name=txtAcknowNeedNone value=1 <% If objRS("AcknowNeedNone") Then Response.Write "CHECKED"%> ID="Checkbox83">none
							<input type=checkbox name=txtAcknowNeedHP value=1 <% If objRS("AcknowNeedHP") Then Response.Write "CHECKED"%> ID="Checkbox84">Clinic Notes
							<input type=checkbox name=txtAcknowNeedCXR value=1 <% If objRS("AcknowNeedCXR") Then Response.Write "CHECKED"%> ID="Checkbox85">Tests Report
							<input type=checkbox name=txtAcknowNeedLabs value=1 <% If objRS("AcknowNeedLabs") Then Response.Write "CHECKED"%> ID="Checkbox86">Labs
							<input type=checkbox name=txtAcknowNeedPath value=1 <% If objRS("AcknowNeedPath") Then Response.Write "CHECKED"%> ID="Checkbox87">Pathology Report
							<br><a href="../reports/RefNotificationFax.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Fax</a>
							<input type=text name=txtFaxRefNotificationNote size=29 maxlength=250 value="<%=objRS("FaxRefNotificationNote")%>" ID="Text166"></td>
						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("RecordsDeliverDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtRecordsDeliverNA value=1 <% If objRS("RecordsDeliverNA") Then Response.Write "CHECKED"%> ID="Checkbox3">N/A
												<%End If%></td>
							<td  >Records Delivered to MD </td>
							<td ></td>
							<td  align="center"><input type=text name=txtRecordsDeliverDate size=9 maxlength=10 onBlur="validate_date(this,'Date')"  value="<%=objRS("RecordsDeliverDate")%>" ID="Text3"></td>
							<td ></td>
							<td>
							<%Set objRSMD =  Server.CreateObject("ADODB.Recordset")
							objRSMD.Open "Select * from Employees where Job='MD' Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name=cboRecordsDeliverID ID="Select1">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("RecordsDeliverID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")&", "& objRSMD("EmployFName")%></option>
							<%
							objRSMD.MoveNext
							Loop

							

							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtRecordsDeliverNote size=29 maxlength=250 value="<%=objRS("RecordsDeliverNote")%>" ID="Text4"></td>

						</tr>
						
						<tr>
							<td  align="center" ><%If Len(objRS("RecordsReviewDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtRecordsReviewNA value=1 <% If objRS("RecordsReviewNA") Then Response.Write "CHECKED"%> ID="Checkbox4">N/A
												<%End If%></td>
							<td  bgcolor="#dbdbdb"  >Records Reviewed by MD </td>
							<td ></td>
							<td  align="center"><input type=text name=txtRecordsReviewDate size=9 maxlength=10 onBlur="validate_date(this,'Date')"  value="<%=objRS("RecordsReviewDate")%>" ID="Text5"></td>
							<td ></td>
							<td>
							<%objRSMD.MoveFirst%>
							<select name=cboRecordsReviewID ID="Select2">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("RecordsReviewID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")&", "& objRSMD("EmployFName")%></option>
							<%
							objRSMD.MoveNext
							Loop

							'Close and dereference database objects
							objRSMD.Close
							Set objRSMD = Nothing

							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtRecordsReviewNote size=29 maxlength=250 value="<%=objRS("RecordsReviewNote")%>" ID="Text6"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("RegDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtRegNA value=1 <% If objRS("RegNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td  >Patient Registered in EPIC</td>
							<td ></td>
							<td align="center"><input type=text name=txtRegDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("RegDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboRegID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("RegID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><textarea rows=2 cols=30 name=txtRegNote><%=objRS("RegNote")%></textarea></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("eHealthDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txteHealthNA value=1 <% If objRS("eHealthNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td  bgcolor="#dbdbdb"  >Records requested from eHealth</td>
							<td ></td>
							<td align="center"><input type=text name=txteHealthDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("eHealthDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboeHealthID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("eHealthID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><textarea rows=2 cols=30 name=txteHealthNote><%=objRS("eHealthNote")%></textarea></td>

						</tr>
						
						<tr>
							<td  align="center" ><%If Len(objRS("AuthDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtAuthNA value=1 <% If objRS("AuthNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td  >Chart delivered to Fin. Counselor
							<br /> to verify before:
								<input type=text onBlur="validate_date(this,'Finance Date')" maxlength=10 name=txtVerifyInsByDate size=9 value=<%=objRS("VerifyInsByDate")%> >
						
							</td>
							<td ></td>
							<td align="center"><input type=text name=txtAuthDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("AuthDate")%>"></td>
							<td ></td>
							<td>
							<%Set objRSFC =  Server.CreateObject("ADODB.Recordset")
							objRSFC.Open "Select * from Employees where Title='Financial Counselor' or Title='Patient Revenue Manager' Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name=cboAuthID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSFC.EOF%>
							<option value="<%=objRSFC("EmployeeID")%>" <% If objRS("AuthID")=objRSFC("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSFC("EmployLName")&", "& objRSFC("EmployFName")%></option>
							<%
							objRSFC.MoveNext
							Loop
							
							'Close and dereference database objects
							objRSFC.Close
							Set objRSFC = Nothing%>
							</select></td>
							<td ></td>
							<td ><textarea rows=2 cols=30 name=txtAuthNote><%=objRS("AuthNote")%></textarea></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("AvailableDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtAvailableNA value=1 <% If objRS("AvailableNA") Then Response.Write "CHECKED"%> ID="Checkbox90">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb" >Letter to Patient to Respond in 7 days</td>
							<td ></td>
							<td  align="center"><input type=text name=txtAvailableDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("AvailableDate")%>" ID="Text168"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboAvailableID ID="Select64">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("AvailableID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop


							%>
							</select></td>

							<td ></td>
							<td >
							<a href="../reports/letter7days.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Patient Letter</a>
							<input type=text name=txtAvailableNote size=29 maxlength=250 value="<%=objRS("AvailableNote")%>" ID="Text169"></td>

						</tr>

						
						<tr>
							<td  align="center" ><%If Len(objRS("PatientNotSeenDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPatientNotSeenNA value=1 <% If objRS("PatientNotSeenNA") Then Response.Write "CHECKED"%> ID="Checkbox51">N/A
												<%End If%></td>
							<td  >Fax to provider to close referral</td>
							<td ></td>
							<td  align="center"><input type=text name=txtPatientNotSeenDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PatientNotSeenDate")%>" ID="Text13"></td>
							<td ></td>
							<td>
							<%objRSALl.MoveFirst%>
							<select name=cboPatientNotSeenID ID="Select31">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("PatientNotSeenID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop

							%>
							</select></td>
							<td ></td>
							<td >
							Reason:
							
							<input type=checkbox name=txtNotSeenUnreached value=1 <% If objRS("NotSeenUnreached") Then Response.Write "CHECKED"%> ID="Checkbox88">unreachable
							<input type=checkbox name=txtNotSeenDeclined value=1 <% If objRS("NotSeenDeclined") Then Response.Write "CHECKED"%> ID="Checkbox89">declined
							<input type=checkbox name=txtNotSeenInsurance value=1 <% If objRS("NotSeenInsurance") Then Response.Write "CHECKED"%> ID="Checkbox91">insurance
							<a href="../reports/AppointNotificationFax.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Fax</a>
							<a href="../reports/LetterCloseReferral.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Patient Letter</a>
							<input type=text name=txtPatientNotSeenNote size=29 maxlength=250 value="<%=objRS("PatientNotSeenNote")%>" ID="Text41"></td>

						</tr>
						
						<tr>
							<td  align="center" ><%If Len(objRS("PCCConsultDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPCCConsultNA value=1 <% If objRS("PCCConsultNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td  bgcolor="#dbdbdb"  >Records given to PCC</td>
							<td ></td>
							<td align="center"><input type=text name=txtPCCConsultDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PCCConsultDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboPCCConsultID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("PCCConsultID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><textarea rows=2 cols=30 name=txtPCCConsultNote><%=objRS("PCCConsultNote")%></textarea></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("OfferedDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtOfferedNA value=1 <% If objRS("OfferedNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td  >Offered appoint for <input type=text name=txtOfferedAppointDate size=8 value="<%=objRS("OfferedAppointDate")%>">
							</td>
							<td ></td>
							<td  align="center"><input type=text name=txtOfferedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("OfferedDate")%>"></td>
							<td ></td>
							<td>
							<%'Set objRSAll =  Server.CreateObject("ADODB.Recordset")
							'objRSAll.Open "Select * from Employees Order by EmployLName, EmployFName", Oconn, 1, 3
								objRSAll.MoveFirst%>
							<select name=cboOfferedID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("OfferedID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop


							%>
							</select></td>
							<td ></td>
							<td ><textarea rows=2 cols=30 name=txtOfferedNote><%=objRS("OfferedNote")%></textarea></td>

						</tr>
									
					
                        <tr>
							<td  align="center" ><%If Len(objRS("ClinicDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtClinicNA value=1 <% If objRS("ClinicNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td  bgcolor="#dbdbdb" >Clinic appoint for <input type=text name=txtClinicAppointDate size=8 value="<%=objRS("ClinicAppointDate")%>">
							from <input type=text name=txtClinicAppointStart size=5 value="<%=objRS("ClinicAppointStart")%>">am/pm
							until <input type=text name=txtClinicAppointEnd size=5 value="<%=objRS("ClinicAppointEnd")%>">am/pm

							with Dr.
							<%'Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							'objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
								objRS3.MoveFirst%>
							<select name=cboClinicSurgeonUPIN>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("ClinicSurgeonUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select>
							<br />with Tx Team <input type=checkbox name=txtTeamVisit value=1 <% If objRS("TeamVisit") Then Response.Write "CHECKED"%>>Yes</td>
							<td ></td>
							<td  align="center"><input type=text name=txtClinicDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ClinicDate")%>"></td>
							<td ></td>
							<td>
							<%'Set objRSAll =  Server.CreateObject("ADODB.Recordset")
							'objRSAll.Open "Select * from Employees Order by EmployLName, EmployFName", Oconn, 1, 3
								objRSAll.MoveFirst%>
							<select name=cboClinicID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("ClinicID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop


							%>
							</select></td>
							<td ></td>
							<td ><textarea rows=2 cols=30 name=txtClinicNote><%=objRS("ClinicNote")%></textarea></td>

						</tr>
						
						<tr>
							<td  align="center" ><%If Len(objRS("RescheduleDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtRescheduleNA value=1 <% If objRS("RescheduleNA") Then Response.Write "CHECKED"%> ID="Checkbox1">N/A
												<%End If%></td>
							<td  >Rescheduled/Not Seen Appoint. from <input type=text name=txtRescheduleFromDate size=8 onBlur="validate_date(this,'Date')" value="<%=objRS("RescheduleFromDate")%>"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtRescheduleDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("RescheduleDate")%>" ID="Text1"></td>
							<td ></td>
							<td>
							<%objRSALl.MoveFirst%>
							<select name=cboRescheduleID ID="Select3">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("RescheduleID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop

							%>
							</select></td>
							<td ></td>
							<td >
							Reason:
							
							<input type=checkbox name=txtPatientCancel value=1 <% If objRS("PatientCancel") Then Response.Write "CHECKED"%> ID="Checkbox2">Patient cancel
							<input type=checkbox name=txtMDCancel value=1 <% If objRS("MDCancel") Then Response.Write "CHECKED"%> ID="Checkbox6">MD cancel
							<br /><input type=checkbox name=txtLateCancel value=1 <% If objRS("LateCancel") Then Response.Write "CHECKED"%> ID="Checkbox5">Late patient cancel (>48hrs)
							<input type=checkbox name=txtNoShow value=1 <% If objRS("NoShow") Then Response.Write "CHECKED"%> ID="Checkbox7">No Show
							<input type=text name=txtRescheduleNote size=40 maxlength=250 value="<%=objRS("RescheduleNote")%>" ID="Text2"></td>

						</tr>
						
                        <tr>
							<td  align="center" ><%If Len(objRS("PatientLetterDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPatientLetterNA value=1 <% If objRS("PatientLetterNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td  bgcolor="#dbdbdb">Packet sent to patient</td>
							<td ></td>
							<td align="center"><input type=text name=txtPatientLetterDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PatientLetterDate")%>"></td>
							<td ></td>
							<td>
							<%'Set objRSAll =  Server.CreateObject("ADODB.Recordset")
							'objRSAll.Open "Select * from Employees Order by EmployLName, EmployFName", Oconn, 1, 3
								objRSAll.MoveFirst%>
							<select name=cboPatientLetterID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("PatientLetterID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop

							'Close and dereference database objects
							'objRSAll.Close
							'Set objRSAll = Nothing

							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtPatientLetterNote size=40 maxlength=250 value="<%=objRS("PatientLetterNote")%>"></td>

						</tr>
						
						
						<tr>
							<td  align="center" ><%If Len(objRS("MDsLetterDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtMDsLetterNA value=1 <% If objRS("MDsLetterNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td >Fax appt notification to referring MD</td>
							<td ></td>
							<td align="center"><input type=text name=txtMDsLetterDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("MDsLetterDate")%>"></td>
							<td ></td>
							<td>
							<%'Set objRSAll =  Server.CreateObject("ADODB.Recordset")
							'objRSAll.Open "Select * from Employees Order by EmployLName, EmployFName", Oconn, 1, 3
								objRSAll.MoveFirst%>
							<select name=cboMDsLetterID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("MDsLetterID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop

							
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtMDsLetterNote size=40 maxlength=250 value="<%=objRS("MDsLetterNote")%>"></td>

						</tr>
						
						<tr>
							<td  align="center" ><%If Len(objRS("TestsDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtTestsNA value=1 <% If objRS("TestsNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb">Start of workup testings</td>
							<td ></td>
							<td align="center"><input type=text name=txtTestsDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("TestsDate")%>"></td>
							<td ></td>
							<td>
							<%
								objRSAll.MoveFirst%>
							<select name=cboTestsID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("TestsID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop

							'Close and dereference database objects
							objRSAll.Close
							Set objRSAll = Nothing

							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtTestsNote size=40 maxlength=250 value="<%=objRS("TestsNote")%>"></td>

						</tr>
                       

					</table>
						<hr>
						<p>
						<b>If patient status is Deferred</b>
						<table>
						<tr><td>Deferred start date:</td>
						    <td><input type=text name=txtTestsDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("TestsDate")%>"></td>
						    <td>Initial Committee</td>
						    <td rowspan="2"><textarea rows=3 cols=30 name=txtRegNote></textarea></td>
						</tr>
						<tr><td>Deferred end date:</td>
						    
						    <td><input type=text name=txtTestsDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value=""></td>
						    <td align="right">Comment:</td>
						    
						</tr>
						
						</table>
						<u>Reason for:</u>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><input type=checkbox name=txtNephrologyOnly value=1 <% If objRS("NephrologyOnly") Then Response.Write "CHECKED"%> ></td>
						    <td align="left"><b>Team visit</td>
						    <td align="left">Comment:</td>
						    <td align="right">Resolved date:</td>
						    <td align="left"><input type=text name=txtTestsDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value=""></td>
						</tr>
						<tr><td></td>
						    <td></td>
						    <td colspan="3" ><textarea rows=2 cols=50 name=txtRegNote></textarea></td>
						</tr>
												
						<tr><td colspan="5"><hr /></td></tr>
						<tr><td><input type=checkbox name=txtNephrologyOnly value=1 <% If objRS("NephrologyOnly") Then Response.Write "CHECKED"%> ></td>
						    <td align="left"><b>Investigations</td>
						    <td align="left">Specify:</td>
						    <td align="right">Resolved date:</td>
						    <td align="left"><input type=text name=txtTestsDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value=""></td>
						</tr>
						<tr><td></td>
						    <td></td>
						    <td colspan="3" ><textarea rows=2 cols=50 name=txtRegNote></textarea></td>
						</tr>
						<tr><td colspan="5"><hr /></td></tr>
						<tr><td><input type=checkbox name=txtNephrologyOnly value=1 <% If objRS("NephrologyOnly") Then Response.Write "CHECKED"%> ></td>
						    <td align="left"><b>Social issues/compliance assessment</td>
						    <td align="left">Specify:</td>
						    <td align="right">Resolved date:</td>
						    <td align="left"><input type=text name=txtTestsDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value=""></td>
						</tr>
						<tr><td></td>
						    <td></td>
						    <td colspan="3" ><textarea rows=2 cols=50 name=txtRegNote></textarea></td>
						</tr>
						<tr><td colspan="5"><hr /></td></tr>
						<tr><td><input type=checkbox name=txtNephrologyOnly value=1 <% If objRS("NephrologyOnly") Then Response.Write "CHECKED"%> ></td>
						    <td align="left"><b>Financial issues</td>
						    <td align="left">Comment:</td>
						    <td align="right">Resolved date:</td>
						    <td align="left"><input type=text name=txtTestsDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value=""></td>
						</tr>
						<tr><td></td>
						    <td></td>
						    <td colspan="3" ><textarea rows=2 cols=50 name=txtRegNote></textarea></td>
						</tr>
						<tr><td colspan="5"><hr /></td></tr>
						<tr><td><input type=checkbox name=txtNephrologyOnly value=1 <% If objRS("NephrologyOnly") Then Response.Write "CHECKED"%> ></td>
						    <td align="left"><b>Nutritional/Weight loss</td>
						    <td align="left">Specify:</td>
						    <td align="right">Resolved date:</td>
						    <td align="left"><input type=text name=txtTestsDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value=""></td>
						</tr>
						<tr><td></td>
						    <td></td>
						    <td colspan="3" ><textarea rows=2 cols=50 name=txtRegNote></textarea></td>
						</tr>
						<tr><td colspan="5"><hr /></td></tr>
						<tr><td><input type=checkbox name=txtNephrologyOnly value=1 <% If objRS("NephrologyOnly") Then Response.Write "CHECKED"%> ></td>
						    <td align="left"><b>Smoking</td>
						    <td align="left">Specify:</td>
						    <td align="right">Resolved date:</td>
						    <td align="left"><input type=text name=txtTestsDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value=""></td>
						</tr>
						<tr><td></td>
						    <td></td>
						    <td colspan="3" ><textarea rows=2 cols=50 name=txtRegNote></textarea></td>
						</tr>
						<tr><td colspan="5"><hr /></td></tr>
						<tr><td><input type=checkbox name=txtNephrologyOnly value=1 <% If objRS("NephrologyOnly") Then Response.Write "CHECKED"%> ></td>
						    <td align="left"><b>Drug abuse</td>
						    <td align="left">Specify:</td>
						    <td align="right">Resolved date:</td>
						    <td align="left"><input type=text name=txtTestsDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value=""></td>
						</tr>
						<tr><td></td>
						    <td></td>
						    <td colspan="3" ><textarea rows=2 cols=50 name=txtRegNote></textarea></td>
						</tr>
						<tr><td colspan="5"><hr /></td></tr>
						<tr><td><input type=checkbox name=txtNephrologyOnly value=1 <% If objRS("NephrologyOnly") Then Response.Write "CHECKED"%> ></td>
						    <td align="left"><b>Other issues</td>
						    <td align="left">Specify:</td>
						    <td align="right">Resolved date:</td>
						    <td align="left"><input type=text name=txtTestsDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value=""></td>
						</tr>
						<tr><td></td>
						    <td></td>
						    <td colspan="3" ><textarea rows=2 cols=50 name=txtRegNote></textarea></td>
						</tr>
						</table>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td></form></td>
						</tr>
					</table>

				

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing


		End If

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

