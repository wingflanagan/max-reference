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

</SCRIPT>


	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
			<tr>

					<p>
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
					Dim objRSMed
					Dim iDate
					Dim jDate
					Dim iblank
					Dim iAdd
					Dim previousValue
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					If Len(Request.QueryString ("IPID"))>0 Then
					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpageInPatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IPID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("IPID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					%>

					
				<td valign="top" width="597">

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

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><p>Admit Date: <font color="Red"><%=objRS2("AdmitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td ><p>Admit Reason: <font color="Red"><%=objRS2("Reason")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">
			<%ElseIf Len(Request.QueryString ("VID"))>0 Then
				Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientFUVisit"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "VID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("VID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					%>
					
				<td valign="top" width="597">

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
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><p>Visit Date: <font color="Red"><%=objRS2("VisitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td ><p>Physician: <font color="Red"><%=objRS2("FName")&" "&objRS2("LName")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">
			<%Else
					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					%>
					
				<td valign="top" width="597">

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
			<%End If

			If Request.Form("Action") = "Save" Then

				'Set required variables
				adCmdText = 1

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from Medication where (PatientID =" & Request.QueryString("ID")&" and Category='"&Request.Form("txtCategory")&"')", oConn, 1, 3

				Do While not objRS1.EOF
				'Start building the SQL string to update insurance table
				strSQL = "UPDATE Medication SET "

				'Add the value to the SQL string
				strSQL = strSQL & "StartDate = '"& Cstr(Request.Form("txtStartDate"&objRS1("MedID"))) & "'"

				If Len(Request.Form("txtStopDate"&objRS1("MedID")))>0 then
				strSQL = strSQL & ", StopDate = '"& Cstr(Request.Form("txtStopDate"&objRS1("MedID"))) & "'"
				Else
				strSQL = strSQL & ", StopDate = Null"
				End If

				strSQL = strSQL & ", Medication = '"& Cstr(Request.Form("txtMedication"&objRS1("MedID")))&"'"
				strSQL = strSQL & ", Dose = '"& Cstr(Request.Form("txtDose"&objRS1("MedID")))&"'"
				strSQL = strSQL & ", Route = '"& Cstr(Request.Form("txtRoute"&objRS1("MedID")))&"'"
				strSQL = strSQL & ", Comment = '"& Cstr(Request.Form("txtComment"&objRS1("MedID")))&"'"
				strSQL = strSQL & ", Updator = '" &Cstr(Session("user_id")) & "'"

				'Set the Where clause
				strSQL = strSQL & " Where (MedID =" & objRS1("MedID")&") "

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

				objRS1.MoveNext
				Loop

				objRS1.Close
				Set objRS1 = Nothing

				If Len(Request.Form("txtNewAntiStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Antibiotic','" &Session("user_id")& "','" &Session("user_id")& "' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiStartDate"))&"' "

					If Len(Request.Form("txtNewAntiStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiStopDate"))&"' "
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiMedication"))&"' "

					If Len(Request.Form("txtNewAntiDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiDose"))&"' "
					End If

					If Len(Request.Form("txtNewAntiRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiRoute"))&"' "
					End If

					If Len(Request.Form("txtNewAntiComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiComment"))&"' "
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
				If Len(Request.Form("txtNewAntiviralStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Antiviral','" &Session("user_id")& "','" &Session("user_id")& "' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiviralStartDate"))&"' "

					If Len(Request.Form("txtNewAntiviralStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiviralStopDate"))&"' "
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiviralMedication"))&"' "

					If Len(Request.Form("txtNewAntiviralDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiviralDose"))&"' "
					End If

					If Len(Request.Form("txtNewAntiviralRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiviralRoute"))&"' "
					End If

					If Len(Request.Form("txtNewAntiviralComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntiviralComment"))&"' "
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
				
				If Len(Request.Form("txtNewAntaStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Antacid','" &Session("user_id")& "','" &Session("user_id")& "' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntaStartDate"))&"' "

					If Len(Request.Form("txtNewAntaStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntaStopDate"))&"' "
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntaMedication"))&"' "

					If Len(Request.Form("txtNewAntaDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntaDose"))&"' "
					End If

					If Len(Request.Form("txtNewAntaRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntaRoute"))&"' "
					End If

					If Len(Request.Form("txtNewAntaComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntaComment"))&"' "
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

			If Len(Request.Form("txtNewLaxaStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Laxative','" &Session("user_id")& "','" &Session("user_id")& "' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewLaxaStartDate"))&"' "

					If Len(Request.Form("txtNewLaxaStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewLaxaStopDate"))&"' "
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewLaxaMedication"))&"' "

					If Len(Request.Form("txtNewLaxaDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewLaxaDose"))&"' "
					End If

					If Len(Request.Form("txtNewLaxaRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewLaxaRoute"))&"' "
					End If

					If Len(Request.Form("txtNewLaxaComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewLaxaComment"))&"' "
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

				If Len(Request.Form("txtNewThrombStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Anti-thrombosis','" &Session("user_id")& "','" &Session("user_id")& "' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewThrombStartDate"))&"' "

					If Len(Request.Form("txtNewThrombStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewThrombStopDate"))&"' "
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewThrombMedication"))&"' "

					If Len(Request.Form("txtNewThrombDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewThrombDose"))&"' "
					End If

					If Len(Request.Form("txtNewThrombRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewThrombRoute"))&"' "
					End If

					If Len(Request.Form("txtNewThrombComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewThrombComment"))&"' "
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
				If Len(Request.Form("txtNewVitamStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Vitamin/Mineral','" &Session("user_id")& "','" &Session("user_id")& "' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVitamStartDate"))&"' "

					If Len(Request.Form("txtNewVitamStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVitamStopDate"))&"' "
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVitamMedication"))&"' "

					If Len(Request.Form("txtNewVitamDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVitamDose"))&"' "
					End If

					If Len(Request.Form("txtNewVitamRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVitamRoute"))&"' "
					End If

					If Len(Request.Form("txtNewVitamComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVitamComment"))&"' "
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
				
				If Len(Request.Form("txtNewVaccineStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Vaccine','" &Session("user_id")& "','" &Session("user_id")& "' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVaccineStartDate"))&"' "

					If Len(Request.Form("txtNewVaccineStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVaccineStopDate"))&"' "
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVaccineMedication"))&"' "

					If Len(Request.Form("txtNewVaccineDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVaccineDose"))&"' "
					End If

					If Len(Request.Form("txtNewVaccineRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVaccineRoute"))&"' "
					End If

					If Len(Request.Form("txtNewVaccineComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewVaccineComment"))&"' "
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
				If Len(Request.Form("txtNewAntifungalStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Antifungal','" &Session("user_id")& "','" &Session("user_id")& "' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntifungalStartDate"))&"' "

					If Len(Request.Form("txtNewAntifungalStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntifungalStopDate"))&"' "
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntifungalMedication"))&"' "

					If Len(Request.Form("txtNewAntifungalDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntifungalDose"))&"' "
					End If

					If Len(Request.Form("txtNewAntifungalRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntifungalRoute"))&"' "
					End If

					If Len(Request.Form("txtNewAntifungalComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntifungalComment"))&"' "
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
				If Len(Request.Form("txtNewOsteoStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Osteoporosis' ,'" &Session("user_id")& "','" &Session("user_id")& "'"

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOsteoStartDate"))&"' "

					If Len(Request.Form("txtNewOsteoStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOsteoStopDate"))&"' "
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOsteoMedication"))&"' "

					If Len(Request.Form("txtNewOsteoDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOsteoDose"))&"' "
					End If

					If Len(Request.Form("txtNewOsteoRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOsteoRoute"))&"' "
					End If

					If Len(Request.Form("txtNewOsteoComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOsteoComment"))&"' "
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


				If Len(Request.Form("txtNewBPStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Blood Pressure','" &Session("user_id")& "','" &Session("user_id")& "' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewBPStartDate"))&"' "

					If Len(Request.Form("txtNewBPStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewBPStopDate"))&"' "
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewBPMedication"))&"' "

					If Len(Request.Form("txtNewBPDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewBPDose"))&"' "
					End If

					If Len(Request.Form("txtNewBPRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewBPRoute"))&"' "
					End If

					If Len(Request.Form("txtNewBPComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewBPComment"))&"' "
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

				If Len(Request.Form("txtNewElectroStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Electrolyte Replacement','" &Session("user_id")& "','" &Session("user_id")& "' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewElectroStartDate"))&"' "

					If Len(Request.Form("txtNewElectroStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewElectroStopDate"))&"' "
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewElectroMedication"))&"' "

					If Len(Request.Form("txtNewElectroDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewElectroDose"))&"' "
					End If

					If Len(Request.Form("txtNewElectroRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewElectroRoute"))&"' "
					End If

					If Len(Request.Form("txtNewElectroComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewElectroComment"))&"' "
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

				If Len(Request.Form("txtNewSleepStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Sleep','" &Session("user_id")& "','" &Session("user_id")& "' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSleepStartDate"))&"' "

					If Len(Request.Form("txtNewSleepStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSleepStopDate"))&"' "
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSleepMedication"))&"' "

					If Len(Request.Form("txtNewSleepDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSleepDose"))&"' "
					End If

					If Len(Request.Form("txtNewSleepRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSleepRoute"))&"' "
					End If

					If Len(Request.Form("txtNewSleepComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSleepComment"))&"' "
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

				If Len(Request.Form("txtNewHormoneStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Hormone Replacement' ,'" &Session("user_id")& "','" &Session("user_id")& "'"

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewHormoneStartDate"))&"' "

					If Len(Request.Form("txtNewHormoneStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewHormoneStopDate"))&"' "
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewHormoneMedication"))&"' "

					If Len(Request.Form("txtNewHormoneDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewHormoneDose"))&"' "
					End If

					If Len(Request.Form("txtNewHormoneRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewHormoneRoute"))&"' "
					End If

					If Len(Request.Form("txtNewHormoneComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewHormoneComment"))&"' "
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

				If Len(Request.Form("txtNewNauseaStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Nausea','" &Session("user_id")& "','" &Session("user_id")& "' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewNauseaStartDate"))&"' "

					If Len(Request.Form("txtNewNauseaStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewNauseaStopDate"))&"' "
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewNauseaMedication"))&"' "

					If Len(Request.Form("txtNewNauseaDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewNauseaDose"))&"' "
					End If

					If Len(Request.Form("txtNewNauseaRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewNauseaRoute"))&"' "
					End If

					If Len(Request.Form("txtNewNauseaComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewNauseaComment"))&"' "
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


				If Len(Request.Form("txtNewPainStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Pain' ,'" &Session("user_id")& "','" &Session("user_id")& "'"

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewPainStartDate"))&"' "

					If Len(Request.Form("txtNewPainStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewPainStopDate"))&"' "
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewPainMedication"))&"' "

					If Len(Request.Form("txtNewPainDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewPainDose"))&"' "
					End If

					If Len(Request.Form("txtNewPainRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewPainRoute"))&"' "
					End If

					If Len(Request.Form("txtNewPainComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewPainComment"))&"' "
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

				If Len(Request.Form("txtNewLipidStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Lipid Management','" &Session("user_id")& "','" &Session("user_id")& "' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewLipidStartDate"))&"' "

					If Len(Request.Form("txtNewLipidStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewLipidStopDate"))&"' "
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewLipidMedication"))&"' "

					If Len(Request.Form("txtNewLipidDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewLipidDose"))&"' "
					End If

					If Len(Request.Form("txtNewLipidRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewLipidRoute"))&"' "
					End If

					If Len(Request.Form("txtNewLipidComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewLipidComment"))&"' "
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

				If Len(Request.Form("txtNewOtherStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID, Category, Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Other','" &Session("user_id")& "','" &Session("user_id")& "' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherStartDate"))&"' "

					If Len(Request.Form("txtNewOtherStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherStopDate"))&"' "
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherMedication"))&"' "

					If Len(Request.Form("txtNewOtherDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherDose"))&"' "
					End If

					If Len(Request.Form("txtNewOtherRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherRoute"))&"' "
					End If

					If Len(Request.Form("txtNewOtherComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherComment"))&"' "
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

			End If%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td align="center"><form action="medicationOther.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>&VID=<%=Request.QueryString ("VID")%>" method=post name=frmDisplay>
									<input type=submit name=btnSubmit value="Current Meds"></form></td>
							<td align="center"><form action="categoryMeds.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>&VID=<%=Request.QueryString ("VID")%>" method=post name=frmDisplay>
									<Select name="txtCategory">
											<Option value="">
											<Option>Antibiotic
											<Option>Antiviral
											<Option>Antifungal
											<Option>Antacid
											<Option>Laxative
											<Option>Anti-thrombosis
											<Option>Vaccine
											<Option>Vitamin/Mineral
											<Option>Osteoporosis
											<Option>Lipid Management
											<Option>Electrolyte Replacement
											<Option>Nausea
											<Option>Pain
											<Option>Sleep
											<Option>Hormone Replacememt
											<Option>Other
											</Select>

									<input type=submit name=btnSubmit value="By Category"></form></td>
							<td align="center"><form action="allMeds.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>&VID=<%=Request.QueryString ("VID")%>" method=post name=frmDisplay>
									<input type=submit name=btnSubmit value="All Meds"></form></td>
						</tr>
					</table>
					<font face="Arial Black">By Category</font>
					<%If objRS2("PatientType")="Donor" then
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select Allergies From DonorClinical Where DonorPatientID="&Request.QueryString("ID")&" order by ReferralID Desc" , oConn, 1, 3%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
					<td bgcolor="#dbdbdb"><font face="Arial Black">Allergies: </font><%=objRS1("Allergies")%></td></tr>
					</table>
					<%
					'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
					Else
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select Allergies From PreTxClinical Where PatientID="&Request.QueryString("ID")&" order by ReferralID Desc" , oConn, 1, 3
						If not objRS1.EOF then%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
					<td bgcolor="#dbdbdb"><font face="Arial Black">Allergies: </font><%=objRS1("Allergies")%></td></tr>
					</table>
					<%End If
					'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
					End If
					If Request.Form("txtCategory")="Immunosuppression" Then	%>

					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
					<form action="immunosup.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString ("IPID")%>&VID=<%=Request.QueryString ("VID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Save">

						<tr>
							<td width="12%" bgcolor="#dbdbdb">Start Date <font color="Red">*</font></td>
							<td align="center" width="12%" bgcolor="#dbdbdb">Stop Date</td>
							<td align="center" width="26%" bgcolor="#dbdbdb">Immuno <font color="Red">*</font></td>
							<td align="center" width="10%" bgcolor="#dbdbdb">Frequency</td>
							<td align="center" width="16%" bgcolor="#dbdbdb">Dose</td>
							<td align="center" width="6%" bgcolor="#dbdbdb">Induction</td>
							<td align="center" width="6%" bgcolor="#dbdbdb">#Days</td>
							<td align="center" width="6%" bgcolor="#dbdbdb">Maint.</td>
							<td align="center" width="6%" bgcolor="#dbdbdb">AR</td>
						</tr>
					<%	Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='Steroid' order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="9"><font face="Arial Black">Steroids</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewSteroidStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewSteroidStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewSteroidImmuno>
											<Option value="">
											<Option value="Pred">Pred
											<Option value="Methylpred">Methylpred
											</Select>
											</td>
							<td align="center"><Select name=txtNewSteroidFrequency>
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option value="B.I.D.">B.I.D.
											<Option value="T.I.D.">T.I.D.
											<Option value="Q.I.D.">Q.I.D.
											<Option value="Q 12h">Q 12h
											<Option value="Q.O.D.">Q.O.D.
											<Option value="Weekly">Weekly
											<Option value="Other">Other
											</Select></td>
							<td align="center"><input type=text name="txtNewSteroidDose" size=6 maxlength=50></td>
							<td align="center"><input type=checkbox name=chkNewSteroidInd value=1></td>
							<td align="center"><input type=text name="txtNewSteroidDays" size=3 maxlength=4 onBlur="checkNumeric(this,0,1000,'','','');"></td>

							<td align="center"><input type=checkbox name=chkNewSteroidMaint value=1></td>
							<td align="center"><input type=checkbox name=chkNewSteroidAR value=1></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDateIm<%=objRS1("ImmunoID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtStopDateIm<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name="txtImmuno<%=objRS1("ImmunoID")%>">
											<Option <% If objRS1("Immuno")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Immuno")="Pred" Then Response.Write "Selected"%>>Pred
											<Option <% If objRS1("Immuno")="Methylpred" Then Response.Write "Selected"%>>Methylpred
											</Select></td>
							<td align="center"><Select name="txtFrequency<%=objRS1("ImmunoID")%>">
											<Option <% If objRS1("Frequency")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Frequency")="One dose" Then Response.Write "Selected"%>>One dose
											<Option <% If objRS1("Frequency")="Daily" Then Response.Write "Selected"%>>Daily
											<Option <% If objRS1("Frequency")="B.I.D." Then Response.Write "Selected"%>>B.I.D.
											<Option <% If objRS1("Frequency")="T.I.D." Then Response.Write "Selected"%>>T.I.D.
											<Option <% If objRS1("Frequency")="Q.I.D." Then Response.Write "Selected"%>>Q.I.D.
											<Option <% If objRS1("Frequency")="Q 12h" Then Response.Write "Selected"%>>Q 12h
											<Option <% If objRS1("Frequency")="Q.O.D." Then Response.Write "Selected"%>>Q.O.D.
											<Option <% If objRS1("Frequency")="Weekly" Then Response.Write "Selected"%>>Weekly
											<Option <% If objRS1("Frequency")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							<td align="center"><input type=text name="txtDoseIm<%=objRS1("ImmunoID")%>" value="<%=objRS1("Dose")%>" maxlength=50 size=6></td>
							<td align="center"><input type=checkbox name=chkInd<%=objRS1("ImmunoID")%> value=1 <% If objRS1("Induction") then Response.Write "Checked"%>></td>
							<td align="center"><input type=text name="txtDays<%=objRS1("ImmunoID")%>" value="<%=objRS1("NumDays")%>" size=3 maxlength=4 onBlur="checkNumeric(this,0,1000,'','','');"></td>

							<td align="center"><input type=checkbox name=chkMaint<%=objRS1("ImmunoID")%> value=1 <% If objRS1("Maint") then Response.Write "Checked"%>></td>
							<td align="center"><input type=checkbox name=chkAR<%=objRS1("ImmunoID")%> value=1 <% If objRS1("AR") then Response.Write "Checked"%>></td>
						</tr>
						<%objRS1.MoveNext
						Loop
					objRS1.Close
					Set objRS1 = Nothing%>

					<%	Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='TCell Inhibitor' order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="9"><font face="Arial Black">T-Cell Activation Inhibitors</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewTCellStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewTCellStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewTCellImmuno>
											<Option value="">
											<Option value="CSA">CSA
											<Option value="Neoral">Neoral
											<Option value="Sirolimus">Sirolimus
											<Option value="Sang Cy A">Sang Cy A
											<Option value="Tac">Tac
											</Select>
											</td>
							<td align="center"><Select name=txtNewTCellFrequency>
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option value="B.I.D.">B.I.D.
											<Option value="T.I.D.">T.I.D.
											<Option value="Q.I.D.">Q.I.D.
											<Option value="Q 12h">Q 12h
											<Option value="Q.O.D.">Q.O.D.
											<Option value="Weekly">Weekly
											<Option value="Other">Other
											</Select></td>
							<td align="center"><input type=text name="txtNewTCellDose" maxlength=50 size=6></td>
							<td align="center"><input type=checkbox name=chkNewTCellInd value=1></td>
							<td align="center"><input type=text name="txtNewTCellDays" size=3 maxlength=4 onBlur="checkNumeric(this,0,1000,'','','');"></td>

							<td align="center"><input type=checkbox name=chkNewTCellMaint value=1></td>
							<td align="center"><input type=checkbox name=chkNewTCellAR value=1></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDateIm<%=objRS1("ImmunoID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtStopDateIm<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name="txtImmuno<%=objRS1("ImmunoID")%>">
											<Option <% If objRS1("Immuno")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Immuno")="CSA" Then Response.Write "Selected"%>>CSA
											<Option <% If objRS1("Immuno")="Neoral" Then Response.Write "Selected"%>>Neoral
											<Option <% If objRS1("Immuno")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Immuno")="Sang Cy A" Then Response.Write "Selected"%>>Sang Cy A
											<Option <% If objRS1("Immuno")="Tac" Then Response.Write "Selected"%>>Tac
											</Select></td>
							<td align="center"><Select name="txtFrequency<%=objRS1("ImmunoID")%>">
											<Option <% If objRS1("Frequency")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Frequency")="One dose" Then Response.Write "Selected"%>>One dose
											<Option <% If objRS1("Frequency")="Daily" Then Response.Write "Selected"%>>Daily
											<Option <% If objRS1("Frequency")="B.I.D." Then Response.Write "Selected"%>>B.I.D.
											<Option <% If objRS1("Frequency")="T.I.D." Then Response.Write "Selected"%>>T.I.D.
											<Option <% If objRS1("Frequency")="Q.I.D." Then Response.Write "Selected"%>>Q.I.D.
											<Option <% If objRS1("Frequency")="Q 12h" Then Response.Write "Selected"%>>Q 12h
											<Option <% If objRS1("Frequency")="Q.O.D." Then Response.Write "Selected"%>>Q.O.D.
											<Option <% If objRS1("Frequency")="Weekly" Then Response.Write "Selected"%>>Weekly
											<Option <% If objRS1("Frequency")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							<td align="center"><input type=text name="txtDoseIm<%=objRS1("ImmunoID")%>" value="<%=objRS1("Dose")%>" size=6 maxlength=50></td>
							<td align="center"><input type=checkbox name=chkInd<%=objRS1("ImmunoID")%> value=1 <% If objRS1("Induction") then Response.Write "Checked"%>></td>
							<td align="center"><input type=text name="txtDays<%=objRS1("ImmunoID")%>" value="<%=objRS1("NumDays")%>" size=3 maxlength=4 onBlur="checkNumeric(this,0,1000,'','','');"></td>

							<td align="center"><input type=checkbox name=chkMaint<%=objRS1("ImmunoID")%> value=1 <% If objRS1("Maint") then Response.Write "Checked"%>></td>
							<td align="center"><input type=checkbox name=chkAR<%=objRS1("ImmunoID")%> value=1 <% If objRS1("AR") then Response.Write "Checked"%>></td>
						</tr>
						<%objRS1.MoveNext
						Loop
					objRS1.Close
					Set objRS1 = Nothing%>

					<%	Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='Antimetabolite' order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="9"><font face="Arial Black">Antimetabolites</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewAntimetStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewAntimetStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewAntimetImmuno>
											<Option value="">
											<Option value="AZA">AZA
											<Option value="Cytoxan">Cytoxan
											<Option value="DSG">DSG
											<Option value="Leflunomide">Leflunomide
											<Option value="MMF">MMF
											<Option value="Myfortic">Myfortic
											</Select>
											</td>
							<td align="center"><Select name=txtNewAntimetFrequency>
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option value="B.I.D.">B.I.D.
											<Option value="T.I.D.">T.I.D.
											<Option value="Q.I.D.">Q.I.D.
											<Option value="Q 12h">Q 12h
											<Option value="Q.O.D.">Q.O.D.
											<Option value="Weekly">Weekly
											<Option value="Other">Other
											</Select></td>
							<td align="center"><input type=text name="txtNewAntimetDose" size=6 maxlength=50></td>
							<td align="center"><input type=checkbox name=chkNewAntimetInd value=1></td>
							<td align="center"><input type=text name="txtNewAntimetDays" size=3 maxlength=4 onBlur="checkNumeric(this,0,1000,'','','');"></td>

							<td align="center"><input type=checkbox name=chkNewAntimetMaint value=1></td>
							<td align="center"><input type=checkbox name=chkNewAntimetAR value=1></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDateIm<%=objRS1("ImmunoID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtStopDateIm<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name="txtImmuno<%=objRS1("ImmunoID")%>">
											<Option <% If objRS1("Immuno")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Immuno")="AZA" Then Response.Write "Selected"%>>AZA
											<Option <% If objRS1("Immuno")="Cytoxan" Then Response.Write "Selected"%>>Cytoxan
											<Option <% If objRS1("Immuno")="DSG" Then Response.Write "Selected"%>>DSG
											<Option <% If objRS1("Immuno")="Leflunomide" Then Response.Write "Selected"%>>Leflunomide
											<Option <% If objRS1("Immuno")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Immuno")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											</Select></td>
							<td align="center"><Select name="txtFrequency<%=objRS1("ImmunoID")%>">
											<Option <% If objRS1("Frequency")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Frequency")="One dose" Then Response.Write "Selected"%>>One dose
											<Option <% If objRS1("Frequency")="Daily" Then Response.Write "Selected"%>>Daily
											<Option <% If objRS1("Frequency")="B.I.D." Then Response.Write "Selected"%>>B.I.D.
											<Option <% If objRS1("Frequency")="T.I.D." Then Response.Write "Selected"%>>T.I.D.
											<Option <% If objRS1("Frequency")="Q.I.D." Then Response.Write "Selected"%>>Q.I.D.
											<Option <% If objRS1("Frequency")="Q 12h" Then Response.Write "Selected"%>>Q 12h
											<Option <% If objRS1("Frequency")="Q.O.D." Then Response.Write "Selected"%>>Q.O.D.
											<Option <% If objRS1("Frequency")="Weekly" Then Response.Write "Selected"%>>Weekly
											<Option <% If objRS1("Frequency")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							<td align="center"><input type=text name="txtDoseIm<%=objRS1("ImmunoID")%>" value="<%=objRS1("Dose")%>" size=6 maxlength=50></td>
							<td align="center"><input type=checkbox name=chkInd<%=objRS1("ImmunoID")%> value=1 <% If objRS1("Induction") then Response.Write "Checked"%>></td>
							<td align="center"><input type=text name="txtDays<%=objRS1("ImmunoID")%>" value="<%=objRS1("NumDays")%>" size=3 maxlength=4 onBlur="checkNumeric(this,0,1000,'','','');"></td>

							<td align="center"><input type=checkbox name=chkMaint<%=objRS1("ImmunoID")%> value=1 <% If objRS1("Maint") then Response.Write "Checked"%>></td>
							<td align="center"><input type=checkbox name=chkAR<%=objRS1("ImmunoID")%> value=1 <% If objRS1("AR") then Response.Write "Checked"%>></td>
						</tr>
						<%objRS1.MoveNext
						Loop
					objRS1.Close
					Set objRS1 = Nothing%>

					<%	Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='Antibody' order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="9"><font face="Arial Black">Antibodies</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewAntibodyStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewAntibodyStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewAntibodyImmuno>
											<Option value="">
											<Option value="ATG">ATG
											<Option value="IVIG">IVIG
											<Option value="OKT3">OKT3
											<Option value="Simulect">Simulect
											<Option value="Thymoglobulin">Thymoglobulin
											<Option value="Zenapax">Zenapax
											<Option value="Anti-ICAM-1">Anti-ICAM-1
											</Select>
											</td>
							<td align="center"><Select name=txtNewAntibodyFrequency>
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option value="B.I.D.">B.I.D.
											<Option value="T.I.D.">T.I.D.
											<Option value="Q.I.D.">Q.I.D.
											<Option value="Q 12h">Q 12h
											<Option value="Q.O.D.">Q.O.D.
											<Option value="Weekly">Weekly
											<Option value="Other">Other
											</Select></td>
							<td align="center"><input type=text name="txtNewAntibodyDose" size=6 maxlength=50></td>
							<td align="center"><input type=checkbox name=chkNewAntibodyInd value=1></td>
							<td align="center"><input type=text name="txtNewAntibodyDays" size=3 maxlength=4 onBlur="checkNumeric(this,0,1000,'','','');"></td>

							<td align="center"><input type=checkbox name=chkNewAntibodyMaint value=1></td>
							<td align="center"><input type=checkbox name=chkNewAntibodyAR value=1></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDateIm<%=objRS1("ImmunoID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtStopDateIm<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name="txtImmuno<%=objRS1("ImmunoID")%>">
											<Option <% If objRS1("Immuno")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Immuno")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Immuno")="IVIG" Then Response.Write "Selected"%>>IVIG
											<Option <% If objRS1("Immuno")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Immuno")="Simulect" Then Response.Write "Selected"%>>Simulect
											<Option <% If objRS1("Immuno")="Thymoglobulin" Then Response.Write "Selected"%>>Thymoglobulin
											<Option <% If objRS1("Immuno")="Zenapax" Then Response.Write "Selected"%>>Zenapax
											<Option <% If objRS1("Immuno")="Anti-ICAM-1" Then Response.Write "Selected"%>>Anti-ICAM-1
											</Select></td>
							<td align="center"><Select name="txtFrequency<%=objRS1("ImmunoID")%>">
											<Option <% If objRS1("Frequency")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Frequency")="One dose" Then Response.Write "Selected"%>>One dose
											<Option <% If objRS1("Frequency")="Daily" Then Response.Write "Selected"%>>Daily
											<Option <% If objRS1("Frequency")="B.I.D." Then Response.Write "Selected"%>>B.I.D.
											<Option <% If objRS1("Frequency")="T.I.D." Then Response.Write "Selected"%>>T.I.D.
											<Option <% If objRS1("Frequency")="Q.I.D." Then Response.Write "Selected"%>>Q.I.D.
											<Option <% If objRS1("Frequency")="Q 12h" Then Response.Write "Selected"%>>Q 12h
											<Option <% If objRS1("Frequency")="Q.O.D." Then Response.Write "Selected"%>>Q.O.D.
											<Option <% If objRS1("Frequency")="Weekly" Then Response.Write "Selected"%>>Weekly
											<Option <% If objRS1("Frequency")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							<td align="center"><input type=text name="txtDoseIm<%=objRS1("ImmunoID")%>" value="<%=objRS1("Dose")%>" size=6 maxlength=50></td>
							<td align="center"><input type=checkbox name=chkInd<%=objRS1("ImmunoID")%> value=1 <% If objRS1("Induction") then Response.Write "Checked"%>></td>
							<td align="center"><input type=text name="txtDays<%=objRS1("ImmunoID")%>" value="<%=objRS1("NumDays")%>" size=3 maxlength=4 onBlur="checkNumeric(this,0,1000,'','','');"></td>

							<td align="center"><input type=checkbox name=chkMaint<%=objRS1("ImmunoID")%> value=1 <% If objRS1("Maint") then Response.Write "Checked"%>></td>
							<td align="center"><input type=checkbox name=chkAR<%=objRS1("ImmunoID")%> value=1 <% If objRS1("AR") then Response.Write "Checked"%>></td>
						</tr>
						<%objRS1.MoveNext
						Loop
					objRS1.Close
					Set objRS1 = Nothing%>
					<%	Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='Antiviral' order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="9"><font face="Arial Black">Antiviral</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewAntiviralStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text1"></td>
							<td><input type=text name=txtNewAntiviralStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text2"></td>
							<td align="center"><Select name=txtNewAntiviralImmuno ID="Select1">
											<Option value="">
											<Option value="ATG">ATG
											<Option value="IVIG">IVIG
											<Option value="OKT3">OKT3
											<Option value="Simulect">Simulect
											<Option value="Thymoglobulin">Thymoglobulin
											<Option value="Zenapax">Zenapax
											<Option value="Anti-ICAM-1">Anti-ICAM-1
											</Select>
											</td>
							<td align="center"><Select name=txtNewAntiviralFrequency ID="Select2">
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option value="B.I.D.">B.I.D.
											<Option value="T.I.D.">T.I.D.
											<Option value="Q.I.D.">Q.I.D.
											<Option value="Q 12h">Q 12h
											<Option value="Q.O.D.">Q.O.D.
											<Option value="Weekly">Weekly
											<Option value="Other">Other
											</Select></td>
							<td align="center"><input type=text name="txtNewAntiviralDose" size=6 maxlength=50 ID="Text3"></td>
							<td align="center"><input type=checkbox name=chkNewAntiviralInd value=1 ID="Checkbox1"></td>
							<td align="center"><input type=text name="txtNewAntiviralDays" size=3 maxlength=4 onBlur="checkNumeric(this,0,1000,'','','');" ID="Text4"></td>

							<td align="center"><input type=checkbox name=chkNewAntiviralMaint value=1 ID="Checkbox2"></td>
							<td align="center"><input type=checkbox name=chkNewAntiviralAR value=1 ID="Checkbox3"></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDateIm<%=objRS1("ImmunoID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text5"></td>
							<td><input type=text name=txtStopDateIm<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text6"></td>
							<td align="center"><Select name="txtImmuno<%=objRS1("ImmunoID")%>" ID="Select3">
											<Option <% If objRS1("Immuno")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Immuno")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Immuno")="IVIG" Then Response.Write "Selected"%>>IVIG
											<Option <% If objRS1("Immuno")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Immuno")="Simulect" Then Response.Write "Selected"%>>Simulect
											<Option <% If objRS1("Immuno")="Thymoglobulin" Then Response.Write "Selected"%>>Thymoglobulin
											<Option <% If objRS1("Immuno")="Zenapax" Then Response.Write "Selected"%>>Zenapax
											<Option <% If objRS1("Immuno")="Anti-ICAM-1" Then Response.Write "Selected"%>>Anti-ICAM-1
											</Select></td>
							<td align="center"><Select name="txtFrequency<%=objRS1("ImmunoID")%>" ID="Select4">
											<Option <% If objRS1("Frequency")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Frequency")="One dose" Then Response.Write "Selected"%>>One dose
											<Option <% If objRS1("Frequency")="Daily" Then Response.Write "Selected"%>>Daily
											<Option <% If objRS1("Frequency")="B.I.D." Then Response.Write "Selected"%>>B.I.D.
											<Option <% If objRS1("Frequency")="T.I.D." Then Response.Write "Selected"%>>T.I.D.
											<Option <% If objRS1("Frequency")="Q.I.D." Then Response.Write "Selected"%>>Q.I.D.
											<Option <% If objRS1("Frequency")="Q 12h" Then Response.Write "Selected"%>>Q 12h
											<Option <% If objRS1("Frequency")="Q.O.D." Then Response.Write "Selected"%>>Q.O.D.
											<Option <% If objRS1("Frequency")="Weekly" Then Response.Write "Selected"%>>Weekly
											<Option <% If objRS1("Frequency")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							<td align="center"><input type=text name="txtDoseIm<%=objRS1("ImmunoID")%>" value="<%=objRS1("Dose")%>" size=6 maxlength=50 ID="Text7"></td>
							<td align="center"><input type=checkbox name=chkInd<%=objRS1("ImmunoID")%> value=1 <% If objRS1("Induction") then Response.Write "Checked"%> ID="Checkbox4"></td>
							<td align="center"><input type=text name="txtDays<%=objRS1("ImmunoID")%>" value="<%=objRS1("NumDays")%>" size=3 maxlength=4 onBlur="checkNumeric(this,0,1000,'','','');" ID="Text8"></td>

							<td align="center"><input type=checkbox name=chkMaint<%=objRS1("ImmunoID")%> value=1 <% If objRS1("Maint") then Response.Write "Checked"%> ID="Checkbox5"></td>
							<td align="center"><input type=checkbox name=chkAR<%=objRS1("ImmunoID")%> value=1 <% If objRS1("AR") then Response.Write "Checked"%> ID="Checkbox6"></td>
						</tr>
						<%objRS1.MoveNext
						Loop
					objRS1.Close
					Set objRS1 = Nothing%>
					
					

						<%	Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='Cytokine Inhibitor' order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="9"><font face="Arial Black">Cytokine Inhibitors</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewCytoStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewCytoStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewCytoImmuno>
											<Option value="">
											<Option value="IL-1 Recept Antagonist">IL-1 Recept Antagonist
											<Option value="Anti-IL-6">Anti-IL-6
											<Option value="Anti-TNF">Anti-TNF
											<Option value="Soluble IL-1 Recept">Soluble IL-1 Recept
											</Select>
											</td>
							<td align="center"><Select name=txtNewCytoFrequency>
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option value="B.I.D.">B.I.D.
											<Option value="T.I.D.">T.I.D.
											<Option value="Q.I.D.">Q.I.D.
											<Option value="Q 12h">Q 12h
											<Option value="Q.O.D.">Q.O.D.
											<Option value="Weekly">Weekly
											<Option value="Other">Other
											</Select></td>
							<td align="center"><input type=text name="txtNewCytoDose" size=6 maxlength=50></td>
							<td align="center"><input type=checkbox name=chkNewCytoInd value=1></td>
							<td align="center"><input type=text name="txtNewCytoDays" size=3 maxlength=4 onBlur="checkNumeric(this,0,1000,'','','');"></td>

							<td align="center"><input type=checkbox name=chkNewCytoMaint value=1></td>
							<td align="center"><input type=checkbox name=chkNewCytoAR value=1></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDateIm<%=objRS1("ImmunoID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtStopDateIm<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name="txtImmuno<%=objRS1("ImmunoID")%>">
											<Option <% If objRS1("Immuno")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Immuno")="IL-1 Recept Antagonist" Then Response.Write "Selected"%>>IL-1 Recept Antagonist
											<Option <% If objRS1("Immuno")="Anti-IL-6" Then Response.Write "Selected"%>>Anti-IL-6
											<Option <% If objRS1("Immuno")="Anti-TNF" Then Response.Write "Selected"%>>Anti-TNF
											<Option <% If objRS1("Immuno")="Soluble IL-1 Recept" Then Response.Write "Selected"%>>Soluble IL-1 Recept
											</Select></td>
							<td align="center"><Select name="txtFrequency<%=objRS1("ImmunoID")%>">
											<Option <% If objRS1("Frequency")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Frequency")="One dose" Then Response.Write "Selected"%>>One dose
											<Option <% If objRS1("Frequency")="Daily" Then Response.Write "Selected"%>>Daily
											<Option <% If objRS1("Frequency")="B.I.D." Then Response.Write "Selected"%>>B.I.D.
											<Option <% If objRS1("Frequency")="T.I.D." Then Response.Write "Selected"%>>T.I.D.
											<Option <% If objRS1("Frequency")="Q.I.D." Then Response.Write "Selected"%>>Q.I.D.
											<Option <% If objRS1("Frequency")="Q 12h" Then Response.Write "Selected"%>>Q 12h
											<Option <% If objRS1("Frequency")="Q.O.D." Then Response.Write "Selected"%>>Q.O.D.
											<Option <% If objRS1("Frequency")="Weekly" Then Response.Write "Selected"%>>Weekly
											<Option <% If objRS1("Frequency")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							<td align="center"><input type=text name="txtDoseIm<%=objRS1("ImmunoID")%>" value="<%=objRS1("Dose")%>" size=6 maxlength=50></td>
							<td align="center"><input type=checkbox name=chkInd<%=objRS1("ImmunoID")%> value=1 <% If objRS1("Induction") then Response.Write "Checked"%>></td>
							<td align="center"><input type=text name="txtDays<%=objRS1("ImmunoID")%>" value="<%=objRS1("NumDays")%>" size=3 maxlength=4 onBlur="checkNumeric(this,0,1000,'','','');"></td>

							<td align="center"><input type=checkbox name=chkMaint<%=objRS1("ImmunoID")%> value=1 <% If objRS1("Maint") then Response.Write "Checked"%>></td>
							<td align="center"><input type=checkbox name=chkAR<%=objRS1("ImmunoID")%> value=1 <% If objRS1("AR") then Response.Write "Checked"%>></td>
						</tr>
						<%objRS1.MoveNext
						Loop
					objRS1.Close
					Set objRS1 = Nothing%>

					<%	Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='Other' order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="9"><font face="Arial Black">Others</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewOtherStartDateIm size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewOtherStopDateIm size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><input type=text name="txtNewOtherImmuno" size=16></td>
							<td align="center"><Select name=txtNewOtherFrequency>
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option value="B.I.D.">B.I.D.
											<Option value="T.I.D.">T.I.D.
											<Option value="Q.I.D.">Q.I.D.
											<Option value="Q 12h">Q 12h
											<Option value="Q.O.D.">Q.O.D.
											<Option value="Weekly">Weekly
											<Option value="Other">Other
											</Select></td>
							<td align="center"><input type=text name="txtNewOtherDoseIm" size=6 maxlength=50></td>
							<td align="center"><input type=checkbox name=chkNewOtherInd value=1></td>
							<td align="center"><input type=text name="txtNewOtherDays" size=3 maxlength=4 onBlur="checkNumeric(this,0,1000,'','','');"></td>

							<td align="center"><input type=checkbox name=chkNewOtherMaint value=1></td>
							<td align="center"><input type=checkbox name=chkNewOtherAR value=1></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDateIm<%=objRS1("ImmunoID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtStopDateIm<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><input type=text name="txtImmuno<%=objRS1("ImmunoID")%>" value="<%=objRS1("Immuno")%>" size=16></td>
							<td align="center"><Select name="txtFrequency<%=objRS1("ImmunoID")%>">
											<Option <% If objRS1("Frequency")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Frequency")="One dose" Then Response.Write "Selected"%>>One dose
											<Option <% If objRS1("Frequency")="Daily" Then Response.Write "Selected"%>>Daily
											<Option <% If objRS1("Frequency")="B.I.D." Then Response.Write "Selected"%>>B.I.D.
											<Option <% If objRS1("Frequency")="T.I.D." Then Response.Write "Selected"%>>T.I.D.
											<Option <% If objRS1("Frequency")="Q.I.D." Then Response.Write "Selected"%>>Q.I.D.
											<Option <% If objRS1("Frequency")="Q 12h" Then Response.Write "Selected"%>>Q 12h
											<Option <% If objRS1("Frequency")="Q.O.D." Then Response.Write "Selected"%>>Q.O.D.
											<Option <% If objRS1("Frequency")="Weekly" Then Response.Write "Selected"%>>Weekly
											<Option <% If objRS1("Frequency")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							<td align="center"><input type=text name="txtDoseIm<%=objRS1("ImmunoID")%>" value="<%=objRS1("Dose")%>" size=6 maxlength=50></td>
							<td align="center"><input type=checkbox name=chkInd<%=objRS1("ImmunoID")%> value=1 <% If objRS1("Induction") then Response.Write "Checked"%>></td>
							<td align="center"><input type=text name="txtDays<%=objRS1("ImmunoID")%>" value="<%=objRS1("NumDays")%>" size=3 maxlength=4 onBlur="checkNumeric(this,0,1000,'','','');"></td>

							<td align="center"><input type=checkbox name=chkMaint<%=objRS1("ImmunoID")%> value=1 <% If objRS1("Maint") then Response.Write "Checked"%>></td>
							<td align="center"><input type=checkbox name=chkAR<%=objRS1("ImmunoID")%> value=1 <% If objRS1("AR") then Response.Write "Checked"%>></td>
						</tr>
						<%objRS1.MoveNext
						Loop
					objRS1.Close
					Set objRS1 = Nothing%>

					</table>


					<%Else%>

					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
					<form action="categoryMeds.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>&VID=<%=Request.QueryString ("VID")%>" method=post name=frmDisplay>
									<input type="hidden" name="txtCategory" value="<%=Request.Form("txtCategory")%>">
									<input type="hidden" name="Action" value="Save">
						<tr>
							<td width="12%" bgcolor="#dbdbdb">Start Date <font color="Red">*</font></td>
							<td align="center" width="12%" bgcolor="#dbdbdb">Stop Date</td>
							<td align="center" width="30%" bgcolor="#dbdbdb">Medication <font color="Red">*</font></td>
							<td align="center" width="20%" bgcolor="#dbdbdb">Dose</td>
							<td align="center" width="10%" bgcolor="#dbdbdb">Route</td>
							<td align="center" width="16%" bgcolor="#dbdbdb">Comment</td>
						</tr>
						<% Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='"&Request.Form("txtCategory")&"' order by StartDate Desc" , oConn, 1, 3


					If Request.Form("txtCategory")="Antibiotic" Then	%>
						<tr><td colspan="5"><font face="Arial Black">Antibiotic</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Antibiotic' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewAntiStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewAntiStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewAntiMedication>
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select>
											</td>
							<td align="center"><input type=text name="txtNewAntiDose" size=15 maxlength=50></td>
							<td align="center"><Select name=txtNewAntiRoute>
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewAntiComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ></td>
							<td align="center"><Select name=txtMedication<%=objRS1("MedID")%>>
											<Option <% If objRS1("Medication")="" Then Response.Write "Selected"%>>
						<%objRSMed.MoveFirst
						Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name="txtDose<%=objRS1("MedID")%>" value="<%=objRS1("Dose")%>" size=15 maxlength=50></td>
							<td align="center"><Select name="txtRoute<%=objRS1("MedID")%>">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>"><%=objRS1("Comment")%></textarea></td>
							</tr>
						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing
					
					ElseIf Request.Form("txtCategory")="Antiviral" Then	%>

					<tr><td colspan="5"><font face="Arial Black">Antiviral</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Antiviral' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewAntiviralStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text9"></td>
							<td><input type=text name=txtNewAntiviralStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text10"></td>
							<td align="center"><Select name=txtNewAntiviralMedication ID="Select5">
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewAntiviralDose" size=15 maxlength=50 ID="Text11"></td>
							<td align="center"><Select name=txtNewAntiviralRoute ID="Select6">
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewAntiviralComment" ID="Textarea1"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text12"></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text13"></td>
							<td align="center"><Select name=txtMedication<%=objRS1("MedID")%> ID="Select7">
											<Option <% If objRS1("Medication")="" Then Response.Write "Selected"%>>
											<%objRSMed.MoveFirst
						Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name="txtDose<%=objRS1("MedID")%>" value="<%=objRS1("Dose")%>" size=15 maxlength=50 ID="Text14"></td>
							<td align="center"><Select name="txtRoute<%=objRS1("MedID")%>" ID="Select8">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea2"><%=objRS1("Comment")%></textarea></td>
							</tr>
						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing
					
					ElseIf Request.Form("txtCategory")="Antifungal" Then	%>

					<tr><td colspan="5"><font face="Arial Black">Antifungal</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Antifungal' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewAntifungalStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text29"></td>
							<td><input type=text name=txtNewAntifungalStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text30"></td>
							<td align="center"><Select name=txtNewAntifungalMedication ID="Select17">
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewAntifungalDose" size=15 maxlength=50 ID="Text31"></td>
							<td align="center"><Select name=txtNewAntifungalRoute ID="Select18">
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewAntifungalComment" ID="Textarea5"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text32"></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text33"></td>
							<td align="center"><Select name=txtMedication<%=objRS1("MedID")%> ID="Select19">
											<Option <% If objRS1("Medication")="" Then Response.Write "Selected"%>>
											<%objRSMed.MoveFirst
						Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name="txtDose<%=objRS1("MedID")%>" value="<%=objRS1("Dose")%>" size=15 maxlength=50 ID="Text34"></td>
							<td align="center"><Select name="txtRoute<%=objRS1("MedID")%>" ID="Select20">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea6"><%=objRS1("Comment")%></textarea></td>
							</tr>
						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing

					ElseIf Request.Form("txtCategory")="Antacid" Then	%>

					<tr><td colspan="5"><font face="Arial Black">Antacid</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Antacid' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewAntaStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewAntaStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewAntaMedication>
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewAntaDose" size=15 maxlength=50></td>
							<td align="center"><Select name=txtNewAntaRoute>
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewAntaComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtMedication<%=objRS1("MedID")%>>
											<Option <% If objRS1("Medication")="" Then Response.Write "Selected"%>>
											<%objRSMed.MoveFirst
						Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name="txtDose<%=objRS1("MedID")%>" value="<%=objRS1("Dose")%>" size=15 maxlength=50></td>
							<td align="center"><Select name="txtRoute<%=objRS1("MedID")%>">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>"><%=objRS1("Comment")%></textarea></td>
							</tr>
						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing


					 	ElseIf Request.Form("txtCategory")="Laxative" Then	%>


					<tr><td colspan="5"><font face="Arial Black">Laxative</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Laxative' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewLaxaStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewLaxaStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewLaxaMedication>
											<Option value="">
									<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewLaxaDose" size=15 maxlength=50></td>
							<td align="center"><Select name=txtNewLaxaRoute>
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewLaxaComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtMedication<%=objRS1("MedID")%>>
											<Option <% If objRS1("Medication")="" Then Response.Write "Selected"%>>
											<%objRSMed.MoveFirst
						Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name="txtDose<%=objRS1("MedID")%>" value="<%=objRS1("Dose")%>" size=15 maxlength=50></td>
							<td align="center"><Select name="txtRoute<%=objRS1("MedID")%>">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>"><%=objRS1("Comment")%></textarea></td>
							</tr>
						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing

					ElseIf Request.Form("txtCategory")="Anti-thrombosis" Then	%>
					<tr><td colspan="5"><font face="Arial Black">Anti-thrombosis</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Anti-thrombosis' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewThrombStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewThrombStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewThrombMedication>
											<Option value="">
								<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewThrombDose" size=15 maxlength=50></td>
							<td align="center"><Select name=txtNewThrombRoute>
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewThrombComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtMedication<%=objRS1("MedID")%>>
											<Option <% If objRS1("Medication")="" Then Response.Write "Selected"%>>
											<%objRSMed.MoveFirst
						Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name="txtDose<%=objRS1("MedID")%>" value="<%=objRS1("Dose")%>" size=15 maxlength=50></td>
							<td align="center"><Select name="txtRoute<%=objRS1("MedID")%>">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>"><%=objRS1("Comment")%></textarea></td>
							</tr>
						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing

					ElseIf Request.Form("txtCategory")="Vitamin/Mineral" Then	%>
					<tr><td colspan="5"><font face="Arial Black">Vitamin/Mineral</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Vitamin/Mineral' order by med " , oConn, 1, 3%>

							<td><input type=text name=txtNewVitamStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewVitamStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewVitamMedication>
											<Option value="">
								<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewVitamDose" size=15 maxlength=50></td>
							<td align="center"><Select name=txtNewVitamRoute>
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewVitamComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtMedication<%=objRS1("MedID")%>>
											<Option <% If objRS1("Medication")="" Then Response.Write "Selected"%>>
											<%objRSMed.MoveFirst
						Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name="txtDose<%=objRS1("MedID")%>" value="<%=objRS1("Dose")%>" size=15 maxlength=50></td>
							<td align="center"><Select name="txtRoute<%=objRS1("MedID")%>">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>"><%=objRS1("Comment")%></textarea></td>
							</tr>
						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing
					
					ElseIf Request.Form("txtCategory")="Vaccine" Then	%>
					<tr><td colspan="5"><font face="Arial Black">Vaccine</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Vaccine' order by med " , oConn, 1, 3%>

							<td><input type=text name=txtNewVaccineStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text15"></td>
							<td><input type=text name=txtNewVaccineStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text16"></td>
							<td align="center"><Select name=txtNewVaccineMedication ID="Select9">
											<Option value="">
								<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewVaccineDose" size=15 maxlength=50 ID="Text17"></td>
							<td align="center"><Select name=txtNewVaccineRoute ID="Select10">
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewVaccineComment" ID="Textarea3"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text18"></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text19"></td>
							<td align="center"><Select name=txtMedication<%=objRS1("MedID")%> ID="Select11">
											<Option <% If objRS1("Medication")="" Then Response.Write "Selected"%>>
											<%objRSMed.MoveFirst
						Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name="txtDose<%=objRS1("MedID")%>" value="<%=objRS1("Dose")%>" size=15 maxlength=50 ID="Text20"></td>
							<td align="center"><Select name="txtRoute<%=objRS1("MedID")%>" ID="Select12">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea4"><%=objRS1("Comment")%></textarea></td>
							</tr>
						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing

					ElseIf Request.Form("txtCategory")="Osteoporosis" Then	%>

					<tr><td colspan="5"><font face="Arial Black">Osteoporosis</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Osteoporosis' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewOsteoStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewOsteoStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewOsteoMedication>
											<Option value="">
								<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewOsteoDose" size=15 maxlength=50></td>
							<td align="center"><Select name=txtNewOsteoRoute>
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewOsteoComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtMedication<%=objRS1("MedID")%>>
											<Option <% If objRS1("Medication")="" Then Response.Write "Selected"%>>
											<%objRSMed.MoveFirst
						Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name="txtDose<%=objRS1("MedID")%>" value="<%=objRS1("Dose")%>" size=15 maxlength=50></td>
							<td align="center"><Select name="txtRoute<%=objRS1("MedID")%>">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>"><%=objRS1("Comment")%></textarea></td>
							</tr>
						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing

					ElseIf Request.Form("txtCategory")="Lipid Management" Then	%>

					<tr><td colspan="5"><font face="Arial Black">Lipid Management</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Lipid Management' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewLipidStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewLipidStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewLipidMedication>
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewLipidDose" size=15 maxlength=50></td>
							<td align="center"><Select name=txtNewLipidRoute>
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewLipidComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtMedication<%=objRS1("MedID")%>>
											<Option <% If objRS1("Medication")="" Then Response.Write "Selected"%>>
											<%objRSMed.MoveFirst
						Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name="txtDose<%=objRS1("MedID")%>" value="<%=objRS1("Dose")%>" size=15 maxlength=50></td>
							<td align="center"><Select name="txtRoute<%=objRS1("MedID")%>">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>"><%=objRS1("Comment")%></textarea></td>
							</tr>
						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing

					ElseIf Request.Form("txtCategory")="Blood Pressure" Then	%>
					<tr><td colspan="5"><font face="Arial Black">Blood Pressure</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Blood Pressure' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewBPStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewBPStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewBPMedication>
											<Option value="">
								<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewBPDose" size=15 maxlength=50></td>
							<td align="center"><Select name=txtNewBPRoute>
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewBPComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtMedication<%=objRS1("MedID")%>>
											<Option <% If objRS1("Medication")="" Then Response.Write "Selected"%>>
											<%objRSMed.MoveFirst
						Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name="txtDose<%=objRS1("MedID")%>" value="<%=objRS1("Dose")%>" size=15 maxlength=50></td>
							<td align="center"><Select name="txtRoute<%=objRS1("MedID")%>">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>"><%=objRS1("Comment")%></textarea></td>
							</tr>
						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing

					ElseIf Request.Form("txtCategory")="Electrolyte Replacement" Then	%>
					<tr><td colspan="5"><font face="Arial Black">Electrolyte Replacement</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Electrolyte Replacement' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewElectroStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewElectroStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewElectroMedication>
											<Option value="">
								<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewElectroDose" size=15 maxlength=50></td>
							<td align="center"><Select name=txtNewElectroRoute>
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewElectroComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtMedication<%=objRS1("MedID")%>>
											<Option <% If objRS1("Medication")="" Then Response.Write "Selected"%>>
											<%objRSMed.MoveFirst
						Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name="txtDose<%=objRS1("MedID")%>" value="<%=objRS1("Dose")%>" size=15 maxlength=50></td>
							<td align="center"><Select name="txtRoute<%=objRS1("MedID")%>">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>"><%=objRS1("Comment")%></textarea></td>
							</tr>
						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing

					ElseIf Request.Form("txtCategory")="Nausea" Then	%>

					<tr><td colspan="5"><font face="Arial Black">Nausea</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Nausea' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewNauseaStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewNauseaStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewNauseaMedication>
											<Option value="">
								<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewNauseaDose" size=15 maxlength=50></td>
							<td align="center"><Select name=txtNewNauseaRoute>
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewNauseaComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtMedication<%=objRS1("MedID")%>>
											<Option <% If objRS1("Medication")="" Then Response.Write "Selected"%>>
											<%objRSMed.MoveFirst
						Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name="txtDose<%=objRS1("MedID")%>" value="<%=objRS1("Dose")%>" size=15 maxlength=50></td>
							<td align="center"><Select name="txtRoute<%=objRS1("MedID")%>">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>"><%=objRS1("Comment")%></textarea></td>
							</tr>
						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing

					ElseIf Request.Form("txtCategory")="Pain" Then	%>

					<tr><td colspan="5"><font face="Arial Black">Pain</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Pain' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewPainStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewPainStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewPainMedication>
											<Option value="">
											<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewPainDose" size=15 maxlength=50></td>
							<td align="center"><Select name=txtNewPainRoute>
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewPainComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtMedication<%=objRS1("MedID")%>>
											<Option <% If objRS1("Medication")="" Then Response.Write "Selected"%>>
											<%objRSMed.MoveFirst
						Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name="txtDose<%=objRS1("MedID")%>" value="<%=objRS1("Dose")%>" size=15 maxlength=50></td>
							<td align="center"><Select name="txtRoute<%=objRS1("MedID")%>">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>"><%=objRS1("Comment")%></textarea></td>
							</tr>
						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing

					ElseIf Request.Form("txtCategory")="Sleep" Then	%>
					<tr><td colspan="5"><font face="Arial Black">Sleep</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Sleep' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewSleepStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewSleepStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewSleepMedication>
											<Option value="">
											<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewSleepDose" size=15 maxlength=50></td>
							<td align="center"><Select name=txtNewSleepRoute>
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewSleepComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtMedication<%=objRS1("MedID")%>>
											<Option <% If objRS1("Medication")="" Then Response.Write "Selected"%>>
											<%objRSMed.MoveFirst
						Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name="txtDose<%=objRS1("MedID")%>" value="<%=objRS1("Dose")%>" size=15 maxlength=50></td>
							<td align="center"><Select name="txtRoute<%=objRS1("MedID")%>">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>"><%=objRS1("Comment")%></textarea></td>
							</tr>
						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing

					ElseIf Request.Form("txtCategory")="Hormone Replacement" Then	%>

					<tr><td colspan="5"><font face="Arial Black">Hormone Replacement</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Hormone Replacement' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewHormoneStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewHormoneStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewHormoneMedication>
											<Option value="">
											<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewHormoneDose" size=15 maxlength=50></td>
							<td align="center"><Select name=txtNewHormoneRoute>
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewHormoneComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtMedication<%=objRS1("MedID")%>>
											<Option <% If objRS1("Medication")="" Then Response.Write "Selected"%>>
											<%objRSMed.MoveFirst
						Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name="txtDose<%=objRS1("MedID")%>" value="<%=objRS1("Dose")%>" size=15 maxlength=50></td>
							<td align="center"><Select name="txtRoute<%=objRS1("MedID")%>">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>"><%=objRS1("Comment")%></textarea></td>
							</tr>
						<%objRS1.MoveNext
						Loop
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing

					ElseIf Request.Form("txtCategory")="Other" Then	%>

					<tr><td colspan="5"><font face="Arial Black">Other</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewOtherStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewOtherStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><input type=text name="txtNewOtherMedication" size=15>
											</td>
							<td align="center"><input type=text name="txtNewOtherDose" size=15 maxlength=50></td>
							<td align="center"><Select name=txtNewOtherRoute>
											<Option >
											<Option >Oral
											<Option >IV
											<Option >IM
											<Option >PCA
											<Option >Drip
											<Option>Inhale
											<Option>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewOtherComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><input type=text name="txtMedication<%=objRS1("MedID")%>" value="<%=objRS1("Medication")%>" size=15></td>
							<td align="center"><input type=text name="txtDose<%=objRS1("MedID")%>" value="<%=objRS1("Dose")%>" size=15 maxlength=50></td>
							<td align="center"><Select name="txtRoute<%=objRS1("MedID")%>">
											<Option >
											<Option <% If objRS1("Route")="Oral" Then Response.Write "Selected"%>>Oral
											<Option <% If objRS1("Route")="IV" Then Response.Write "Selected"%>>IV
											<Option <% If objRS1("Route")="IM" Then Response.Write "Selected"%>>IM
											<Option <% If objRS1("Route")="PCA" Then Response.Write "Selected"%>>PCA
											<Option <% If objRS1("Route")="Drip" Then Response.Write "Selected"%>>Drip
											<Option <% If objRS1("Route")="Inhale" Then Response.Write "Selected"%>>Inhale
											<Option <% If objRS1("Route")="Subq" Then Response.Write "Selected"%>>Subq
											</Select></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>"><%=objRS1("Comment")%></textarea></td>
							</tr>
						<%objRS1.MoveNext
						Loop

					End If

					objRS1.Close
					Set objRS1 = Nothing

					%>
					</table>
					<%End If%>
					<br>

				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing

					If FullAccess then%>


					<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">

					<%End If%>

						</form>




				<%	'Close and dereference database objects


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

