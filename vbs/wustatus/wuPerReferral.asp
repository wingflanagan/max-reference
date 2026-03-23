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

' *******************************************************************************************************
' * Step1: Display the workup of a selected Liver Recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" and objRS2("Organ")="Liver" Then

				Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select ReferralID from WorkupL Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into WorkupL (ReferralID) Values (" &CStr(Request.QueryString("Referral")) & ")"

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

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qWorkupL"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

				If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1



					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Workup SET "

					'Add the value to the SQL string
					strSQL = strSQL & " WLastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ", DirectRef = '" &Cstr(Request.Form("txtRefDirected"))&"' "
					strSQL = strSQL & ", SurgeonUPIN = '" &Cstr(Request.Form("cboUPIN")) & "'"
					If Len(Request.Form("cboHepUPIN"))=0 Then
						strSQL = strSQL & ", HepUPIN = Null "
					Else strSQL = strSQL & ", HepUPIN = '" &Cstr(Request.Form("cboHepUPIN")) & "' "
					End If
					If objRS2("PatientType")="Hepatology" or Request.Form("txtHepatologyOnly")=1 Then
					strSQL = strSQL & ", HepatologyOnly = 1 "
					strSQL = strSQL & ", NephrologyOnly = 0 "
					Else
					strSQL = strSQL & ", HepatologyOnly = 0 "
					End If
					If Len(Request.Form("cboNurseID"))=0 Then
						strSQL = strSQL & ", NurseCoordID = Null"
					Else
						strSQL = strSQL & ", NurseCoordID = " &Cstr(Request.Form("cboNurseID")) & " "
					End If

					If Len(Request.Form("cboWUS"))=0 Then
						strSQL = strSQL & ", WUSpecialist = Null"
					Else
						strSQL = strSQL & ", WUSpecialist = " &Cstr(Request.Form("cboWUS")) & " "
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
					strSQL = "UPDATE WorkupL SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LLastChange = '"& Cstr(Date) & "' "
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
					If Len(Request.Form("txtAvailable3AppointDate"))=0 Then
						strSQL = strSQL & ", Available3AppointDate = Null"
					Else
					strSQL = strSQL & ", Available3AppointDate = '"& Cstr(Request.Form("txtAvailable3AppointDate")) & "'"
					End If

					If Len(Request.Form("cboAvailable3ID"))=0 Then
						strSQL = strSQL & ", Available3ID = Null"
					Else
					strSQL = strSQL & ", Available3ID = " &Cstr(Request.Form("cboAvailable3ID")) & " "
					End If
					strSQL = strSQL & ", Available3Note = '" &Cstr(newstr(Request.Form("txtAvailable3Note"))) & "' "


                    If Request.Form("txtPhoneConsult")=1 Then
					strSQL = strSQL & ", PhoneConsult = 1 "
					Else strSQL = strSQL & ", PhoneConsult = 0"
					End If

					If Request.Form("txtTypeApptNA")=1 Then
					strSQL = strSQL & ", TypeApptNA = 1 "
					Else strSQL = strSQL & ", TypeApptNA = 0"
					End If
					If Len(Request.Form("txtTypeApptDate"))=0 Then
						strSQL = strSQL & ", TypeApptDate = Null"
					Else
					strSQL = strSQL & ", TypeApptDate = '"& Cstr(Request.Form("txtTypeApptDate")) & "'"
					End If
					If Len(Request.Form("cboTypeApptID"))=0 Then
						strSQL = strSQL & ", TypeApptID = Null"
					Else
					strSQL = strSQL & ", TypeApptID = " &Cstr(Request.Form("cboTypeApptID")) & " "
					End If
					strSQL = strSQL & ", TypeApptNote = '" &Cstr(newstr(Request.Form("txtTypeApptNote"))) & "' "
					strSQL = strSQL & ", TypeApptWhenNote = '" &Cstr(newstr(Request.Form("txtTypeApptWhenNote"))) & "' "

					If Request.Form("txtClassNA")=1 Then
					strSQL = strSQL & ", ClassNA = 1 "
					Else strSQL = strSQL & ", ClassNA = 0 "
					End If
					If Len(Request.Form("txtClassDate"))=0 Then
						strSQL = strSQL & ", ClassDate = Null"
					Else
					strSQL = strSQL & ", ClassDate = '"& Cstr(Request.Form("txtClassDate")) & "'"
					End If

					If Len(Request.Form("cboClassID"))=0 Then
						strSQL = strSQL & ", ClassID = Null"
					Else
					strSQL = strSQL & ", ClassID = " &Cstr(Request.Form("cboClassID")) & " "
					End If
					strSQL = strSQL & ", ClassNote = '" &Cstr(newstr(Request.Form("txtClassNote"))) & "' "
					If Request.Form("txtClinicNA")=1 Then
					strSQL = strSQL & ", ClinicNA = 1"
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
					If Len(Request.Form("txtClinicTime"))=0 Then
						strSQL = strSQL & ", ClinicTime = Null"
					Else
					strSQL = strSQL & ", ClinicTime = '"& Cstr(Request.Form("txtClinicTime")) & "'"
					End If
					If Len(Request.Form("cboClinicID"))=0 Then
						strSQL = strSQL & ", ClinicID = Null"
					Else
					strSQL = strSQL & ", ClinicID = " &Cstr(Request.Form("cboClinicID")) & " "
					End If
					strSQL = strSQL & ", ClinicNote = '" &Cstr(newstr(Request.Form("txtClinicNote"))) & "' "
					If Request.Form("txtCadenceNA")=1 Then
					strSQL = strSQL & ", CadenceNA = 1 "
					Else strSQL = strSQL & ", CadenceNA = 0 "
					End If
					If Len(Request.Form("txtCadenceDate"))=0 Then
						strSQL = strSQL & ", CadenceDate = Null"
					Else
					strSQL = strSQL & ", CadenceDate = '"& Cstr(Request.Form("txtCadenceDate")) & "'"
					End If
					If Len(Request.Form("cboCadenceID"))=0 Then
						strSQL = strSQL & ", CadenceID = Null"
					Else
					strSQL = strSQL & ", CadenceID = " &Cstr(Request.Form("cboCadenceID")) & " "
					End If
					strSQL = strSQL & ", CadenceNote = '" &Cstr(newstr(Request.Form("txtCadenceNote"))) & "' "


                    If Request.Form("txtPayorsNA")=1 Then
					strSQL = strSQL & ", PayorsNA = 1"
					Else strSQL = strSQL & ", PayorsNA = 0 "
					End If
					If Len(Request.Form("txtPayorsDate"))=0 Then
						strSQL = strSQL & ", PayorsDate = Null"
					Else
					strSQL = strSQL & ", PayorsDate = '"& Cstr(Request.Form("txtPayorsDate")) & "'"
					End If
					If Len(Request.Form("cboPayorsID"))=0 Then
						strSQL = strSQL & ", PayorsID = Null"
					Else
					strSQL = strSQL & ", PayorsID = " &Cstr(Request.Form("cboPayorsID")) & " "
					End If
					strSQL = strSQL & ", PayorsNote = '" &Cstr(newstr(Request.Form("txtPayorsNote"))) & "' "


					If Request.Form("txtRecordsToFCNA")=1 Then
					strSQL = strSQL & ", RecordsToFCNA = 1"
					Else strSQL = strSQL & ", RecordsToFCNA = 0 "
					End If
					If Len(Request.Form("txtRecordsToFCDate"))=0 Then
						strSQL = strSQL & ", RecordsToFCDate = Null"
					Else
					strSQL = strSQL & ", RecordsToFCDate = '"& Cstr(Request.Form("txtRecordsToFCDate")) & "'"
					End If
					If Len(Request.Form("cboRecordsToFCID"))=0 Then
						strSQL = strSQL & ", RecordsToFCID = Null"
					Else
					strSQL = strSQL & ", RecordsToFCID = " &Cstr(Request.Form("cboRecordsToFCID")) & " "
					End If
					strSQL = strSQL & ", RecordsToFCNote = '" &Cstr(newstr(Request.Form("txtRecordsToFCNote"))) & "' "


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
					Else strSQL = strSQL & ", MDsLetterNA = 0 "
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


					If Request.Form("txtAcknowNeedDemo")=1 Then
					strSQL = strSQL & ", AcknowNeedDemo = 1 "
					Else strSQL = strSQL & ", AcknowNeedDemo = 0 "
					End If

					If Request.Form("txtAcknowNeedNone")=1 Then
					strSQL = strSQL & ", AcknowNeedNone = 1 "
					Else strSQL = strSQL & ", AcknowNeedNone = 0 "
					End If

					If Request.Form("txtAcknowNeedDx")=1 Then
					strSQL = strSQL & ", AcknowNeedDx = 1 "
					Else strSQL = strSQL & ", AcknowNeedDx = 0 "
					End If

					If Request.Form("txtAcknowNeedNotes")=1 Then
					strSQL = strSQL & ", AcknowNeedNotes = 1 "
					Else strSQL = strSQL & ", AcknowNeedNotes = 0 "
					End If

					If Request.Form("txtAcknowNeedLabs")=1 Then
					strSQL = strSQL & ", AcknowNeedLabs = 1 "
					Else strSQL = strSQL & ", AcknowNeedLabs = 0 "
					End If

					If Request.Form("txtAcknowNeedReports")=1 Then
					strSQL = strSQL & ", AcknowNeedReports = 1 "
					Else strSQL = strSQL & ", AcknowNeedReports = 0 "
					End If

					If Request.Form("txtAcknowNeedIns")=1 Then
					strSQL = strSQL & ", AcknowNeedIns = 1 "
					Else strSQL = strSQL & ", AcknowNeedIns = 0 "
					End If

					If Request.Form("txtAcknowNeedAlcohol")=1 Then
					strSQL = strSQL & ", AcknowNeedAlcohol = 1 "
					Else strSQL = strSQL & ", AcknowNeedAlcohol = 0 "
					End If

					If Request.Form("txtNotSeenIns")=1 Then
					strSQL = strSQL & ", NotSeenIns = 1 "
					Else strSQL = strSQL & ", NotSeenIns = 0 "
					End If

					If Request.Form("txtNotSeenDeclined")=1 Then
					strSQL = strSQL & ", NotSeenDeclined = 1 "
					Else strSQL = strSQL & ", NotSeenDeclined = 0 "
					End If

					If Request.Form("txtNotSeenUnreached")=1 Then
					strSQL = strSQL & ", NotSeenUnreached = 1 "
					Else strSQL = strSQL & ", NotSeenUnreached = 0 "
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

					objRS.requery


				End If




					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="30%"><form action="wuPerReferral.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
								<%If FullAccess then%>
								<input type=reset name=btnSubmit value="Save" >
								<Input Type="reset" Value="Reset" >
								<%End If%>
							</td>
							<td width="30%"><p>Organ: <font color="Red"><%=objRS("Organ")%></font>
							<br><font  color="orange" size=4><b><%if Left(objRS("PrimDx"),4)= "4400" or  Left(objRS("PrimDx"),4)="4401" or Left(objRS("PrimDx"),4)="4403" or Left(objRS("SecDx"),4)= "4400" or  Left(objRS("SecDx"),4)="4401" or Left(objRS("SecDx"),4)="4403" then response.Write "HCC"%></b></font></td>
							<td width="30%"><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" width="40%">Is Referral directed to specific attending?</td>
							<td width="28%"><input type=radio name=txtRefDirected value=Yes <% If objRS("DirectRef")="Yes" Then Response.Write "CHECKED"%> > Yes
							<input type=radio name=txtRefDirected  value=No <% If objRS("DirectRef")="No" Then Response.Write "CHECKED"%> > No</td>

							<td  bgcolor="#dbdbdb" width="10%">Attending: </td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
								%>
							<td width="22%"><select name=cboUPIN>
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("SurgeonUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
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
							<td bgcolor="#dbdbdb" >Hep Advocate</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
								%>
							<td width="22%"><select name=cboHepUPIN >
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("HepUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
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
							<td bgcolor="#dbdbdb">Tx Workup Specialist:</td>
							<%Set objRSSW =  Server.CreateObject("ADODB.Recordset")
							objRSSW.Open "Select * from Employees Where Job='WUSpecialist' Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td ><select name=cboWUS>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
											Do While Not objRSSW.EOF%>
											<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("WUSpecialist")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
											<%=objRSSW("EmployFName")&" "& objRSSW("EmployLName")%></option>
											<%
											objRSSW.MoveNext
											Loop

											'Close and dereference database objects
											objRSSW.Close
											Set objRSSW = Nothing

							%>
							</select></td>
							<td bgcolor="#dbdbdb">Social Work:</td>
							<%Set objRSSW =  Server.CreateObject("ADODB.Recordset")
							objRSSW.Open "Select * from Employees Where Job='SW' and Inactive=0 Order by EmployLName, EmployFName", Oconn, 1, 3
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
						</tr>
						<tr></tr>
						<tr>
								<td bgcolor="#dbdbdb">Insurance to be verified before:</td>
								<td ><input type=text onBlur="validate_date(this,'Finance Date')" maxlength=10 name=txtVerifyInsByDate size=10 value=<%=objRS("VerifyInsByDate")%> ></td>
							<td colspan="2" bgcolor="#dbdbdb" >Hepatology clinic only?
							<input type=checkbox name=txtHepatologyOnly value=1 <% If objRS("HepatologyOnly") Then Response.Write "CHECKED"%> ></td>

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
							<td  align="center" width="5%"><font face="Wingdings" size="+2">ü</font></td>

							<td  width="27%">Referral received via <Select name="txtVia" >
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
							<td width="12%" align="center"><%=objRS("ReferralDate")%></td>
							<td width="2%"></td>
							<td width="15%" align="center">
								<%Set objRSAll =  Server.CreateObject("ADODB.Recordset")
							objRSAll.Open "Select * from Employees where Job='PCC' Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name=cboEmployeeID>
							<option></option>
							<%
							'Loop through the recordset adding each employee to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("EmployeeID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop

							%>
							</select></td>
							<td width="2%"></td>
							<td width="35%" ><input size=29 maxlength=250  name=txtReason value="<%=objRS("ReferralReason")%>"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("FaxRefNotificationDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtFaxRefNotificationNA value=1 <% If objRS("FaxRefNotificationNA") Then Response.Write "CHECKED"%> ID="Checkbox14">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb" >Referral Conf Fax sent</td>
							<td ></td>
							<td  align="center"><input type=text name=txtFaxRefNotificationDate size=9 maxlength=10 onBlur="validate_date(this,'Date')"  value="<%=objRS("FaxRefNotificationDate")%>" ID="Text35"></td>
							<td ></td>
							<td>
							<%	objRSALl.MoveFirst%>
							<select name=cboFaxRefNotificationID ID="Select6">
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
							<input type=checkbox name=txtAcknowNeedNone value=1 <% If objRS("AcknowNeedNone") Then Response.Write "CHECKED"%> ID="Checkbox22">none
							<input type=checkbox name=txtAcknowNeedDemo value=1 <% If objRS("AcknowNeedDemo") Then Response.Write "CHECKED"%> ID="Checkbox15">patient demo
							<input type=checkbox name=txtAcknowNeedDx value=1 <% If objRS("AcknowNeedDx") Then Response.Write "CHECKED"%> ID="Checkbox17">consult reason
							<input type=checkbox name=txtAcknowNeedNotes value=1 <% If objRS("AcknowNeedNotes") Then Response.Write "CHECKED"%> ID="Checkbox18">progress notes
							<input type=checkbox name=txtAcknowNeedLabs value=1 <% If objRS("AcknowNeedLabs") Then Response.Write "CHECKED"%> ID="Checkbox19">lab studies
							<input type=checkbox name=txtAcknowNeedReports value=1 <% If objRS("AcknowNeedReports") Then Response.Write "CHECKED"%> ID="Checkbox20">radiology/pathology reports
							<input type=checkbox name=txtAcknowNeedIns value=1 <% If objRS("AcknowNeedIns") Then Response.Write "CHECKED"%> ID="Checkbox21">insurance info
							<input type=checkbox name=txtAcknowNeedAlcohol value=1 <% If objRS("AcknowNeedAlcohol") Then Response.Write "CHECKED"%> ID="Checkbox26">alcohol hx
							<br><a href="../reports/RefNotificationFax.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Fax</a>
							<input type=text name=txtFaxRefNotificationNote size=29 maxlength=250 value="<%=objRS("FaxRefNotificationNote")%>" ID="Text36"></td>
						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("RecordsDeliverDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtRecordsDeliverNA value=1 <% If objRS("RecordsDeliverNA") Then Response.Write "CHECKED"%> ID="Checkbox1">N/A
												<%End If%></td>
							<td >Records Delivered to MD </td>
							<td ></td>
							<td  align="center"><input type=text name=txtRecordsDeliverDate size=9 maxlength=10 onBlur="validate_date(this,'Date')"  value="<%=objRS("RecordsDeliverDate")%>" ></td>
							<td ></td>
							<td>
							<%Set objRSMD =  Server.CreateObject("ADODB.Recordset")
							objRSMD.Open "Select * from Employees where Job='MD' Order by EmployLName, EmployFName", Oconn, 1, 3
								objRSMD.MoveFirst%>
							<select name=cboRecordsDeliverID >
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
							<td ><input type=text name=txtRecordsDeliverNote size=29 maxlength=250 value="<%=objRS("RecordsDeliverNote")%>" ></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("RecordsReviewDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtRecordsReviewNA value=1 <% If objRS("RecordsReviewNA") Then Response.Write "CHECKED"%> ID="Checkbox2">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb" >Records Reviewed by MD </td>
							<td ></td>
							<td  align="center"><input type=text name=txtRecordsReviewDate size=9 maxlength=10 onBlur="validate_date(this,'Date')"  value="<%=objRS("RecordsReviewDate")%>" ID="Text1"></td>
							<td ></td>
							<td>
							<%'Set objRSMD =  Server.CreateObject("ADODB.Recordset")
							'objRSMD.Open "Select * from Employees where Job='MD' Order by EmployLName, EmployFName", Oconn, 1, 3
								objRSMD.MoveFirst%>
							<select name=cboRecordsReviewID >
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
							<td ><input type=text name=txtRecordsReviewNote size=29 maxlength=250 value="<%=objRS("RecordsReviewNote")%>" ID="Text2"></td>

						</tr>




					<tr>
							<td  align="center" ><%If Len(objRS("TypeApptDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtTypeApptNA value=1 <% If objRS("TypeApptNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td >Type of appointments needed</td>
							<td ></td>
							<td  align="center"><input type=text name=txtTypeApptDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("TypeApptDate")%>"></td>
							<td ></td>
							<td>
							<%	objRSAll.MoveFirst%>
							<select name=cboTypeApptID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("TypeApptID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop

							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing

							%>
							</select></td>
							<td ></td>
							<td ><Select name=txtTypeApptNote >
											<Option <% If objRS("TypeApptNote")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TypeApptNote")="Clinic appoint & workup" Then Response.Write "Selected"%>>Clinic appoint & workup
											<Option <% If objRS("TypeApptNote")="Workup only" Then Response.Write "Selected"%>>Workup only
											<Option <% If objRS("TypeApptNote")="New OLT" Then Response.Write "Selected"%>>New OLT
											<Option <% If objRS("TypeApptNote")="New OLT (MD only)" Then Response.Write "Selected"%>>New OLT (MD only)
											<Option <% If objRS("TypeApptNote")="Pre OLT" Then Response.Write "Selected"%>>Pre OLT
											<Option <% If objRS("TypeApptNote")="Post OLT" Then Response.Write "Selected"%>>Post OLT
											<Option <% If objRS("TypeApptNote")="New Hepatology" Then Response.Write "Selected"%>>New Hepatology
											<Option <% If objRS("TypeApptNote")="Return Hepatology" Then Response.Write "Selected"%>>Return Hepatology
											<Option <% If objRS("TypeApptNote")="Liver Tumor" Then Response.Write "Selected"%>>Liver Tumor
											<Option <% If objRS("TypeApptNote")="Social Work only" Then Response.Write "Selected"%>>Social Work only
											<Option <% If objRS("TypeApptNote")="Other" Then Response.Write "Selected"%>>Other
											</Select>
											<br>When <Select name=txtTypeApptWhenNote >
											<Option <% If objRS("TypeApptWhenNote")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TypeApptWhenNote")="Emergent" Then Response.Write "Selected"%>>Emergent
											<Option <% If objRS("TypeApptWhenNote")="Urgent" Then Response.Write "Selected"%>>Urgent
											<Option <% If objRS("TypeApptWhenNote")="Routine" Then Response.Write "Selected"%>>Routine
											</Select></td>

						</tr>
                        <tr>
							<td  align="center" ><%If Len(objRS("RecordsToFCDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtRecordsToFCNA value=1 <% If objRS("RecordsToFCNA") Then Response.Write "CHECKED"%> ID="Checkbox115">N/A
												<%End If%></td>
							<td  bgcolor="#dbdbdb">Records Delivered to FC</td>
							<td ></td>
							<td align="center"><input type=text name=txtRecordsToFCDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("RecordsToFCDate")%>" ID="Text93"></td>
							<td ></td>
							<td>
							<%Set objRSFC =  Server.CreateObject("ADODB.Recordset")
							objRSFC.Open "Select * from Employees where Title='Financial Counselor' or Title='Patient Revenue Manager' or Job='PCC' Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name=cboRecordsToFCID ID="Select83">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSFC.EOF%>
							<option value="<%=objRSFC("EmployeeID")%>" <% If objRS("RecordsToFCID")=objRSFC("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSFC("EmployLName")&", "& objRSFC("EmployFName")%></option>
							<%
							objRSFC.MoveNext
							Loop

							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtRecordsToFCNote size=29 maxlength=250 value="<%=objRS("RecordsToFCNote")%>" ID="Text103"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("PayorsDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPayorsNA value=1 <% If objRS("PayorsNA") Then Response.Write "CHECKED"%> ID="Checkbox29">N/A
												<%End If%></td>
							<td >Records Back from FC</td>
							<td ></td>
							<td align="center"><input type=text name=txtPayorsDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PayorsDate")%>" ID="Text87"></td>
							<td ></td>
							<td>
							<%Set objRSFC =  Server.CreateObject("ADODB.Recordset")
							objRSFC.Open "Select * from Employees where Title='Financial Counselor' or Title='Patient Revenue Manager' or Job='PCC'  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name=cboPayorsID ID="Select16">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSFC.EOF%>
							<option value="<%=objRSFC("EmployeeID")%>" <% If objRS("PayorsID")=objRSFC("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSFC("EmployLName")&", "& objRSFC("EmployFName")%></option>
							<%
							objRSFC.MoveNext
							Loop

							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtPayorsNote size=29 maxlength=250 value="<%=objRS("PayorsNote")%>" ID="Text88"></td>

						</tr>

						<tr>
							<td  align="center" ><%If Len(objRS("AvailableDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtAvailableNA value=1 <% If objRS("AvailableNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb" >1st Attempt to schedule for <input type=text name=txtAvailableAppointDate onBlur="validate_date(this,'Date')" size=8 value="<%=objRS("AvailableAppointDate")%>"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtAvailableDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("AvailableDate")%>"></td>
							<td ></td>
							<td>
							<%Set objRSPCC =  Server.CreateObject("ADODB.Recordset")
							objRSPCC.Open "Select * from Employees where Job='PCC' Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name=cboAvailableID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSPCC.EOF%>
							<option value="<%=objRSPCC("EmployeeID")%>" <% If objRS("AvailableID")=objRSPCC("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSPCC("EmployLName")&", "& objRSPCC("EmployFName")%></option>
							<%
							objRSPCC.MoveNext
							Loop

							'Close and dereference database objects
							'objRSPCC.Close
							'Set objRSPCC = Nothing

							%>
							</select></td>

							<td ></td>
							<td ><a href="../reports/letter1stAttempt.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview letter to patient</a>

							<input type=text name=txtAvailableNote size=29 maxlength=250 value="<%=objRS("AvailableNote")%>"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("Available2Date"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtAvailable2NA value=1 <% If objRS("Available2NA") Then Response.Write "CHECKED"%> ID="Checkbox39">N/A
												<%End If%></td>
							<td >2nd Attempt to schedule for <input type=text name=txtAvailable2AppointDate onBlur="validate_date(this,'Date')" size=8 value="<%=objRS("Available2AppointDate")%>" ID="Text104"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtAvailable2Date size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("Available2Date")%>" ID="Text110"></td>
							<td ></td>
							<td>
							<%objRSPCC.MoveFirst%>
							<select name=cboAvailable2ID ID="Select27">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSPCC.EOF%>
							<option value="<%=objRSPCC("EmployeeID")%>" <% If objRS("Available2ID")=objRSPCC("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSPCC("EmployLName")&", "& objRSPCC("EmployFName")%></option>
							<%
							objRSPCC.MoveNext
							Loop

							'Close and dereference database objects
							'objRSPCC.Close
							'Set objRSPCC = Nothing

							%>
							</select></td>

							<td ></td>

							<input type=text name=txtAvailable2Note size=29 maxlength=250 value="<%=objRS("Available2Note")%>" ID="Text113"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("Available3Date"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtAvailable3NA value=1 <% If objRS("Available3NA") Then Response.Write "CHECKED"%> ID="Checkbox48">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb">3rd Attempt to schedule for <input type=text name=txtAvailable3AppointDate onBlur="validate_date(this,'Date')" size=8 value="<%=objRS("Available3AppointDate")%>" ID="Text124"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtAvailable3Date size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("Available3Date")%>" ID="Text125"></td>
							<td ></td>
							<td>
							<%objRSPCC.MoveFirst%>
							<select name=cboAvailable3ID ID="Select39">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSPCC.EOF%>
							<option value="<%=objRSPCC("EmployeeID")%>" <% If objRS("Available3ID")=objRSPCC("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSPCC("EmployLName")&", "& objRSPCC("EmployFName")%></option>
							<%
							objRSPCC.MoveNext
							Loop

							'Close and dereference database objects
							objRSPCC.Close
							Set objRSPCC = Nothing

							%>
							</select></td>

							<td ></td>
							<td >

							<input type=text name=txtAvailable3Note size=29 maxlength=250 value="<%=objRS("Available3Note")%>" ID="Text132"></td>

						</tr>

						<tr>
							<td  align="center" ><%If Len(objRS("PatientNotSeenDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPatientNotSeenNA value=1 <% If objRS("PatientNotSeenNA") Then Response.Write "CHECKED"%> ID="Checkbox16">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb" >Close referral for new clinic appointment</td>
							<td ></td>
							<td  align="center"><input type=text name=txtPatientNotSeenDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PatientNotSeenDate")%>" ID="Text8"></td>
							<td ></td>
							<td>
							<%
								objRSALl.MoveFirst%>
							<select name=cboPatientNotSeenID ID="Select26">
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

							<input type=checkbox name=txtNotSeenUnreached value=1 <% If objRS("NotSeenUnreached") Then Response.Write "CHECKED"%> ID="Checkbox24">unreachable
							<input type=checkbox name=txtNotSeenDeclined value=1 <% If objRS("NotSeenDeclined") Then Response.Write "CHECKED"%> ID="Checkbox38">declined
							<input type=checkbox name=txtNotSeenIns value=1 <% If objRS("NotSeenIns") Then Response.Write "CHECKED"%> ID="Checkbox11">ins denied
							<br /><a href="../reports/LetterCloseReferral.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Patient Letter</a>
							<br /><a href="../reports/AppointNotificationFax.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview 90 days Fax to MD</a>
							<input type=text name=txtPatientNotSeenNote size=29 maxlength=250 value="<%=objRS("PatientNotSeenNote")%>" ID="Text11"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("ClinicDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtClinicNA value=1 <% If objRS("ClinicNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td >Clinic appoint. made for date<input type=text name=txtClinicAppointDate size=8 onBlur="validate_date(this,'Date')" value="<%=objRS("ClinicAppointDate")%>">
							<br>time <input type=text name=txtClinicTime size=8 value="<%=objRS("ClinicTimeTime")%>">
							<br><input type=checkbox name=txtPhoneConsult value=1 <% If objRS("PhoneConsult") Then Response.Write "CHECKED"%>>Phone consult
							</td>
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

							'Close and dereference database objects
							'objRSAll.Close
							'Set objRSALl = Nothing

							%>
							</select></td>
							<td ></td>
							<td ><a href="../reports/letterClassAppt.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview transplant letter</a>
							<br><a href="../reports/letterPhoneAppt.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview phone visit letter</a>

							<br><a href="listPtLabels.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Labels</a>

							<input type=text name=txtClinicNote size=29 maxlength=250 value="<%=objRS("ClinicNote")%>"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("MDsLetterDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtMDsLetterNA value=1 <% If objRS("MDsLetterNA") Then Response.Write "CHECKED"%> ID="Checkbox25">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb">Fax appoint. confirmation to MDs</td>
							<td ></td>
							<td align="center"><input type=text name=txtMDsLetterDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("MDsLetterDate")%>" ID="Text37"></td>
							<td ></td>
							<td>
							<%'Set objRSAll =  Server.CreateObject("ADODB.Recordset")
							'objRSAll.Open "Select * from Employees Order by EmployLName, EmployFName", Oconn, 1, 3
								objRSAll.MoveFirst%>
							<select name=cboMDsLetterID ID="Select12">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("MDsLetterID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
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

							<td ><a href="../reports/AppointConfirmationFax.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Fax to MD</a>

							<br><input type=text name=txtMDsLetterNote size=29 maxlength=250 value="<%=objRS("MDsLetterNote")%>" ></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("CadenceDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtCadenceNA value=1 <% If objRS("CadenceNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td  >Clinic appoints. entered into EPIC</td>
							<td ></td>
							<td align="center"><input type=text name=txtCadenceDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("CadenceDate")%>"></td>
							<td ></td>
							<td>
							<%'Set objRSAll =  Server.CreateObject("ADODB.Recordset")
							'objRSAll.Open "Select * from Employees Order by EmployLName, EmployFName", Oconn, 1, 3
								objRSAll.MoveFirst%>
							<select name=cboCadenceID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("CadenceID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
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
							<td ><input type=text name=txtCadenceNote size=29 maxlength=250 value="<%=objRS("CadenceNote")%>"></td>

						</tr>

						<tr>
							<td  align="center" ><%If Len(objRS("ClassDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtClassNA value=1 <% If objRS("ClassNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb">Workup appointments</td>
							<td ></td>
							<td align="center"><input type=text name=txtClassDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ClassDate")%>"></td>
							<td ></td>
							<td>
							<%'Set objRSAll =  Server.CreateObject("ADODB.Recordset")
							'objRSAll.Open "Select * from Employees Order by EmployLName, EmployFName", Oconn, 1, 3
								objRSAll.MoveFirst%>
							<select name=cboClassID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("ClassID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop

							'Close and dereference database objects
							'objRSAll.Close
							'Set objRSALl = Nothing

							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtClassNote size=29 maxlength=250 value="<%=objRS("ClassNote")%>"></td>

						</tr>



						<tr>
							<td  align="center" ><%If Len(objRS("PatientLetterDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPatientLetterNA value=1 <% If objRS("PatientLetterNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td>Sent letter/package to patient</td>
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
							<td ><input type=text name=txtPatientLetterNote size=29 maxlength=250 value="<%=objRS("PatientLetterNote")%>"></td>

						</tr>


					</table>
						<hr>
					<%If FullAccess then%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><input type=reset name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset"></form></td>
						</tr>
					</table>
					<%End If%>


				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

' *******************************************************************************************************
' * Step2: Display the workup of a selected Intestine Recipient from scroll bar
' *******************************************************************************************************
			elseIf not objRS2("PatientType")="Donor" and objRS2("Organ")="Intestine" Then

				Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select ReferralID from max_adm.WorkupI Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into max_adm.WorkupI (ReferralID) Values (" &CStr(Request.QueryString("Referral")) & ")"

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

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qWorkupI"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

				If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1



					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Workup SET "

					'Add the value to the SQL string
					strSQL = strSQL & " WLastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ", DirectRef = '" &Cstr(Request.Form("txtRefDirected"))&"' "
					strSQL = strSQL & ", SurgeonUPIN = '" &Cstr(Request.Form("cboUPIN")) & "'"

					If Len(Request.Form("cboNurseID"))=0 Then
						strSQL = strSQL & ", NurseCoordID = Null"
					Else
						strSQL = strSQL & ", NurseCoordID = " &Cstr(Request.Form("cboNurseID")) & " "
					End If
					If Len(Request.Form("txtVerifyInsByDate"))=0 Then
						strSQL = strSQL & ", VerifyInsByDate = Null"
					Else strSQL = strSQL & ", VerifyInsByDate = '" &Cstr(Request.Form("txtVerifyInsByDate")) & "' "
					End If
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
					strSQL = "UPDATE max_adm.WorkupI SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LLastChange = '"& Cstr(Date) & "' "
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

                    If Request.Form("txtRecordsToFCNA")=1 Then
					strSQL = strSQL & ", RecordsToFCNA = 1"
					Else strSQL = strSQL & ", RecordsToFCNA = 0 "
					End If
					If Len(Request.Form("txtRecordsToFCDate"))=0 Then
						strSQL = strSQL & ", RecordsToFCDate = Null"
					Else
					strSQL = strSQL & ", RecordsToFCDate = '"& Cstr(Request.Form("txtRecordsToFCDate")) & "'"
					End If
					If Len(Request.Form("cboRecordsToFCID"))=0 Then
						strSQL = strSQL & ", RecordsToFCID = Null"
					Else
					strSQL = strSQL & ", RecordsToFCID = " &Cstr(Request.Form("cboRecordsToFCID")) & " "
					End If
					strSQL = strSQL & ", RecordsToFCNote = '" &Cstr(newstr(Request.Form("txtRecordsToFCNote"))) & "' "


					If Request.Form("txtTypeApptNA")=1 Then
					strSQL = strSQL & ", TypeApptNA = 1 "
					Else strSQL = strSQL & ", TypeApptNA = 0"
					End If
					If Len(Request.Form("txtTypeApptDate"))=0 Then
						strSQL = strSQL & ", TypeApptDate = Null"
					Else
					strSQL = strSQL & ", TypeApptDate = '"& Cstr(Request.Form("txtTypeApptDate")) & "'"
					End If
					If Len(Request.Form("cboTypeApptID"))=0 Then
						strSQL = strSQL & ", TypeApptID = Null"
					Else
					strSQL = strSQL & ", TypeApptID = " &Cstr(Request.Form("cboTypeApptID")) & " "
					End If

					If Request.Form("txtClassNA")=1 Then
					strSQL = strSQL & ", ClassNA = 1 "
					Else strSQL = strSQL & ", ClassNA = 0 "
					End If
					If Len(Request.Form("txtClassDate"))=0 Then
						strSQL = strSQL & ", ClassDate = Null"
					Else
					strSQL = strSQL & ", ClassDate = '"& Cstr(Request.Form("txtClassDate")) & "'"
					End If

					If Len(Request.Form("cboClassID"))=0 Then
						strSQL = strSQL & ", ClassID = Null"
					Else
					strSQL = strSQL & ", ClassID = " &Cstr(Request.Form("cboClassID")) & " "
					End If
					strSQL = strSQL & ", ClassNote = '" &Cstr(newstr(Request.Form("txtClassNote"))) & "' "




					If Request.Form("txtClinicNA")=1 Then
					strSQL = strSQL & ", ClinicNA = 1"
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
					If Len(Request.Form("txtClinicTime"))=0 Then
						strSQL = strSQL & ", ClinicTime = Null"
					Else
					strSQL = strSQL & ", ClinicTime = '"& Cstr(Request.Form("txtClinicTime")) & "'"
					End If
					If Len(Request.Form("cboClinicID"))=0 Then
						strSQL = strSQL & ", ClinicID = Null"
					Else
					strSQL = strSQL & ", ClinicID = " &Cstr(Request.Form("cboClinicID")) & " "
					End If
					strSQL = strSQL & ", ClinicNote = '" &Cstr(newstr(Request.Form("txtClinicNote"))) & "' "
					If Request.Form("txtCadenceNA")=1 Then
					strSQL = strSQL & ", CadenceNA = 1 "
					Else strSQL = strSQL & ", CadenceNA = 0 "
					End If
					If Len(Request.Form("txtCadenceDate"))=0 Then
						strSQL = strSQL & ", CadenceDate = Null"
					Else
					strSQL = strSQL & ", CadenceDate = '"& Cstr(Request.Form("txtCadenceDate")) & "'"
					End If
					If Len(Request.Form("cboCadenceID"))=0 Then
						strSQL = strSQL & ", CadenceID = Null"
					Else
					strSQL = strSQL & ", CadenceID = " &Cstr(Request.Form("cboCadenceID")) & " "
					End If
					strSQL = strSQL & ", CadenceNote = '" &Cstr(newstr(Request.Form("txtCadenceNote"))) & "' "



					If Request.Form("txtPayorsNA")=1 Then
					strSQL = strSQL & ", PayorsNA = 1"
					Else strSQL = strSQL & ", PayorsNA = 0 "
					End If
					If Len(Request.Form("txtPayorsDate"))=0 Then
						strSQL = strSQL & ", PayorsDate = Null"
					Else
					strSQL = strSQL & ", PayorsDate = '"& Cstr(Request.Form("txtPayorsDate")) & "'"
					End If
					If Len(Request.Form("cboPayorsID"))=0 Then
						strSQL = strSQL & ", PayorsID = Null"
					Else
					strSQL = strSQL & ", PayorsID = " &Cstr(Request.Form("cboPayorsID")) & " "
					End If
					strSQL = strSQL & ", PayorsNote = '" &Cstr(newstr(Request.Form("txtPayorsNote"))) & "' "



					If Request.Form("txtMDsLetterNA")=1 Then
					strSQL = strSQL & ", MDsLetterNA = 1 "
					Else strSQL = strSQL & ", MDsLetterNA = 0 "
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


					If Request.Form("txtAcknowNeedDemo")=1 Then
					strSQL = strSQL & ", AcknowNeedDemo = 1 "
					Else strSQL = strSQL & ", AcknowNeedDemo = 0 "
					End If

					If Request.Form("txtAcknowNeedNone")=1 Then
					strSQL = strSQL & ", AcknowNeedNone = 1 "
					Else strSQL = strSQL & ", AcknowNeedNone = 0 "
					End If

					If Request.Form("txtAcknowNeedDx")=1 Then
					strSQL = strSQL & ", AcknowNeedDx = 1 "
					Else strSQL = strSQL & ", AcknowNeedDx = 0 "
					End If

					If Request.Form("txtAcknowNeedNotes")=1 Then
					strSQL = strSQL & ", AcknowNeedNotes = 1 "
					Else strSQL = strSQL & ", AcknowNeedNotes = 0 "
					End If

					If Request.Form("txtAcknowNeedLabs")=1 Then
					strSQL = strSQL & ", AcknowNeedLabs = 1 "
					Else strSQL = strSQL & ", AcknowNeedLabs = 0 "
					End If

					If Request.Form("txtAcknowNeedReports")=1 Then
					strSQL = strSQL & ", AcknowNeedReports = 1 "
					Else strSQL = strSQL & ", AcknowNeedReports = 0 "
					End If

					If Request.Form("txtAcknowNeedIns")=1 Then
					strSQL = strSQL & ", AcknowNeedIns = 1 "
					Else strSQL = strSQL & ", AcknowNeedIns = 0 "
					End If

					If Request.Form("txtAcknowNeedAlcohol")=1 Then
					strSQL = strSQL & ", AcknowNeedAlcohol = 1 "
					Else strSQL = strSQL & ", AcknowNeedAlcohol = 0 "
					End If

					If Request.Form("txtNotSeenIns")=1 Then
					strSQL = strSQL & ", NotSeenIns = 1 "
					Else strSQL = strSQL & ", NotSeenIns = 0 "
					End If

					If Request.Form("txtNotSeenDeclined")=1 Then
					strSQL = strSQL & ", NotSeenDeclined = 1 "
					Else strSQL = strSQL & ", NotSeenDeclined = 0 "
					End If

					If Request.Form("txtNotSeenUnreached")=1 Then
					strSQL = strSQL & ", NotSeenUnreached = 1 "
					Else strSQL = strSQL & ", NotSeenUnreached = 0 "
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

					objRS.requery




				End If




					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
						<tr>
							<td width="30%"><form action="wuPerReferral.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
									<input type="hidden" name="Action" value="Update" ID="Hidden2">
								<%If FullAccess then%>
								<input type=reset name=btnSubmit value="Save" ID="Submit7">
								<Input Type="reset" Value="Reset" ID="Reset4" NAME="Reset4">
								<%End If%>
							</td>
							<td width="30%"><p>Organ: <font color="Red"><%=objRS("Organ")%></font>
							<br><font  color="orange" size=4><b><%if Left(objRS("PrimDx"),4)= "4400" or  Left(objRS("PrimDx"),4)="4401" or Left(objRS("PrimDx"),4)="4403" or Left(objRS("SecDx"),4)= "4400" or  Left(objRS("SecDx"),4)="4401" or Left(objRS("SecDx"),4)="4403" then response.Write "HCC"%></b></font></td>
							<td width="30%"><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table11">
						<tr>
							<td bgcolor="#dbdbdb" width="40%">Is Referral directed to specific attending?</td>
							<td width="28%"><input type=radio name=txtRefDirected value=Yes <% If objRS("DirectRef")="Yes" Then Response.Write "CHECKED"%> ID="Radio5"> Yes
							<input type=radio name=txtRefDirected  value=No <% If objRS("DirectRef")="No" Then Response.Write "CHECKED"%> ID="Radio6"> No</td>

							<td  bgcolor="#dbdbdb" width="10%">Attending: </td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
								%>
							<td width="22%"><select name=cboUPIN ID="Select32">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("SurgeonUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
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
								<td bgcolor="#dbdbdb">Nurse assigned to patient:</td>
							<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees Where Job='Nurse' and Inactive=0 Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td ><select name=cboNurseID ID="Select38">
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
							<td ></td>
							<td></td>
						</tr>

						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Social Worker assigned to patient:</td>
							<%Set objRSSW =  Server.CreateObject("ADODB.Recordset")
							objRSSW.Open "Select * from Employees Where Job='SW' and Inactive=0 Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td ><select name=cboSW ID="Select40">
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
							<td ></td>
							<td ></td>
						</tr>
						<tr></tr>
						<tr>
								<td bgcolor="#dbdbdb">Insurance to be verified before:</td>
								<td ><input type=text onBlur="validate_date(this,'Finance Date')" maxlength=10 name=txtVerifyInsByDate size=10 value="<%=objRS("VerifyInsByDate")%>" ID="Text114"></td>
							<td></td>

						</tr>
					</table>
					<hr>
					<table  border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table12">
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
							<td  align="center" width="5%"><font face="Wingdings" size="+2">ü</font></td>

							<td  width="27%">Referral received via <Select name="txtVia" ID="Select41">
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
							<td width="12%" align="center"><%=objRS("ReferralDate")%></td>
							<td width="2%"></td>
							<td width="15%" align="center">
								<%Set objRSAll =  Server.CreateObject("ADODB.Recordset")
							objRSAll.Open "Select * from Employees Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name=cboEmployeeID ID="Select42">
							<option></option>
							<%
							'Loop through the recordset adding each employee to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("EmployeeID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop

							%>
							</select></td>
							<td width="2%"></td>
							<td width="35%" ><input size=29 maxlength=250  name=txtReason value="<%=objRS("ReferralReason")%>" ID="Text115"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("FaxRefNotificationDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtFaxRefNotificationNA value=1 <% If objRS("FaxRefNotificationNA") Then Response.Write "CHECKED"%> ID="Checkbox52">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb" >Referral Conf Fax sent</td>
							<td ></td>
							<td  align="center"><input type=text name=txtFaxRefNotificationDate size=9 maxlength=10 onBlur="validate_date(this,'Date')"  value="<%=objRS("FaxRefNotificationDate")%>" ID="Text116"></td>
							<td ></td>
							<td>
							<%	objRSALl.MoveFirst%>
							<select name=cboFaxRefNotificationID ID="Select49">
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
							<input type=checkbox name=txtAcknowNeedNone value=1 <% If objRS("AcknowNeedNone") Then Response.Write "CHECKED"%> ID="Checkbox53">none
							<input type=checkbox name=txtAcknowNeedDemo value=1 <% If objRS("AcknowNeedDemo") Then Response.Write "CHECKED"%> ID="Checkbox62">patient demo
							<input type=checkbox name=txtAcknowNeedDx value=1 <% If objRS("AcknowNeedDx") Then Response.Write "CHECKED"%> ID="Checkbox63">consult reason
							<input type=checkbox name=txtAcknowNeedNotes value=1 <% If objRS("AcknowNeedNotes") Then Response.Write "CHECKED"%> ID="Checkbox64">progress notes
							<input type=checkbox name=txtAcknowNeedLabs value=1 <% If objRS("AcknowNeedLabs") Then Response.Write "CHECKED"%> ID="Checkbox65">lab studies
							<input type=checkbox name=txtAcknowNeedReports value=1 <% If objRS("AcknowNeedReports") Then Response.Write "CHECKED"%> ID="Checkbox66">radiology/pathology reports
							<input type=checkbox name=txtAcknowNeedIns value=1 <% If objRS("AcknowNeedIns") Then Response.Write "CHECKED"%> ID="Checkbox67">insurance info
							<input type=checkbox name=txtAcknowNeedAlcohol value=1 <% If objRS("AcknowNeedAlcohol") Then Response.Write "CHECKED"%> ID="Checkbox68">alcohol hx
							<br><a href="../reports/RefNotificationFax.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Fax</a>
							<input type=text name=txtFaxRefNotificationNote size=29 maxlength=250 value="<%=objRS("FaxRefNotificationNote")%>" ID="Text117"></td>
						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("RecordsDeliverDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtRecordsDeliverNA value=1 <% If objRS("RecordsDeliverNA") Then Response.Write "CHECKED"%> ID="Checkbox69">N/A
												<%End If%></td>
							<td >Records Delivered to MD </td>
							<td ></td>
							<td  align="center"><input type=text name=txtRecordsDeliverDate size=9 maxlength=10 onBlur="validate_date(this,'Date')"  value="<%=objRS("RecordsDeliverDate")%>" ID="Text134"></td>
							<td ></td>
							<td>
							<%Set objRSMD =  Server.CreateObject("ADODB.Recordset")
							objRSMD.Open "Select * from Employees where Job='MD' Order by EmployLName, EmployFName", Oconn, 1, 3
								objRSMD.MoveFirst%>
							<select name=cboRecordsDeliverID ID="Select50">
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
							<td ><input type=text name=txtRecordsDeliverNote size=29 maxlength=250 value="<%=objRS("RecordsDeliverNote")%>" ID="Text135"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("RecordsReviewDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtRecordsReviewNA value=1 <% If objRS("RecordsReviewNA") Then Response.Write "CHECKED"%> ID="Checkbox70">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb" >Records Reviewed by MD </td>
							<td ></td>
							<td  align="center"><input type=text name=txtRecordsReviewDate size=9 maxlength=10 onBlur="validate_date(this,'Date')"  value="<%=objRS("RecordsReviewDate")%>" ID="Text136"></td>
							<td ></td>
							<td>
							<%'Set objRSMD =  Server.CreateObject("ADODB.Recordset")
							'objRSMD.Open "Select * from Employees where Job='MD' Order by EmployLName, EmployFName", Oconn, 1, 3
								objRSMD.MoveFirst%>
							<select name=cboRecordsReviewID ID="Select51">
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
							<td ><input type=text name=txtRecordsReviewNote size=29 maxlength=250 value="<%=objRS("RecordsReviewNote")%>" ID="Text137"></td>

						</tr>




					<tr>
							<td  align="center" ><%If Len(objRS("TypeApptDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtTypeApptNA value=1 <% If objRS("TypeApptNA") Then Response.Write "CHECKED"%> ID="Checkbox71">N/A
												<%End If%></td>
							<td >Type of appointments needed</td>
							<td ></td>
							<td  align="center"><input type=text name=txtTypeApptDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("TypeApptDate")%>" ID="Text138"></td>
							<td ></td>
							<td>
							<%	objRSAll.MoveFirst%>
							<select name=cboTypeApptID ID="Select52">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("TypeApptID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop

							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing

							%>
							</select></td>
							<td ></td>
							<td ></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("RecordsToFCDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtRecordsToFCNA value=1 <% If objRS("RecordsToFCNA") Then Response.Write "CHECKED"%> ID="Checkbox116">N/A
												<%End If%></td>
							<td  bgcolor="#dbdbdb">Records Delivered to FC</td>
							<td ></td>
							<td align="center"><input type=text name=txtRecordsToFCDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("RecordsToFCDate")%>" ID="Text184"></td>
							<td ></td>
							<td>
							<%Set objRSFC =  Server.CreateObject("ADODB.Recordset")
							objRSFC.Open "Select * from Employees where Title='Financial Counselor' or Title='Patient Revenue Manager' Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name=cboRecordsToFCID ID="Select84">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSFC.EOF%>
							<option value="<%=objRSFC("EmployeeID")%>" <% If objRS("RecordsToFCID")=objRSFC("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSFC("EmployLName")&", "& objRSFC("EmployFName")%></option>
							<%
							objRSFC.MoveNext
							Loop

							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtRecordsToFCNote size=29 maxlength=250 value="<%=objRS("RecordsToFCNote")%>" ID="Text185"></td>

						</tr>

						<tr>
							<td  align="center" ><%If Len(objRS("PayorsDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPayorsNA value=1 <% If objRS("PayorsNA") Then Response.Write "CHECKED"%> ID="Checkbox72">N/A
												<%End If%></td>
							<td  >Records Back from FC</td>
							<td ></td>
							<td align="center"><input type=text name=txtPayorsDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PayorsDate")%>" ID="Text139"></td>
							<td ></td>
							<td>
							<%Set objRSFC =  Server.CreateObject("ADODB.Recordset")
							objRSFC.Open "Select * from Employees where Title='Financial Counselor' or Title='Patient Revenue Manager' Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name=cboPayorsID ID="Select55">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSFC.EOF%>
							<option value="<%=objRSFC("EmployeeID")%>" <% If objRS("PayorsID")=objRSFC("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSFC("EmployLName")&", "& objRSFC("EmployFName")%></option>
							<%
							objRSFC.MoveNext
							Loop

							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtPayorsNote size=29 maxlength=250 value="<%=objRS("PayorsNote")%>" ID="Text140"></td>

						</tr>

						<tr>
							<td  align="center" ><%If Len(objRS("AvailableDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtAvailableNA value=1 <% If objRS("AvailableNA") Then Response.Write "CHECKED"%> ID="Checkbox74">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb" >1st Attempt to schedule for <input type=text name=txtAvailableAppointDate onBlur="validate_date(this,'Date')" size=8 value="<%=objRS("AvailableAppointDate")%>" ID="Text143"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtAvailableDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("AvailableDate")%>" ID="Text144"></td>
							<td ></td>
							<td>
							<%Set objRSPCC =  Server.CreateObject("ADODB.Recordset")
							objRSPCC.Open "Select * from Employees where Job='PCC' Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name=cboAvailableID ID="Select57">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSPCC.EOF%>
							<option value="<%=objRSPCC("EmployeeID")%>" <% If objRS("AvailableID")=objRSPCC("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSPCC("EmployLName")&", "& objRSPCC("EmployFName")%></option>
							<%
							objRSPCC.MoveNext
							Loop

							'Close and dereference database objects
							'objRSPCC.Close
							'Set objRSPCC = Nothing

							%>
							</select></td>

							<td ></td>
							<td ><a href="../reports/letter1stAttempt.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview letter to patient</a>

							<input type=text name=txtAvailableNote size=29 maxlength=250 value="<%=objRS("AvailableNote")%>" ID="Text145"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("Available2Date"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtAvailable2NA value=1 <% If objRS("Available2NA") Then Response.Write "CHECKED"%> ID="Checkbox75">N/A
												<%End If%></td>
							<td >2nd Attempt to schedule for <input type=text name=txtAvailable2AppointDate onBlur="validate_date(this,'Date')" size=8 value="<%=objRS("Available2AppointDate")%>" ID="Text146"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtAvailable2Date size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("Available2Date")%>" ID="Text147"></td>
							<td ></td>
							<td>
							<%objRSPCC.MoveFirst%>
							<select name=cboAvailable2ID ID="Select58">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSPCC.EOF%>
							<option value="<%=objRSPCC("EmployeeID")%>" <% If objRS("Available2ID")=objRSPCC("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSPCC("EmployLName")&", "& objRSPCC("EmployFName")%></option>
							<%
							objRSPCC.MoveNext
							Loop

							'Close and dereference database objects
							objRSPCC.Close
							Set objRSPCC = Nothing

							%>
							</select></td>

							<td ></td>
							<td >
							<input type=text name=txtAvailable2Note size=29 maxlength=250 value="<%=objRS("Available2Note")%>" ID="Text148"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("PatientNotSeenDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPatientNotSeenNA value=1 <% If objRS("PatientNotSeenNA") Then Response.Write "CHECKED"%> ID="Checkbox76">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb" >Patient Not Seen for new clinic appointment</td>
							<td ></td>
							<td  align="center"><input type=text name=txtPatientNotSeenDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PatientNotSeenDate")%>" ID="Text149"></td>
							<td ></td>
							<td>
							<%
								objRSALl.MoveFirst%>
							<select name=cboPatientNotSeenID ID="Select59">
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

							<input type=checkbox name=txtNotSeenUnreached value=1 <% If objRS("NotSeenUnreached") Then Response.Write "CHECKED"%> ID="Checkbox77">unreachable
							<input type=checkbox name=txtNotSeenDeclined value=1 <% If objRS("NotSeenDeclined") Then Response.Write "CHECKED"%> ID="Checkbox78">declined
							<a href="../reports/AppointNotificationFax.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Fax</a>
							<input type=text name=txtPatientNotSeenNote size=29 maxlength=250 value="<%=objRS("PatientNotSeenNote")%>" ID="Text150"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("ClinicDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtClinicNA value=1 <% If objRS("ClinicNA") Then Response.Write "CHECKED"%> ID="Checkbox79">N/A
												<%End If%></td>
							<td >Clinic appoint. made for date<input type=text name=txtClinicAppointDate size=8 onBlur="validate_date(this,'Date')" value="<%=objRS("ClinicAppointDate")%>" ID="Text151">
							<br>time <input type=text name=txtClinicTime size=8 value="<%=objRS("ClinicTimeTime")%>" ID="Text152"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtClinicDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ClinicDate")%>" ID="Text153"></td>
							<td ></td>
							<td>
							<%'Set objRSAll =  Server.CreateObject("ADODB.Recordset")
							'objRSAll.Open "Select * from Employees Order by EmployLName, EmployFName", Oconn, 1, 3
								objRSAll.MoveFirst%>
							<select name=cboClinicID ID="Select60">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("ClinicID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop

							'Close and dereference database objects
							'objRSAll.Close
							'Set objRSALl = Nothing

							%>
							</select></td>
							<td ></td>
							<td ><a href="../reports/letterClassAppt.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview transplant letter</a>
							<br><br><a href="listPtLabels.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Labels</a>

							<input type=text name=txtClinicNote size=29 maxlength=250 value="<%=objRS("ClinicNote")%>" ID="Text154"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("MDsLetterDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtMDsLetterNA value=1 <% If objRS("MDsLetterNA") Then Response.Write "CHECKED"%> ID="Checkbox80">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb">Fax appoint. confirmation to MDs</td>
							<td ></td>
							<td align="center"><input type=text name=txtMDsLetterDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("MDsLetterDate")%>" ID="Text155"></td>
							<td ></td>
							<td>
							<%'Set objRSAll =  Server.CreateObject("ADODB.Recordset")
							'objRSAll.Open "Select * from Employees Order by EmployLName, EmployFName", Oconn, 1, 3
								objRSAll.MoveFirst%>
							<select name=cboMDsLetterID ID="Select61">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("MDsLetterID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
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

							<td ><a href="../reports/AppointConfirmationFax.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Fax to MD</a>

							<br><input type=text name=txtMDsLetterNote size=29 maxlength=250 value="<%=objRS("MDsLetterNote")%>" ID="Text156"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("CadenceDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtCadenceNA value=1 <% If objRS("CadenceNA") Then Response.Write "CHECKED"%> ID="Checkbox81">N/A
												<%End If%></td>
							<td  >Clinic appoints. entered into EPIC</td>
							<td ></td>
							<td align="center"><input type=text name=txtCadenceDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("CadenceDate")%>" ID="Text157"></td>
							<td ></td>
							<td>
							<%'Set objRSAll =  Server.CreateObject("ADODB.Recordset")
							'objRSAll.Open "Select * from Employees Order by EmployLName, EmployFName", Oconn, 1, 3
								objRSAll.MoveFirst%>
							<select name=cboCadenceID ID="Select62">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("CadenceID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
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
							<td ><input type=text name=txtCadenceNote size=29 maxlength=250 value="<%=objRS("CadenceNote")%>" ID="Text158"></td>

						</tr>

						<tr>
							<td  align="center" ><%If Len(objRS("ClassDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtClassNA value=1 <% If objRS("ClassNA") Then Response.Write "CHECKED"%> ID="Checkbox82">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb">Workup appointments</td>
							<td ></td>
							<td align="center"><input type=text name=txtClassDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ClassDate")%>" ID="Text159"></td>
							<td ></td>
							<td>
							<%'Set objRSAll =  Server.CreateObject("ADODB.Recordset")
							'objRSAll.Open "Select * from Employees Order by EmployLName, EmployFName", Oconn, 1, 3
								objRSAll.MoveFirst%>
							<select name=cboClassID ID="Select63">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("ClassID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop

							'Close and dereference database objects
							objRSAll.Close
							Set objRSALl = Nothing

							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtClassNote size=29 maxlength=250 value="<%=objRS("ClassNote")%>" ID="Text160"></td>

						</tr>



					</table>
						<hr>
					<%If FullAccess then%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table14">
						<tr>
							<td><input type=reset name=btnSubmit value="Save" ID="Submit9">
								<Input Type="reset" Value="Reset" ID="Reset5" NAME="Reset5"></form></td>
						</tr>
					</table>
					<%End If%>


				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing



' *******************************************************************************************************
' * Step2: Display the workup of a selected K/P Recipient from scroll bar
' *******************************************************************************************************
			ElseIf not objRS2("PatientType")="Donor"  and (objRS2("Organ")="Kidney" or objRS2("Organ")="Pancreas" or objRS2("Organ")="Pancreas Islet" or objRS2("Organ")="Kidney&Pancreas" or objRS2("Organ")="Kidney&Pancreas Islet") Then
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


					If Request.Form("txtClinicReminderNA")=1 Then
					strSQL = strSQL & ", ClinicReminderNA = 1"
					Else strSQL = strSQL & ", ClinicReminderNA = 0 "
					End If
					If Len(Request.Form("txtClinicReminderDate"))=0 Then
						strSQL = strSQL & ", ClinicReminderDate = Null"
					Else
					strSQL = strSQL & ", ClinicReminderDate = '"& Cstr(Request.Form("txtClinicReminderDate")) & "'"
					End If
					If Len(Request.Form("cboClinicReminderID"))=0 Then
						strSQL = strSQL & ", ClinicReminderID = Null"
					Else
					strSQL = strSQL & ", ClinicReminderID = " &Cstr(Request.Form("cboClinicReminderID")) & " "
					End If
					strSQL = strSQL & ", ClinicReminderNote = '" &Cstr(newstr(Request.Form("txtClinicReminderNote"))) & "' "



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


					If objRS("NephrologyOnly") then%>
							<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="30%"><form action="wuPerReferral.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update" ID="Hidden1">
								<%If FullAccess then%>
								<input type=reset name=btnSubmit value="Save" ID="Submit3">
								<Input Type="reset" Value="Reset" ID="Reset2" NAME="Reset2">
								<%End If%>
							</td>
							<td width="30%"><p>Organ: <font color="Red"><%=objRS("Organ")%></font>
							</td>
							<td width="30%"><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr>
							<td bgcolor="#dbdbdb" width="40%">Is Referral directed to specific attending?</td>
							<td width="28%"><input type=radio name=txtRefDirected value=Yes <% If objRS("DirectRef")="Yes" Then Response.Write "CHECKED"%> ID="Radio3"> Yes
							<input type=radio name=txtRefDirected  value=No <% If objRS("DirectRef")="No" Then Response.Write "CHECKED"%> ID="Radio4"> No</td>

							<td  bgcolor="#dbdbdb" width="10%">Attending: </td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
								%>
							<td width="22%"><select name=cboUPIN ID="Select29">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("SurgeonUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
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
							<td align=left colspan="2"  >Nephrology clinic only?
							<input type=checkbox name=txtNephrologyOnly value=1 <% If objRS("NephrologyOnly") Then Response.Write "CHECKED"%> ID="Checkbox27"></td>

						</tr>
					</table>
					<hr>
					<table  border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table8">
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
							<td  align="center" width="5%"><font face="Wingdings" size="+2">ü</font></td>

							<td  width="27%">Referral received via <Select name="txtVia" ID="Select33">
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
							<td width="12%" align="center"><%=objRS("ReferralDate")%></td>
							<td width="2%"></td>
							<td width="15%" align="center">
								<%Set objRSAll =  Server.CreateObject("ADODB.Recordset")
							objRSAll.Open "Select * from Employees where EmployeeID IN ('78','165','315','365') Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name=cboEmployeeID ID="Select34">
							<option></option>
							<%
							'Loop through the recordset adding each employee to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("EmployeeID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop

							%>
							</select></td>
							<td width="2%"></td>
							<td width="35%" ><input size=29 maxlength=250  name=txtReason value="<%=objRS("ReferralReason")%>" ID="Text22"></td>

						</tr>

						<tr>
							<td  align="center" ><%If Len(objRS("RecordsDeliverDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtRecordsDeliverNA value=1 <% If objRS("RecordsDeliverNA") Then Response.Write "CHECKED"%> ID="Checkbox49">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb">Records Delivered to MD </td>
							<td ></td>
							<td  align="center"><input type=text name=txtRecordsDeliverDate size=9 maxlength=10 onBlur="validate_date(this,'Date')"  value="<%=objRS("RecordsDeliverDate")%>" ID="Text31"></td>
							<td ></td>
							<td>
							<%Set objRSMD =  Server.CreateObject("ADODB.Recordset")
							objRSMD.Open "Select * from Employees where Job='MD' Order by EmployLName, EmployFName", Oconn, 1, 3
								objRSMD.MoveFirst%>
							<select name=cboRecordsDeliverID ID="Select36">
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
							<td ><input type=text name=txtRecordsDeliverNote size=29 maxlength=250 value="<%=objRS("RecordsDeliverNote")%>" ID="Text38"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("RecordsReviewDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtRecordsReviewNA value=1 <% If objRS("RecordsReviewNA") Then Response.Write "CHECKED"%> ID="Checkbox50">N/A
												<%End If%></td>
							<td  >Records Reviewed by MD </td>
							<td ></td>
							<td  align="center"><input type=text name=txtRecordsReviewDate size=9 maxlength=10 onBlur="validate_date(this,'Date')"  value="<%=objRS("RecordsReviewDate")%>" ID="Text39"></td>
							<td ></td>
							<td>
							<%'Set objRSMD =  Server.CreateObject("ADODB.Recordset")
							'objRSMD.Open "Select * from Employees where Job='MD' Order by EmployLName, EmployFName", Oconn, 1, 3
								objRSMD.MoveFirst%>
							<select name=cboRecordsReviewID ID="Select37">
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
							<td ><input type=text name=txtRecordsReviewNote size=29 maxlength=250 value="<%=objRS("RecordsReviewNote")%>" ID="Text40"></td>

						</tr>

						<tr>
							<td  align="center" ><%If Len(objRS("FaxRefNotificationDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtFaxRefNotificationNA value=1 <% If objRS("FaxRefNotificationNA") Then Response.Write "CHECKED"%> ID="Checkbox40">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb">Sent Referral Confirmation Fax to Referring MD</td>
							<td ></td>
							<td  align="center"><input type=text name=txtFaxRefNotificationDate size=9 maxlength=10 onBlur="validate_date(this,'Date')"  value="<%=objRS("FaxRefNotificationDate")%>" ID="Text25"></td>
							<td ></td>
							<td>
							<%	objRSALl.MoveFirst%>
							<select name=cboFaxRefNotificationID ID="Select35">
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
							<input type=checkbox name=txtAcknowNeedNone value=1 <% If objRS("AcknowNeedNone") Then Response.Write "CHECKED"%> ID="Checkbox41">none
							<input type=checkbox name=txtAcknowNeedHP value=1 <% If objRS("AcknowNeedHP") Then Response.Write "CHECKED"%> ID="Checkbox42">Clinic Notes
							<input type=checkbox name=txtAcknowNeedCXR value=1 <% If objRS("AcknowNeedCXR") Then Response.Write "CHECKED"%> ID="Checkbox44">Tests Report
							<input type=checkbox name=txtAcknowNeedLabs value=1 <% If objRS("AcknowNeedLabs") Then Response.Write "CHECKED"%> ID="Checkbox46">Labs
							<input type=checkbox name=txtAcknowNeedPath value=1 <% If objRS("AcknowNeedPath") Then Response.Write "CHECKED"%> ID="Checkbox47">Pathology Report
							<br><a href="../reports/RefNotificationFax.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Fax</a>
							<input type=text name=txtFaxRefNotificationNote size=29 maxlength=250 value="<%=objRS("FaxRefNotificationNote")%>" ID="Text28"></td>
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
							<td  align="center" ><%If Len(objRS("AvailableDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtAvailableNA value=1 <% If objRS("AvailableNA") Then Response.Write "CHECKED"%> ID="Checkbox54">N/A
												<%End If%></td>
							<td >1st Call Attempt to schedule for <input type=text name=txtAvailableAppointDate onBlur="validate_date(this,'Date')" size=8 value="<%=objRS("AvailableAppointDate")%>" ID="Text118"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtAvailableDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("AvailableDate")%>" ID="Text119"></td>
							<td ></td>
							<td>
							<%Set objRSPCC =  Server.CreateObject("ADODB.Recordset")
							objRSPCC.Open "Select * from Employees where EmployeeID IN ('78','165','315','365') Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name=cboAvailableID ID="Select43">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSPCC.EOF%>
							<option value="<%=objRSPCC("EmployeeID")%>" <% If objRS("AvailableID")=objRSPCC("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSPCC("EmployLName")&", "& objRSPCC("EmployFName")%></option>
							<%
							objRSPCC.MoveNext
							Loop

							'Close and dereference database objects
							objRSPCC.Close
							Set objRSPCC = Nothing

							%>
							</select></td>

							<td ></td>
							<td >
							<a href="AddReminder.asp?Type=K1&ID=<%=Request.QueryString("ID")%>" target="report">Add Reminder</a> to try in 3 days
							<input type=text name=txtAvailableNote size=29 maxlength=250 value="<%=objRS("AvailableNote")%>" ID="Text120"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("Available2Date"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtAvailable2NA value=1 <% If objRS("Available2NA") Then Response.Write "CHECKED"%> ID="Checkbox55">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb" >2nd Call Attempt to schedule for <input type=text name=txtAvailable2AppointDate onBlur="validate_date(this,'Date')" size=8 value="<%=objRS("Available2AppointDate")%>" ID="Text121"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtAvailable2Date size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("Available2Date")%>" ID="Text122"></td>
							<td ></td>
							<td>
							<%Set objRSPCC =  Server.CreateObject("ADODB.Recordset")
							objRSPCC.Open "Select * from Employees where EmployeeID IN ('78','165','315','365') Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name=cboAvailable2ID ID="Select44">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSPCC.EOF%>
							<option value="<%=objRSPCC("EmployeeID")%>" <% If objRS("Available2ID")=objRSPCC("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSPCC("EmployLName")&", "& objRSPCC("EmployFName")%></option>
							<%
							objRSPCC.MoveNext
							Loop

							'Close and dereference database objects
							objRSPCC.Close
							Set objRSPCC = Nothing

							%>
							</select></td>

							<td ></td>
							<td ><a href="AddReminder.asp?Type=K2&ID=<%=Request.QueryString("ID")%>" target="report">Add Reminder</a> to try in 3 days
							<input type=text name=txtAvailable2Note size=29 maxlength=250 value="<%=objRS("Available2Note")%>" ID="Text123"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("Available3Date"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtAvailable3NA value=1 <% If objRS("Available3NA") Then Response.Write "CHECKED"%> ID="Checkbox56">N/A
												<%End If%></td>
							<td  >3rd Call Attempt to schedule</td>
							<td ></td>
							<td  align="center"><input type=text name=txtAvailable3Date size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("Available3Date")%>" ID="Text10"></td>
							<td ></td>
							<td>
							<%objRSALl.MoveFirst%>
							<select name=cboAvailable3ID ID="Select45">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("Available3ID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop

							%>
							</select></td>
							<td ></td>
							<td >
							<a href="AddReminder.asp?Type=K3&ID=<%=Request.QueryString("ID")%>" target="report">Add Reminder</a> to close in 7 days
							<input type=text name=txtAvailable3Note size=29 maxlength=250 value="<%=objRS("Available3Note")%>" ID="Text29">
                            <br /><a href="../reports/letter7days.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview letter to patient</a>
							</td>
						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("PatientNotSeenDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPatientNotSeenNA value=1 <% If objRS("PatientNotSeenNA") Then Response.Write "CHECKED"%> ID="Checkbox6">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb" >Closeup referral</td>
							<td ></td>
							<td  align="center"><input type=text name=txtPatientNotSeenDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PatientNotSeenDate")%>" ID="Text109"></td>
							<td ></td>
							<td>
							<%objRSALl.MoveFirst%>
							<select name=cboPatientNotSeenID ID="Select4">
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
							<br>Reason:

							<input type=checkbox name=txtNotSeenUnreached value=1 <% If objRS("NotSeenUnreached") Then Response.Write "CHECKED"%> ID="Checkbox43">unreachable
							<input type=checkbox name=txtNotSeenDeclined value=1 <% If objRS("NotSeenDeclined") Then Response.Write "CHECKED"%> ID="Checkbox45">declined
							<input type=checkbox name=txtNotSeenWrong value=1 <% If objRS("NotSeenWrong") Then Response.Write "CHECKED"%> ID="Checkbox12">wrong clinic
							<a href="../reports/AppointNotificationFax.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Fax</a>
							<a href="../reports/LetterCloseReferral.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Patient Letter</a>
							<input type=text name=txtPatientNotSeenNote size=29 maxlength=250 value="<%=objRS("PatientNotSeenNote")%>" ID="Text12"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("waitlistDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtwaitlistNA value=1 <% If objRS("waitlistNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td  >Added to waitlist appoint.</td>
							<td ></td>
							<td align="center"><input type=text name=txtwaitlistDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("waitlistDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cbowaitlistID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("waitlistID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtwaitlistNote size=29 maxlength=250 value="<%=objRS("waitlistNote")%>" ID="Text26"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("ClinicDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtClinicNA value=1 <% If objRS("ClinicNA") Then Response.Write "CHECKED"%> ID="Checkbox59">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb" >Clinic appoint. made for date<input type=text name=txtClinicAppointDate size=8 onBlur="validate_date(this,'Date')" value="<%=objRS("ClinicAppointDate")%>" ID="Text126">
							<br>time <input type=text name=txtClinicAppointStart size=8 value="<%=objRS("ClinicAppointStart")%>" ID="Text127">
							with Dr.
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
								%>
							<select name=cboClinicSurgeonUPIN ID="Select30">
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
							<option value="H00018" <% If objRS("ClinicSurgeonUPIN")="H00018" Then Response.Write "Selected"%>>
							Juaire</option>
							<option value="H00019" <% If objRS("ClinicSurgeonUPIN")="H00019" Then Response.Write "Selected"%>>
							Rivara</option>
							<option value="H00020" <% If objRS("ClinicSurgeonUPIN")="H00020" Then Response.Write "Selected"%>>
							Wetty</option>
							</select></td>
							<td ></td>
							<td  align="center"><input type=text name=txtClinicDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ClinicDate")%>" ID="Text128"></td>
							<td ></td>
							<td>
							<%
								objRSAll.MoveFirst%>
							<select name=cboClinicID ID="Select46">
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
							<td ><a href="AddReminder.asp?Type=K4&ID=<%=Request.QueryString("ID")%>&AppDate=<%=objRS("ClinicAppointDate")%>" target="report">Add Reminder</a> to call 2 days prior to appoint.
							<br /><input type=text name=txtClinicNote size=29 maxlength=250 value="<%=objRS("ClinicNote")%>" ID="Text129"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("MDsLetterDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtMDsLetterNA value=1 <% If objRS("MDsLetterNA") Then Response.Write "CHECKED"%> ID="Checkbox60">N/A
												<%End If%></td>
							<td >Fax appoint. confirmation to Referring MD</td>
							<td ></td>
							<td align="center"><input type=text name=txtMDsLetterDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("MDsLetterDate")%>" ID="Text130"></td>
							<td ></td>
							<td>
							<%
								objRSAll.MoveFirst%>
							<select name=cboMDsLetterID ID="Select47">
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

							<td ><a href="../reports/AppointConfirmationFax.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Fax to MD</a>

							<br><input type=text name=txtMDsLetterNote size=29 maxlength=250 value="<%=objRS("MDsLetterNote")%>" ID="Text131"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("ReminderCallDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtReminderCallNA value=1 <% If objRS("ReminderCallNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb"  >Give reminder call to patient</td>
							<td ></td>
							<td align="center"><input type=text name=txtReminderCallDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ReminderCallDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboReminderCallID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("ReminderCallID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop

							'Close and dereference database objects
							objRSAll.Close
							Set objRSAll = Nothing%>
							</select></td>
							<td ></td>

							<td ><input type=text name=txtReminderCallNote size=29 maxlength=250 value="<%=objRS("ReminderCallNote")%>" ID="Text27"></td>

						</tr>
						</table>
						<hr>

					<%If FullAccess then%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table10">
						<tr>
							<td><input type=reset name=btnSubmit value="Save" ID="Submit4">
								<Input Type="reset" Value="Reset" ID="Reset3" NAME="Reset3"></form></td>
							<td align=right><form  target="report" action="../reports/listNephReferrals.asp"  method=post name=frmDisplay >
							<input type=reset name=btnSubmit value="Referral Report" ID="Submit5"></form>
							</td>
						</tr>
					</table>
					<%End If%>
					<%ELse%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="30%"><form action="wuPerReferral.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
								<%If FullAccess then%>
								<input type=reset name=btnSubmit value="Save">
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
                            objRSNurse.Close
							Set objRSNurse = Nothing

							%>
							</select></td>
							<td bgcolor="#dbdbdb" >Has LKD? </td>
							<td  ><input type=radio name=txtLRD value=Yes <% If objRS("HasLRD")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtLRD value=No <% If objRS("HasLRD")="No" Then Response.Write "CHECKED"%>> No</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Social Worker assigned to patient:</td>
							<%Set objRSSW =  Server.CreateObject("ADODB.Recordset")
							objRSSW.Open "Select * from Employees Where Job='SW' and Inactive=0 Order by EmployLName, EmployFName", Oconn, 1, 3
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
							<br><a href="../reports/letterRefReceived.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Patient Letter</a>

							<input type=text name=txtFaxRefNotificationNote size=29 maxlength=250 value="<%=objRS("FaxRefNotificationNote")%>" ID="Text166"></td>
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
												<%Else%> <input type=checkbox name=txtAvailableNA value=1 <% If objRS("AvailableNA") Then Response.Write "CHECKED"%> ID="Checkbox3">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb" >1st Call Attempt to schedule for <input type=text name=txtAvailableAppointDate onBlur="validate_date(this,'Date')" size=8 value="<%=objRS("AvailableAppointDate")%>" ID="Text3"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtAvailableDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("AvailableDate")%>" ID="Text4"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboAvailableID ID="Select1">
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

							<input type=text name=txtAvailableNote size=29 maxlength=250 value="<%=objRS("AvailableNote")%>" ID="Text5"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("Available2Date"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtAvailable2NA value=1 <% If objRS("Available2NA") Then Response.Write "CHECKED"%> ID="Checkbox4">N/A
												<%End If%></td>
							<td >2nd Call Attempt to schedule for <input type=text name=txtAvailable2AppointDate onBlur="validate_date(this,'Date')" size=8 value="<%=objRS("Available2AppointDate")%>" ID="Text6"></td>
							<td ></td>
							<td  align="center"><input type=text name=txtAvailable2Date size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("Available2Date")%>" ID="Text30"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboAvailable2ID ID="Select2">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("Available2ID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop


							%>
							</select></td>

							<td ></td>
							<td >
							<input type=text name=txtAvailable2Note size=29 maxlength=250 value="<%=objRS("Available2Note")%>" ID="Text32"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("Available3Date"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtAvailable3NA value=1 <% If objRS("Available3NA") Then Response.Write "CHECKED"%> ID="Checkbox90">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb" >3rd Call Attempt to schedule</td>
							<td ></td>
							<td  align="center"><input type=text name=txtAvailable3Date size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("Available3Date")%>" ID="Text168"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboAvailable3ID ID="Select64">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("Available3ID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop


							%>
							</select></td>

							<td ></td>
							<td >
							<a href="../reports/letter7days.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Patient Letter 7 days</a>
							<input type=text name=txtAvailable3Note size=29 maxlength=250 value="<%=objRS("Available3Note")%>" ID="Text169">
							<br><a href="../reports/letter7daysSpanish.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Spanish Patient Letter 7 days</a></td>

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
							<br /><a href="../reports/LetterCloseReferral.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Patient Letter</a>
							<a href="../reports/AppointNotificationFax.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Fax</a>
							<br /><input type=text name=txtPatientNotSeenNote size=29 maxlength=250 value="<%=objRS("PatientNotSeenNote")%>" ID="Text41"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("waitlistDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtwaitlistNA value=1 <% If objRS("waitlistNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td  bgcolor="#dbdbdb"  >Added to waitlist appoint.</td>
							<td ></td>
							<td align="center"><input type=text name=txtwaitlistDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("waitlistDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cbowaitlistID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("waitlistID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtwaitlistNote size=29 maxlength=250 value="<%=objRS("waitlistNote")%>" ID="Text33"></td>

						</tr>

						<tr>
							<td  align="center" ><%If Len(objRS("ClinicDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtClinicNA value=1 <% If objRS("ClinicNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td  >Clinic appoint for <input type=text name=txtClinicAppointDate size=8 value="<%=objRS("ClinicAppointDate")%>">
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
							</select></td>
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
							<td ><a href="../reports/letterClassClinicAppts.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Patient Letter Med Spec</a>

							<br /><textarea rows=2 cols=30 name=txtClinicNote><%=objRS("ClinicNote")%></textarea>
							<br ><a href="../reports/letterKSpanish.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Spanish Patient Letter Med Spec</a>
							</td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("ClinicReminderDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtClinicReminderNA value=1 <% If objRS("ClinicReminderNA") Then Response.Write "CHECKED"%> ID="Checkbox13">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb" >Reminder of Clinic Appoint.</td>
							<td ></td>
							<td  align="center"><input type=text name=txtClinicReminderDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ClinicReminderDate")%>" ID="Text42"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboClinicReminderID ID="Select9">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("ClinicReminderID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop


							%>
							</select></td>

							<td ></td>
							<td >
							<a href="../reports/letterClinicReminder.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Patient Reminder Letter Med Spec</a>
							<input type=text name=txtClinicReminderNote size=29 maxlength=250 value="<%=objRS("ClinicReminderNote")%>" ID="Text43">
							</td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("MDsLetterDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtMDsLetterNA value=1 <% If objRS("MDsLetterNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td  >Fax appt notification to referring MD</td>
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

							<td ><a href="../reports/AppointConfirmationFax.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Fax to MD</a>

							<br><input type=text name=txtMDsLetterNote size=29 maxlength=250 value="<%=objRS("MDsLetterNote")%>" ID="Text34"></td>


						</tr>

                        <tr>
							<td  align="center" ><%If Len(objRS("PCCConsultDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPCCConsultNA value=1 <% If objRS("PCCConsultNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td   bgcolor="#dbdbdb" >Records given to Student/PCC</td>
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
							<td  align="center" ><%If Len(objRS("PatientLetterDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPatientLetterNA value=1 <% If objRS("PatientLetterNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td>Packet sent to patient</td>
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
							objRSAll.Close
							Set objRSAll = Nothing

							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtPatientLetterNote size=40 maxlength=250 value="<%=objRS("PatientLetterNote")%>"></td>

						</tr>





					</table>
						<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td></form></td>
						</tr>
					</table>

				<%end If%>

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step3: Display the wu a selected Kidney Donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" and objRS2("Organ")="Kidney"  Then
			If Request.Form("Action") = "Update" Then

					If Len(Request.Form("txtABO"))>0 then
					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select DonorPatientID from DonorClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into DonorClinical (DonorPatientID, ReferralID) Values (" &CStr(Request.QueryString("ID")) & ", " &CStr(Request.QueryString("Referral")) & ")"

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

					'Set required variables
					adCmdText = 1



					'Start building the SQL string to update insurance table
					strSQL = "UPDATE DonorClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", ABO = '" & Cstr(Request.Form("txtABO")) & "'"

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

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Workup SET "

					'Add the value to the SQL string
					strSQL = strSQL & " WLastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ", DirectRef = '" &Cstr(Request.Form("txtRefDirected"))&"' "
					strSQL = strSQL & ", SurgeonUPIN = '" &Cstr(Request.Form("cboUPIN")) & "'"
					strSQL = strSQL & ", HepUPIN = '" &Cstr(Request.Form("cboHepUPIN")) & "'"
					If Len(Request.Form("cboNurseID"))=0 Then
						strSQL = strSQL & ", NurseCoordID = Null"
					Else
						strSQL = strSQL & ", NurseCoordID = " &Cstr(Request.Form("cboNurseID")) & " "
					End If
					strSQL = strSQL & ", Via = '" &Cstr(Request.Form("txtVia")) & "'"
					If Len(Request.Form("cboEmployeeID"))=0 Then
						strSQL = strSQL & ", EmployeeID = Null "
					Else strSQL = strSQL & ", EmployeeID = " &Cstr(Request.Form("cboEmployeeID")) & " "
					End If
					strSQL = strSQL & ", ReferralReason = '" &Cstr(newstr(Request.Form("txtReason"))) & "'"
					If Len(Request.Form("txtInitialDenyDate"))>0 Then
						strSQL = strSQL & ", Transferred = '"
						strSQL = strSQL & Cstr(Request.Form("txtInitialDenyDate")) & "'"
						strSQL = strSQL & ", TransferList = '" &Cstr(Request.Form("txtTransferList")) & "'"

					End If
					If Request.Form("txtMDReviewOutcome")="Denied" Then
						strSQL = strSQL & ", Transferred = '"
						strSQL = strSQL & Cstr(Request.Form("txtMDReviewDate")) & "'"
						strSQL = strSQL & ", TransferList = 'Medically ruled out'"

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
					strSQL = "UPDATE WorkupDonor SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

					If Request.Form("txtInitialLetterNA")=1 Then
					strSQL = strSQL & ", InitialLetterNA = 1 "
					Else strSQL = strSQL & ", InitialLetterNA = 0 "
					End If
					If Len(Request.Form("txtInitialLetterDate"))=0 Then
						strSQL = strSQL & ", InitialLetterDate = Null"
					Else
					strSQL = strSQL & ", InitialLetterDate = '"& Cstr(Request.Form("txtInitialLetterDate")) & "'"
					End If
					If Len(Request.Form("cboInitialLetterID"))=0 Then
						strSQL = strSQL & ", InitialLetterID = Null"
					Else
					strSQL = strSQL & ", InitialLetterID = " &Cstr(Request.Form("cboInitialLetterID")) & " "
					End If
					strSQL = strSQL & ", InitialLetterNote = '" &Cstr(newstr(Request.Form("txtInitialLetterNote"))) & "' "


					If Request.Form("txtNoResponseLetterNA")=1 Then
					strSQL = strSQL & ", NoResponseLetterNA = 1 "
					Else strSQL = strSQL & ", NoResponseLetterNA = 0 "
					End If
					If Len(Request.Form("txtNoResponseLetterDate"))=0 Then
						strSQL = strSQL & ", NoResponseLetterDate = Null"
					Else
					strSQL = strSQL & ", NoResponseLetterDate = '"& Cstr(Request.Form("txtNoResponseLetterDate")) & "'"
					End If
					If Len(Request.Form("cboNoResponseLetterID"))=0 Then
						strSQL = strSQL & ", NoResponseLetterID = Null"
					Else
					strSQL = strSQL & ", NoResponseLetterID = " &Cstr(Request.Form("cboNoResponseLetterID")) & " "
					End If
					strSQL = strSQL & ", NoResponseLetterNote = '" &Cstr(newstr(Request.Form("txtNoResponseLetterNote"))) & "' "

					If Request.Form("txtReviewLetterNA")=1 Then
					strSQL = strSQL & ", ReviewLetterNA = 1 "
					Else strSQL = strSQL & ", ReviewLetterNA = 0 "
					End If
					If Len(Request.Form("txtReviewLetterDate"))=0 Then
						strSQL = strSQL & ", ReviewLetterDate = Null"
					Else
					strSQL = strSQL & ", ReviewLetterDate = '"& Cstr(Request.Form("txtReviewLetterDate")) & "'"
					End If
					If Len(Request.Form("cboReviewLetterID"))=0 Then
						strSQL = strSQL & ", ReviewLetterID = Null"
					Else
					strSQL = strSQL & ", ReviewLetterID = " &Cstr(Request.Form("cboReviewLetterID")) & " "
					End If
					strSQL = strSQL & ", ReviewLetterNote = '" &Cstr(newstr(Request.Form("txtReviewLetterNote"))) & "' "
					strSQL = strSQL & ", MDReviewOutcome = '" &Cstr(newstr(Request.Form("txtMDReviewOutcome"))) & "' "

					If Request.Form("txtInitialDenyNA")=1 Then
					strSQL = strSQL & ", InitialDenyNA = 1 "
					Else strSQL = strSQL & ", InitialDenyNA = 0 "
					End If
					If Len(Request.Form("txtInitialDenyDate"))=0 Then
						strSQL = strSQL & ", InitialDenyDate = Null"
					Else
					strSQL = strSQL & ", InitialDenyDate = '"& Cstr(Request.Form("txtInitialDenyDate")) & "'"
					End If
					If Len(Request.Form("cboInitialDenyID"))=0 Then
						strSQL = strSQL & ", InitialDenyID = Null"
					Else
					strSQL = strSQL & ", InitialDenyID = " &Cstr(Request.Form("cboInitialDenyID")) & " "
					End If
					strSQL = strSQL & ", InitialDenyNote = '" &Cstr(newstr(Request.Form("txtTransferList"))) & "' "

					If Request.Form("txtInfoSentNA")=1 Then
					strSQL = strSQL & ", InfoSentNA = 1 "
					Else strSQL = strSQL & ", InfoSentNA = 0 "
					End If
					If Len(Request.Form("txtInfoSentDate"))=0 Then
						strSQL = strSQL & ", InfoSentDate = Null"
					Else
					strSQL = strSQL & ", InfoSentDate = '"& Cstr(Request.Form("txtInfoSentDate")) & "'"
					End If
					If Len(Request.Form("txtInfoSentReportDate"))=0 Then
						strSQL = strSQL & ", InfoSentReportDate = Null"
					Else
					strSQL = strSQL & ", InfoSentReportDate = '"& Cstr(Request.Form("txtInfoSentReportDate")) & "'"
					End If

					If Len(Request.Form("cboInfoSentID"))=0 Then
						strSQL = strSQL & ", InfoSentID = Null"
					Else
					strSQL = strSQL & ", InfoSentID = " &Cstr(Request.Form("cboInfoSentID")) & " "
					End If
					strSQL = strSQL & ", InfoSentNote = '" &Cstr(newstr(Request.Form("txtInfoSentNote"))) & "' "
					If Request.Form("txtDemoRecdNA")=1 Then
					strSQL = strSQL & ", DemoRecdNA = 1 "
					Else strSQL = strSQL & ", DemoRecdNA = 0 "
					End If
					If Len(Request.Form("txtDemoRecdDate"))=0 Then
						strSQL = strSQL & ", DemoRecdDate = Null"
					Else
					strSQL = strSQL & ", DemoRecdDate = '"& Cstr(Request.Form("txtDemoRecdDate")) & "'"
					End If
					If Len(Request.Form("txtDemoRecdReportDate"))=0 Then
						strSQL = strSQL & ", DemoRecdReportDate = Null"
					Else
					strSQL = strSQL & ", DemoRecdReportDate = '"& Cstr(Request.Form("txtDemoRecdReportDate")) & "'"
					End If

					If Len(Request.Form("cboDemoRecdID"))=0 Then
						strSQL = strSQL & ", DemoRecdID = Null"
					Else
					strSQL = strSQL & ", DemoRecdID = " &Cstr(Request.Form("cboDemoRecdID")) & " "
					End If
					strSQL = strSQL & ", DemoRecdNote = '" &Cstr(newstr(Request.Form("txtDemoRecdNote"))) & "' "
					If Request.Form("txtABOTestNA")=1 Then
					strSQL = strSQL & ", ABOTestNA = 1 "
					Else strSQL = strSQL & ", ABOTestNA = 0 "
					End If
					If Len(Request.Form("txtABOTestDate"))=0 Then
						strSQL = strSQL & ", ABOTestDate = Null"
					Else
					strSQL = strSQL & ", ABOTestDate = '"& Cstr(Request.Form("txtABOTestDate")) & "'"
					End If
					If Len(Request.Form("txtABOTestReportDate"))=0 Then
						strSQL = strSQL & ", ABOTestReportDate = Null"
					Else
					strSQL = strSQL & ", ABOTestReportDate = '"& Cstr(Request.Form("txtABOTestReportDate")) & "'"
					End If

					If Len(Request.Form("cboABOTestID"))=0 Then
						strSQL = strSQL & ", ABOTestID = Null"
					Else
					strSQL = strSQL & ", ABOTestID = " &Cstr(Request.Form("cboABOTestID")) & " "
					End If
					strSQL = strSQL & ", ABOTestNote = '" &Cstr(newstr(Request.Form("txtABOTestNote"))) & "' "
					If Request.Form("txtHPRecdNA")=1 Then
					strSQL = strSQL & ", HPRecdNA = 1 "
					Else strSQL = strSQL & ", HPRecdNA = 0 "
					End If
					If Len(Request.Form("txtHPRecdDate"))>0 Then
						strSQL = strSQL & ", HPRecdDate = '"& Cstr(Request.Form("txtHPRecdDate")) & "'"
					End If
					If Len(Request.Form("txtHPRecdReportDate"))=0 Then
						strSQL = strSQL & ", HPRecdReportDate = Null"
					Else
					strSQL = strSQL & ", HPRecdReportDate = '"& Cstr(Request.Form("txtHPRecdReportDate")) & "'"
					End If

					If Len(Request.Form("cboHPRecdID"))=0 Then
						strSQL = strSQL & ", HPRecdID = Null"
					Else
					strSQL = strSQL & ", HPRecdID = " &Cstr(Request.Form("cboHPRecdID")) & " "
					End If
					strSQL = strSQL & ", HPRecdNote = '" &Cstr(newstr(Request.Form("txtHPRecdNote"))) & "' "


					If Request.Form("txtSCSignedNA")=1 Then
					strSQL = strSQL & ", SCSignedNA = 1 "
					Else strSQL = strSQL & ", SCSignedNA = 0 "
					End If
					If Len(Request.Form("txtSCSignedDate"))>0 Then
						strSQL = strSQL & ", SCSignedDate = '"& Cstr(Request.Form("txtSCSignedDate")) & "'"
					End If

					If Len(Request.Form("cboSCSignedID"))=0 Then
						strSQL = strSQL & ", SCSignedID = Null"
					Else
					strSQL = strSQL & ", SCSignedID = " &Cstr(Request.Form("cboSCSignedID")) & " "
					End If
					strSQL = strSQL & ", SCSignedNote = '" &Cstr(newstr(Request.Form("txtSCSignedNote"))) & "' "

					If Request.Form("txtConsentSignedNA")=1 Then
					strSQL = strSQL & ", ConsentSignedNA = 1 "
					Else strSQL = strSQL & ", ConsentSignedNA = 0 "
					End If
					If Len(Request.Form("txtConsentSignedDate"))>0 Then
						strSQL = strSQL & ", ConsentSignedDate = '"& Cstr(Request.Form("txtConsentSignedDate")) & "'"
					End If

					If Len(Request.Form("cboConsentSignedID"))=0 Then
						strSQL = strSQL & ", ConsentSignedID = Null"
					Else
					strSQL = strSQL & ", ConsentSignedID = " &Cstr(Request.Form("cboConsentSignedID")) & " "
					End If
					strSQL = strSQL & ", ConsentSignedNote = '" &Cstr(newstr(Request.Form("txtConsentSignedNote"))) & "' "

					If Request.Form("txtIDAConsentSignedNA")=1 Then
					strSQL = strSQL & ", IDAConsentSignedNA = 1 "
					Else strSQL = strSQL & ", IDAConsentSignedNA = 0 "
					End If
					If Len(Request.Form("txtIDAConsentSignedDate"))>0 Then
						strSQL = strSQL & ", IDAConsentSignedDate = '"& Cstr(Request.Form("txtIDAConsentSignedDate")) & "'"
					End If

					If Len(Request.Form("cboIDAConsentSignedID"))=0 Then
						strSQL = strSQL & ", IDAConsentSignedID = Null"
					Else
					strSQL = strSQL & ", IDAConsentSignedID = " &Cstr(Request.Form("cboIDAConsentSignedID")) & " "
					End If
					strSQL = strSQL & ", IDAConsentSignedNote = '" &Cstr(newstr(Request.Form("txtIDAConsentSignedNote"))) & "' "


					If Request.Form("txtMammoNA")=1 Then
					strSQL = strSQL & ", MammoNA = 1"
					Else strSQL = strSQL & ", MammoNA = 0 "
					End If
					If Len(Request.Form("txtMammoDate"))>0 Then
						strSQL = strSQL & ", MammoDate = '"& Cstr(Request.Form("txtMammoDate")) & "'"
					End If
					If Len(Request.Form("txtMammoReportDate"))=0 Then
						strSQL = strSQL & ", MammoReportDate = Null"
					Else
					strSQL = strSQL & ", MammoReportDate = '"& Cstr(Request.Form("txtMammoReportDate")) & "'"
					End If

					If Len(Request.Form("cboMammoID"))=0 Then
						strSQL = strSQL & ", MammoID = Null"
					Else
					strSQL = strSQL & ", MammoID = " &Cstr(Request.Form("cboMammoID")) & " "
					End If
					strSQL = strSQL & ", MammoNote = '" &Cstr(newstr(Request.Form("txtMammoNote"))) & "' "

					If Request.Form("txtColonoscopyNA")=1 Then
					strSQL = strSQL & ", ColonoscopyNA = 1"
					Else strSQL = strSQL & ", ColonoscopyNA = 0 "
					End If
					If Len(Request.Form("txtColonoscopyDate"))>0 Then
						strSQL = strSQL & ", ColonoscopyDate = '"& Cstr(Request.Form("txtColonoscopyDate")) & "'"
					End If
					If Len(Request.Form("txtColonoscopyReportDate"))=0 Then
						strSQL = strSQL & ", ColonoscopyReportDate = Null"
					Else
					strSQL = strSQL & ", ColonoscopyReportDate = '"& Cstr(Request.Form("txtColonoscopyReportDate")) & "'"
					End If

					If Len(Request.Form("cboColonoscopyID"))=0 Then
						strSQL = strSQL & ", ColonoscopyID = Null"
					Else
					strSQL = strSQL & ", ColonoscopyID = " &Cstr(Request.Form("cboColonoscopyID")) & " "
					End If
					strSQL = strSQL & ", ColonoscopyNote = '" &Cstr(newstr(Request.Form("txtColonoscopyNote"))) & "' "


					If Request.Form("txtPapNA")=1 Then
					strSQL = strSQL & ", PapNA = 1 "
					Else strSQL = strSQL & ", PapNA = 0"
					End If
					If Len(Request.Form("txtPapDate"))>0 Then
						strSQL = strSQL & ", PapDate = '"& Cstr(Request.Form("txtPapDate")) & "'"
					End If
					If Len(Request.Form("txtPapReportDate"))=0 Then
						strSQL = strSQL & ", PapReportDate = Null"
					Else
					strSQL = strSQL & ", PapReportDate = '"& Cstr(Request.Form("txtPapReportDate")) & "'"
					End If

					If Len(Request.Form("cboPapID"))=0 Then
						strSQL = strSQL & ", PapID = Null"
					Else
					strSQL = strSQL & ", PapID = " &Cstr(Request.Form("cboPapID")) & " "
					End If
					strSQL = strSQL & ", PapNote = '" &Cstr(newstr(Request.Form("txtPapNote"))) & "' "
					If Request.Form("txtBPNA")=1 Then
					strSQL = strSQL & ", BPNA = 1 "
					Else strSQL = strSQL & ", BPNA = 0 "
					End If
					If Len(Request.Form("txtBPDate"))=0 Then
						strSQL = strSQL & ", BPDate = Null"
					Else
					strSQL = strSQL & ", BPDate = '"& Cstr(Request.Form("txtBPDate")) & "'"
					End If
					If Len(Request.Form("txtBPReportDate"))=0 Then
						strSQL = strSQL & ", BPReportDate = Null"
					Else
					strSQL = strSQL & ", BPReportDate = '"& Cstr(Request.Form("txtBPReportDate")) & "'"
					End If

					If Len(Request.Form("cboBPID"))=0 Then
						strSQL = strSQL & ", BPID = Null"
					Else
					strSQL = strSQL & ", BPID = " &Cstr(Request.Form("cboBPID")) & " "
					End If
					strSQL = strSQL & ", BPNote = '" &Cstr(newstr(Request.Form("txtBPNote"))) & "' "

					If Request.Form("txtTestsRequestedNA")=1 Then
					strSQL = strSQL & ", TestsRequestedNA = 1 "
					Else strSQL = strSQL & ", TestsRequestedNA = 0 "
					End If
					If Len(Request.Form("txtTestsRequestedDate"))=0 Then
						strSQL = strSQL & ", TestsRequestedDate = Null"
					Else
					strSQL = strSQL & ", TestsRequestedDate = '"& Cstr(Request.Form("txtTestsRequestedDate")) & "'"
					End If

					If Len(Request.Form("cboTestsRequestedID"))=0 Then
						strSQL = strSQL & ", TestsRequestedID = Null"
					Else
					strSQL = strSQL & ", TestsRequestedID = " &Cstr(Request.Form("cboTestsRequestedID")) & " "
					End If
					strSQL = strSQL & ", TestsRequestedNote = '" &Cstr(newstr(Request.Form("txtTestsRequestedNote"))) & "' "

					If Request.Form("txtClinicNA")=1 Then
					strSQL = strSQL & ", ClinicNA = 1"
					Else strSQL = strSQL & ", ClinicNA = 0"
					End If
					If Len(Request.Form("txtClinicDate"))=0 Then
						strSQL = strSQL & ", ClinicDate = Null"
					Else
					strSQL = strSQL & ", ClinicDate = '"& Cstr(Request.Form("txtClinicDate")) & "'"
					End If
					If Len(Request.Form("txtClinicReportDate"))=0 Then
						strSQL = strSQL & ", ClinicReportDate = Null"
					Else
					strSQL = strSQL & ", ClinicReportDate = '"& Cstr(Request.Form("txtClinicReportDate")) & "'"
					End If

					If Len(Request.Form("txtClinicAppointDate"))=0 Then
						strSQL = strSQL & ", ClinicAppointDate = Null"
					Else
					strSQL = strSQL & ", ClinicAppointDate = '"& Cstr(Request.Form("txtClinicAppointDate")) & "'"
					End If
					If Len(Request.Form("cboClinicID"))=0 Then
						strSQL = strSQL & ", ClinicID = Null"
					Else
					strSQL = strSQL & ", ClinicID = " &Cstr(Request.Form("cboClinicID")) & " "
					End If
					strSQL = strSQL & ", ClinicNote = '" &Cstr(newstr(Request.Form("txtClinicNote"))) & "' "
					strSQL = strSQL & ", ClinicSurgeonUPIN = '" &Cstr(Request.Form("cboClinicSurgeonUPIN")) & "'"


					If Request.Form("txtRegNA")=1 Then
					strSQL = strSQL & ", RegNA = 1"
					Else strSQL = strSQL & ", RegNA = 0"
					End If
					If Len(Request.Form("txtRegDate"))=0 Then
						strSQL = strSQL & ", RegDate = Null"
					Else
					strSQL = strSQL & ", RegDate = '"& Cstr(Request.Form("txtRegDate")) & "'"
					End If
					If Len(Request.Form("txtRegReportDate"))=0 Then
						strSQL = strSQL & ", RegReportDate = Null"
					Else
					strSQL = strSQL & ", RegReportDate = '"& Cstr(Request.Form("txtRegReportDate")) & "'"
					End If

					If Len(Request.Form("cboRegID"))=0 Then
						strSQL = strSQL & ", RegID = Null"
					Else
					strSQL = strSQL & ", RegID = " &Cstr(Request.Form("cboRegID")) & " "
					End If
					strSQL = strSQL & ", RegNote = '" &Cstr(newstr(Request.Form("txtRegNote"))) & "' "
					If Request.Form("txtPayorsNA")=1 Then
					strSQL = strSQL & ", PayorsNA = 1"
					Else strSQL = strSQL & ", PayorsNA = 0 "
					End If
					If Len(Request.Form("txtPayorsDate"))=0 Then
						strSQL = strSQL & ", PayorsDate = Null"
					Else
					strSQL = strSQL & ", PayorsDate = '"& Cstr(Request.Form("txtPayorsDate")) & "'"
					End If
					If Len(Request.Form("cboPayorsID"))=0 Then
						strSQL = strSQL & ", PayorsID = Null"
					Else
					strSQL = strSQL & ", PayorsID = " &Cstr(Request.Form("cboPayorsID")) & " "
					End If
					strSQL = strSQL & ", PayorsNote = '" &Cstr(newstr(Request.Form("txtPayorsNote"))) & "' "

					If Request.Form("txtMDReviewNA")=1 Then
					strSQL = strSQL & ", MDReviewNA = 1"
					Else strSQL = strSQL & ", MDReviewNA = 0 "
					End If
					If Len(Request.Form("txtMDReviewDate"))=0 Then
						strSQL = strSQL & ", MDReviewDate = Null"
					Else
					strSQL = strSQL & ", MDReviewDate = '"& Cstr(Request.Form("txtMDReviewDate")) & "'"
					End If
					If Len(Request.Form("cboMDReviewID"))=0 Then
						strSQL = strSQL & ", MDReviewID = Null"
					Else
					strSQL = strSQL & ", MDReviewID = " &Cstr(Request.Form("cboMDReviewID")) & " "
					End If
					strSQL = strSQL & ", MDReviewNote = '" &Cstr(newstr(Request.Form("txtMDReviewNote"))) & "' "



					If Request.Form("txtMSCVisitNA")=1 Then
					strSQL = strSQL & ", MSCVisitNA = 1 "
					Else strSQL = strSQL & ", MSCVisitNA = 0"
					End If
					If Len(Request.Form("txtMSCVisitDate"))=0 Then
						strSQL = strSQL & ", MSCVisitDate = Null"
					Else
					strSQL = strSQL & ", MSCVisitDate = '"& Cstr(Request.Form("txtMSCVisitDate")) & "'"
					End If
					If Len(Request.Form("txtDonorAppointDate"))=0 Then
						strSQL = strSQL & ", DonorAppointDate = Null"
					Else
					strSQL = strSQL & ", DonorAppointDate = '"& Cstr(Request.Form("txtDonorAppointDate")) & "'"
					End If

					If Len(Request.Form("txtMSCVisitReportDate"))=0 Then
						strSQL = strSQL & ", MSCVisitReportDate = Null"
					Else
					strSQL = strSQL & ", MSCVisitReportDate = '"& Cstr(Request.Form("txtMSCVisitReportDate")) & "'"
					End If

					If Len(Request.Form("cboMSCVisitID"))=0 Then
						strSQL = strSQL & ", MSCVisitID = Null"
					Else
					strSQL = strSQL & ", MSCVisitID = " &Cstr(Request.Form("cboMSCVisitID")) & " "
					End If
					strSQL = strSQL & ", MSCVisitNote = '" &Cstr(newstr(Request.Form("txtMSCVisitNote"))) & "' "



					If Request.Form("txtAddTestNA")=1 Then
					strSQL = strSQL & ", AddTestNA = 1"
					Else strSQL = strSQL & ", AddTestNA = 0"
					End If
					If Len(Request.Form("txtAddTestDate"))=0 Then
						strSQL = strSQL & ", AddTestDate = Null"
					Else
					strSQL = strSQL & ", AddTestDate = '"& Cstr(Request.Form("txtAddTestDate")) & "'"
					End If
					If Len(Request.Form("txtAddTestReportDate"))=0 Then
						strSQL = strSQL & ", AddTestReportDate = Null"
					Else
					strSQL = strSQL & ", AddTestReportDate = '"& Cstr(Request.Form("txtAddTestReportDate")) & "'"
					End If

					If Len(Request.Form("cboAddTestID"))=0 Then
						strSQL = strSQL & ", AddTestID = Null"
					Else
					strSQL = strSQL & ", AddTestID = " &Cstr(Request.Form("cboAddTestID")) & " "
					End If
					strSQL = strSQL & ", AddTestNote = '" &Cstr(newstr(Request.Form("txtAddTestNote"))) & "' "

                    If Request.Form("txtCommitteeNA")=1 Then
					strSQL = strSQL & ", CommitteeNA = 1"
					Else strSQL = strSQL & ", CommitteeNA = 0"
					End If
					If Len(Request.Form("txtCommitteeDate"))=0 Then
						strSQL = strSQL & ", CommitteeDate = Null"
					Else
					strSQL = strSQL & ", CommitteeDate = '"& Cstr(Request.Form("txtCommitteeDate")) & "'"
					End If
					If Len(Request.Form("cboCommitteeID"))=0 Then
						strSQL = strSQL & ", CommitteeID = Null"
					Else
					strSQL = strSQL & ", CommitteeID = " &Cstr(Request.Form("cboCommitteeID")) & " "
					End If
					strSQL = strSQL & ", CommitteeNote = '" &Cstr(newstr(Request.Form("txtCommitteeNote"))) & "' "


					If Request.Form("txtPreOpVisitNA")=1 Then
					strSQL = strSQL & ", PreOpVisitNA = 1"
					Else strSQL = strSQL & ", PreOpVisitNA = 0"
					End If
					If Len(Request.Form("txtPreOpVisitDate"))=0 Then
						strSQL = strSQL & ", PreOpVisitDate = Null"
					Else
					strSQL = strSQL & ", PreOpVisitDate = '"& Cstr(Request.Form("txtPreOpVisitDate")) & "'"
					End If
					If Len(Request.Form("cboPreOpVisitID"))=0 Then
						strSQL = strSQL & ", PreOpVisitID = Null"
					Else
					strSQL = strSQL & ", PreOpVisitID = " &Cstr(Request.Form("cboPreOpVisitID")) & " "
					End If
					strSQL = strSQL & ", PreOpVisitNote = '" &Cstr(newstr(Request.Form("txtPreOpVisitNote"))) & "' "

					If Request.Form("txtCrossmatchNA")=1 Then
					strSQL = strSQL & ", CrossmatchNA = 1"
					Else strSQL = strSQL & ", CrossmatchNA = 0"
					End If
					If Len(Request.Form("txtCrossmatchDate"))=0 Then
						strSQL = strSQL & ", CrossmatchDate = Null"
					Else
					strSQL = strSQL & ", CrossmatchDate = '"& Cstr(Request.Form("txtCrossmatchDate")) & "'"
					End If
					If Len(Request.Form("txtCrossmatchReportDate"))=0 Then
						strSQL = strSQL & ", CrossmatchReportDate = Null"
					Else
					strSQL = strSQL & ", CrossmatchReportDate = '"& Cstr(Request.Form("txtCrossmatchReportDate")) & "'"
					End If

					If Len(Request.Form("cboCrossmatchID"))=0 Then
						strSQL = strSQL & ", CrossmatchID = Null"
					Else
					strSQL = strSQL & ", CrossmatchID = " &Cstr(Request.Form("cboCrossmatchID")) & " "
					End If
					strSQL = strSQL & ", CrossmatchNote = '" &Cstr(newstr(Request.Form("txtCrossmatchNote"))) & "' "

					If Request.Form("txtSurgCancelNA")=1 Then
					strSQL = strSQL & ", SurgCancelNA = 1"
					Else strSQL = strSQL & ", SurgCancelNA = 0"
					End If
					If Len(Request.Form("txtSurgCancelDate"))=0 Then
						strSQL = strSQL & ", SurgCancelDate = Null"
					Else
					strSQL = strSQL & ", SurgCancelDate = '"& Cstr(Request.Form("txtSurgCancelDate")) & "'"
					End If
					If Len(Request.Form("txtSurgCancelReportDate"))=0 Then
						strSQL = strSQL & ", SurgCancelReportDate = Null"
					Else
					strSQL = strSQL & ", SurgCancelReportDate = '"& Cstr(Request.Form("txtSurgCancelReportDate")) & "'"
					End If
					If Len(Request.Form("cboSurgCancelID"))=0 Then
						strSQL = strSQL & ", SurgCancelID = Null"
					Else
					strSQL = strSQL & ", SurgCancelID = " &Cstr(Request.Form("cboSurgCancelID")) & " "
					End If
					strSQL = strSQL & ", SurgCancelNote = '" &Cstr(newstr(Request.Form("txtSurgCancelNote"))) & "' "

					If Request.Form("txtIPEducationNA")=1 Then
					strSQL = strSQL & ", IPEducationNA = 1"
					Else strSQL = strSQL & ", IPEducationNA = 0"
					End If
					If Len(Request.Form("txtIPEducationDate"))=0 Then
						strSQL = strSQL & ", IPEducationDate = Null"
					Else
					strSQL = strSQL & ", IPEducationDate = '"& Cstr(Request.Form("txtIPEducationDate")) & "'"
					End If
					If Len(Request.Form("txtIPEducationReportDate"))=0 Then
						strSQL = strSQL & ", IPEducationReportDate = Null"
					Else
					strSQL = strSQL & ", IPEducationReportDate = '"& Cstr(Request.Form("txtIPEducationReportDate")) & "'"
					End If

					If Len(Request.Form("cboIPEducationID"))=0 Then
						strSQL = strSQL & ", IPEducationID = Null"
					Else
					strSQL = strSQL & ", IPEducationID = " &Cstr(Request.Form("cboIPEducationID")) & " "
					End If
					strSQL = strSQL & ", IPEducationNote = '" &Cstr(newstr(Request.Form("txtIPEducationNote"))) & "' "

					If Request.Form("txtFinalSerologyNA")=1 Then
					strSQL = strSQL & ", FinalSerologyNA = 1"
					Else strSQL = strSQL & ", FinalSerologyNA = 0"
					End If
					If Len(Request.Form("txtFinalSerologyDate"))=0 Then
						strSQL = strSQL & ", FinalSerologyDate = Null"
					Else
					strSQL = strSQL & ", FinalSerologyDate = '"& Cstr(Request.Form("txtFinalSerologyDate")) & "'"
					End If


					If Len(Request.Form("cboFinalSerologyID"))=0 Then
						strSQL = strSQL & ", FinalSerologyID = Null"
					Else
					strSQL = strSQL & ", FinalSerologyID = " &Cstr(Request.Form("cboFinalSerologyID")) & " "
					End If
					strSQL = strSQL & ", FinalSerologyNote = '" &Cstr(newstr(Request.Form("txtFinalSerologyNote"))) & "' "



					If Request.Form("txtPostOpVisitNA")=1 Then
					strSQL = strSQL & ", PostOpVisitNA = 1"
					Else strSQL = strSQL & ", PostOpVisitNA = 0"
					End If
					If Len(Request.Form("txtPostOpVisitDate"))=0 Then
						strSQL = strSQL & ", PostOpVisitDate = Null"
					Else
					strSQL = strSQL & ", PostOpVisitDate = '"& Cstr(Request.Form("txtPostOpVisitDate")) & "'"
					End If
					If Len(Request.Form("txtPostOpAppointDate"))=0 Then
						strSQL = strSQL & ", PostOpAppointDate = Null"
					Else
					strSQL = strSQL & ", PostOpAppointDate = '"& Cstr(Request.Form("txtPostOpAppointDate")) & "'"
					End If
					If Len(Request.Form("txtPostOpVisitReportDate"))=0 Then
						strSQL = strSQL & ", PostOpVisitReportDate = Null"
					Else
					strSQL = strSQL & ", PostOpVisitReportDate = '"& Cstr(Request.Form("txtPostOpVisitReportDate")) & "'"
					End If

					If Len(Request.Form("cboPostOpVisitID"))=0 Then
						strSQL = strSQL & ", PostOpVisitID = Null"
					Else
					strSQL = strSQL & ", PostOpVisitID = " &Cstr(Request.Form("cboPostOpVisitID")) & " "
					End If
					strSQL = strSQL & ", PostOpVisitNote = '" &Cstr(newstr(Request.Form("txtPostOpVisitNote"))) & "' "
					strSQL = strSQL & ", PostOpSurgeonUPIN = '" &Cstr(Request.Form("cboPostOpSurgeonUPIN")) & "'"

					If Request.Form("txtPostOpLabNA")=1 Then
					strSQL = strSQL & ", PostOpLabNA = 1"
					Else strSQL = strSQL & ", PostOpLabNA = 0"
					End If
					If Len(Request.Form("txtPostOpLabDate"))=0 Then
						strSQL = strSQL & ", PostOpLabDate = Null"
					Else
					strSQL = strSQL & ", PostOpLabDate = '"& Cstr(Request.Form("txtPostOpLabDate")) & "'"
					End If
					If Len(Request.Form("txtPostOpLabReportDate"))=0 Then
						strSQL = strSQL & ", PostOpLabReportDate = Null"
					Else
					strSQL = strSQL & ", PostOpLabReportDate = '"& Cstr(Request.Form("txtPostOpLabReportDate")) & "'"
					End If

					If Len(Request.Form("cboPostOpLabID"))=0 Then
						strSQL = strSQL & ", PostOpLabID = Null"
					Else
					strSQL = strSQL & ", PostOpLabID = " &Cstr(Request.Form("cboPostOpLabID")) & " "
					End If
					strSQL = strSQL & ", PostOpLabNote = '" &Cstr(newstr(Request.Form("txtPostOpLabNote"))) & "' "

					If Request.Form("txtReleaseMedRecNA")=1 Then
					strSQL = strSQL & ", ReleaseMedRecNA = 1"
					Else strSQL = strSQL & ", ReleaseMedRecNA = 0"
					End If
					If Len(Request.Form("txtReleaseMedRecDate"))=0 Then
						strSQL = strSQL & ", ReleaseMedRecDate = Null"
					Else
					strSQL = strSQL & ", ReleaseMedRecDate = '"& Cstr(Request.Form("txtReleaseMedRecDate")) & "'"
					End If
					If Len(Request.Form("txtReleaseMedRecReportDate"))=0 Then
						strSQL = strSQL & ", ReleaseMedRecReportDate = Null"
					Else
					strSQL = strSQL & ", ReleaseMedRecReportDate = '"& Cstr(Request.Form("txtReleaseMedRecReportDate")) & "'"
					End If

					If Len(Request.Form("cboReleaseMedRecID"))=0 Then
						strSQL = strSQL & ", ReleaseMedRecID = Null"
					Else
					strSQL = strSQL & ", ReleaseMedRecID = " &Cstr(Request.Form("cboReleaseMedRecID")) & " "
					End If
					strSQL = strSQL & ", ReleaseMedRecNote = '" &Cstr(newstr(Request.Form("txtReleaseMedRecNote"))) & "' "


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


					'Add H&P to Regulations

					If Len(Request.Form("txtHPRecdDate"))>0 Then


					'Add to Regulations screen when H&P appointment date entered

					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy "
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'H&P','" & Cstr(Request.Form("txtHPRecdDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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

					'Add mammo and pap smear and BP and colonoscopy to additional studies and to Regulations

					If Len(Request.Form("txtMammoDate"))>0 Then


					'Add to Regulations screen when Mammo appointment date entered

					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy "
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Mammogram','" & Cstr(Request.Form("txtMammoDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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



						Set oRS1 =  Server.CreateObject("ADODB.Recordset")
						oRS1.Open "Select* from AdditionalStudies where Study='Mammogram' and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

						If oRS1.EOF then
							'insert mammo in Additional studies
							'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", 'Mammogram' "

						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtMammoDate"))&"' "


						strInsert = strInsert & ", AtUW"
						strValues = strValues &", 0 "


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
					Else
							'Update mammo in Additional Studies
								'Start building the SQL string to update insurance table
							strSQL = "UPDATE AdditionalStudies SET "

							'Add the value to the SQL string
							strSQL = strSQL & " Study = 'Mammogram'"

							strSQL = strSQL & ", StudyDate = '"& Cstr(Request.Form("txtMammoDate"))&"'"

							strSQL = strSQL & ", AtUW = 0 "


						'Set the Where clause
						strSQL = strSQL & " Where Study='Mammogram' and (ReferralID =" &Request.QueryString("Referral")&") "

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
						end if

						oRS1.Close
						Set oRS1 = Nothing
					End If


					If Len(Request.Form("txtColonoscopyDate"))>0 Then


					'Add to Regulations screen when Colonoscopy appointment date entered

					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy "
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Colonoscopy','" & Cstr(Request.Form("txtColonoscopyDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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

						Set oRS1 =  Server.CreateObject("ADODB.Recordset")
						oRS1.Open "Select* from AdditionalStudies where Study='Colonoscopy' and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

						If oRS1.EOF then
							'insert Colonoscopy in Additional studies
							'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", 'Colonoscopy' "

						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtColonoscopyDate"))&"' "


						strInsert = strInsert & ", AtUW"
						strValues = strValues &", 0 "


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
					Else
							'Update Colonoscopy in Additional Studies
								'Start building the SQL string to update insurance table
							strSQL = "UPDATE AdditionalStudies SET "

							'Add the value to the SQL string
							strSQL = strSQL & " Study = 'Colonoscopy'"

							strSQL = strSQL & ", StudyDate = '"& Cstr(Request.Form("txtColonoscopyDate"))&"'"

							strSQL = strSQL & ", AtUW = 0 "


						'Set the Where clause
						strSQL = strSQL & " Where Study='Colonoscopy' and (ReferralID =" &Request.QueryString("Referral")&") "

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
						end if

						oRS1.Close
						Set oRS1 = Nothing
					End If

					If Len(Request.Form("txtPapDate"))>0 Then

					    'Add to Regulations screen when Pap smear appointment date entered

					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy "
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Pap Smear','" & Cstr(Request.Form("txtPapDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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


						Set oRS1 =  Server.CreateObject("ADODB.Recordset")
						oRS1.Open "Select* from AdditionalStudies where Study='Pap Smear' and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

						If oRS1.EOF then
							'insert Pap Smear in Additional studies
							'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", 'Pap Smear' "

						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtPapDate"))&"' "


						strInsert = strInsert & ", AtUW"
						strValues = strValues &", 0 "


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
					Else
							'Update Pap Smear in Additional Studies
								'Start building the SQL string to update insurance table
							strSQL = "UPDATE AdditionalStudies SET "

							'Add the value to the SQL string
							strSQL = strSQL & " Study = 'Pap Smear'"

							strSQL = strSQL & ", StudyDate = '"& Cstr(Request.Form("txtPapDate"))&"'"

							strSQL = strSQL & ", AtUW = 0 "


						'Set the Where clause
						strSQL = strSQL & " Where Study='Pap Smear' and (ReferralID =" &Request.QueryString("Referral")&") "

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
						end if

						oRS1.Close
						Set oRS1 = Nothing
					End If

					If Len(Request.Form("txtBPDate"))>0 Then


						Set oRS1 =  Server.CreateObject("ADODB.Recordset")
						oRS1.Open "Select* from AdditionalStudies where Study='BP Doc' and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

						If oRS1.EOF then
							'insert BP Smear in Additional studies
							'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", 'BP Doc' "

						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtBPDate"))&"' "


						strInsert = strInsert & ", AtUW"
						strValues = strValues &", 0 "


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
					Else
							'Update BP in Additional Studies
								'Start building the SQL string to update insurance table
							strSQL = "UPDATE AdditionalStudies SET "

							'Add the value to the SQL string
							strSQL = strSQL & " Study = 'BP Doc'"

							strSQL = strSQL & ", StudyDate = '"& Cstr(Request.Form("txtBPDate"))&"'"

							strSQL = strSQL & ", AtUW = 0 "


						'Set the Where clause
						strSQL = strSQL & " Where Study='BP Doc' and (ReferralID =" &Request.QueryString("Referral")&") "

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
						end if

						oRS1.Close
						Set oRS1 = Nothing
					End If

				End If


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qWorkupDonor"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select ReferralID from WorkupDonor Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into WorkupDonor (ReferralID) Values (" &CStr(Request.QueryString("Referral")) & ")"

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
							<td width="30%"><form action="wuPerReferral.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td width="30%"><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td width="30%"><p>Referred on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" width="40%">Is Referral directed to specific attending?</td>
							<td width="25%"><input type=radio name=txtRefDirected value=Yes <% If objRS("DirectRef")="Yes" Then Response.Write "CHECKED"%> > Yes
							<input type=radio name=txtRefDirected  value=No <% If objRS("DirectRef")="No" Then Response.Write "CHECKED"%> > No</td>

							<td  bgcolor="#dbdbdb" width="12%">Attending: <br />Surgeon:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings  ORDER BY Name", Oconn, 1, 3
								%>
							<td width="25%"><select name=cboUPIN>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("SurgeonUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop
%>
							</select>
							<br />
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Surgeon=1 and Inactive = 0 ORDER BY Name", Oconn, 1, 3
								%>
							<select name=cboHepUPIN>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("HepUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop
%>
							</select>
							</td>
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
							<%=objRSNurse("EmployLName")&", "& objRSNurse("EmployFName")%></option>
							<%
							objRSNurse.MoveNext
							Loop
							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing%>
							</select></td>
							<td bgcolor="#dbdbdb">Donor Type</td>
							<td  ><%=objRS("DonorAgree")%></td>
						</tr>

					</table>
					<hr>
					<%If FullAccess then%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr>
							<td><input type=reset name=btnSubmit value="Save" ID="Submit2">
								<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1"></td>
						</tr>
					</table>
					<%End If%>
					<b>STEP 1: DONOR INTAKE</b>
					<table  border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb">Done</td>
							<td  align="center" bgcolor="#dbdbdb">Task</td>
							<td ></td>
							<td  align="center" bgcolor="#dbdbdb">Date</td>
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
							'Close and dereference database objects
							objRSAll.Close
							Set objRSALl = Nothing

							%>
							</select></td>
							<td width="2%"></td>
							<td width="27%" ><input size=29 maxlength=250  name=txtReason value="<%=objRS("ReferralReason")%>"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("InitialLetterDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtInitialLetterNA value=1 <% If objRS("InitialLetterNA") Then Response.Write "CHECKED"%> ID="Checkbox31">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb" >Sent Initial Letter</td>
							<td ></td>
							<td  align="center"><input type=text name=txtInitialLetterDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("InitialLetterDate")%>" ID="Text92"></td>
							<td ></td>
							<td>
							<%Set objRSAll =  Server.CreateObject("ADODB.Recordset")
							objRSAll.Open "Select * from Employees where EmployeeID in (50, 229, 665, 330, 78, 77, 169,209,195, 347, 460, 249, 532, 683 ,668, 459,963) Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<select name=cboInitialLetterID ID="Select18">
							<option></option>
							<%
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("InitialLetterID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop


							%>
							</select></td>
							<td ></td>
							<td >
							Type:<Select name="txtInitialLetterNote" >
											<Option <% If objRS("InitialLetterNote")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("InitialLetterNote")="Healthcare done" Then Response.Write "Selected"%>>Healthcare done
											<Option <% If objRS("InitialLetterNote")="Need Physical" Then Response.Write "Selected"%>>Need Physical
											</Select>
							<br /><a href="../reports/letterDonorInitial.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Type=<%=objRS("InitialLetterNote")%>" target="report">Preview Letter to Patient</a>

							<br><a href="mailto:<%=objRS2("Email")%>?subject=UWMC Living Donor Program&body=Dear <%=objRS2("FirstName")%>,%0A%0AThank you for contacting the Living Donor Program at UW Medical Center. Please review the information about living donation on our website at www.uwmedicine.org/donor
%0A%0AIf you would like to continue to communicate by email, please complete the Email Consent Form from the website and return it by fax to 206-598-8416.
%0A%0AThe living donor team will be reviewing your information and you will be contacted by letter and/or phone call within one week with a plan for living kidney donor evaluation. Please let me know if you have any questions.
 %0A%0ASincerely,%0A%0A">Open email</a>
							</td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("InitialDenyDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtInitialDenyNA value=1 <% If objRS("InitialDenyNA") Then Response.Write "CHECKED"%> ID="Checkbox32">N/A
												<%End If%></td>
							<td >Deny Donor</td>
							<td ></td>
							<td  align="center"><input type=text name="txtInitialDenyDate" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("InitialDenyDate")%> ></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboInitialDenyID ID="Select19">
							<option></option>
							<%
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("InitialDenyID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop


							%>
							</select></td>
							<td ></td>
							<td ><a href="../reports/letterDonorDenied.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Denial Letter</a>
						   <br>Reason: <Select name="txtTransferList" ID="Select20">
											<Option <% If objRS("TransferList")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TransferList")="ABO incompatibility" Then Response.Write "Selected"%>>ABO incompatibility
											<Option <% If objRS("TransferList")="Age" Then Response.Write "Selected"%>>Age
											<Option <% If objRS("TransferList")="Abnormal labs" Then Response.Write "Selected"%>>Abnormal labs
											<Option <% If objRS("TransferList")="Positive crossmatch" Then Response.Write "Selected"%>>Positive crossmatch
											<Option <% If objRS("TransferList")="Obesity" Then Response.Write "Selected"%>>Obesity
											<Option <% If objRS("TransferList")="Hypertension" Then Response.Write "Selected"%>>Hypertension
											<Option <% If objRS("TransferList")="Pre-diabetes" Then Response.Write "Selected"%>>Pre-diabetes
											<Option <% If objRS("TransferList")="Proteinuria" Then Response.Write "Selected"%>>Proteinuria
											<Option <% If objRS("TransferList")="Hematuria" Then Response.Write "Selected"%>>Hematuria
											<Option <% If objRS("TransferList")="Medically ruled out" Then Response.Write "Selected"%>>Medically ruled out
											<Option <% If objRS("TransferList")="Financial" Then Response.Write "Selected"%>>Financial
											<Option <% If objRS("TransferList")="Psychosocial" Then Response.Write "Selected"%>>Psychosocial
											<Option <% If objRS("TransferList")="Smoking" Then Response.Write "Selected"%>>Smoking
											<Option <% If objRS("TransferList")="Not interested" Then Response.Write "Selected"%>>Not interested
											<Option <% If objRS("TransferList")="Recipient had CAD tx" Then Response.Write "Selected"%>>Recipient had CAD tx
											<Option <% If objRS("TransferList")="Recipient had another LD tx" Then Response.Write "Selected"%>>Recipient had another LD tx
											<Option <% If objRS("TransferList")="Recipient denied" Then Response.Write "Selected"%>>Recipient denied
											<Option <% If objRS("TransferList")="Recipient withdrew" Then Response.Write "Selected"%>>Recipient withdrew
											<Option <% If objRS("TransferList")="Transferred to another medical center" Then Response.Write "Selected"%>>Transferred to another medical center
											<Option <% If objRS("TransferList")="Moved to another state" Then Response.Write "Selected"%>>Moved to another state
											<Option <% If objRS("TransferList")="No contact/response" Then Response.Write "Selected"%>>No contact/response
											<Option <% If objRS("TransferList")="Not stated" Then Response.Write "Selected"%>>Not stated
											</Select>
							<a href="mailto:<%=objRS2("Email")%>?subject=UWMC Living Donor Program&body=Dear <%If objRS2("Gender")="M" then Response.write "Mr. " else if objRS2("Gender")="F" then  Response.Write "Ms. "%> <%=objRS2("LastName")%>,%0A%0AOn behalf of the University of Washington Transplant Team, we would like to thank you very much for your interest in being a living kidney donor. Upon review by the transplant team, it was determined that you are not a living kidney donor.
							%0A%0AOnce again, thank you very much for your intention of becoming a living kidney donor. Please call 206-598-8134 Kami Sneddon RN, Transplant Coordinator, if you have additional questions.
							%0A%0ASincerely yours,%0A%0A">Open email</a>
											 </td>

						</tr>
						</table>
						<b>STEP 2: REVIEW OF CANDIDACY</b>
						<table  border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table1">

						<tr>
							<td width="10%" align="center" ><%If Len(objRS("PayorsDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPayorsNA value=1 <% If objRS("PayorsNA") Then Response.Write "CHECKED"%> ID="Checkbox33">N/A
												<%End If%></td>
							<td width="30%" bgcolor="#dbdbdb" >Recipient cleared medically and financially</td>
							<td width="2%"></td>
							<td width="10%" align="center"><input type=text name=txtPayorsDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PayorsDate")%>" ID="Text99"></td>
							<td width="2%"></td>
							<td width="15%">
							<%objRSAll.MoveFirst%>
							<select name=cboPayorsID ID="Select21">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("PayorsID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td width="2%"></td>
							<td width="27%"><input type=text name=txtPayorsNote size=29 maxlength=250 value="<%=objRS("PayorsNote")%>" ID="Text101"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("MDReviewDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtMDReviewNA value=1 <% If objRS("MDReviewNA") Then Response.Write "CHECKED"%> ID="Checkbox35">N/A
												<%End If%></td>
							<td  >NC/MD review of candidacy</td>
							<td ></td>
							<td align="center"><input type=text name=txtMDReviewDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("MDReviewDate")%>" ID="Text100"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboMDReviewID ID="Select23">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("MDReviewID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtMDReviewNote size=29 maxlength=250 value="<%=objRS("MDReviewNote")%>" ID="Text105"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("ReviewLetterDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtReviewLetterNA value=1 <% If objRS("ReviewLetterNA") Then Response.Write "CHECKED"%> ID="Checkbox34">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb" >Sent Info Packet and/or Review Letter</td>
							<td ></td>
							<td  align="center"><input type=text name=txtReviewLetterDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ReviewLetterDate")%>" ID="Text102"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboReviewLetterID ID="Select22">
							<option></option>
							<%
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("ReviewLetterID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop


							%>
							</select></td>
							<td ></td>
							<td >
							Type:<Select name="txtMDReviewOutcome" >
											<Option <% If objRS("MDReviewOutcome")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MDReviewOutcome")="Need Physical" Then Response.Write "Selected"%>>Need Physical
											<Option <% If objRS("MDReviewOutcome")="Other donor evaluated" Then Response.Write "Selected"%>>Other donor evaluated
											<Option <% If objRS("MDReviewOutcome")="Recipient not cleared, needs Physical" Then Response.Write "Selected"%>>Recipient not cleared, needs Physical
											<Option <% If objRS("MDReviewOutcome")="Recipient not cleared, Healthcare done" Then Response.Write "Selected"%>>Recipient not cleared, Healthcare done
											</Select>

							<br><a href="../reports/letterDonorMDReview.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Type=<%=objRS("MDReviewOutcome")%>" target="report">Preview Letter to Patient</a>


							<%if objRS("MDReviewOutcome")="Other donor evaluated" then%>

							<a href="mailto:<%=objRS2("Email")%>?subject=UWMC Living Donor Program&body=Dear <%If objRS2("Gender")="M" then Response.write "Mr. " else if objRS2("Gender")="F" then  Response.Write "Ms. "%> <%=objRS2("LastName")%>,%0A%0AThank you for your interest in living kidney donation. Upon reviewing your information in the initial phone screening, we would like to place your donor evaluation on hold at this time as we are evaluating another living donor. We evaluate only one living donor at a time for each recipient. If you have questions or concerns about this decision, please contact us below.
							%0A%0AWhile you are waiting for your evaluation to begin, you can complete the following items. If you do not have all of these items by your initial medical evaluation, this would not delay your evaluation:

							%0A - If you have had a physical within the last 12 months, your primary care physician's office can fax the report and lab results to Living Donor Program at (206) 598-8416.
							%0A - Documentation of three blood pressure over a 1.5 to 2-week period. Manual blood pressures are needed, no machine readings please. Your physician, the employee health office at your work or some local fire departments, can document blood pressures. The documentation should include the date, blood pressure reading and signature of the person doing the reading. A form has been included for your convenience.
							%0A - Documentation of blood type is needed for screening as a donor. If you have previously donated blood, your local blood bank should have your blood type on record. If you have been in the military or had a child, your blood type may be on file. If not, you may contact us about having your blood typed to see if you are a match for the person you would like to donate to. You can also wait to have this done at the time you are seen here for evaluation, however the results may show you are not a correct match. If you are not a match, participation in the donor exchange program can be discussed with you.
							%0A%0AIf you have any additional questions, please contact me at (206) 598-8134.
							%0A%0ASincerely,%0A%0A">Open email</a>
							<%end if%>
							<%if objRS("MDReviewOutcome")="Recipient not cleared" then%>

							<a href="mailto:<%=objRS2("Email")%>?subject=UWMC Living Donor Program&body=Dear <%If objRS2("Gender")="M" then Response.write "Mr. " else if objRS2("Gender")="F" then  Response.Write "Ms. "%> <%=objRS2("LastName")%>,%0A%0AThank you for your interest in a living kidney donation. At this time, we do not have clearance to start your donor evaluation. While we are waiting to begin your evaluation, please, provide the items listed below. Once we are cleared to proceed with your evaluation you will be contacted.
                            %0A%0AFor the initial medical evaluation, we will need the following information. If you don't have all of these items, this would not delay your evaluation:

							%0A - If you have had a physical within the last 12 months, your primary care physician's office can fax the report and lab results to Living Donor Program at (206) 598-8416.
							%0A - Documentation of three blood pressure over a 1.5 to 2-week period. Manual blood pressures are needed, no machine readings please. Your physician, the employee health office at your work or some local fire departments, can document blood pressures. The documentation should include the date, blood pressure reading and signature of the person doing the reading. A form has been included for your convenience.
							%0A - Documentation of blood type is needed for screening as a donor. If you have previously donated blood, your local blood bank should have your blood type on record. If you have been in the military or had a child, your blood type may be on file. If not, you may contact us about having your blood typed to see if you are a match for the person you would like to donate to. You can also wait to have this done at the time you are seen here for evaluation, however the results may show you are not a correct match. If you are not a match, participation in the donor exchange program can be discussed with you.
							%0A%0APlease note that the intended recipient must be cleared for transplantation (both medical and financial) before evaluation as a living donor can begin.

							%0A%0ASincerely,%0A%0A">Open email</a>
							<%end if%>
							<%if objRS("MDReviewOutcome")="Additional info needed" then%>

							<a href="mailto:<%=objRS2("Email")%>?subject=UWMC Living Donor Program&body=Dear <%If objRS2("Gender")="M" then Response.write "Mr. " else if objRS2("Gender")="F" then  Response.Write "Ms. "%> <%=objRS2("LastName")%>,%0A%0AThank you for your interest in a living kidney donation. Upon reviewing your information, we would like you complete and return the demographic form and health questionnaire included.
						We need additional information to evaluate your health status.
							%0A%0APlease see the attached forms for your review. You may fax the enclosed and completed forms to (206) 598-8416 or mail them to the address at the end of this email.
							%0A%0AThe below is helpful in evaluating you as a potential donor:
							%0A - If you have had a physical within the last 12 months, your primary care physician's office can fax the report and lab results to Living Donor Program at (206) 598-8416.
							%0A - Documentation of three blood pressure over a 1.5 to 2-week period. Manual blood pressures are needed, no machine readings please. Your physician, the employee health office at your work or some local fire departments, can document blood pressures. The documentation should include the date, blood pressure reading and signature of the person doing the reading. A form has been included for your convenience.
							%0A - Documentation of blood type is needed for screening as a donor. If you have previously donated blood, your local blood bank should have your blood type on record. If you have been in the military or had a child, your blood type may be on file. If not, you may contact us about having your blood typed to see if you are a match for the person you would like to donate to. You can also wait to have this done at the time you are seen here for evaluation, however the results may show you are not a correct match. If you are not a match, participation in the donor exchange program can be discussed with you.
							%0A%0APlease remember that your recipient must be cleared for transplantation (both medical and financial) before your medical screening as a potential donor can begin.
							%0A%0ASincerely,%0A%0A">Open email</a>
							<%end if%>

							<%
							'Missing in the above body becuse of 256 characters restrictions in the body
							'%0A%0APlease remember that your recipient must be cleared for transplantation (both medical and financial) before your medical screening as a potential donor can begin.
							'%0A%0AIf you have any additional questions, please contact me at (206) 598-8197 Monday through Friday, or you may contact Living Donor Program nurse coordinator, Kami Sneddon RN, CCTC, Transplant Coordinator at (206) 598-8134.
							%>
							</td>

						</tr>
						</table>
						<b>STEP 3: SCHEDULE VISIT</b>
						<table  border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
							<td  align="center" ><%If Len(objRS("NoResponseLetterDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtNoResponseLetterNA value=1 <% If objRS("NoResponseLetterNA") Then Response.Write "CHECKED"%> ID="Checkbox7">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb" >Sent No Response Letter</td>
							<td ></td>
							<td  align="center"><input type=text name=txtNoResponseLetterDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("NoResponseLetterDate")%>" ID="Text14"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboNoResponseLetterID ID="Select5">
							<option></option>
							<%
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("NoResponseLetterID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop


							%>
							</select></td>
							<td ></td>
							<td ><a href="../reports/letterDonorNoResponse.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Letter to Patient</a>
							<input type=text name=txtNoResponseLetterNote size=29 maxlength=250 value="<%=objRS("NoResponseLetterNote")%>" ID="Text15">
							<br><a href="mailto:<%=objRS2("Email")%>?subject=UWMC Living Donor Program&body=Dear <%=objRS2("FirstName")%>,%0A%0AWe are writing to follow up regarding your interest in living kidney donation. If you are still interested in kidney donation, please contact our schedulor at 206-598-8197 to schedule a clinic appointment.
							%0A%0AIf you do not wish to proceed with donation process, it is not necessary to respond. Your inquiry will be closed after one week of this letter.
%0A%0AThank you very much.
 %0A%0ASincerely,%0A%0A">Open email</a>
							</td>

						</tr>
						<tr>
							<td width="10%" align="center" ><%If Len(objRS("RegDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtRegNA value=1 <% If objRS("RegNA") Then Response.Write "CHECKED"%> ID="Checkbox36">N/A
												<%End If%></td>
							<td width="30%">Patient registered in EPIC</td>
							<td width="2%"></td>
							<td width="10%" align="center"><input type=text name=txtRegDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("RegDate")%>" ID="Text106"></td>
							<td width="2%"></td>
							<td width="15%">
							<%objRSAll.MoveFirst%>
							<select name=cboRegID ID="Select24">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("RegID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
%>
							</select></td>
							<td width="2%"></td>
							<td width="27%"><a href="../reports/memoreg.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Patient Reg Memo</a>
						  	<br><a href="../reports/memoRegChildren.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Children's Reg Memo</a>
						  	  <input type=text name=txtRegNote size=29 maxlength=250 value="<%=objRS("RegNote")%>" ID="Text107"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("MSCVisitDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtMSCVisitNA value=1 <% If objRS("MSCVisitNA") Then Response.Write "CHECKED"%> ID="Checkbox5">N/A
												<%End If%></td>
							<td  bgcolor="#dbdbdb" >Visit at Donor Clinic for <input type=text name=txtDonorAppointDate size=8 onBlur="validate_date(this,'Donor Date')" value="<%=objRS("DonorAppointDate")%>" ID="Text7"></td>
							<td ></td>
							<td align="center"><input type=text name=txtMSCVisitDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("MSCVisitDate")%>" ID="Text9"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboMSCVisitID ID="Select3">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("MSCVisitID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtMSCVisitNote size=29 maxlength=250 value="<%=objRS("MSCVisitNote")%>" ID="Text108"></td>

						</tr>

						<tr>
							<td  align="center" ><%If Len(objRS("InfoSentDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtRNConsultNA value=1 <% If objRS("InfoSentNA") Then Response.Write "CHECKED"%> ID="Checkbox37">N/A
												<%End If%></td>
							<td  >Sent Info Packet and/or Clinic Visit Letter</td>
							<td ></td>
							<td  align="center"><input type=text name=txtInfoSentDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("InfoSentDate")%>" ID="Text111"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboInfoSentID ID="Select25">
							<option></option>
							<%
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("InfoSentID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop


							%>
							</select></td>
							<td ></td>
							<td ><a href="../reports/letterDonorInterested.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Clinic Visit Letter</a>
						  	<input type=text name=txtInfoSentNote size=29 maxlength=250 value="<%=objRS("InfoSentNote")%>" ID="Text112">
						  	<a href="mailto:<%=objRS2("Email")%>?subject=UWMC Living Donor Program&body=Dear <%If objRS2("Gender")="M" then Response.write "Mr. " else if objRS2("Gender")="F" then  Response.Write "Ms. "%> <%=objRS2("LastName")%>,%0A%0AThank you for your interest in a living kidney donation.
							%0A%0AYou may fax the enclosed and completed forms to (206) 598-8416 or mail them to the address at the end of the letter. You can also bring these items to your clinic visit.
							%0A%0AFor the initial medical evaluation, we request the following information. If you don't have all of these items at the time of your clinic visit, this will not delay your evaluation:
							%0A%0A - If you have had a physical within the last 12 months, your primary care physician's office can fax the report and lab results to Living Donor Program at (206) 598-8416.
							%0A - Documentation of three blood pressure over a 1.5 to 2-week period. Manual blood pressures are needed, no machine readings please. Your physician, the employee health office at your work or some local fire departments, can document blood pressures. The documentation should include the date, blood pressure reading and signature of the person doing the reading. A form has been included in your packet for your convenience.
							%0A - Documentation of blood type is needed for screening as a donor. If you have previously donated blood, your local blood bank should have your blood type on record. If you have been in the military or had a child, your blood type may be on file. If not, you may contact us about having your blood typed to see if you are a match for the person you would like to donate to. You can also wait to have this done at the time you are seen here for evaluation, however the results may show you are not a correct match. If you are not a match, participation in the donor exchange program can be discussed with you.
							%0A%0AInitial evaluation includes a clinic visit. Your clinic visit is scheduled for: <%if len(objRS("DonorAppointDate"))>0 then response.Write FormatDateTime(objRS("DonorAppointDate"),1)%>
							%0A%0APlease bring items to your clinic visit if not already submitted.
							%0A%0ASincerely yours,%0A%0A">Open email</a>
											 </td>

							<%
							'Missing in the above body becuse of 256 characters restrictions in the body
							'	%0A%0AYour evaluation will be performed by a Physician, and an Independent Donor Team Advocate. The living donor process and testing will be discussed in the clinic visit. Please have a list of questions prepared for the team.
							'%0A%0AAfter your clinic visit, you will have a blood draw and have urine testing. This will be explained to you in clinic by a nurse transplant coordinator.
							'%0A%0AThe Living Donor Program will cover the cost of medical services related to your evaluation to be a kidney donor. Please use the enclosed billing card to identify yourself as a living donor candidate at each check-in. You can return the card at the completion of all your appointments.
							'%0A%0AIf you have any additional questions, please contact me at (206) 598-8197 Monday through Friday, or you may contact Living Donor Program nurse coordinator, Kami Sneddon RN, CCTC, Transplant Coordinator at (206) 598-8134.


							%>
						</tr>
						</table>
						<b>STEP 4: TESTING </b>
						<table  border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr>
							<td bgcolor="#dbdbdb">Done</td>
							<td  align="center" bgcolor="#dbdbdb">Task</td>
							<td ></td>
							<td  align="center" bgcolor="#dbdbdb">Report Date</td>
							<td  align="center" bgcolor="#dbdbdb">Date recd</td>
							<td ></td>
							<td  align="center" bgcolor="#dbdbdb">Staff</td>
							<td ></td>
							<td  align="center" bgcolor="#dbdbdb">Comments</td>
							<td></td>
						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("DemoRecdDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtDemoRecdNA value=1 <% If objRS("DemoRecdNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td >Demographic and Health hist. received</td>
							<td ></td>
							<td  align="center"><input type=text name=txtDemoRecdReportDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("DemoRecdReportDate")%>"></td>
							<td  align="center"><input type=text name=txtDemoRecdDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("DemoRecdDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboDemoRecdID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("DemoRecdID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtDemoRecdNote size=29 maxlength=250 value="<%=objRS("DemoRecdNote")%>"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("ABOTestDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtABOTestNA value=1 <% If objRS("ABOTestNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb">ABO tested: <Select name=txtABO >
											<Option <% If objRS("ABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS("ABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("ABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("ABO")="AB" Then Response.Write "Selected"%>>AB
											<Option <% If objRS("ABO")="A1" Then Response.Write "Selected"%>>A1
											<Option <% If objRS("ABO")="A2" Then Response.Write "Selected"%>>A2
											<Option <% If objRS("ABO")="A1B" Then Response.Write "Selected"%>>A1B
											<Option <% If objRS("ABO")="A2B" Then Response.Write "Selected"%>>A2B
											</Select></td>
							<td ></td>
							<td  align="center"><input type=text name=txtABOTestReportDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ABOTestReportDate")%>"></td>
							<td  align="center"><input type=text name=txtABOTestDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ABOTestDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboABOTestID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("ABOTestID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtABOTestNote size=29 maxlength=250 value="<%=objRS("ABOTestNote")%>"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("HPRecdDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtHPRecdNA value=1 <% If objRS("HPRecdNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td  >Copy of H&P received</td>
							<td ></td>

							<td  align="center"><input type=text name=txtHPRecdReportDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("HPRecdReportDate")%>"></td>
							<%If Len(objRS("HPRecdDate"))>0 Then %>
							<td  align="center"><%=objRS("HPRecdDate")%></td>
							<%else %>
							<td  align="center"><input type=text name=txtHPRecdDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("HPRecdDate")%>"></td>
							<%end if %>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboHPRecdID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("HPRecdID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtHPRecdNote size=29 maxlength=250 value="<%=objRS("HPRecdNote")%>"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("ColonoscopyDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtColonoscopyNA value=1 <% If objRS("ColonoscopyNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb">Colonoscopy completed</td>
							<td ></td>
							<td  align="center"><input type=text name=txtColonoscopyReportDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ColonoscopyReportDate")%>"></td>
							<%If Len(objRS("ColonoscopyDate"))>0 Then %>
							<td  align="center"><%=objRS("ColonoscopyDate")%></td>
							<%else %>
							<td  align="center"><input type=text name=txtColonoscopyDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ColonoscopyDate")%>"></td>
							<%end if %>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboColonoscopyID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("ColonoscopyID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtColonoscopyNote size=29 maxlength=250 value="<%=objRS("ColonoscopyNote")%>"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("MammoDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtMammoNA value=1 <% If objRS("MammoNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td >Mammogram completed</td>
							<td ></td>
							<td  align="center"><input type=text name=txtMammoReportDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("MammoReportDate")%>"></td>
							<%If Len(objRS("MammoDate"))>0 Then %>
							<td  align="center"><%=objRS("MammoDate")%></td>
							<%else %>
							<td  align="center"><input type=text name=txtMammoDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("MammoDate")%>"></td>
							<%end if %>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboMammoID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("MammoID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtMammoNote size=29 maxlength=250 value="<%=objRS("MammoNote")%>"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("PapDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPapNA value=1 <% If objRS("PapNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb">Pap smear report received</td>
							<td ></td>
							<td  align="center"><input type=text name=txtPapReportDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PapReportDate")%>"></td>
							<%If Len(objRS("PapDate"))>0 Then %>
							<td  align="center"><%=objRS("PapDate")%></td>
							<%else %>
							<td  align="center"><input type=text name=txtPapDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PapDate")%>"></td>
							<%end if %>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboPapID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("PapID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtPapNote size=29 maxlength=250 value="<%=objRS("PapNote")%>"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("BPDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtBPNA value=1 <% If objRS("BPNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td>3 BP documented</td>
							<td ></td>
							<td  align="center"><input type=text name=txtBPReportDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("BPReportDate")%>"></td>
							<td  align="center"><input type=text name=txtBPDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("BPDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboBPID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("BPID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtBPNote size=29 maxlength=250 value="<%=objRS("BPNote")%>"></td>

						</tr>

						<tr>
							<td align="center" ><%If Len(objRS("TestsRequestedDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtTestsRequestedNA value=1 <% If objRS("TestsRequestedNA") Then Response.Write "CHECKED"%> ID="Checkbox23">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb">Tests requested to be scheduled</td>
							<td colspan="2"><a href="../patient/testSchedule.asp?ID=<%=Request.QueryString("ID")%>" >See Scheduling</a></td>

							<td  align="center"><input type=text name=txtTestsRequestedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("TestsRequestedDate")%>" ID="Text16"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboTestsRequestedID ID="Select28">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("TestsRequestedID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtTestsRequestedNote size=29 maxlength=250 value="<%=objRS("TestsRequestedNote")%>" ID="Text19"></td>

						</tr>



						<tr>
							<td  align="center" ><%If Len(objRS("HLATestDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>

												<%End If%>&nbsp;</td>
							<td  >HLA tested</td>
							<td colspan="2"><a href="../patient/testSchedule.asp?ID=<%=Request.QueryString("ID")%>" >See Scheduling</a></td>
							<td align="center"><%=objRS("HLATestDate")%>&nbsp;</td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboHLATestID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("HLATestID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><%=objRS("HLATestNote")%>&nbsp;</td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("CrCl1Date"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%End If%>&nbsp;</td>
							<td bgcolor="#dbdbdb">CrCl and protein #1</td>
							<td colspan="2"><a href="../patient/testSchedule.asp?ID=<%=Request.QueryString("ID")%>" >See Scheduling</a></td>
							<td align="center"><%=objRS("CrCl1Date")%>&nbsp;</td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboCrCl1ID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("CrCl1ID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><%=objRS("CrCl1Note")%>&nbsp;</td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("CrCl2Date"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%End If%>&nbsp;</td>
							<td  >CrCl and protein #2</td>
							<td colspan="2"><a href="../patient/testSchedule.asp?ID=<%=Request.QueryString("ID")%>" >See Scheduling</a></td>
							<td align="center"><%=objRS("CrCl2Date")%>&nbsp;</td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboCrCl2ID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("CrCl2ID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><%=objRS("CrCl2Note")%>&nbsp;</td>

						</tr>


						<tr>
							<td  align="center" ><%If Len(objRS("LabsDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%End If%>&nbsp;</td>
							<td bgcolor="#dbdbdb">Labs drawn and initial serology completed</td>
							<td colspan="2"><a href="../patient/testSchedule.asp?ID=<%=Request.QueryString("ID")%>" >See Scheduling</a></td>
							<td align="center"><%=objRS("LabsDate")%>&nbsp;</td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboLabsID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("LabsID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><%=objRS("LabsNote")%>&nbsp;</td>

						</tr>



						<tr>
							<td  align="center" ><%If Len(objRS("EKGDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%End If%>&nbsp;</td>
							<td >EKG completed</td>
							<td colspan="2"><a href="../patient/testSchedule.asp?ID=<%=Request.QueryString("ID")%>" >See Scheduling</a></td>
							<td align="center"><%=objRS("EKGDate")%>&nbsp;</td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboEKGID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("EKGID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><%=objRS("EKGNote")%>&nbsp;</td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("SurgeonVisitDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%End If%>&nbsp;</td>
							<td  bgcolor="#dbdbdb">Visit with the surgeon on <%=objRS("surgeonAppointDate")%></td>
							<td colspan="2"><a href="../patient/testSchedule.asp?ID=<%=Request.QueryString("ID")%>" >See Scheduling</a></td>
							<td align="center"><%=objRS("SurgeonVisitDate")%>&nbsp;</td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboSurgeonVisitID ID="Select13">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("SurgeonVisitID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><%=objRS("SurgeonVisitNote")%>&nbsp;</td>

						</tr>

						<tr>
							<td align="center" ><%If Len(objRS("AngioDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%End If%>&nbsp;</td>
							<td  >CT angiogram scheduled</td>
							<td colspan="2"><a href="../patient/testSchedule.asp?ID=<%=Request.QueryString("ID")%>" >See Scheduling</a></td>
							<td  align="center"><%=objRS("AngioDate")%>&nbsp;</td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboAngioID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("AngioID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><%=objRS("AngioNote")%>&nbsp;</td>

						</tr>
						<%strSQL1 = "Select * from max_adm.qFirstCommitteeConf Where ReferralID =" & Request.QueryString ("Referral") &""
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open strSQL1, Oconn, 1, 3
						%>
						<%strSQL4 = "Select ItemsPending from CommitteeConf Where ReferralID =" & Request.QueryString ("Referral") &" and Decision='Approved Pending' "
						Set objRS4 = Server.CreateObject("ADODB.Recordset")
						objRS4.Open strSQL4, Oconn, 1, 3
						%>
						<tr>
							<td align="center" ><%If Len(objRS("CommitteeDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtCommitteeNA value=1 <% If objRS("CommitteeNA") Then Response.Write "CHECKED"%> ID="Checkbox58">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb">1st Selection Committee</td>
							<td ></td>
							<td  align="center"><input type=text name=txtCommitteeReportDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("CommitteeReportDate")%>" ID="Text162"></td>
							<td  align="center"><input type=text name=txtCommitteeDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%if objRS1.EOF then response.Write objRS("CommitteeDate") else if len(objRS1("CommDate"))>0 then response.Write objRS1("CommDate") else response.Write objRS("CommitteeDate")%>" ID="Text163"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboCommitteeID ID="Select53">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("CommitteeID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtCommitteeNote size=29 maxlength=250 value="<%=objRS("CommitteeNote")%>" ID="Text164"></td>

						</tr>
						<%objRS1.Close
						Set objRS1 = Nothing
						objRS4.Close
						Set objRS4 = Nothing%>
						<%strSQL1 = "Select * from CommitteeConf Where ReferralID =" & Request.QueryString ("Referral") &" and Decision='Approved' "
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open strSQL1, Oconn, 1, 3
						%>

						<tr>
							<td align="center" ><%If Len(objRS("AddTestDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtAddTestNA value=1 <% If objRS("AddTestNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td >Additional test/life style modifications cleared</td>
							<td ></td>
							<td  align="center"><input type=text name=txtAddTestReportDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("AddTestReportDate")%>"></td>
							<td  align="center"><input type=text name=txtAddTestDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%if objRS1.EOF then response.Write objRS("AddTestDate") else if Len(objRS1("Committee"))>0 then response.Write objRS1("Committee") else response.Write objRS("AddTestDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboAddTestID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("AddTestID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtAddTestNote size=29 maxlength=250 value="<%=objRS("AddTestNote")%>"></td>

						</tr>
						<%objRS1.Close
						Set objRS1 = Nothing
						%>

					</table>
						<b>STEP 5: TX SCHEDULING</b>
						<table  border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table5">

						<tr>
							<td  align="center" ><%If Len(objRS("ClinicDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtClinicNA value=1 <% If objRS("ClinicNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb">Pre-op visit scheduled 2 weeks prior to donor surgery on <input type=text name=txtClinicAppointDate size=8 onBlur="validate_date(this,'Clinic Date')" value="<%=objRS("ClinicAppointDate")%>">
							with Dr.
							<%objRS3.MoveFirst%>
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


							%>
							</select></td>
							<td ></td>
							<td  align="center"><input type=text name=txtClinicDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ClinicDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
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
							<td ><input type=text name=txtClinicNote size=29 maxlength=250 value="<%=objRS("ClinicNote")%>"></td>

						</tr>
						<%strSQL1 = "Select XMatchDateFinal, XMatchFinal from DonorClinical Where ReferralID =" & Request.QueryString ("Referral") &"  "
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open strSQL1, Oconn, 1, 3
						%>
						<tr>
							<td align="center" ><%If Len(objRS("CrossmatchDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtCrossmatchNA value=1 <% If objRS("CrossmatchNA") Then Response.Write "CHECKED"%>>N/A
												<%End If%></td>
							<td >Final Crossmatch</td>
							<td ></td>
							<td  align="center"><input type=text name=txtCrossmatchDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%if objRS1.EOF then response.Write objRS("CrossmatchDate") else if Len(objRS1("XMatchDateFinal"))>0 then response.Write objRS1("XMatchDateFinal") else response.Write objRS("CrossmatchDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboCrossmatchID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("CrossmatchID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop



							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtCrossmatchNote size=29 maxlength=250 value="<%if objRS1.EOF then response.Write objRS("CrossmatchNote") else if Len(objRS1("XMatchFinal"))>0 then response.Write objRS1("XMatchFinal") else response.Write objRS("CrossmatchNote")%>"></td>

						</tr>
						<%objRS1.Close
						Set objRS1 = Nothing%>
						<tr>
							<td align="center" ><%If Len(objRS("FinalSerologyDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtFinalSerologyNA value=1 <% If objRS("FinalSerologyNA") Then Response.Write "CHECKED"%> ID="Checkbox114">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb">Final serology testing completed within 28 days of donor surgery</td>
							<td ></td>
							<td  align="center"><input type=text name=txtFinalSerologyDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("FinalSerologyDate")%>" ID="Text182"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboFinalSerologyID >
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("FinalSerologyID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop

							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtFinalSerologyNote size=29 maxlength=250 value="<%=objRS("FinalSerologyNote")%>" ID="Text183"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("SurgCancelDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtSurgCancelNA value=1 <% If objRS("SurgCancelNA") Then Response.Write "CHECKED"%> ID="Checkbox8">N/A
												<%End If%></td>
							<td >Surgery Cancelation</td>
							<td ></td>
							<td  align="center"><input type=text name=txtSurgCancelDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("SurgCancelDate")%>" ID="Text17"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboSurgCancelID >
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("SurgCancelID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop

							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtSurgCancelNote size=29 maxlength=250 value="<%=objRS("SurgCancelNote")%>" ID="Text18"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("IPEducationDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtIPEducationNA value=1 <% If objRS("IPEducationNA") Then Response.Write "CHECKED"%> ID="Checkbox8">N/A
												<%End If%></td>
							<td >In-patient Education</td>
							<td ></td>
							<td  align="center"><input type=text name=txtIPEducationDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("IPEducationDate")%>" ID="Text17"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboIPEducationID >
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("IPEducationID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop

							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtIPEducationNote size=29 maxlength=250 value="<%=objRS("IPEducationNote")%>" ID="Text18"></td>

						</tr>

						<tr>
							<td align="center" ><%If Len(objRS("PostOpVisitDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPostOpVisitNA value=1 <% If objRS("PostOpVisitNA") Then Response.Write "CHECKED"%> ID="Checkbox9">N/A
												<%End If%></td>
							<td bgcolor="#dbdbdb">Post-op surgeon visit made for <input type=text name=txtPostOpAppointDate size=8 onBlur="validate_date(this,'Clinic Date')" value="<%=objRS("PostOpAppointDate")%>" >
							with Dr.
							<%objRS3.MoveFirst%>
							<select name=cboPostOpSurgeonUPIN>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("PostOpSurgeonUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>


							<td ></td>
							<td  align="center"><input type=text name=txtPostOpVisitDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PostOpVisitDate")%>" ID="Text20"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboPostOpVisitID ID="Select7">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("PostOpVisitID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop


							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtPostOpVisitNote size=29 maxlength=250 value="<%=objRS("PostOpVisitNote")%>" ID="Text21"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("PostOpLabDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPostOpLabNA value=1 <% If objRS("PostOpLabNA") Then Response.Write "CHECKED"%> ID="Checkbox10">N/A
												<%End If%></td>
							<td>Post-op Labs</td>
							<td ></td>
							<td  align="center"><input type=text name=txtPostOpLabDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PostOpLabDate")%>" ID="Text23"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboPostOpLabID ID="Select8">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("PostOpLabID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							'Close and dereference database objects
							'objRSAll.Close
							'Set objRSALl = Nothing
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtPostOpLabNote size=29 maxlength=250 value="<%=objRS("PostOpLabNote")%>" ID="Text24"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("ReleaseMedRecDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtReleaseMedRecNA value=1 <% If objRS("ReleaseMedRecNA") Then Response.Write "CHECKED"%> ID="Checkbox28">N/A
												<%End If%></td>
							<td  bgcolor="#dbdbdb">Release of Information Sent</td>
							<td ></td>
							<td  align="center"><input type=text name=txtReleaseMedRecDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ReleaseMedRecDate")%>" ID="Text44"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboReleaseMedRecID ID="Select10">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("ReleaseMedRecID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							'Close and dereference database objects
							objRSAll.Close
							Set objRSALl = Nothing
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtReleaseMedRecNote size=29 maxlength=250 value="<%=objRS("ReleaseMedRecNote")%>" ID="Text45"></td>

						</tr>

					</table>
					<%If FullAccess then%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><input type=reset name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset"></form></td>
						</tr>
					</table>
					<%End If%>
				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

' *******************************************************************************************************
' * Step3: Display the wu a selected Liver Donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" and objRS2("Organ")="Liver"  Then
			If Request.Form("Action") = "Update" Then

					If Len(Request.Form("txtABO"))>0 then
					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select DonorPatientID from DonorClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into DonorClinical (DonorPatientID, ReferralID) Values (" &CStr(Request.QueryString("ID")) & ", " &CStr(Request.QueryString("Referral")) & ")"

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

					'Set required variables
					adCmdText = 1



					'Start building the SQL string to update insurance table
					strSQL = "UPDATE DonorClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", ABO = '" & Cstr(Request.Form("txtABO")) & "'"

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

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Workup SET "

					'Add the value to the SQL string
					strSQL = strSQL & " WLastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ", DirectRef = '" &Cstr(Request.Form("txtRefDirected"))&"' "
					strSQL = strSQL & ", SurgeonUPIN = '" &Cstr(Request.Form("cboUPIN")) & "'"
					If Len(Request.Form("cboNurseID"))=0 Then
						strSQL = strSQL & ", NurseCoordID = Null"
					Else
						strSQL = strSQL & ", NurseCoordID = " &Cstr(Request.Form("cboNurseID")) & " "
					End If
					strSQL = strSQL & ", Via = '" &Cstr(Request.Form("txtVia")) & "'"
					If Len(Request.Form("cboEmployeeID"))=0 Then
						strSQL = strSQL & ", EmployeeID = Null "
					Else strSQL = strSQL & ", EmployeeID = " &Cstr(Request.Form("cboEmployeeID")) & " "
					End If
					strSQL = strSQL & ", ReferralReason = '" &Cstr(newstr(Request.Form("txtReason"))) & "'"
					If Len(Request.Form("txtInitialDenyDate"))>0 Then
						strSQL = strSQL & ", Transferred = '"
						strSQL = strSQL & Cstr(Request.Form("txtInitialDenyDate")) & "'"
						strSQL = strSQL & ", TransferList = '" &Cstr(Request.Form("txtTransferList")) & "'"

					End If
					If Request.Form("txtMDReviewOutcome")="Denied" Then
						strSQL = strSQL & ", Transferred = '"
						strSQL = strSQL & Cstr(Request.Form("txtMDReviewDate")) & "'"
						strSQL = strSQL & ", TransferList = 'Medically ruled out'"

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
					strSQL = "UPDATE WorkupDonor SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

					If Request.Form("txtInitialLetterNA")=1 Then
					strSQL = strSQL & ", InitialLetterNA = 1 "
					Else strSQL = strSQL & ", InitialLetterNA = 0 "
					End If
					If Len(Request.Form("txtInitialLetterDate"))=0 Then
						strSQL = strSQL & ", InitialLetterDate = Null"
					Else
					strSQL = strSQL & ", InitialLetterDate = '"& Cstr(Request.Form("txtInitialLetterDate")) & "'"
					End If
					If Len(Request.Form("cboInitialLetterID"))=0 Then
						strSQL = strSQL & ", InitialLetterID = Null"
					Else
					strSQL = strSQL & ", InitialLetterID = " &Cstr(Request.Form("cboInitialLetterID")) & " "
					End If
					strSQL = strSQL & ", InitialLetterNote = '" &Cstr(newstr(Request.Form("txtInitialLetterNote"))) & "' "


					If Request.Form("txtNoResponseLetterNA")=1 Then
					strSQL = strSQL & ", NoResponseLetterNA = 1 "
					Else strSQL = strSQL & ", NoResponseLetterNA = 0 "
					End If
					If Len(Request.Form("txtNoResponseLetterDate"))=0 Then
						strSQL = strSQL & ", NoResponseLetterDate = Null"
					Else
					strSQL = strSQL & ", NoResponseLetterDate = '"& Cstr(Request.Form("txtNoResponseLetterDate")) & "'"
					End If
					If Len(Request.Form("cboNoResponseLetterID"))=0 Then
						strSQL = strSQL & ", NoResponseLetterID = Null"
					Else
					strSQL = strSQL & ", NoResponseLetterID = " &Cstr(Request.Form("cboNoResponseLetterID")) & " "
					End If
					strSQL = strSQL & ", NoResponseLetterNote = '" &Cstr(newstr(Request.Form("txtNoResponseLetterNote"))) & "' "

					If Request.Form("txtReviewLetterNA")=1 Then
					strSQL = strSQL & ", ReviewLetterNA = 1 "
					Else strSQL = strSQL & ", ReviewLetterNA = 0 "
					End If
					If Len(Request.Form("txtReviewLetterDate"))=0 Then
						strSQL = strSQL & ", ReviewLetterDate = Null"
					Else
					strSQL = strSQL & ", ReviewLetterDate = '"& Cstr(Request.Form("txtReviewLetterDate")) & "'"
					End If
					If Len(Request.Form("cboReviewLetterID"))=0 Then
						strSQL = strSQL & ", ReviewLetterID = Null"
					Else
					strSQL = strSQL & ", ReviewLetterID = " &Cstr(Request.Form("cboReviewLetterID")) & " "
					End If
					strSQL = strSQL & ", ReviewLetterNote = '" &Cstr(newstr(Request.Form("txtReviewLetterNote"))) & "' "
					strSQL = strSQL & ", MDReviewOutcome = '" &Cstr(newstr(Request.Form("txtMDReviewOutcome"))) & "' "

					If Request.Form("txtInitialDenyNA")=1 Then
					strSQL = strSQL & ", InitialDenyNA = 1 "
					Else strSQL = strSQL & ", InitialDenyNA = 0 "
					End If
					If Len(Request.Form("txtInitialDenyDate"))=0 Then
						strSQL = strSQL & ", InitialDenyDate = Null"
					Else
					strSQL = strSQL & ", InitialDenyDate = '"& Cstr(Request.Form("txtInitialDenyDate")) & "'"
					End If
					If Len(Request.Form("cboInitialDenyID"))=0 Then
						strSQL = strSQL & ", InitialDenyID = Null"
					Else
					strSQL = strSQL & ", InitialDenyID = " &Cstr(Request.Form("cboInitialDenyID")) & " "
					End If
					strSQL = strSQL & ", InitialDenyNote = '" &Cstr(newstr(Request.Form("txtTransferList"))) & "' "

					If Request.Form("txtInfoSentNA")=1 Then
					strSQL = strSQL & ", InfoSentNA = 1 "
					Else strSQL = strSQL & ", InfoSentNA = 0 "
					End If
					If Len(Request.Form("txtInfoSentDate"))=0 Then
						strSQL = strSQL & ", InfoSentDate = Null"
					Else
					strSQL = strSQL & ", InfoSentDate = '"& Cstr(Request.Form("txtInfoSentDate")) & "'"
					End If
					If Len(Request.Form("txtInfoSentReportDate"))=0 Then
						strSQL = strSQL & ", InfoSentReportDate = Null"
					Else
					strSQL = strSQL & ", InfoSentReportDate = '"& Cstr(Request.Form("txtInfoSentReportDate")) & "'"
					End If

					If Len(Request.Form("cboInfoSentID"))=0 Then
						strSQL = strSQL & ", InfoSentID = Null"
					Else
					strSQL = strSQL & ", InfoSentID = " &Cstr(Request.Form("cboInfoSentID")) & " "
					End If
					strSQL = strSQL & ", InfoSentNote = '" &Cstr(newstr(Request.Form("txtInfoSentNote"))) & "' "
					If Request.Form("txtDemoRecdNA")=1 Then
					strSQL = strSQL & ", DemoRecdNA = 1 "
					Else strSQL = strSQL & ", DemoRecdNA = 0 "
					End If
					If Len(Request.Form("txtDemoRecdDate"))=0 Then
						strSQL = strSQL & ", DemoRecdDate = Null"
					Else
					strSQL = strSQL & ", DemoRecdDate = '"& Cstr(Request.Form("txtDemoRecdDate")) & "'"
					End If
					If Len(Request.Form("txtDemoRecdReportDate"))=0 Then
						strSQL = strSQL & ", DemoRecdReportDate = Null"
					Else
					strSQL = strSQL & ", DemoRecdReportDate = '"& Cstr(Request.Form("txtDemoRecdReportDate")) & "'"
					End If

					If Len(Request.Form("cboDemoRecdID"))=0 Then
						strSQL = strSQL & ", DemoRecdID = Null"
					Else
					strSQL = strSQL & ", DemoRecdID = " &Cstr(Request.Form("cboDemoRecdID")) & " "
					End If
					strSQL = strSQL & ", DemoRecdNote = '" &Cstr(newstr(Request.Form("txtDemoRecdNote"))) & "' "
					If Request.Form("txtABOTestNA")=1 Then
					strSQL = strSQL & ", ABOTestNA = 1 "
					Else strSQL = strSQL & ", ABOTestNA = 0 "
					End If
					If Len(Request.Form("txtABOTestDate"))=0 Then
						strSQL = strSQL & ", ABOTestDate = Null"
					Else
					strSQL = strSQL & ", ABOTestDate = '"& Cstr(Request.Form("txtABOTestDate")) & "'"
					End If
					If Len(Request.Form("txtABOTestReportDate"))=0 Then
						strSQL = strSQL & ", ABOTestReportDate = Null"
					Else
					strSQL = strSQL & ", ABOTestReportDate = '"& Cstr(Request.Form("txtABOTestReportDate")) & "'"
					End If

					If Len(Request.Form("cboABOTestID"))=0 Then
						strSQL = strSQL & ", ABOTestID = Null"
					Else
					strSQL = strSQL & ", ABOTestID = " &Cstr(Request.Form("cboABOTestID")) & " "
					End If
					strSQL = strSQL & ", ABOTestNote = '" &Cstr(newstr(Request.Form("txtABOTestNote"))) & "' "
					If Request.Form("txtHPRecdNA")=1 Then
					strSQL = strSQL & ", HPRecdNA = 1 "
					Else strSQL = strSQL & ", HPRecdNA = 0 "
					End If
					If Len(Request.Form("txtHPRecdDate"))>0 Then
						strSQL = strSQL & ", HPRecdDate = '"& Cstr(Request.Form("txtHPRecdDate")) & "'"
					End If
					If Len(Request.Form("txtHPRecdReportDate"))=0 Then
						strSQL = strSQL & ", HPRecdReportDate = Null"
					Else
					strSQL = strSQL & ", HPRecdReportDate = '"& Cstr(Request.Form("txtHPRecdReportDate")) & "'"
					End If

					If Len(Request.Form("cboHPRecdID"))=0 Then
						strSQL = strSQL & ", HPRecdID = Null"
					Else
					strSQL = strSQL & ", HPRecdID = " &Cstr(Request.Form("cboHPRecdID")) & " "
					End If
					strSQL = strSQL & ", HPRecdNote = '" &Cstr(newstr(Request.Form("txtHPRecdNote"))) & "' "


					If Request.Form("txtColonoscopyNA")=1 Then
					strSQL = strSQL & ", ColonoscopyNA = 1"
					Else strSQL = strSQL & ", ColonoscopyNA = 0 "
					End If
					If Len(Request.Form("txtColonoscopyDate"))>0 Then
						strSQL = strSQL & ", ColonoscopyDate = '"& Cstr(Request.Form("txtColonoscopyDate")) & "'"
					End If
					If Len(Request.Form("cboColonoscopyID"))=0 Then
						strSQL = strSQL & ", ColonoscopyID = Null"
					Else
					strSQL = strSQL & ", ColonoscopyID = " &Cstr(Request.Form("cboColonoscopyID")) & " "
					End If
					strSQL = strSQL & ", ColonoscopyNote = '" &Cstr(newstr(Request.Form("txtColonoscopyNote"))) & "' "

					If Request.Form("txtConsentSignedNA")=1 Then
					strSQL = strSQL & ", ConsentSignedNA = 1"
					Else strSQL = strSQL & ", ConsentSignedNA = 0 "
					End If
					If Len(Request.Form("txtConsentSignedDate"))>0 Then
						strSQL = strSQL & ", ConsentSignedDate = '"& Cstr(Request.Form("txtConsentSignedDate")) & "'"
					End If
					If Len(Request.Form("cboConsentSignedID"))=0 Then
						strSQL = strSQL & ", ConsentSignedID = Null"
					Else
					strSQL = strSQL & ", ConsentSignedID = " &Cstr(Request.Form("cboConsentSignedID")) & " "
					End If
					strSQL = strSQL & ", ConsentSignedNote = '" &Cstr(newstr(Request.Form("txtConsentSignedNote"))) & "' "

					If Request.Form("txtSCSignedNA")=1 Then
					strSQL = strSQL & ", SCSignedNA = 1"
					Else strSQL = strSQL & ", SCSignedNA = 0 "
					End If
					If Len(Request.Form("txtSCSignedDate"))>0 Then
						strSQL = strSQL & ", SCSignedDate = '"& Cstr(Request.Form("txtSCSignedDate")) & "'"
					End If
					If Len(Request.Form("cboSCSignedID"))=0 Then
						strSQL = strSQL & ", SCSignedID = Null"
					Else
					strSQL = strSQL & ", SCSignedID = " &Cstr(Request.Form("cboSCSignedID")) & " "
					End If
					strSQL = strSQL & ", SCSignedNote = '" &Cstr(newstr(Request.Form("txtSCSignedNote"))) & "' "

					If Request.Form("txtTestsRequestedNA")=1 Then
					strSQL = strSQL & ", TestsRequestedNA = 1 "
					Else strSQL = strSQL & ", TestsRequestedNA = 0 "
					End If
					If Len(Request.Form("txtTestsRequestedDate"))=0 Then
						strSQL = strSQL & ", TestsRequestedDate = Null"
					Else
					strSQL = strSQL & ", TestsRequestedDate = '"& Cstr(Request.Form("txtTestsRequestedDate")) & "'"
					End If

					If Len(Request.Form("cboTestsRequestedID"))=0 Then
						strSQL = strSQL & ", TestsRequestedID = Null"
					Else
					strSQL = strSQL & ", TestsRequestedID = " &Cstr(Request.Form("cboTestsRequestedID")) & " "
					End If
					strSQL = strSQL & ", TestsRequestedNote = '" &Cstr(newstr(Request.Form("txtTestsRequestedNote"))) & "' "

					If Request.Form("txtClinicNA")=1 Then
					strSQL = strSQL & ", ClinicNA = 1"
					Else strSQL = strSQL & ", ClinicNA = 0"
					End If
					If Len(Request.Form("txtClinicDate"))=0 Then
						strSQL = strSQL & ", ClinicDate = Null"
					Else
					strSQL = strSQL & ", ClinicDate = '"& Cstr(Request.Form("txtClinicDate")) & "'"
					End If
					If Len(Request.Form("txtClinicReportDate"))=0 Then
						strSQL = strSQL & ", ClinicReportDate = Null"
					Else
					strSQL = strSQL & ", ClinicReportDate = '"& Cstr(Request.Form("txtClinicReportDate")) & "'"
					End If

					If Len(Request.Form("txtClinicAppointDate"))=0 Then
						strSQL = strSQL & ", ClinicAppointDate = Null"
					Else
					strSQL = strSQL & ", ClinicAppointDate = '"& Cstr(Request.Form("txtClinicAppointDate")) & "'"
					End If
					If Len(Request.Form("cboClinicID"))=0 Then
						strSQL = strSQL & ", ClinicID = Null"
					Else
					strSQL = strSQL & ", ClinicID = " &Cstr(Request.Form("cboClinicID")) & " "
					End If
					strSQL = strSQL & ", ClinicNote = '" &Cstr(newstr(Request.Form("txtClinicNote"))) & "' "
					strSQL = strSQL & ", ClinicSurgeonUPIN = '" &Cstr(Request.Form("cboClinicSurgeonUPIN")) & "'"


					If Request.Form("txtRegNA")=1 Then
					strSQL = strSQL & ", RegNA = 1"
					Else strSQL = strSQL & ", RegNA = 0"
					End If
					If Len(Request.Form("txtRegDate"))=0 Then
						strSQL = strSQL & ", RegDate = Null"
					Else
					strSQL = strSQL & ", RegDate = '"& Cstr(Request.Form("txtRegDate")) & "'"
					End If
					If Len(Request.Form("txtRegReportDate"))=0 Then
						strSQL = strSQL & ", RegReportDate = Null"
					Else
					strSQL = strSQL & ", RegReportDate = '"& Cstr(Request.Form("txtRegReportDate")) & "'"
					End If

					If Len(Request.Form("cboRegID"))=0 Then
						strSQL = strSQL & ", RegID = Null"
					Else
					strSQL = strSQL & ", RegID = " &Cstr(Request.Form("cboRegID")) & " "
					End If
					strSQL = strSQL & ", RegNote = '" &Cstr(newstr(Request.Form("txtRegNote"))) & "' "
					If Request.Form("txtPayorsNA")=1 Then
					strSQL = strSQL & ", PayorsNA = 1"
					Else strSQL = strSQL & ", PayorsNA = 0 "
					End If
					If Len(Request.Form("txtPayorsDate"))=0 Then
						strSQL = strSQL & ", PayorsDate = Null"
					Else
					strSQL = strSQL & ", PayorsDate = '"& Cstr(Request.Form("txtPayorsDate")) & "'"
					End If
					If Len(Request.Form("cboPayorsID"))=0 Then
						strSQL = strSQL & ", PayorsID = Null"
					Else
					strSQL = strSQL & ", PayorsID = " &Cstr(Request.Form("cboPayorsID")) & " "
					End If
					strSQL = strSQL & ", PayorsNote = '" &Cstr(newstr(Request.Form("txtPayorsNote"))) & "' "

					If Request.Form("txtMDReviewNA")=1 Then
					strSQL = strSQL & ", MDReviewNA = 1"
					Else strSQL = strSQL & ", MDReviewNA = 0 "
					End If
					If Len(Request.Form("txtMDReviewDate"))=0 Then
						strSQL = strSQL & ", MDReviewDate = Null"
					Else
					strSQL = strSQL & ", MDReviewDate = '"& Cstr(Request.Form("txtMDReviewDate")) & "'"
					End If
					If Len(Request.Form("cboMDReviewID"))=0 Then
						strSQL = strSQL & ", MDReviewID = Null"
					Else
					strSQL = strSQL & ", MDReviewID = " &Cstr(Request.Form("cboMDReviewID")) & " "
					End If
					strSQL = strSQL & ", MDReviewNote = '" &Cstr(newstr(Request.Form("txtMDReviewNote"))) & "' "

					If Request.Form("txtMRCPLiverNA")=1 Then
					strSQL = strSQL & ", MRCPLiverNA = 1"
					Else strSQL = strSQL & ", MRCPLiverNA = 0 "
					End If
					If Len(Request.Form("txtMRCPLiverDate"))=0 Then
						strSQL = strSQL & ", MRCPLiverDate = Null"
					Else
					strSQL = strSQL & ", MRCPLiverDate = '"& Cstr(Request.Form("txtMRCPLiverDate")) & "'"
					End If
					If Len(Request.Form("cboMRCPLiverID"))=0 Then
						strSQL = strSQL & ", MRCPLiverID = Null"
					Else
					strSQL = strSQL & ", MRCPLiverID = " &Cstr(Request.Form("cboMRCPLiverID")) & " "
					End If
					strSQL = strSQL & ", MRCPLiverNote = '" &Cstr(newstr(Request.Form("txtMRCPLiverNote"))) & "' "

					If Request.Form("txtCTAbdNA")=1 Then
					strSQL = strSQL & ", CTAbdNA = 1"
					Else strSQL = strSQL & ", CTAbdNA = 0 "
					End If
					If Len(Request.Form("txtCTAbdDate"))=0 Then
						strSQL = strSQL & ", CTAbdDate = Null"
					Else
					strSQL = strSQL & ", CTAbdDate = '"& Cstr(Request.Form("txtCTAbdDate")) & "'"
					End If
					If Len(Request.Form("cboCTAbdID"))=0 Then
						strSQL = strSQL & ", CTAbdID = Null"
					Else
					strSQL = strSQL & ", CTAbdID = " &Cstr(Request.Form("cboCTAbdID")) & " "
					End If
					strSQL = strSQL & ", CTAbdNote = '" &Cstr(newstr(Request.Form("txtCTAbdNote"))) & "' "

					If Request.Form("txtPharmacyNA")=1 Then
					strSQL = strSQL & ", PharmacyNA = 1"
					Else strSQL = strSQL & ", PharmacyNA = 0 "
					End If
					If Len(Request.Form("txtPharmacyDate"))=0 Then
						strSQL = strSQL & ", PharmacyDate = Null"
					Else
					strSQL = strSQL & ", PharmacyDate = '"& Cstr(Request.Form("txtPharmacyDate")) & "'"
					End If
					If Len(Request.Form("cboPharmacyID"))=0 Then
						strSQL = strSQL & ", PharmacyID = Null"
					Else
					strSQL = strSQL & ", PharmacyID = " &Cstr(Request.Form("cboPharmacyID")) & " "
					End If
					strSQL = strSQL & ", PharmacyNote = '" &Cstr(newstr(Request.Form("txtPharmacyNote"))) & "' "

					If Request.Form("txtHIVNA")=1 Then
					strSQL = strSQL & ", HIVNA = 1"
					Else strSQL = strSQL & ", HIVNA = 0 "
					End If
					If Len(Request.Form("txtHIVDate"))=0 Then
						strSQL = strSQL & ", HIVDate = Null"
					Else
					strSQL = strSQL & ", HIVDate = '"& Cstr(Request.Form("txtHIVDate")) & "'"
					End If
					If Len(Request.Form("cboHIVID"))=0 Then
						strSQL = strSQL & ", HIVID = Null"
					Else
					strSQL = strSQL & ", HIVID = " &Cstr(Request.Form("cboHIVID")) & " "
					End If
					strSQL = strSQL & ", HIVNote = '" &Cstr(newstr(Request.Form("txtHIVNote"))) & "' "


					If Request.Form("txtNutritionNA")=1 Then
					strSQL = strSQL & ", NutritionNA = 1"
					Else strSQL = strSQL & ", NutritionNA = 0 "
					End If
					If Len(Request.Form("txtNutritionDate"))=0 Then
						strSQL = strSQL & ", NutritionDate = Null"
					Else
					strSQL = strSQL & ", NutritionDate = '"& Cstr(Request.Form("txtNutritionDate")) & "'"
					End If
					If Len(Request.Form("cboNutritionID"))=0 Then
						strSQL = strSQL & ", NutritionID = Null"
					Else
					strSQL = strSQL & ", NutritionID = " &Cstr(Request.Form("cboNutritionID")) & " "
					End If
					strSQL = strSQL & ", NutritionNote = '" &Cstr(newstr(Request.Form("txtNutritionNote"))) & "' "

					If Request.Form("txtPsychNA")=1 Then
					strSQL = strSQL & ", PsychNA = 1"
					Else strSQL = strSQL & ", PsychNA = 0 "
					End If
					If Len(Request.Form("txtPsychDate"))=0 Then
						strSQL = strSQL & ", PsychDate = Null"
					Else
					strSQL = strSQL & ", PsychDate = '"& Cstr(Request.Form("txtPsychDate")) & "'"
					End If
					If Len(Request.Form("cboPsychID"))=0 Then
						strSQL = strSQL & ", PsychID = Null"
					Else
					strSQL = strSQL & ", PsychID = " &Cstr(Request.Form("cboPsychID")) & " "
					End If
					strSQL = strSQL & ", PsychNote = '" &Cstr(newstr(Request.Form("txtPsychNote"))) & "' "

					If Request.Form("txtMSCVisitNA")=1 Then
					strSQL = strSQL & ", MSCVisitNA = 1 "
					Else strSQL = strSQL & ", MSCVisitNA = 0"
					End If
					If Len(Request.Form("txtMSCVisitDate"))=0 Then
						strSQL = strSQL & ", MSCVisitDate = Null"
					Else
					strSQL = strSQL & ", MSCVisitDate = '"& Cstr(Request.Form("txtMSCVisitDate")) & "'"
					End If
					If Len(Request.Form("txtDonorAppointDate"))=0 Then
						strSQL = strSQL & ", DonorAppointDate = Null"
					Else
					strSQL = strSQL & ", DonorAppointDate = '"& Cstr(Request.Form("txtDonorAppointDate")) & "'"
					End If


					If Len(Request.Form("cboMSCVisitID"))=0 Then
						strSQL = strSQL & ", MSCVisitID = Null"
					Else
					strSQL = strSQL & ", MSCVisitID = " &Cstr(Request.Form("cboMSCVisitID")) & " "
					End If
					strSQL = strSQL & ", MSCVisitNote = '" &Cstr(newstr(Request.Form("txtMSCVisitNote"))) & "' "



					If Request.Form("txtAddTestNA")=1 Then
					strSQL = strSQL & ", AddTestNA = 1"
					Else strSQL = strSQL & ", AddTestNA = 0"
					End If
					If Len(Request.Form("txtAddTestDate"))=0 Then
						strSQL = strSQL & ", AddTestDate = Null"
					Else
					strSQL = strSQL & ", AddTestDate = '"& Cstr(Request.Form("txtAddTestDate")) & "'"
					End If
					If Len(Request.Form("cboAddTestID"))=0 Then
						strSQL = strSQL & ", AddTestID = Null"
					Else
					strSQL = strSQL & ", AddTestID = " &Cstr(Request.Form("cboAddTestID")) & " "
					End If
					strSQL = strSQL & ", AddTestNote = '" &Cstr(newstr(Request.Form("txtAddTestNote"))) & "' "

					If Request.Form("txtPCCNoteInsNA")=1 Then
					strSQL = strSQL & ", PCCNoteInsNA = 1"
					Else strSQL = strSQL & ", PCCNoteInsNA = 0"
					End If
					If Len(Request.Form("txtPCCNoteInsDate"))=0 Then
						strSQL = strSQL & ", PCCNoteInsDate = Null"
					Else
					strSQL = strSQL & ", PCCNoteInsDate = '"& Cstr(Request.Form("txtPCCNoteInsDate")) & "'"
					End If
					If Len(Request.Form("cboPCCNoteInsID"))=0 Then
						strSQL = strSQL & ", PCCNoteInsID = Null"
					Else
					strSQL = strSQL & ", PCCNoteInsID = " &Cstr(Request.Form("cboPCCNoteInsID")) & " "
					End If
					strSQL = strSQL & ", PCCNoteInsNote = '" &Cstr(newstr(Request.Form("txtPCCNoteInsNote"))) & "' "



					If Request.Form("txtIDAPreOpNA")=1 Then
					strSQL = strSQL & ", IDAPreOpNA = 1"
					Else strSQL = strSQL & ", IDAPreOpNA = 0"
					End If
					If Len(Request.Form("txtIDAPreOpDate"))=0 Then
						strSQL = strSQL & ", IDAPreOpDate = Null"
					Else
					strSQL = strSQL & ", IDAPreOpDate = '"& Cstr(Request.Form("txtIDAPreOpDate")) & "'"
					End If
					If Len(Request.Form("cboIDAPreOpID"))=0 Then
						strSQL = strSQL & ", IDAPreOpID = Null"
					Else
					strSQL = strSQL & ", IDAPreOpID = " &Cstr(Request.Form("cboIDAPreOpID")) & " "
					End If
					strSQL = strSQL & ", IDAPreOpNote = '" &Cstr(newstr(Request.Form("txtIDAPreOpNote"))) & "' "


					If Request.Form("txtCXRNA")=1 Then
					strSQL = strSQL & ", CXRNA = 1"
					Else strSQL = strSQL & ", CXRNA = 0"
					End If
					If Len(Request.Form("txtCXRDate"))=0 Then
						strSQL = strSQL & ", CXRDate = Null"
					Else
					strSQL = strSQL & ", CXRDate = '"& Cstr(Request.Form("txtCXRDate")) & "'"
					End If
					If Len(Request.Form("cboCXRID"))=0 Then
						strSQL = strSQL & ", CXRID = Null"
					Else
					strSQL = strSQL & ", CXRID = " &Cstr(Request.Form("cboCXRID")) & " "
					End If
					strSQL = strSQL & ", CXRNote = '" &Cstr(newstr(Request.Form("txtCXRNote"))) & "' "


					If Request.Form("txtSurgicalConsentNA")=1 Then
					strSQL = strSQL & ", SurgicalConsentNA = 1"
					Else strSQL = strSQL & ", SurgicalConsentNA = 0"
					End If
					If Len(Request.Form("txtSurgicalConsentDate"))=0 Then
						strSQL = strSQL & ", SurgicalConsentDate = Null"
					Else
					strSQL = strSQL & ", SurgicalConsentDate = '"& Cstr(Request.Form("txtSurgicalConsentDate")) & "'"
					End If
					If Len(Request.Form("cboSurgicalConsentID"))=0 Then
						strSQL = strSQL & ", SurgicalConsentID = Null"
					Else
					strSQL = strSQL & ", SurgicalConsentID = " &Cstr(Request.Form("cboSurgicalConsentID")) & " "
					End If
					strSQL = strSQL & ", SurgicalConsentNote = '" &Cstr(newstr(Request.Form("txtSurgicalConsentNote"))) & "' "



					If Request.Form("txtAnesthesiaNA")=1 Then
					strSQL = strSQL & ", AnesthesiaNA = 1"
					Else strSQL = strSQL & ", AnesthesiaNA = 0"
					End If
					If Len(Request.Form("txtAnesthesiaDate"))=0 Then
						strSQL = strSQL & ", AnesthesiaDate = Null"
					Else
					strSQL = strSQL & ", AnesthesiaDate = '"& Cstr(Request.Form("txtAnesthesiaDate")) & "'"
					End If
					If Len(Request.Form("cboAnesthesiaID"))=0 Then
						strSQL = strSQL & ", AnesthesiaID = Null"
					Else
					strSQL = strSQL & ", AnesthesiaID = " &Cstr(Request.Form("cboAnesthesiaID")) & " "
					End If
					strSQL = strSQL & ", AnesthesiaNote = '" &Cstr(newstr(Request.Form("txtAnesthesiaNote"))) & "' "


					If Request.Form("txtCommitteeNA")=1 Then
					strSQL = strSQL & ", CommitteeNA = 1"
					Else strSQL = strSQL & ", CommitteeNA = 0"
					End If
					If Len(Request.Form("txtCommitteeDate"))=0 Then
						strSQL = strSQL & ", CommitteeDate = Null"
					Else
					strSQL = strSQL & ", CommitteeDate = '"& Cstr(Request.Form("txtCommitteeDate")) & "'"
					End If
					If Len(Request.Form("cboCommitteeID"))=0 Then
						strSQL = strSQL & ", CommitteeID = Null"
					Else
					strSQL = strSQL & ", CommitteeID = " &Cstr(Request.Form("cboCommitteeID")) & " "
					End If
					strSQL = strSQL & ", CommitteeNote = '" &Cstr(newstr(Request.Form("txtCommitteeNote"))) & "' "




					If Request.Form("txtECHONA")=1 Then
					strSQL = strSQL & ", ECHONA = 1"
					Else strSQL = strSQL & ", ECHONA = 0"
					End If
					If Len(Request.Form("txtECHODate"))=0 Then
						strSQL = strSQL & ", ECHODate = Null"
					Else
					strSQL = strSQL & ", ECHODate = '"& Cstr(Request.Form("txtECHODate")) & "'"
					End If
					If Len(Request.Form("cboECHOID"))=0 Then
						strSQL = strSQL & ", ECHOID = Null"
					Else
					strSQL = strSQL & ", ECHOID = " &Cstr(Request.Form("cboECHOID")) & " "
					End If
					strSQL = strSQL & ", ECHONote = '" &Cstr(newstr(Request.Form("txtECHONote"))) & "' "


					If Request.Form("txtCMSPolicyNA")=1 Then
					strSQL = strSQL & ", CMSPolicyNA = 1"
					Else strSQL = strSQL & ", CMSPolicyNA = 0"
					End If
					If Len(Request.Form("txtCMSPolicyDate"))=0 Then
						strSQL = strSQL & ", CMSPolicyDate = Null"
					Else
					strSQL = strSQL & ", CMSPolicyDate = '"& Cstr(Request.Form("txtCMSPolicyDate")) & "'"
					End If
					If Len(Request.Form("cboCMSPolicyID"))=0 Then
						strSQL = strSQL & ", CMSPolicyID = Null"
					Else
					strSQL = strSQL & ", CMSPolicyID = " &Cstr(Request.Form("cboCMSPolicyID")) & " "
					End If
					strSQL = strSQL & ", CMSPolicyNote = '" &Cstr(newstr(Request.Form("txtCMSPolicyNote"))) & "' "

					If Request.Form("txtBloodDonationNA")=1 Then
					strSQL = strSQL & ", BloodDonationNA = 1"
					Else strSQL = strSQL & ", BloodDonationNA = 0"
					End If
					If Len(Request.Form("txtBloodDonationDate"))=0 Then
						strSQL = strSQL & ", BloodDonationDate = Null"
					Else
					strSQL = strSQL & ", BloodDonationDate = '"& Cstr(Request.Form("txtBloodDonationDate")) & "'"
					End If
					If Len(Request.Form("cboBloodDonationID"))=0 Then
						strSQL = strSQL & ", BloodDonationID = Null"
					Else
					strSQL = strSQL & ", BloodDonationID = " &Cstr(Request.Form("cboBloodDonationID")) & " "
					End If
					strSQL = strSQL & ", BloodDonationNote = '" &Cstr(newstr(Request.Form("txtBloodDonationNote"))) & "' "


					If Request.Form("txtLabsNA")=1 Then
					strSQL = strSQL & ", LabsNA = 1"
					Else strSQL = strSQL & ", LabsNA = 0"
					End If
					If Len(Request.Form("txtLabsDate"))=0 Then
						strSQL = strSQL & ", LabsDate = Null"
					Else
					strSQL = strSQL & ", LabsDate = '"& Cstr(Request.Form("txtLabsDate")) & "'"
					End If
					If Len(Request.Form("cboLabsID"))=0 Then
						strSQL = strSQL & ", LabsID = Null"
					Else
					strSQL = strSQL & ", LabsID = " &Cstr(Request.Form("cboLabsID")) & " "
					End If
					strSQL = strSQL & ", LabsNote = '" &Cstr(newstr(Request.Form("txtLabsNote"))) & "' "


					If Request.Form("txtRNReviewNA")=1 Then
					strSQL = strSQL & ", RNReviewNA = 1"
					Else strSQL = strSQL & ", RNReviewNA = 0"
					End If
					If Len(Request.Form("txtRNReviewDate"))=0 Then
						strSQL = strSQL & ", RNReviewDate = Null"
					Else
					strSQL = strSQL & ", RNReviewDate = '"& Cstr(Request.Form("txtRNReviewDate")) & "'"
					End If
					If Len(Request.Form("cboRNReviewID"))=0 Then
						strSQL = strSQL & ", RNReviewID = Null"
					Else
					strSQL = strSQL & ", RNReviewID = " &Cstr(Request.Form("cboRNReviewID")) & " "
					End If
					strSQL = strSQL & ", RNReviewNote = '" &Cstr(newstr(Request.Form("txtRNReviewNote"))) & "' "


					If Request.Form("txtEKGNA")=1 Then
					strSQL = strSQL & ", EKGNA = 1"
					Else strSQL = strSQL & ", EKGNA = 0"
					End If
					If Len(Request.Form("txtEKGDate"))=0 Then
						strSQL = strSQL & ", EKGDate = Null"
					Else
					strSQL = strSQL & ", EKGDate = '"& Cstr(Request.Form("txtEKGDate")) & "'"
					End If
					If Len(Request.Form("cboEKGID"))=0 Then
						strSQL = strSQL & ", EKGID = Null"
					Else
					strSQL = strSQL & ", EKGID = " &Cstr(Request.Form("cboEKGID")) & " "
					End If
					strSQL = strSQL & ", EKGNote = '" &Cstr(newstr(Request.Form("txtEKGNote"))) & "' "



					If Request.Form("txtSocialWorkNA")=1 Then
					strSQL = strSQL & ", SocialWorkNA = 1"
					Else strSQL = strSQL & ", SocialWorkNA = 0"
					End If
					If Len(Request.Form("txtSocialWorkDate"))=0 Then
						strSQL = strSQL & ", SocialWorkDate = Null"
					Else
					strSQL = strSQL & ", SocialWorkDate = '"& Cstr(Request.Form("txtSocialWorkDate")) & "'"
					End If
					If Len(Request.Form("cboSocialWorkID"))=0 Then
						strSQL = strSQL & ", SocialWorkID = Null"
					Else
					strSQL = strSQL & ", SocialWorkID = " &Cstr(Request.Form("cboSocialWorkID")) & " "
					End If
					strSQL = strSQL & ", SocialWorkNote = '" &Cstr(newstr(Request.Form("txtSocialWorkNote"))) & "' "

					If Request.Form("txtSurgeonVisitNA")=1 Then
					strSQL = strSQL & ", SurgeonVisitNA = 1"
					Else strSQL = strSQL & ", SurgeonVisitNA = 0"
					End If
					If Len(Request.Form("txtSurgeonVisitDate"))=0 Then
						strSQL = strSQL & ", SurgeonVisitDate = Null"
					Else
					strSQL = strSQL & ", SurgeonVisitDate = '"& Cstr(Request.Form("txtSurgeonVisitDate")) & "'"
					End If

					If Len(Request.Form("txtSurgeonAppointDate"))=0 Then
						strSQL = strSQL & ", SurgeonAppointDate = Null"
					Else
					strSQL = strSQL & ", SurgeonAppointDate = '"& Cstr(Request.Form("txtSurgeonAppointDate")) & "'"
					End If

					strSQL = strSQL & ", SurgeonVisitNote = '" &Cstr(newstr(Request.Form("txtSurgeonVisitNote"))) & "' "
					If Len(Request.Form("cboSurgeonVisitID"))=0 Then
						strSQL = strSQL & ", SurgeonVisitID = Null"
					Else
					strSQL = strSQL & ", SurgeonVisitID = " &Cstr(Request.Form("cboSurgeonVisitID")) & " "
					End If





					If Request.Form("txtBiopsyNA")=1 Then
					strSQL = strSQL & ", BiopsyNA = 1"
					Else strSQL = strSQL & ", BiopsyNA = 0"
					End If
					If Len(Request.Form("txtBiopsyDate"))=0 Then
						strSQL = strSQL & ", BiopsyDate = Null"
					Else
					strSQL = strSQL & ", BiopsyDate = '"& Cstr(Request.Form("txtBiopsyDate")) & "'"
					End If
					If Len(Request.Form("cboBiopsyID"))=0 Then
						strSQL = strSQL & ", BiopsyID = Null"
					Else
					strSQL = strSQL & ", BiopsyID = " &Cstr(Request.Form("cboBiopsyID")) & " "
					End If
					strSQL = strSQL & ", BiopsyNote = '" &Cstr(newstr(Request.Form("txtBiopsyNote"))) & "' "


					If Request.Form("txtIDAConsentSignedNA")=1 Then
					strSQL = strSQL & ", IDAConsentSignedNA = 1"
					Else strSQL = strSQL & ", IDAConsentSignedNA = 0"
					End If
					If Len(Request.Form("txtIDAConsentSignedDate"))=0 Then
						strSQL = strSQL & ", IDAConsentSignedDate = Null"
					Else
					strSQL = strSQL & ", IDAConsentSignedDate = '"& Cstr(Request.Form("txtIDAConsentSignedDate")) & "'"
					End If
					If Len(Request.Form("cboIDAConsentSignedID"))=0 Then
						strSQL = strSQL & ", IDAConsentSignedID = Null"
					Else
					strSQL = strSQL & ", IDAConsentSignedID = " &Cstr(Request.Form("cboIDAConsentSignedID")) & " "
					End If
					strSQL = strSQL & ", IDAConsentSignedNote = '" &Cstr(newstr(Request.Form("txtIDAConsentSignedNote"))) & "' "


					If Request.Form("txtCrossmatchNA")=1 Then
					strSQL = strSQL & ", CrossmatchNA = 1"
					Else strSQL = strSQL & ", CrossmatchNA = 0"
					End If
					If Len(Request.Form("txtCrossmatchDate"))=0 Then
						strSQL = strSQL & ", CrossmatchDate = Null"
					Else
					strSQL = strSQL & ", CrossmatchDate = '"& Cstr(Request.Form("txtCrossmatchDate")) & "'"
					End If
					If Len(Request.Form("cboCrossmatchID"))=0 Then
						strSQL = strSQL & ", CrossmatchID = Null"
					Else
					strSQL = strSQL & ", CrossmatchID = " &Cstr(Request.Form("cboCrossmatchID")) & " "
					End If
					strSQL = strSQL & ", CrossmatchNote = '" &Cstr(newstr(Request.Form("txtCrossmatchNote"))) & "' "

					If Request.Form("txtFinalSerologyNA")=1 Then
					strSQL = strSQL & ", FinalSerologyNA = 1"
					Else strSQL = strSQL & ", FinalSerologyNA = 0"
					End If
					If Len(Request.Form("txtFinalSerologyDate"))=0 Then
						strSQL = strSQL & ", FinalSerologyDate = Null"
					Else
					strSQL = strSQL & ", FinalSerologyDate = '"& Cstr(Request.Form("txtFinalSerologyDate")) & "'"
					End If


					If Len(Request.Form("cboFinalSerologyID"))=0 Then
						strSQL = strSQL & ", FinalSerologyID = Null"
					Else
					strSQL = strSQL & ", FinalSerologyID = " &Cstr(Request.Form("cboFinalSerologyID")) & " "
					End If
					strSQL = strSQL & ", FinalSerologyNote = '" &Cstr(newstr(Request.Form("txtFinalSerologyNote"))) & "' "

					If Request.Form("txtPreOpVisitNA")=1 Then
					strSQL = strSQL & ", PreOpVisitNA = 1"
					Else strSQL = strSQL & ", PreOpVisitNA = 0"
					End If
					If Len(Request.Form("txtPreOpVisitDate"))=0 Then
						strSQL = strSQL & ", PreOpVisitDate = Null"
					Else
					strSQL = strSQL & ", PreOpVisitDate = '"& Cstr(Request.Form("txtPreOpVisitDate")) & "'"
					End If
					If Len(Request.Form("cboPreOpVisitID"))=0 Then
						strSQL = strSQL & ", PreOpVisitID = Null"
					Else
					strSQL = strSQL & ", PreOpVisitID = " &Cstr(Request.Form("cboPreOpVisitID")) & " "
					End If
					strSQL = strSQL & ", PreOpVisitNote = '" &Cstr(newstr(Request.Form("txtPreOpVisitNote"))) & "' "


					If Request.Form("txtIPEducationNA")=1 Then
					strSQL = strSQL & ", IPEducationNA = 1"
					Else strSQL = strSQL & ", IPEducationNA = 0"
					End If
					If Len(Request.Form("txtIPEducationDate"))=0 Then
						strSQL = strSQL & ", IPEducationDate = Null"
					Else
					strSQL = strSQL & ", IPEducationDate = '"& Cstr(Request.Form("txtIPEducationDate")) & "'"
					End If
					If Len(Request.Form("txtIPEducationReportDate"))=0 Then
						strSQL = strSQL & ", IPEducationReportDate = Null"
					Else
					strSQL = strSQL & ", IPEducationReportDate = '"& Cstr(Request.Form("txtIPEducationReportDate")) & "'"
					End If

					If Len(Request.Form("cboIPEducationID"))=0 Then
						strSQL = strSQL & ", IPEducationID = Null"
					Else
					strSQL = strSQL & ", IPEducationID = " &Cstr(Request.Form("cboIPEducationID")) & " "
					End If
					strSQL = strSQL & ", IPEducationNote = '" &Cstr(newstr(Request.Form("txtIPEducationNote"))) & "' "

					If Request.Form("txtPostOpVisitNA")=1 Then
					strSQL = strSQL & ", PostOpVisitNA = 1"
					Else strSQL = strSQL & ", PostOpVisitNA = 0"
					End If
					If Len(Request.Form("txtPostOpVisitDate"))=0 Then
						strSQL = strSQL & ", PostOpVisitDate = Null"
					Else
					strSQL = strSQL & ", PostOpVisitDate = '"& Cstr(Request.Form("txtPostOpVisitDate")) & "'"
					End If
					If Len(Request.Form("txtPostOpAppointDate"))=0 Then
						strSQL = strSQL & ", PostOpAppointDate = Null"
					Else
					strSQL = strSQL & ", PostOpAppointDate = '"& Cstr(Request.Form("txtPostOpAppointDate")) & "'"
					End If
					If Len(Request.Form("txtPostOpVisitReportDate"))=0 Then
						strSQL = strSQL & ", PostOpVisitReportDate = Null"
					Else
					strSQL = strSQL & ", PostOpVisitReportDate = '"& Cstr(Request.Form("txtPostOpVisitReportDate")) & "'"
					End If

					If Len(Request.Form("cboPostOpVisitID"))=0 Then
						strSQL = strSQL & ", PostOpVisitID = Null"
					Else
					strSQL = strSQL & ", PostOpVisitID = " &Cstr(Request.Form("cboPostOpVisitID")) & " "
					End If
					strSQL = strSQL & ", PostOpVisitNote = '" &Cstr(newstr(Request.Form("txtPostOpVisitNote"))) & "' "
					strSQL = strSQL & ", PostOpSurgeonUPIN = '" &Cstr(Request.Form("cboPostOpSurgeonUPIN")) & "'"

					If Request.Form("txtPostOpLabNA")=1 Then
					strSQL = strSQL & ", PostOpLabNA = 1"
					Else strSQL = strSQL & ", PostOpLabNA = 0"
					End If
					If Len(Request.Form("txtPostOpLabDate"))=0 Then
						strSQL = strSQL & ", PostOpLabDate = Null"
					Else
					strSQL = strSQL & ", PostOpLabDate = '"& Cstr(Request.Form("txtPostOpLabDate")) & "'"
					End If

					If Len(Request.Form("cboPostOpLabID"))=0 Then
						strSQL = strSQL & ", PostOpLabID = Null"
					Else
					strSQL = strSQL & ", PostOpLabID = " &Cstr(Request.Form("cboPostOpLabID")) & " "
					End If
					strSQL = strSQL & ", PostOpLabNote = '" &Cstr(newstr(Request.Form("txtPostOpLabNote"))) & "' "



					If Request.Form("txt6mosFollowupNA")=1 Then
					strSQL = strSQL & ", [6mosFollowupNA] = 1"
					Else strSQL = strSQL & ", [6mosFollowupNA]= 0"
					End If
					If Len(Request.Form("txt6mosFollowupDate"))=0 Then
						strSQL = strSQL & ", [6mosFollowupDate] = Null"
					Else
					strSQL = strSQL & ", [6mosFollowupDate] = '"& Cstr(Request.Form("txt6mosFollowupDate")) & "'"
					End If

					If Len(Request.Form("cbo6mosFollowupID"))=0 Then
						strSQL = strSQL & ", [6mosFollowupID] = Null"
					Else
					strSQL = strSQL & ", [6mosFollowupID] = " &Cstr(Request.Form("cbo6mosFollowupID")) & " "
					End If
					strSQL = strSQL & ", [6mosFollowupNote] = '" &Cstr(newstr(Request.Form("txt6mosFollowupNote"))) & "' "


					If Request.Form("txt1yrFollowupNA")=1 Then
					strSQL = strSQL & ", [1yrFollowupNA] = 1"
					Else strSQL = strSQL & ", [1yrFollowupNA]= 0"
					End If
					If Len(Request.Form("txt1yrFollowupDate"))=0 Then
						strSQL = strSQL & ", [1yrFollowupDate] = Null"
					Else
					strSQL = strSQL & ", [1yrFollowupDate] = '"& Cstr(Request.Form("txt1yrFollowupDate")) & "'"
					End If

					If Len(Request.Form("cbo1yrFollowupID"))=0 Then
						strSQL = strSQL & ", [1yrFollowupID] = Null"
					Else
					strSQL = strSQL & ", [1yrFollowupID] = " &Cstr(Request.Form("cbo1yrFollowupID")) & " "
					End If
					strSQL = strSQL & ", [1yrFollowupNote] = '" &Cstr(newstr(Request.Form("txt1yrFollowupNote"))) & "' "



					If Request.Form("txtReleaseMedRecNA")=1 Then
					strSQL = strSQL & ", ReleaseMedRecNA = 1"
					Else strSQL = strSQL & ", ReleaseMedRecNA = 0"
					End If
					If Len(Request.Form("txtReleaseMedRecDate"))=0 Then
						strSQL = strSQL & ", ReleaseMedRecDate = Null"
					Else
					strSQL = strSQL & ", ReleaseMedRecDate = '"& Cstr(Request.Form("txtReleaseMedRecDate")) & "'"
					End If
					If Len(Request.Form("txtReleaseMedRecReportDate"))=0 Then
						strSQL = strSQL & ", ReleaseMedRecReportDate = Null"
					Else
					strSQL = strSQL & ", ReleaseMedRecReportDate = '"& Cstr(Request.Form("txtReleaseMedRecReportDate")) & "'"
					End If

					If Len(Request.Form("cboReleaseMedRecID"))=0 Then
						strSQL = strSQL & ", ReleaseMedRecID = Null"
					Else
					strSQL = strSQL & ", ReleaseMedRecID = " &Cstr(Request.Form("cboReleaseMedRecID")) & " "
					End If
					strSQL = strSQL & ", ReleaseMedRecNote = '" &Cstr(newstr(Request.Form("txtReleaseMedRecNote"))) & "' "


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


					'Add H&P to Regulations

					If Len(Request.Form("txtHPRecdDate"))>0 Then


					'Add to Regulations screen when H&P appointment date entered

					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy "
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'H&P','" & Cstr(Request.Form("txtHPRecdDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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

					'Add mammo and pap smear and BP and colonoscopy to additional studies and to Regulations



					If Len(Request.Form("txtColonoscopyDate"))>0 Then


					'Add to Regulations screen when Colonoscopy appointment date entered

					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy "
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Colonoscopy','" & Cstr(Request.Form("txtColonoscopyDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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


				End If


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qWorkupDonor"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select ReferralID from WorkupDonor Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into WorkupDonor (ReferralID) Values (" &CStr(Request.QueryString("Referral")) & ")"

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
							<td width="30%"><form action="wuPerReferral.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td width="30%"><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td width="30%"><p>Referred on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" width="40%">Is Referral directed to specific attending?</td>
							<td width="25%"><input type=radio name=txtRefDirected value=Yes <% If objRS("DirectRef")="Yes" Then Response.Write "CHECKED"%> > Yes
							<input type=radio name=txtRefDirected  value=No <% If objRS("DirectRef")="No" Then Response.Write "CHECKED"%> > No</td>

							<td  bgcolor="#dbdbdb" width="12%">Attending: </td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
								%>
							<td width="25%"><select name=cboUPIN>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("SurgeonUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop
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
							<%=objRSNurse("EmployLName")&", "& objRSNurse("EmployFName")%></option>
							<%
							objRSNurse.MoveNext
							Loop
							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing%>
							</select></td>
							<td bgcolor="#dbdbdb">Donor Type</td>
							<td  ><%=objRS("DonorAgree")%></td>
						</tr>

					</table>
					<hr>
					<%If FullAccess then%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr>
							<td><input type=reset name=btnSubmit value="Save" ID="Submit1">
								<Input Type="reset" Value="Reset" ID="Reset6" NAME="Reset1"></td>
						</tr>
					</table>
					<%End If%>
					<b>PHASE 1: DONOR PRE-SCREENING</b>
					<table  border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb">Done</td>
							<td  align="center" bgcolor="#dbdbdb">Task</td>
							<td ></td>
							<td  align="center" bgcolor="#dbdbdb">Date</td>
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
							objRSAll.Open "Select * from Employees where EmployeeID in (243, 171, 229,665, 517 , 683, 668,517) Order by EmployLName, EmployFName", Oconn, 1, 3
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
							<td width="2%"></td>
							<td width="27%" ><input size=29 maxlength=250  name=txtReason value="<%=objRS("ReferralReason")%>"></td>

						</tr>
						<tr>
							<td width="10%" align="center" ><%If Len(objRS("PayorsDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPayorsNA value=1 <% If objRS("PayorsNA") Then Response.Write "CHECKED"%> ID="Checkbox94">
												<%End If%></td>
							<td width="30%" bgcolor="#dbdbdb" >Notification of financial clearance for donor workup</td>
							<td width="2%"></td>
							<td width="10%" align="center"><input type=text name=txtPayorsDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PayorsDate")%>" ID="Text48"></td>
							<td width="2%"></td>
							<td width="15%">
							<%objRSAll.MoveFirst%>
							<select name=cboPayorsID ID="Select65">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("PayorsID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td width="2%"></td>
							<td width="27%"><input type=text name=txtPayorsNote size=29 maxlength=250 value="<%=objRS("PayorsNote")%>" ID="Text49"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("ReviewLetterDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtReviewLetterNA value=1 <% If objRS("ReviewLetterNA") Then Response.Write "CHECKED"%> ID="Checkbox96">
												<%End If%></td>
							<td  >Sent info packet with consent to review</td>
							<td ></td>
							<td  align="center"><input type=text name=txtReviewLetterDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ReviewLetterDate")%>" ID="Text52"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboReviewLetterID ID="Select67">
							<option></option>
							<%
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("ReviewLetterID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop


							%>
							</select></td>
							<td ></td>
							<td ><a href="../reports/letterLiverDonorMDReview.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Type=<%=objRS("MDReviewOutcome")%>" target="report">Preview Letter to Patient</a>
							<input type=text name=txtReviewLetterNote size=29 maxlength=250 value="<%=objRS("ReviewLetterNote")%>" ID="Text53">



							</td>

						</tr>

						<tr>
							<td  align="center" ><%If Len(objRS("DemoRecdDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtDemoRecdNA value=1 <% If objRS("DemoRecdNA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td bgcolor="#dbdbdb" >Donor intake info entered</td>
							<td ></td>
							<td  align="center"><input type=text name=txtDemoRecdDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("DemoRecdDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboDemoRecdID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("DemoRecdID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtDemoRecdNote size=29 maxlength=250 value="<%=objRS("DemoRecdNote")%>"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("ABOTestDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtABOTestNA value=1 <% If objRS("ABOTestNA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td >ABO documentation: <Select name=txtABO >
											<Option <% If objRS("ABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS("ABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("ABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("ABO")="AB" Then Response.Write "Selected"%>>AB
											<Option <% If objRS("ABO")="A1" Then Response.Write "Selected"%>>A1
											<Option <% If objRS("ABO")="A2" Then Response.Write "Selected"%>>A2
											<Option <% If objRS("ABO")="A1B" Then Response.Write "Selected"%>>A1B
											<Option <% If objRS("ABO")="A2B" Then Response.Write "Selected"%>>A2B
											</Select></td>
							<td ></td>
							<td  align="center"><input type=text name=txtABOTestDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ABOTestDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboABOTestID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("ABOTestID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtABOTestNote size=29 maxlength=250 value="<%=objRS("ABOTestNote")%>"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("HPRecdDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtHPRecdNA value=1 <% If objRS("HPRecdNA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td bgcolor="#dbdbdb" >H&P reviewed (from within 12 mos) including BMI</td>
							<td ></td>

							<td  align="center"><input type=text name=txtHPRecdDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("HPRecdDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboHPRecdID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("HPRecdID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtHPRecdNote size=29 maxlength=250 value="<%=objRS("HPRecdNote")%>"></td>

						</tr>
						<tr>
							<td width="10%" align="center" ><%If Len(objRS("RegDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtRegNA value=1 <% If objRS("RegNA") Then Response.Write "CHECKED"%> ID="Checkbox98">
												<%End If%></td>
							<td width="30%">UWMC registration</td>
							<td width="2%"></td>
							<td width="10%" align="center"><input type=text name=txtRegDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("RegDate")%>" ID="Text56"></td>
							<td width="2%"></td>
							<td width="15%">
							<%objRSAll.MoveFirst%>
							<select name=cboRegID ID="Select69">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("RegID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
%>
							</select></td>
							<td width="2%"></td>
							<td width="27%"><a href="../reports/memoreg.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Patient Reg Memo</a>
						  	<br><a href="../reports/memoRegChildren.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" target="report">Preview Children's Reg Memo</a>
						  	  <input type=text name=txtRegNote size=29 maxlength=250 value="<%=objRS("RegNote")%>" ID="Text57"></td>

						</tr>
						<tr>
							<td align="center" ><%If objRS("SCSignedNA") Then %>
														<font face="Wingdings" size="+2">ü</font>
														<input type="hidden" name="txtSCSignedNA" value=1>
												<%Else%> <input type=checkbox name=txtSCSignedNA value=1 <% If objRS("SCSignedNA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td bgcolor="#dbdbdb" >Selection Criteria form signed</td>
							<td ></td>

							<td  align="center"><input type=text name=txtSCSignedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("SCSignedDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboSCSignedID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("SCSignedID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtSCSignedNote size=29 maxlength=250 value="<%=objRS("SCSignedNote")%>"></td>

						</tr>
						<tr>
							<td align="center" ><%If objRS("ConsentSignedNA") Then %>
														<font face="Wingdings" size="+2">ü</font>
														<input type="hidden" name="txtConsentSignedNA" value=1>
												<%Else%> <input type=checkbox name=txtConsentSignedNA value=1 <% If objRS("ConsentSignedNA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td  >Informed acknowledgement consent for eval signed</td>
							<td ></td>

							<td  align="center"><input type=text name=txtConsentSignedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ConsentSignedDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboConsentSignedID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("ConsentSignedID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtConsentSignedNote size=29 maxlength=250 value="<%=objRS("ConsentSignedNote")%>"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("IDAConsentSignedDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtIDAConsentSignedNA value=1 <% If objRS("IDAConsentSignedNA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td bgcolor="#dbdbdb" >LDLT IDA consent signed</td>
							<td ></td>

							<td  align="center"><input type=text name=txtIDAConsentSignedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("IDAConsentSignedDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboIDAConsentSignedID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("IDAConsentSignedID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtIDAConsentSignedNote size=29 maxlength=250 value="<%=objRS("IDAConsentSignedNote")%>"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("MDReviewDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtMDReviewNA value=1 <% If objRS("MDReviewNA") Then Response.Write "CHECKED"%> ID="Checkbox95">
												<%End If%></td>
							<td  >Info reviewed and allowed to proceed with Phase 2</td>
							<td ></td>
							<td align="center"><input type=text name=txtMDReviewDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("MDReviewDate")%>" ID="Text50"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboMDReviewID ID="Select66">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("MDReviewID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtMDReviewNote size=29 maxlength=250 value="<%=objRS("MDReviewNote")%>" ID="Text51"></td>

						</tr>

						</table>
						<b>PHASE 2: DONOR EVALUATION (TO BE SCHEDULED IN A 3 DAY PERIOD)</b>
						<table  border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table15">
						<tr>
							<td  align="center" ><%If Len(objRS("LabsDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtLabsNA value=1 <% If objRS("LabsNA") Then Response.Write "CHECKED"%> ID="Checkbox97">
												<%End If%></td>

							<td bgcolor="#dbdbdb">Labs drawn and initial serology completed</td>
							<td ></td>
							<td align="center"><input type=text name=txtLabsDate size=9 maxlength=10 onBlur="validate_date(this,'Labs Date')" value="<%=objRS("LabsDate")%>" ID="Text46"></td>

							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboLabsID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("LabsID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtLabsNote size=29 maxlength=250 value="<%=objRS("LabsNote")%>" ID="Text47"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("rnreviewDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtrnreviewNA value=1 <% If objRS("rnreviewNA") Then Response.Write "CHECKED"%> ID="Checkbox92">
												<%End If%></td>
							<td   >Liver RN Coordinator visit</td>
							<td ></td>
							<td align="center"><input type=text name=txtrnreviewDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("rnreviewDate")%>" ID="Text70"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cbornreviewID ID="Select11">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("rnreviewID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtrnreviewNote size=29 maxlength=250 value="<%=objRS("rnreviewNote")%>" ID="Text71"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("MSCVisitDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtMSCVisitNA value=1 <% If objRS("MSCVisitNA") Then Response.Write "CHECKED"%> ID="Checkbox99">
												<%End If%></td>
							<td  bgcolor="#dbdbdb" >Hepatologist visit on<input type=text name=txtDonorAppointDate size=8 onBlur="validate_date(this,'Donor Date')" value="<%=objRS("DonorAppointDate")%>" ID="Text58"></td>
							<td ></td>
							<td align="center"><input type=text name=txtMSCVisitDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("MSCVisitDate")%>" ID="Text59"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboMSCVisitID ID="Select70">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("MSCVisitID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtMSCVisitNote size=29 maxlength=250 value="<%=objRS("MSCVisitNote")%>" ID="Text60"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("SocialWorkDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtSocialWorkNA value=1 <% If objRS("SocialWorkNA") Then Response.Write "CHECKED"%> ID="Checkbox93">
												<%End If%></td>
							<td   >Donor Advocate Team visit</td>
							<td ></td>
							<td align="center"><input type=text name=txtSocialWorkDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("SocialWorkDate")%>" ID="Text69"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboSocialWorkID ID="Select14">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("SocialWorkID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtSocialWorkNote size=29 maxlength=250 value="<%=objRS("SocialWorkNote")%>" ID="Text72"></td>

						</tr>

						<tr>
							<td  align="center" ><%If Len(objRS("PharmacyDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPharmacyNA value=1 <% If objRS("PharmacyNA") Then Response.Write "CHECKED"%> ID="Checkbox104">
												<%End If%></td>
							<td  bgcolor="#dbdbdb" >Pharmacy appt</td>
							<td ></td>
							<td align="center"><input type=text name=txtPharmacyDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PharmacyDate")%>" ID="Text75"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboPharmacyID ID="Select68">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("PharmacyID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtPharmacyNote size=29 maxlength=250 value="<%=objRS("PharmacyNote")%>" ID="Text76"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("NutritionDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtNutritionNA value=1 <% If objRS("NutritionNA") Then Response.Write "CHECKED"%> ID="Checkbox112">
												<%End If%></td>
							<td   >Dietician appt</td>
							<td ></td>
							<td align="center"><input type=text name=txtNutritionDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("NutritionDate")%>" ID="Text178"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboNutritionID ID="Select81">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("NutritionID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtNutritionNote size=29 maxlength=250 value="<%=objRS("NutritionNote")%>" ID="Text179"></td>

						</tr>

						<tr>
							<td  align="center" ><%If Len(objRS("CTAbdDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtCTAbdNA value=1 <% If objRS("CTAbdNA") Then Response.Write "CHECKED"%> ID="Checkbox105">
												<%End If%></td>
							<td bgcolor="#dbdbdb"   >CT Abdomen protocol</td>
							<td ></td>
							<td align="center"><input type=text name=txtCTAbdDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("CTAbdDate")%>" ID="Text77"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboCTAbdID ID="Select75">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("CTAbdID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtCTAbdNote size=29 maxlength=250 value="<%=objRS("CTAbdNote")%>" ID="Text78"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("MRCPLiverDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtMRCPLiverNA value=1 <% If objRS("MRCPLiverNA") Then Response.Write "CHECKED"%> ID="Checkbox106">
												<%End If%></td>
							<td   >MRCP protocol</td>
							<td ></td>
							<td align="center"><input type=text name=txtMRCPLiverDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("MRCPLiverDate")%>" ID="Text79"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboMRCPLiverID ID="Select76">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("MRCPLiverID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtMRCPLiverNote size=29 maxlength=250 value="<%=objRS("MRCPLiverNote")%>" ID="Text80"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("InfoSentDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtRNConsultNA value=1 <% If objRS("InfoSentNA") Then Response.Write "CHECKED"%> ID="Checkbox100">
												<%End If%></td>
							<td bgcolor="#dbdbdb"  >QOL questionnaire</td>
							<td ></td>
							<td  align="center"><input type=text name=txtInfoSentDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("InfoSentDate")%>" ID="Text61"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboInfoSentID ID="Select71">
							<option></option>
							<%
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("InfoSentID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop


							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtInfoSentNote size=29 maxlength=250 value="<%=objRS("InfoSentNote")%>" ID="Text62"></td>


						</tr>
						<tr>
							<td  align="center" ><%If  objRS("SurgeonVisitNA") Then %>
													<input type="hidden" name="txtSurgeonVisitNA" value=1>
												   <font face="Wingdings" size="+2">ü</font>
											   <%Else%> <input type=checkbox name=txtSurgeonVisitNA value=1 <% If objRS("SurgeonVisitNA") Then Response.Write "CHECKED"%> ID="Checkbox111">

												<%End If%></td>
							<td  >Tx surgeon visit on<input type=text name=txtSurgeonAppointDate size=8 onBlur="validate_date(this,'Donor Date')" value="<%=objRS("SurgeonAppointDate")%>" ID="Text55"></td>
							<td ></td>
							<td align="center"><input type=text name=txtSurgeonVisitDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("SurgeonVisitDate")%>" ID="Text68"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboSurgeonVisitID ID="Select73">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("SurgeonVisitID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtSurgeonVisitNote size=29 maxlength=250 value="<%=objRS("SurgeonVisitNote")%>" ID="Text54"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("ColonoscopyDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtColonoscopyNA value=1 <% If objRS("ColonoscopyNA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td bgcolor="#dbdbdb" >Cancer screening (PAP/mammo/colonoscopy)</td>
							<td ></td>

							<td  align="center"><input type=text name=txtColonoscopyDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ColonoscopyDate")%>"></td>

							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboColonoscopyID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("ColonoscopyID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtColonoscopyNote size=29 maxlength=250 value="<%=objRS("ColonoscopyNote")%>"></td>

						</tr>
						</table>
						<b>PHASE 3: DIAGNOSTIC TESTS (AFTER 30 DAYS COOL OFF)</b>
						<table  border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table16">
						<tr>
							<td  align="center" ><%If Len(objRS("CXRDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtCXRNA value=1 <% If objRS("CXRNA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td bgcolor="#dbdbdb">CXR 2v</td>
							<td></td>
							<td  align="center"><input type=text name=txtCXRDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("CXRDate")%>" ID="Text83"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboCXRID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("CXRID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtCXRNote size=29 maxlength=250 value="<%=objRS("CXRNote")%>" ID="Text84"></td>


						</tr><tr>
							<td  align="center" ><%If Len(objRS("EKGDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtEKGNA value=1 <% If objRS("EKGNA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td >EKG </td>
							<td></td>
							<td  align="center"><input type=text name=txtEKGDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("EKGDate")%>" ID="Text82"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboEKGID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("EKGID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtEKGNote size=29 maxlength=250 value="<%=objRS("EKGNote")%>" ID="Text81"></td>


						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("CrossmatchDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtCrossmatchNA value=1 <% If objRS("CrossmatchNA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td bgcolor="#dbdbdb">ABO</td>
							<td ></td>
							<td  align="center"><input type=text name=txtCrossmatchDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("CrossmatchDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboCrossmatchID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("CrossmatchID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtCrossmatchNote size=29 maxlength=250 value="<%=objRS("CrossmatchNote")%>"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("AddTestDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtAddTestNA value=1 <% If objRS("AddTestNA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td >PFTs for smokers</td>
							<td ></td>
							<td  align="center"><input type=text name=txtAddTestDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("AddTestDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboAddTestID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("AddTestID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtAddTestNote size=29 maxlength=250 value="<%=objRS("AddTestNote")%>"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("AnesthesiaDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtAnesthesiaNA value=1 <% If objRS("AnesthesiaNA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td bgcolor="#dbdbdb">Anesthesia visit</td>
							<td ></td>
							<td  align="center"><input type=text name=txtAnesthesiaDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("AnesthesiaDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboAnesthesiaID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("AnesthesiaID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtAnesthesiaNote size=29 maxlength=250 value="<%=objRS("AnesthesiaNote")%>"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("HIVDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtHIVNA value=1 <% If objRS("HIVNA") Then Response.Write "CHECKED"%> ID="Checkbox113">
												<%End If%></td>
							<td  >ID appt</td>
							<td ></td>
							<td align="center"><input type=text name=txtHIVDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("HIVDate")%>" ID="Text180"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboHIVID ID="Select82">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("HIVID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtHIVNote size=29 maxlength=250 value="<%=objRS("HIVNote")%>" ID="Text181"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("PsychDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPsychNA value=1 <% If objRS("PsychNA") Then Response.Write "CHECKED"%> ID="Checkbox103">
												<%End If%></td>
							<td  bgcolor="#dbdbdb"  >Psychiatry appt</td>
							<td ></td>
							<td align="center"><input type=text name=txtPsychDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PsychDate")%>" ID="Text73"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboPsychID ID="Select15">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("PsychID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtPsychNote size=29 maxlength=250 value="<%=objRS("PsychNote")%>" ID="Text74"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("ECHODate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtECHONA value=1 <% If objRS("ECHONA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td >Echocardiogram </td>
							<td></td>
							<td  align="center"><input type=text name=txtECHODate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ECHODate")%>" ID="Text85"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboECHOID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("ECHOID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtECHONote size=29 maxlength=250 value="<%=objRS("ECHONote")%>" ID="Text86"></td>


						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("TestsRequestedDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtTestsRequestedNA value=1 <% If objRS("TestsRequestedNA") Then Response.Write "CHECKED"%> ID="Checkbox101">
												<%End If%></td>
							<td bgcolor="#dbdbdb">Stress Test (>50y/o)</td>
							<td></td>
							<td  align="center"><input type=text name=txtTestsRequestedDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("TestsRequestedDate")%>" ID="Text63"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboTestsRequestedID ID="Select72">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("TestsRequestedID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtTestsRequestedNote size=29 maxlength=250 value="<%=objRS("TestsRequestedNote")%>" ID="Text64"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("BiopsyDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtBiopsyNA value=1 <% If objRS("BiopsyNA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td >Liver bx (fatty liver, >50y/o, metabolic dz)</td>
							<td></td>
							<td  align="center"><input type=text name=txtBiopsyDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("BiopsyDate")%>" ID="Text91"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboBiopsyID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("BiopsyID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtBiopsyNote size=29 maxlength=250 value="<%=objRS("BiopsyNote")%>" ID="Text94"></td>


						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("SurgicalConsentDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtSurgicalConsentNA value=1 <% If objRS("SurgicalConsentNA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td bgcolor="#dbdbdb">Surgical evaluation consent</td>
							<td></td>
							<td  align="center"><input type=text name=txtSurgicalConsentDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("SurgicalConsentDate")%>" ID="Text95"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboSurgicalConsentID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("SurgicalConsentID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtSurgicalConsentNote size=29 maxlength=250 value="<%=objRS("SurgicalConsentNote")%>" ID="Text96"></td>


						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("CMSPolicyDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtCMSPolicyNA value=1 <% If objRS("CMSPolicyNA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td >Living Donor CMS policy</td>
							<td></td>
							<td  align="center"><input type=text name=txtCMSPolicyDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("CMSPolicyDate")%>" ID="Text97"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboCMSPolicyID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("CMSPolicyID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtCMSPolicyNote size=29 maxlength=250 value="<%=objRS("CMSPolicyNote")%>" ID="Text98"></td>


						</tr>
						</table>
						<b>PHASE 4: SELECTION COMMITTEE (WITHIN 1 WEEK OF EVAL)</b>
						<table  border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table13">


						<%strSQL1 = "Select * from max_adm.qFirstCommitteeConf Where ReferralID =" & Request.QueryString ("Referral") &""
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open strSQL1, Oconn, 1, 3
						%>

						<tr>
							<td align="center" ><%If Len(objRS("CommitteeDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtCommitteeNA value=1 <% If objRS("CommitteeNA") Then Response.Write "CHECKED"%> ID="Checkbox102">
												<%End If%></td>
							<td bgcolor="#dbdbdb">Presented at Selection Committee</td>
							<td ></td>
							<td  align="center"><input type=text name=txtCommitteeDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%if objRS1.EOF then response.Write objRS("CommitteeDate") else if len(objRS1("CommDate"))>0 then response.Write objRS1("CommDate") else response.Write objRS("CommitteeDate")%>" ID="Text66"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboCommitteeID ID="Select74">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("CommitteeID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtCommitteeNote size=29 maxlength=250 value="<%=objRS("CommitteeNote")%>" ID="Text67"></td>

						</tr>
						<%objRS1.Close
						Set objRS1 = Nothing
						%>
						<tr><td></td>
						<td>Completion of 30 days waiting period</td>
						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("BloodDonationDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtBloodDonationNA value=1 <% If objRS("BloodDonationNA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td bgcolor="#dbdbdb">Transfusion medicine for autologous blood donation</td>
							<td></td>
							<td  align="center"><input type=text name=txtBloodDonationDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("BloodDonationDate")%>" ID="Text65"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboBloodDonationID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("BloodDonationID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtBloodDonationNote size=29 maxlength=250 value="<%=objRS("BloodDonationNote")%>" ID="Text167"></td>


						</tr>

					</table>
						<b>PHASE 5: SURGERY PLANNING</b>
						<table  border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr>
							<td  align="center" ><%If Len(objRS("PCCNoteInsDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPCCNoteInsNA value=1 <% If objRS("PCCNoteInsNA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td bgcolor="#dbdbdb">Notify of surgery to recipient insurance
						        </td>
							<td ></td>
							<td  align="center"><input type=text name=txtPCCNoteInsDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PCCNoteInsDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboPCCNoteInsID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("PCCNoteInsID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtPCCNoteInsNote size=29 maxlength=250 value="<%=objRS("PCCNoteInsNote")%>"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("PreOpVisitDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPreOpVisitNA value=1 <% If objRS("PreOpVisitNA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td >Surgeon pre-op visit scheduled 2 weeks prior to donor surgery</td>
							<td ></td>
							<td  align="center"><input type=text name=txtPreOpVisitDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PreOpVisitDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboPreOpVisitID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("PreOpVisitID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop


							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtPreOpVisitNote size=29 maxlength=250 value="<%=objRS("PreOpVisitNote")%>"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("IDAPreOpDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtIDAPreOpNA value=1 <% If objRS("IDAPreOpNA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td bgcolor="#dbdbdb">IDA pre-op visit
						        </td>
							<td ></td>
							<td  align="center"><input type=text name=txtIDAPreOpDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("IDAPreOpDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboIDAPreOpID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("IDAPreOpID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop	%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtIDAPreOpNote size=29 maxlength=250 value="<%=objRS("IDAPreOpNote")%>"></td>

						</tr>
						<tr>
							<td  align="center" ><%If Len(objRS("FinalSerologyDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtFinalSerologyNA value=1 <% If objRS("FinalSerologyNA") Then Response.Write "CHECKED"%>>
												<%End If%></td>
							<td >Final serology testing completed within 28 days of donor surgery</td>
							<td ></td>
							<td  align="center"><input type=text name=txtFinalSerologyDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("FinalSerologyDate")%>"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboFinalSerologyID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("FinalSerologyID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop


							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtFinalSerologyNote size=29 maxlength=250 value="<%=objRS("FinalSerologyNote")%>"></td>

						</tr>
						</table>
						<b>PHASE 6: POST DONATION</b>
						<table  border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table17">
					    <tr>
							<td align="center" ><%If Len(objRS("PostOpLabDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPostOpLabNA value=1 <% If objRS("PostOpLabNA") Then Response.Write "CHECKED"%> ID="Checkbox107">
												<%End If%></td>
							<td bgcolor="#dbdbdb">1mo post-op liver US</td>
							<td ></td>
							<td  align="center"><input type=text name=txtPostOpLabDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PostOpLabDate")%>" ID="Text170"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboPostOpLabID ID="Select77">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("PostOpLabID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop

							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtPostOpLabNote size=29 maxlength=250 value="<%=objRS("PostOpLabNote")%>" ID="Text171"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("IPEducationDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtIPEducationNA value=1 <% If objRS("IPEducationNA") Then Response.Write "CHECKED"%> ID="Checkbox8">
												<%End If%></td>
							<td >Phone call monthly check up </td>
							<td ></td>
							<td  align="center"><input type=text name=txtIPEducationDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("IPEducationDate")%>" ID="Text17"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboIPEducationID >
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("IPEducationID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop

							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtIPEducationNote size=29 maxlength=250 value="<%=objRS("IPEducationNote")%>" ID="Text18"></td>

						</tr>

						<tr>
							<td align="center" ><%If Len(objRS("PostOpVisitDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtPostOpVisitNA value=1 <% If objRS("PostOpVisitNA") Then Response.Write "CHECKED"%> ID="Checkbox9">
												<%End If%></td>
							<td bgcolor="#dbdbdb">6mos post-op visit
							</td>

							<td ></td>
							<td  align="center"><input type=text name=txtPostOpVisitDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("PostOpVisitDate")%>" ID="Text20"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboPostOpVisitID ID="Select7">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("PostOpVisitID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop


							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtPostOpVisitNote size=29 maxlength=250 value="<%=objRS("PostOpVisitNote")%>" ID="Text21"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("6mosFollowupDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txt6mosFollowupNA value=1 <% If objRS("6mosFollowupNA") Then Response.Write "CHECKED"%> ID="Checkbox108">
												<%End If%></td>
							<td >QOL questionnaire at 6mos
							</td>

							<td ></td>
							<td  align="center"><input type=text name=txt6mosFollowupDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("6mosFollowupDate")%>" ID="Text172"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cbo6mosFollowupID ID="Select78">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("6mosFollowupID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop


							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txt6mosFollowupNote size=29 maxlength=250 value="<%=objRS("6mosFollowupNote")%>" ID="Text173"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("ClinicDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtClinicNA value=1 <% If objRS("ClinicNA") Then Response.Write "CHECKED"%> ID="Checkbox109">
												<%End If%></td>
							<td bgcolor="#dbdbdb">12mos post-op visit
							</td>

							<td ></td>
							<td  align="center"><input type=text name=txtClinicDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ClinicDate")%>" ID="Text174"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboClinicID ID="Select79">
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
							<td ><input type=text name=txtClinicNote size=29 maxlength=250 value="<%=objRS("ClinicNote")%>" ID="Text175"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("1yrFollowupDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txt1yrFollowupNA value=1 <% If objRS("1yrFollowupNA") Then Response.Write "CHECKED"%> ID="Checkbox110">
												<%End If%></td>
							<td >QOL questionnaire at 12mos
							</td>

							<td ></td>
							<td  align="center"><input type=text name=txt1yrFollowupDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("1yrFollowupDate")%>" ID="Text176"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cbo1yrFollowupID ID="Select80">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("1yrFollowupID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop					%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txt1yrFollowupNote size=29 maxlength=250 value="<%=objRS("1yrFollowupNote")%>" ID="Text177"></td>

						</tr>
						<tr>
							<td align="center" ><%If Len(objRS("ReleaseMedRecDate"))>0 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name=txtReleaseMedRecNA value=1 <% If objRS("ReleaseMedRecNA") Then Response.Write "CHECKED"%> ID="Checkbox28">
												<%End If%></td>
							<td bgcolor="#dbdbdb">Release of Information Sent</td>
							<td ></td>
							<td  align="center"><input type=text name=txtReleaseMedRecDate size=9 maxlength=10 onBlur="validate_date(this,'Date')" value="<%=objRS("ReleaseMedRecDate")%>" ID="Text44"></td>
							<td ></td>
							<td>
							<%objRSAll.MoveFirst%>
							<select name=cboReleaseMedRecID ID="Select10">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSAll.EOF%>
							<option value="<%=objRSAll("EmployeeID")%>" <% If objRS("ReleaseMedRecID")=objRSAll("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSAll("EmployLName")&", "& objRSAll("EmployFName")%></option>
							<%
							objRSAll.MoveNext
							Loop
							'Close and dereference database objects
							objRSAll.Close
							Set objRSALl = Nothing
							%>
							</select></td>
							<td ></td>
							<td ><input type=text name=txtReleaseMedRecNote size=29 maxlength=250 value="<%=objRS("ReleaseMedRecNote")%>" ID="Text45"></td>

						</tr>

					</table>
					<%If FullAccess then%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><input type=reset name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset"></form></td>
						</tr>
					</table>
					<%End If%>
				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing


		End If

		UserRS.Close
		Set UserRS=Nothing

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

