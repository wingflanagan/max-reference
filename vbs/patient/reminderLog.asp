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


					<%
					'Declare variables needed
					Dim strInsert
					Dim inc
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim oConn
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
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qpagePatientInfo"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute

					Dim MRN
					MRN = Replace(objRS("HospitalNum"),"-","")
					MRN = Replace(MRN,"#","")
					%>
				<tr>

				<td valign="top" width="597">

					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS("HospitalNum")%>  DOB: <%=objRS("DOB")%></b></Font></td>
							</tr>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
			<tr valign=top>
			<td><form target=_top action="<%=Session("max2Url")%>default.aspx?tab=ce&MRN=U<%=MRN%>&page=vbs/patient/medicalEvent.asp&ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="Events">
					</form></td>
			<td><form target=_top action="<%=Session("max2Url")%>default.aspx?tab=labs&page=labs.aspx&ID=<%=Request.QueryString("ID")%>&MRN=U<%=MRN%>&app=" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="Labs">
					</form></td>
			<td><form target=_top action="<%=Session("max2Url")%>default.aspx?tab=med&MRN=U<%=MRN%>&page=vbs/patient/medication.asp&ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="Meds">
					</form></td>
			<td><form target=_top action="<%=Session("max2Url")%>default.aspx?tab=com&MRN=U<%=MRN%>&page=vbs/patient/communicationLog.asp&ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input style="width:120px" type=submit name=btnSubmit value="Communications">
					</form></td>
			<td><form target="report" action="../reports/correspondenceCoverSheet.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input style="width:160px" type=submit name=btnSubmit value="Outside Corr. Sheet">
					</form></td>
			<td><form action="../follow-up/followup.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="Followup">
					</form></td>
			<td><input onclick = "window.print();" value="Print" type="button"/></td>
			</tr>
			</table>
			<%
' *******************************************************************************************************
' * Step1: Display the list of Reminder of a selected Patient from scroll bar
' *******************************************************************************************************
	If Len(Request.QueryString("Message")) = 0 Then
			If Request.Form("Action") = "Add" Then

					'Set required variables
					adCmdText = 1

                If Len(Request.Form("txtReminderDate"))>0 Then

					'Start building the SQL string
					strInsert = "Insert into Reminder (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					If Len(Request.Form("txtReminderDate"))>0 Then
					strInsert = strInsert & ", ReminderDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtReminderDate")) & "' "
					End If

					If Len(Request.Form("txtReminder"))>0 Then
					strInsert = strInsert & ", Reminder"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtReminder"))) & "' "
					End If

					If Len(Request.Form("txtReminderFor"))>0 Then
					strInsert = strInsert & ", ReminderFor"
					strValues = strValues &", '"& Cstr(Request.Form("txtReminderFor")) & "' "
					End If

					If Len(Request.Form("txtReminderFor2"))>0 Then
					strInsert = strInsert & ", ReminderFor2"
					strValues = strValues &", '"& Cstr(Request.Form("txtReminderFor2")) & "' "
					End If

					If Len(Request.Form("txtReminderFor3"))>0 Then
					strInsert = strInsert & ", ReminderFor3"
					strValues = strValues &", '"& Cstr(Request.Form("txtReminderFor3")) & "' "
					End If

					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

				End If

			'If High risk behavior for alcool, smoking, drug patient and reminder is checked and patient is active or in workup

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from Reminder where (PatientID =" & Request.QueryString("ID")&" and Reminder='Need Patient report on high risk behavior')", oConn, 1, 3

					Do While not objRS1.EOF


					If Request.Form("txtDone"&objRS1("ReminderID"))=1 Then

							Set objCmd2 = Server.CreateObject("ADODB.command")
							Set objParm2 = Server.CreateObject("ADODB.Parameter")
							Set objRS2 = Server.CreateObject("ADODB.recordset")

							Set objCmd2.ActiveConnection = oConn
							objCmd2.CommandText = "qCheckHRisk"
							objCmd2.CommandType = adCmdStoredProc

							objParm2.Name = "ID"
							objParm2.Type = adInteger
							objParm2.Direction = adParamInput
							objParm2.Value = Request.QueryString("ID")
							objCmd2.Parameters.Append objParm2

							Set objRS2 = objCmd2.Execute


							If not objRS2.EOF Then

								'add reminder for next month
								'Set required variables
								adCmdText = 1

								'Start building the SQL string
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+31& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need Patient report on high risk behavior' "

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

							objRS2.Close
							Set objRS2 = Nothing
							Set objParm2 = Nothing
							Set objCmd2 = Nothing
						End If


						objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing

			'If Psycho/social report needed for patient and reminder is checked and patient is active or in workup

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from Reminder where (PatientID =" & Request.QueryString("ID")&" and (Reminder='Need monthly psycho/social report' or Reminder='Need every 3 months psycho/social report' or Reminder='Need every 6 months psycho/social report' or Reminder='Need yearly psycho/social report' or Reminder='Need every other year psycho/social report'))", oConn, 1, 3

					Do While not objRS1.EOF


					If Request.Form("txtDone"&objRS1("ReminderID"))=1 Then

							Set objCmd2 = Server.CreateObject("ADODB.command")
							Set objParm2 = Server.CreateObject("ADODB.Parameter")
							Set objRS2 = Server.CreateObject("ADODB.recordset")

							Set objCmd2.ActiveConnection = oConn
							objCmd2.CommandText = "qCheckPsyReport"
							objCmd2.CommandType = adCmdStoredProc

							objParm2.Name = "ID"
							objParm2.Type = adInteger
							objParm2.Direction = adParamInput
							objParm2.Value = Request.QueryString("ID")
							objCmd2.Parameters.Append objParm2

							Set objRS2 = objCmd2.Execute


							If not objRS2.EOF Then

								'add reminder for next freq
								'Set required variables
								adCmdText = 1

								'Start building the SQL string
								If objRS2("PsyReportFreq")="monthly" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+30& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need monthly psycho/social report' "
								ElseIf objRS2("PsyReportFreq")="every 3 months" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+90& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need every 3 months psycho/social report' "
								ElseIf objRS2("PsyReportFreq")="every 6 months" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+180& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need every 6 months psycho/social report' "
								ElseIf	objRS2("PsyReportFreq")="yearly" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+365& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need yearly psycho/social report' "
								ElseIf objRS2("PsyReportFreq")="every other year" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+730& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need every other year psycho/social report' "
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

							objRS2.Close
							Set objRS2 = Nothing
							Set objParm2 = Nothing
							Set objCmd2 = Nothing
						End If


						objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing

				'If Nutrition report needed for patient and reminder is checked and patient is active or in workup

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from Reminder where (PatientID =" & Request.QueryString("ID")&" and (Reminder='Need monthly nutrition report' or Reminder='Need every 3 months nutrition report' or Reminder='Need every 6 months nutrition report' or Reminder='Need yearly nutrition report' or Reminder='Need every other year nutrition report'))", oConn, 1, 3

					Do While not objRS1.EOF


					If Request.Form("txtDone"&objRS1("ReminderID"))=1 Then

							Set objCmd2 = Server.CreateObject("ADODB.command")
							Set objParm2 = Server.CreateObject("ADODB.Parameter")
							Set objRS2 = Server.CreateObject("ADODB.recordset")

							Set objCmd2.ActiveConnection = oConn
							objCmd2.CommandText = "qCheckNutritionReport"
							objCmd2.CommandType = adCmdStoredProc

							objParm2.Name = "ID"
							objParm2.Type = adInteger
							objParm2.Direction = adParamInput
							objParm2.Value = Request.QueryString("ID")
							objCmd2.Parameters.Append objParm2

							Set objRS2 = objCmd2.Execute


							If not objRS2.EOF Then

								'add reminder for next freq
								'Set required variables
								adCmdText = 1

								'Start building the SQL string
								If objRS2("NutritionReportFreq")="monthly" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+30& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need monthly nutrition report' "
								ElseIf objRS2("NutritionReportFreq")="every 3 months" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+90& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need every 3 months nutrition report' "
								ElseIf objRS2("NutritionReportFreq")="every 6 months" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+180& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need every 6 months nutrition report' "
								ElseIf	objRS2("NutritionReportFreq")="yearly" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+365& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need yearly nutrition report' "
								ElseIf objRS2("NutritionReportFreq")="every other year" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+730& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need every other year nutrition report' "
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

							objRS2.Close
							Set objRS2 = Nothing
							Set objParm2 = Nothing
							Set objCmd2 = Nothing
						End If


						objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing

				'If Cardiac testing report needed for patient and reminder is checked and patient is active or in workup

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from Reminder where (PatientID =" & Request.QueryString("ID")&" and (Reminder='Need monthly cardiac testing report' or Reminder='Need every 3 months cardiac testing report' or Reminder='Need every 6 months cardiac testing report' or Reminder='Need yearly cardiac testing report' or Reminder='Need every other year cardiac testing report'))", oConn, 1, 3

					Do While not objRS1.EOF


					If Request.Form("txtDone"&objRS1("ReminderID"))=1 Then

							Set objCmd2 = Server.CreateObject("ADODB.command")
							Set objParm2 = Server.CreateObject("ADODB.Parameter")
							Set objRS2 = Server.CreateObject("ADODB.recordset")

							Set objCmd2.ActiveConnection = oConn
							objCmd2.CommandText = "qCheckCardiacReport"
							objCmd2.CommandType = adCmdStoredProc

							objParm2.Name = "ID"
							objParm2.Type = adInteger
							objParm2.Direction = adParamInput
							objParm2.Value = Request.QueryString("ID")
							objCmd2.Parameters.Append objParm2

							Set objRS2 = objCmd2.Execute


							If not objRS2.EOF Then

								'add reminder for next freq
								'Set required variables
								adCmdText = 1

								'Start building the SQL string
								If objRS2("CardiacReportFreq")="monthly" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+30& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need monthly cardiac testing report' "
								ElseIf objRS2("CardiacReportFreq")="every 3 months" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+90& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need every 3 months cardiac testing report' "
								ElseIf objRS2("CardiacReportFreq")="every 6 months" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+180& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need every 6 months cardiac testing report' "
								ElseIf	objRS2("CardiacReportFreq")="yearly" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+365& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need yearly cardiac testing report' "
								ElseIf objRS2("CardiacReportFreq")="every other year" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+730& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need every other year cardiac testing report' "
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

							objRS2.Close
							Set objRS2 = Nothing
							Set objParm2 = Nothing
							Set objCmd2 = Nothing
						End If


						objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing

				'If High Risk issues checked needed for patient and reminder is checked and patient is active or in workup

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from Reminder where (PatientID =" & Request.QueryString("ID")&" and (Reminder='Need monthly high risk issues checked' or Reminder='Need every 3 months high risk issues checked' or Reminder='Need every 6 months high risk issues checked' or Reminder='Need yearly high risk issues checked' or Reminder='Need every other year high risk issues checked'))", oConn, 1, 3

					Do While not objRS1.EOF


					If Request.Form("txtDone"&objRS1("ReminderID"))=1 Then

							Set objCmd2 = Server.CreateObject("ADODB.command")
							Set objParm2 = Server.CreateObject("ADODB.Parameter")
							Set objRS2 = Server.CreateObject("ADODB.recordset")

							Set objCmd2.ActiveConnection = oConn
							objCmd2.CommandText = "qCheckHRiskIssues"
							objCmd2.CommandType = adCmdStoredProc

							objParm2.Name = "ID"
							objParm2.Type = adInteger
							objParm2.Direction = adParamInput
							objParm2.Value = Request.QueryString("ID")
							objCmd2.Parameters.Append objParm2

							Set objRS2 = objCmd2.Execute


							If not objRS2.EOF Then

								'add reminder for next freq
								'Set required variables
								adCmdText = 1

								'Start building the SQL string
								If objRS2("HRiskFreq")="monthly" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+30& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need monthly high risk issues checked' "
								ElseIf objRS2("HRiskFreq")="every 3 months" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+90& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need every 3 months high risk issues checked' "
								ElseIf objRS2("HRiskFreq")="every 6 months" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+180& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need every 6 months high risk issues checked'"
								ElseIf	objRS2("HRiskFreq")="yearly" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+365& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need yearly high risk issues checked' "
								ElseIf objRS2("HRiskFreq")="every other year" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+730& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need every other year high risk issues checked' "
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

							objRS2.Close
							Set objRS2 = Nothing
							Set objParm2 = Nothing
							Set objCmd2 = Nothing
						End If


						objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing



				'If Other report needed for patient and reminder is checked and patient is active or in workup

							Set objCmd2 = Server.CreateObject("ADODB.command")
							Set objParm2 = Server.CreateObject("ADODB.Parameter")
							Set objRS2 = Server.CreateObject("ADODB.recordset")

							Set objCmd2.ActiveConnection = oConn
							objCmd2.CommandText = "qCheckOtherReport"
							objCmd2.CommandType = adCmdStoredProc

							objParm2.Name = "ID"
							objParm2.Type = adInteger
							objParm2.Direction = adParamInput
							objParm2.Value = Request.QueryString("ID")
							objCmd2.Parameters.Append objParm2

							Set objRS2 = objCmd2.Execute


							If not objRS2.EOF Then

								Set objRS1 =  Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select* from Reminder where (PatientID =" & Request.QueryString("ID")&" and (Reminder='Need monthly "&objRS2("OtherReport")&"' or Reminder='Need every 3 months "&objRS2("OtherReport")&"' or Reminder='Need every 6 months "&objRS2("OtherReport")&"' or Reminder='Need yearly "&objRS2("OtherReport")&"' or Reminder='Need every other year "&objRS2("OtherReport")&"'))", oConn, 1, 3

								Do While not objRS1.EOF


								If Request.Form("txtDone"&objRS1("ReminderID"))=1 Then

								'add reminder for next freq
								'Set required variables
								adCmdText = 1

								'Start building the SQL string
								If objRS2("OtherReportFreq")="monthly" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+30& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need monthly "&objRS2("OtherReport")&"' "
								ElseIf objRS2("OtherReportFreq")="every 3 months" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+90& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need every 3 months "&objRS2("OtherReport")&"' "
								ElseIf objRS2("OtherReportFreq")="every 6 months" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+180& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need every 6 months "&objRS2("OtherReport")&"' "
								ElseIf	objRS2("OtherReportFreq")="yearly" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+365& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need yearly "&objRS2("OtherReport")&"' "
								ElseIf objRS2("OtherReportFreq")="every other year" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&objRS1("ReminderDate")+730& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Need every other year "&objRS2("OtherReport")&"' "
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

						objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing

						End If
						objRS2.Close
						Set objRS2 = Nothing
						Set objParm2 = Nothing
						Set objCmd2 = Nothing

			'If follow-up visit reminder is checked and patient is post-tx

						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select* from Reminder where (PatientID =" & Request.QueryString("ID")&" and (Reminder='Patient needs 6 months follow-up visit for UNOS reporting' or Reminder='Patient needs 1 year follow-up visit for UNOS reporting'))", oConn, 1, 3

						Do While not objRS1.EOF


						If Request.Form("txtDone"&objRS1("ReminderID"))=1 Then

							Set objCmd2 = Server.CreateObject("ADODB.command")
							Set objParm2 = Server.CreateObject("ADODB.Parameter")
							Set objRS2 = Server.CreateObject("ADODB.recordset")

							Set objCmd2.ActiveConnection = oConn
							objCmd2.CommandText = "qCheckFUvisit"
							objCmd2.CommandType = adCmdStoredProc

							objParm2.Name = "ID"
							objParm2.Type = adInteger
							objParm2.Direction = adParamInput
							objParm2.Value = Request.QueryString("ID")
							objCmd2.Parameters.Append objParm2

							Set objRS2 = objCmd2.Execute


							If not objRS2.EOF Then

								'add reminder for next freq
								'Set required variables
								adCmdText = 1

								'Start building the SQL string
								If objRS1("Reminder")="Patient needs 6 months follow-up visit for UNOS reporting" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&DateAdd("m", 6, objRS1("ReminderDate"))&"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Patient needs 1 year follow-up visit for UNOS reporting' "
								ElseIf objRS1("Reminder")="Patient needs 1 year follow-up visit for UNOS reporting" then
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&DateAdd("yyyy", 1, objRS1("ReminderDate"))&"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Patient needs 1 year follow-up visit for UNOS reporting' "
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

							objRS2.Close
							Set objRS2 = Nothing
							Set objParm2 = Nothing
							Set objCmd2 = Nothing
						End If


						objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing

			'If MELD Score Exception is claimed for patient and reminder is checked on UNOS Activation screen and patient is active or in workup

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from Reminder where (PatientID =" & Request.QueryString("ID")&" and Reminder='UNOS Reporting: MELD/PELD Score Exception Application Form') ", oConn, 1, 3

					Do While not objRS1.EOF


					If Request.Form("txtDone"&objRS1("ReminderID"))=1 Then

							Set objCmd2 = Server.CreateObject("ADODB.command")
							Set objParm2 = Server.CreateObject("ADODB.Parameter")
							Set objRS2 = Server.CreateObject("ADODB.recordset")

							Set objCmd2.ActiveConnection = oConn
							objCmd2.CommandText = "qCheckMELDScoreExcept"
							objCmd2.CommandType = adCmdStoredProc

							objParm2.Name = "ID"
							objParm2.Type = adInteger
							objParm2.Direction = adParamInput
							objParm2.Value = Request.QueryString("ID")
							objCmd2.Parameters.Append objParm2

							Set objRS2 = objCmd2.Execute


							If not objRS2.EOF Then

								'add reminder in 3 months
								'Set required variables
								adCmdText = 1

								'Start building the SQL string
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&DateAdd("m", 3, objRS1("ReminderDate"))& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'UNOS Reporting: MELD/PELD Score Exception Application Form' "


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

							objRS2.Close
							Set objRS2 = Nothing
							Set objParm2 = Nothing
							Set objCmd2 = Nothing
						End If


						objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing


		'If Reassessment of status to UNOS for status 1 reminder is checked and patient is still status 1

						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select* from Reminder where (PatientID =" & Request.QueryString("ID")&" and (Reminder='Reassessment of Status to UNOS for Status 1'))", oConn, 1, 3

						Do While not objRS1.EOF


						If Request.Form("txtDone"&objRS1("ReminderID"))=1 Then

							Set objCmd2 = Server.CreateObject("ADODB.command")
							Set objParm2 = Server.CreateObject("ADODB.Parameter")
							Set objRS2 = Server.CreateObject("ADODB.recordset")

							Set objCmd2.ActiveConnection = oConn
							objCmd2.CommandText = "qCheckReassStatus"
							objCmd2.CommandType = adCmdStoredProc

							objParm2.Name = "ID"
							objParm2.Type = adInteger
							objParm2.Direction = adParamInput
							objParm2.Value = Request.QueryString("ID")
							objCmd2.Parameters.Append objParm2

							Set objRS2 = objCmd2.Execute

							If not objRS2.EOF Then

								'add reminder in 7 days for reassessment of status
								'Set required variables
								adCmdText = 1

								'Start building the SQL string
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&DateAdd("y", 7, objRS1("ReminderDate"))&"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'Reassessment of Status to UNOS for Status 1' "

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
							Set objParm2 = Nothing
							Set objCmd2 = Nothing
							objRS2.Close
							Set objRS2 = Nothing
						End If


						objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing


					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from Reminder where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

					Do While not objRS1.EOF
					'Delete any checked reminder
					If Request.Form("txtDone"&objRS1("ReminderID"))=1 Then

						'Start building the SQL string to update insurance table
						strSQL = "DELETE Reminder where ReminderID =" & objRS1("ReminderID")&" "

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

					objRS1.Close
					Set objRS1 = Nothing

			End If

					Set objCmd1 = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = "qReminder"
					objCmd1.CommandType = adCmdStoredProc

					objParm1.Name = "ID"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("ID")
					objCmd1.Parameters.Append objParm1

					Set objRS1 = objCmd1.Execute	%>
					<font face="Arial Black">Reminders</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						<td  bgcolor="#dbdbdb" align="center">Due Date <font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">Remind of <font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">Remind for</td>
						<td  bgcolor="#dbdbdb" align="center">Done</td>
						</tr>

				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Dim FullInsurance
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					FullInsurance= UserRS("FullInsurance")

					If FullAccess or FullInsurance then%>


					<form action=reminderLog.asp?ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay>
					<input type=hidden name=Action value=Add>
					<tr>
						<td width="15%" align="center"><input type=text name=txtReminderDate size=10 onBlur="validate_date(this,'Date')" maxlength=10></td>
						<td width="60%"><textarea rows=2 cols=41 name=txtReminder></textarea></td>

							<td width="20%" align="center">
							<%Set objRS2 =  Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * from Employees where Inactive=0 Order by  EmployFName, EmployLName", Oconn, 1, 3
								%>
							<select name=txtReminderFor>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS2.EOF%>
							<option value="<%=objRS2("EmployFName")&" "& objRS2("EmployLName")%>" <% If UserRS("UserName")=objRS2("EmployFName")&" "& objRS2("EmployLName") Then Response.Write "Selected"%>>
							<%=objRS2("EmployFName")&" "& objRS2("EmployLName")%></option>
							<%
							objRS2.MoveNext
							Loop

							'Close and dereference database objects
							objRS2.Close
							Set objRS2 = Nothing

							%>
							</select>
							<%Set objRS2 =  Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * from Employees where Inactive=0 Order by  EmployFName, EmployLName", Oconn, 1, 3
								%>
							<select name=txtReminderFor2>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS2.EOF%>
							<option>
							<%=objRS2("EmployFName")&" "& objRS2("EmployLName")%></option>
							<%
							objRS2.MoveNext
							Loop

							'Close and dereference database objects
							objRS2.Close
							Set objRS2 = Nothing

							%>
							</select>
							<%Set objRS2 =  Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * from Employees where Inactive=0 Order by  EmployFName, EmployLName", Oconn, 1, 3
								%>
							<select name=txtReminderFor3>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS2.EOF%>
							<option>
							<%=objRS2("EmployFName")&" "& objRS2("EmployLName")%></option>
							<%
							objRS2.MoveNext
							Loop

							'Close and dereference database objects
							objRS2.Close
							Set objRS2 = Nothing

							%>
							</select>
							</td>

						<td width="5%"></td>
					</tr>

					<%End If

						UserRS.Close
					Set UserRS=Nothing%>

						
						<%Do While not objRS1.EOF%>

						<TR><td align="center" ><%=objRS1("ReminderDate")%></td>
							<td height="40" ><%=objRS1("Reminder")%></td>
							<td align="center"><%=objRS1("ReminderFor")%>, <%=objRS1("ReminderFor2")%>, <%=objRS1("ReminderFor3")%></td>
							<td align="center"><input type=checkbox name=txtDone<%=objRS1("ReminderID")%> value=1></td>

						</TR>
							<%objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing
						Set objParm1 = Nothing
						Set objCmd1 = Nothing	%>


					</table>
					<p>
					<center>
						<%If FullAccess or FullInsurance then%>
							<input type=submit name=btnSubmit value="Save">
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
						<%end If%>
							</form>
					</center>

				<%End If
					'Close and dereference database objects
						objRS.Close
						Set objRS = Nothing
						Set objParm = Nothing
						Set objCmd = Nothing
						oConn.Close
						Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

