<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html>
	<head>
		<title>MAX Committee</title>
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
					Dim objRSMD
					Dim objRSPH
					Dim objRSSW
					Dim objRSDiet
					Dim objRSTx
					Dim conn_max
					Dim strValues
					Dim strSQL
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
					Dim rsMD
					Dim rsPH
					Dim rsSW
					Dim rsDiet
					Dim rsTx
					Dim rsFin
					Dim rsPss
					Dim adParamInput,rs,code,amenable,ost
					Function newstr(str)
						newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Set conn_max = Server.CreateObject("ADODB.connection")
					conn_max.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = conn_max
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
	%>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0" style="font:10pt Arial">
			<tr>
				<td valign="top" width="597">
					<p>
					<table border="0" cellpadding="2" cellspacing="0" width="100%" style="color:purple;font-weight:bold;font:10pt Arial">
						<tr>
						<td width="40%"><%=objRS2("LastName")%>, <%=objRS2("FirstName")%>&nbsp;<%=objRS2("MiddleName")%>&nbsp;&nbsp;&nbsp;U<%=Replace(objRS2("HospitalNum"),"-","")%></td>
						<td align="right" width="20%"><%=objRS2("PatientType")%></td>
						<td align="right" width="40%">DOB: <%=objRS2("DOB")%></td>
						</tr>
						<tr><td colspan=4><hr></td></tr>
					</table>
					<%
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = conn_max.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("LungFullAccess")
					UserRS.Close
					Set UserRS=Nothing

			If not objRS2("PatientType")="Donor" Then

			If Request.Form("Action") = "Update" Then
					ost = Request("ost")
					conn_max.Execute("DELETE FROM LungConfInd WHERE ConfID = " & Request.QueryString("Conf"))
					Set rs = conn_max.Execute("SELECT * FROM ddCode WHERE codeType = '"&ost&"ind' ORDER BY codeName")
					Do While Not rs.EOF
						code = rs("codeName")
						If Request(code) = 1 Then
							conn_max.Execute("INSERT INTO LungConfInd (ConfID,Code,Comment)" & _
							" VALUES (" & Request.QueryString("Conf") & ",'" & code & "','" & newstr(Request(code&"Comment")) & "')")
						End If
						rs.MoveNext
					Loop
					rs.Close
					Set rs = Nothing
					conn_max.Execute("DELETE FROM LungConfInCrit WHERE ConfID = " & Request.QueryString("Conf"))
					Set rs = conn_max.Execute("SELECT * FROM ddCode WHERE codeType = '"&ost&"gic' ORDER BY codeName")
					Do While Not rs.EOF
						code = rs("codeName")
						If Request(code) = 1 Then
							conn_max.Execute("INSERT INTO LungConfInCrit (ConfID,Code,Comment)" & _
							" VALUES (" & Request.QueryString("Conf") & ",'" & code & "','" & newstr(Request(code&"Comment")) & "')")
						End If
						rs.MoveNext
					Loop
					rs.Close
					Set rs = Nothing
					conn_max.Execute("DELETE FROM LungConfAbsCon WHERE ConfID = " & Request.QueryString("Conf"))
					Set rs = conn_max.Execute("SELECT * FROM ddCode WHERE codeType = '"&ost&"cabs' ORDER BY codeName")
					Do While Not rs.EOF
						code = rs("codeName")
						If Request(code) = 1 Then
							If Request(code&"Amenable") = 1 Then
								amenable = 1
							Else
								amenable = 0
							End If
							conn_max.Execute("INSERT INTO LungConfAbsCon (ConfID,Code,PlanDesc,Amenable)" & _
							" VALUES (" & Request.QueryString("Conf") & ",'" & code & "','" & newstr(Request(code&"PlanDesc")) & "'," & amenable & ")")
						End If
						rs.MoveNext
					Loop
					rs.Close
					Set rs = Nothing
					conn_max.Execute("DELETE FROM LungConfRelCon WHERE ConfID = " & Request.QueryString("Conf"))
					Set rs = conn_max.Execute("SELECT * FROM ddCode WHERE codeType = '"&ost&"crel' ORDER BY codeName")
					Do While Not rs.EOF
						code = rs("codeName")
						If Request(code) = 1 Then
							conn_max.Execute("INSERT INTO LungConfRelCon (ConfID,Code)" & _
							" VALUES (" & Request.QueryString("Conf") & ",'" & code & "')")
						End If
						rs.MoveNext
					Loop
					rs.Close
					Set rs = Nothing

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = conn_max
					objCmd3.CommandText = "qLungCommittee"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDConf"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Conf")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

			'High risk behavior reminder
					'Add one reminder for next month then reminder is added when this one gets deleted in Reminder Screen until activated  finished.
					If Request.Form("txtHRiskReport") = 1 and objRS("HRiskReport")= 0 Then

						'Set required variables
						adCmdText = 1

						'Start building the SQL string

						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 31& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need Patient report on high risk behavior'"


						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = conn_max
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

					End If

					'Delete all reminders.
					If Request.Form("txtHRiskReport") = 0 and objRS("HRiskReport") Then

						'Set required variables
						adCmdText = 1

						'Start building the SQL string to update insurance table
						strSQL = "DELETE Reminder where PatientID =" &Request.QueryString("ID")&" and Reminder = 'Need Patient report on high risk behavior'"

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = conn_max
						objCmd4.CommandText = strSQL
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing

					End If

			'Psycho/Social report reminder
					'Add one reminder for the next time then reminder is added when this one gets deleted in Reminder Screen until activated or In WorkupLung status finished.
					If Request.Form("txtPsyReport") = 1 and objRS("PsyReport")= 0 and Len(Request.Form("txtPsyReportFreq"))>0 Then

						'Set required variables
						adCmdText = 1

						If Request.Form("txtPsyReportFreq")="monthly" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 30& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need monthly psycho/social report'"
						ElseIf Request.Form("txtPsyReportFreq")="every 3 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 90& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need every 3 months psycho/social report'"
						ElseIf Request.Form("txtPsyReportFreq")="every 6 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 180& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need every 6 months psycho/social report'"
						ElseIf	Request.Form("txtPsyReportFreq")="yearly" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 365& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need yearly psycho/social report'"
						ElseIf	Request.Form("txtPsyReportFreq")="yearly" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 365& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need yearly psycho/social report'"
						ElseIf Request.Form("txtPsyReportFreq")="every other year" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 730& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need every other year psycho/social report'"
						End If

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = conn_max
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

					End If

					'Delete all reminders.
					If Request.Form("txtPsyReport") = 0 and objRS("PsyReport") Then

						'Set required variables
						adCmdText = 1

						'Start building the SQL string to update insurance table
						strSQL = "DELETE Reminder where PatientID =" &Request.QueryString("ID")&" and (Reminder = 'Need every 6 months psycho/social report' or Reminder = 'Need yearly psycho/social report' or Reminder = 'Need every other year psycho/social report')"

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = conn_max
						objCmd4.CommandText = strSQL
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing

					End If

			'Nutrition report reminder
					'Add one reminder for the next time then reminder is added when this one gets deleted in Reminder Screen until activated or In WorkupLung status finished.
					If Request.Form("txtNutritionReport") = 1 and objRS("NutritionReport")= 0 and Len(Request.Form("txtNutritionReportFreq"))>0 Then

						'Set required variables
						adCmdText = 1

						If Request.Form("txtNutritionReportFreq")="monthly" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 30& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need monthly nutrition report'"
						ElseIf Request.Form("txtNutritionReportFreq")="every 3 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 90& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need every 3 months nutrition report'"
						ElseIf Request.Form("txtNutritionReportFreq")="every 6 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 180& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need every 6 months nutrition report'"
						ElseIf	Request.Form("txtNutritionReportFreq")="yearly" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 365& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need yearly nutrition report'"
						ElseIf Request.Form("txtNutritionReportFreq")="every other year" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 730& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need every other year nutrition report'"
						End If

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = conn_max
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

					End If

					'Delete all reminders.
					If Request.Form("txtNutritionReport") = 0 and objRS("NutritionReport") Then

						'Set required variables
						adCmdText = 1

						'Start building the SQL string to update insurance table
						strSQL = "DELETE Reminder where PatientID =" &Request.QueryString("ID")&" and (Reminder = 'Need every 6 months nutrition report' or Reminder = 'Need yearly nutrition report' or Reminder = 'Need every other year nutrition report')"

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = conn_max
						objCmd4.CommandText = strSQL
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing

					End If

			'Cardiac Testing report reminder
					'Add one reminder for the next time then reminder is added when this one gets deleted in Reminder Screen until activated or In WorkupLung status finished.
					If Request.Form("txtCardiacReport") = 1 and objRS("CardiacReport")= 0 and Len(Request.Form("txtCardiacReportFreq"))>0 Then

						'Set required variables
						adCmdText = 1

						If Request.Form("txtCardiacReportFreq")="monthly" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 30& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need monthly cardiac testing report'"
						ElseIf Request.Form("txtCardiacReportFreq")="every 3 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 90& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need every 3 months cardiac testing report'"
						ElseIf Request.Form("txtCardiacReportFreq")="every 6 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 180& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need every 6 months cardiac testing report'"
						ElseIf	Request.Form("txtCardiacReportFreq")="yearly" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 365& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need yearly cardiac testing report'"
						ElseIf Request.Form("txtCardiacReportFreq")="every other year" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 730& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need every other year cardiac testing report'"
						End If

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = conn_max
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

					End If

					'Delete all reminders.
					If Request.Form("txtCardiacReport") = 0 and objRS("CardiacReport") Then

						'Set required variables
						adCmdText = 1

						'Start building the SQL string to update insurance table
						strSQL = "DELETE Reminder where PatientID =" &Request.QueryString("ID")&" and (Reminder = 'Need every 6 months cardiac testing report' or Reminder = 'Need yearly cardiac testing report' or Reminder = 'Need every other year cardiac testing report')"

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = conn_max
						objCmd4.CommandText = strSQL
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing

					End If

			'High Risk reminder
					'Add one reminder for the next time then reminder is added when this one gets deleted in Reminder Screen until activated or In WorkupLung status finished.
					If Request.Form("txtHRisk") = 1 and objRS("HRisk")= 0 and Len(Request.Form("txtHRiskFreq"))>0 Then

						'Set required variables
						adCmdText = 1

						If Request.Form("txtHRiskFreq")="monthly" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 30& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need monthly high risk issues checked'"
						ElseIf Request.Form("txtHRiskFreq")="every 3 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 90& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need every 3 months high risk issue checked'"
						ElseIf Request.Form("txtHRiskFreq")="every 6 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 180& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need every 6 months high risk issue checked'"
						ElseIf	Request.Form("txtHRiskFreq")="yearly" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 365& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need yearly high risk issue checked'"
						ElseIf Request.Form("txtHRiskFreq")="every other year" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 730& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need every other year high risk issue checked'"
						End If

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = conn_max
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

					End If

					'Delete all reminders.
					If Request.Form("txtHRisk") = 0 and objRS("HRisk") Then

						'Set required variables
						adCmdText = 1

						'Start building the SQL string to update insurance table
						strSQL = "DELETE Reminder where PatientID =" &Request.QueryString("ID")&" and (Reminder = 'Need every 6 months high risk issue checked' or Reminder = 'Need yearly high risk issue checked' or Reminder = 'Need every other year high risk issue checked')"

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = conn_max
						objCmd4.CommandText = strSQL
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing

					End If


			'Other report reminder
					'Add one reminder for the next time then reminder is added when this one gets deleted in Reminder Screen until activated or In WorkupLung status finished.
					If Len(Request.Form("txtOtherReport"))>0 and Len(objRS("OtherReport"))=0 and Len(Request.Form("txtOtherReportFreq"))>0 Then

						'Set required variables
						adCmdText = 1

						If Request.Form("txtOtherReportFreq")="monthly" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 30& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need monthly "& Request.Form("txtOtherReport")&"'"
						ElseIf Request.Form("txtOtherReportFreq")="every 3 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 90& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need every 3 months "& Request.Form("txtOtherReport")&"'"
						ElseIf Request.Form("txtOtherReportFreq")="every 6 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 180& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need every 6 months "& Request.Form("txtOtherReport")&"'"
						ElseIf	Request.Form("txtOtherReportFreq")="yearly" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 365& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need yearly "& Request.Form("txtOtherReport")&"'"
						ElseIf Request.Form("txtOtherReportFreq")="every other year" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 730& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Need every other year "& Request.Form("txtOtherReport")&"'"
						End If

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = conn_max
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

					End If

					'Delete all reminders.
					If Len(Request.Form("txtOtherReport")) = 0 and Len(objRS("OtherReport"))>0 Then

						'Set required variables
						adCmdText = 1

						'Start building the SQL string to update insurance table
						strSQL = "DELETE Reminder where PatientID =" &Request.QueryString("ID")&" and (Reminder = 'Need every 6 months "& objRS("OtherReport")&"' or Reminder = 'Need yearly "& objRS("OtherReport")&"' or Reminder = 'Need every other year "& objRS("OtherReport")&"')"

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = conn_max
						objCmd4.CommandText = strSQL
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing

					End If

				'Deferred decision of committee reminder
					'Add one reminder for the NC of end of deferring period.
					If Len(Request.Form("txtDeferredDays"))>0 and Len(objRS("DeferredDays"))= 0 Then

						'Set required variables
						adCmdText = 1

						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&DateAdd("d",Request.Form("txtDeferredDays"), Request.Form("txtDeferred"))& _
									"','" &objRS("EmployFName")&" "&objRS("EmployLName")& "', 'Deferring period of Committee approval ends'"


						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = conn_max
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
					End If

					conn_max.Execute("DELETE FROM LungStudyCom" & _
					" WHERE PatientID = " & Request.QueryString("ID") & _
					" AND ConfID = " & Request.QueryString("Conf"))

					Set rs = conn_max.Execute("SELECT Study FROM LungStudyCode")
					Do While Not rs.EOF
						If Len(Request("section"&rs("Study"))) > 0 Then
							conn_max.Execute("INSERT INTO LungStudyCom VALUES (" & _
							Request.QueryString("ID") & "," & _
							Request.QueryString("Conf") & ",'" & _
							rs("Study") & "','" & _
							Request("section"&rs("Study")) & "','" & _
							Request("facility"&rs("Study")) & "','" & _
							newstr(Request("other"&rs("Study"))) & "','" & _
							newstr(Request("comment"&rs("Study"))) & "')")
						End If
						rs.MoveNext
					Loop
					rs.Close
					Set rs = Nothing

					'Set required variables
					adCmdText = 1

				    If Len(Trim(Request.Form("txtCommittee"))) = 0 Then
					  conn_max.Execute("DELETE FROM LungCommitteeConf WHERE ConfID = " & Request.QueryString("Conf"))
					  Response.Redirect "preTxOutcome.asp?Referral=" & Request.QueryString("Referral") & "&ID=" & Request.QueryString("ID")
					  Response.End
				    End If

					strSQL = "UPDATE LungCommitteeConf SET "

					'Add the value to the SQL string
					strSQL = strSQL & "WLastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtCommittee"))=0 Then
						strSQL = strSQL & ", Committee = Null"
					Else
						strSQL = strSQL & ", Committee = '"
						strSQL = strSQL & Cstr(Request.Form("txtCommittee")) & "'"
					End If
					strSQL = strSQL & ", Decision = '"& Cstr(newstr(Request.Form("txtDecision"))) & "'"
					strSQL = strSQL & ", CommComments = '"& Cstr(newstr(Request.Form("txtCommComments"))) & "'"
					If Len(Request.Form("txtMD1"))=0 Then
						strSQL = strSQL & ", MD1ID = Null"
					Else
						strSQL = strSQL & ", MD1ID = " &Cstr(Request.Form("txtMD1")) & " "
					End If
					If Len(Request.Form("txtMD2"))=0 Then
						strSQL = strSQL & ", MD2ID = Null"
					Else
						strSQL = strSQL & ", MD2ID = " &Cstr(Request.Form("txtMD2")) & " "
					End If
					If Len(Request.Form("txtMD3"))=0 Then
						strSQL = strSQL & ", MD3ID = Null"
					Else
						strSQL = strSQL & ", MD3ID = " &Cstr(Request.Form("txtMD3")) & " "
					End If
					If Len(Request.Form("txtMD4"))=0 Then
						strSQL = strSQL & ", MD4ID = Null"
					Else
						strSQL = strSQL & ", MD4ID = " &Cstr(Request.Form("txtMD4")) & " "
					End If
					If Len(Request.Form("txtMD5"))=0 Then
						strSQL = strSQL & ", MD5ID = Null"
					Else
						strSQL = strSQL & ", MD5ID = " &Cstr(Request.Form("txtMD5")) & " "
					End If
					If Len(Request.Form("txtMD6"))=0 Then
						strSQL = strSQL & ", MD6ID = Null"
					Else
						strSQL = strSQL & ", MD6ID = " &Cstr(Request.Form("txtMD6")) & " "
					End If
					If Len(Request.Form("txtMD7"))=0 Then
						strSQL = strSQL & ", MD7ID = Null"
					Else
						strSQL = strSQL & ", MD7ID = " &Cstr(Request.Form("txtMD7")) & " "
					End If
					If Len(Request.Form("txtMD8"))=0 Then
						strSQL = strSQL & ", MD8ID = Null"
					Else
						strSQL = strSQL & ", MD8ID = " &Cstr(Request.Form("txtMD8")) & " "
					End If
					If Len(Request.Form("txtMD9"))=0 Then
						strSQL = strSQL & ", MD9ID = Null"
					Else
						strSQL = strSQL & ", MD9ID = " &Cstr(Request.Form("txtMD9")) & " "
					End If
					If Len(Request.Form("txtMD10"))=0 Then
						strSQL = strSQL & ", MD10ID = Null"
					Else
						strSQL = strSQL & ", MD10ID = " &Cstr(Request.Form("txtMD10")) & " "
					End If
					If Len(Request.Form("txtMD11"))=0 Then
						strSQL = strSQL & ", MD11ID = Null"
					Else
						strSQL = strSQL & ", MD11ID = " &Cstr(Request.Form("txtMD11")) & " "
					End If
					If Len(Request.Form("txtMD12"))=0 Then
						strSQL = strSQL & ", MD12ID = Null"
					Else
						strSQL = strSQL & ", MD12ID = " &Cstr(Request.Form("txtMD12")) & " "
					End If
					If Len(Request.Form("txtPH1"))=0 Then
						strSQL = strSQL & ", PH1ID = Null"
					Else
						strSQL = strSQL & ", PH1ID = " &Cstr(Request.Form("txtPH1")) & " "
					End If
					If Len(Request.Form("txtPH2"))=0 Then
						strSQL = strSQL & ", PH2ID = Null"
					Else
						strSQL = strSQL & ", PH2ID = " &Cstr(Request.Form("txtPH2")) & " "
					End If
					If Len(Request.Form("txtPH3"))=0 Then
						strSQL = strSQL & ", PH3ID = Null"
					Else
						strSQL = strSQL & ", PH3ID = " &Cstr(Request.Form("txtPH3")) & " "
					End If
					If Len(Request.Form("txtPH4"))=0 Then
						strSQL = strSQL & ", PH4ID = Null"
					Else
						strSQL = strSQL & ", PH4ID = " &Cstr(Request.Form("txtPH4")) & " "
					End If
					If Len(Request.Form("txtSW1"))=0 Then
						strSQL = strSQL & ", SW1ID = Null"
					Else
						strSQL = strSQL & ", SW1ID = " &Cstr(Request.Form("txtSW1")) & " "
					End If
					If Len(Request.Form("txtSW2"))=0 Then
						strSQL = strSQL & ", SW2ID = Null"
					Else
						strSQL = strSQL & ", SW2ID = " &Cstr(Request.Form("txtSW2")) & " "
					End If
					If Len(Request.Form("txtSW3"))=0 Then
						strSQL = strSQL & ", SW3ID = Null"
					Else
						strSQL = strSQL & ", SW3ID = " &Cstr(Request.Form("txtSW3")) & " "
					End If
					If Len(Request.Form("txtSW4"))=0 Then
						strSQL = strSQL & ", SW4ID = Null"
					Else
						strSQL = strSQL & ", SW4ID = " &Cstr(Request.Form("txtSW4")) & " "
					End If
					If Len(Request.Form("txtDiet1"))=0 Then
						strSQL = strSQL & ", Diet1ID = Null"
					Else
						strSQL = strSQL & ", Diet1ID = " &Cstr(Request.Form("txtDiet1")) & " "
					End If
					If Len(Request.Form("txtDiet2"))=0 Then
						strSQL = strSQL & ", Diet2ID = Null"
					Else
						strSQL = strSQL & ", Diet2ID = " &Cstr(Request.Form("txtDiet2")) & " "
					End If
					If Len(Request.Form("txtDiet3"))=0 Then
						strSQL = strSQL & ", Diet3ID = Null"
					Else
						strSQL = strSQL & ", Diet3ID = " &Cstr(Request.Form("txtDiet3")) & " "
					End If
					If Len(Request.Form("txtDiet4"))=0 Then
						strSQL = strSQL & ", Diet4ID = Null"
					Else
						strSQL = strSQL & ", Diet4ID = " &Cstr(Request.Form("txtDiet4")) & " "
					End If
					If Len(Request.Form("txtTxCoord1"))=0 Then
						strSQL = strSQL & ", TxCoord1ID = Null"
					Else
						strSQL = strSQL & ", TxCoord1ID = " &Cstr(Request.Form("txtTxCoord1")) & " "
					End If
					If Len(Request.Form("txtTxCoord2"))=0 Then
						strSQL = strSQL & ", TxCoord2ID = Null"
					Else
						strSQL = strSQL & ", TxCoord2ID = " &Cstr(Request.Form("txtTxCoord2")) & " "
					End If
					If Len(Request.Form("txtTxCoord3"))=0 Then
						strSQL = strSQL & ", TxCoord3ID = Null"
					Else
						strSQL = strSQL & ", TxCoord3ID = " &Cstr(Request.Form("txtTxCoord3")) & " "
					End If
					If Len(Request.Form("txtTxCoord4"))=0 Then
						strSQL = strSQL & ", TxCoord4ID = Null"
					Else
						strSQL = strSQL & ", TxCoord4ID = " &Cstr(Request.Form("txtTxCoord4")) & " "
					End If
					If Len(Request.Form("txtTxCoord5"))=0 Then
						strSQL = strSQL & ", TxCoord5ID = Null"
					Else
						strSQL = strSQL & ", TxCoord5ID = " &Cstr(Request.Form("txtTxCoord5")) & " "
					End If
					If Len(Request.Form("txtTxCoord6"))=0 Then
						strSQL = strSQL & ", TxCoord6ID = Null"
					Else
						strSQL = strSQL & ", TxCoord6ID = " &Cstr(Request.Form("txtTxCoord6")) & " "
					End If
					If Len(Request.Form("txtFin1"))=0 Then
						strSQL = strSQL & ", Fin1ID = Null"
					Else
						strSQL = strSQL & ", Fin1ID = " &Cstr(Request.Form("txtFin1")) & " "
					End If
					If Len(Request.Form("txtFin2"))=0 Then
						strSQL = strSQL & ", Fin2ID = Null"
					Else
						strSQL = strSQL & ", Fin2ID = " &Cstr(Request.Form("txtFin2")) & " "
					End If
					If Len(Request.Form("txtFin3"))=0 Then
						strSQL = strSQL & ", Fin3ID = Null"
					Else
						strSQL = strSQL & ", Fin3ID = " &Cstr(Request.Form("txtFin3")) & " "
					End If
					If Len(Request.Form("txtFin4"))=0 Then
						strSQL = strSQL & ", Fin4ID = Null"
					Else
						strSQL = strSQL & ", Fin4ID = " &Cstr(Request.Form("txtFin4")) & " "
					End If
					If Len(Request.Form("txtPss1"))=0 Then
						strSQL = strSQL & ", Pss1ID = Null"
					Else
						strSQL = strSQL & ", Pss1ID = " &Cstr(Request.Form("txtPss1")) & " "
					End If
					If Len(Request.Form("txtPss2"))=0 Then
						strSQL = strSQL & ", Pss2ID = Null"
					Else
						strSQL = strSQL & ", Pss2ID = " &Cstr(Request.Form("txtPss2")) & " "
					End If
					If Len(Request.Form("txtPss3"))=0 Then
						strSQL = strSQL & ", Pss3ID = Null"
					Else
						strSQL = strSQL & ", Pss3ID = " &Cstr(Request.Form("txtPss3")) & " "
					End If
					If Len(Request.Form("txtPss4"))=0 Then
						strSQL = strSQL & ", Pss4ID = Null"
					Else
						strSQL = strSQL & ", Pss4ID = " &Cstr(Request.Form("txtPss4")) & " "
					End If
					strSQL = strSQL & ", OtherMD = '"& Cstr(Request.Form("txtOtherMD")) & "'"
					strSQL = strSQL & ", OtherPH = '"& Cstr(Request.Form("txtOtherPH")) & "'"
					strSQL = strSQL & ", OtherSW = '"& Cstr(Request.Form("txtOtherSW")) & "'"
					strSQL = strSQL & ", OtherDiet = '"& Cstr(Request.Form("txtOtherDiet")) & "'"
					strSQL = strSQL & ", OtherTx = '"& Cstr(Request.Form("txtOtherTx")) & "'"
					strSQL = strSQL & ", OtherFin = '"& Cstr(Request.Form("txtOtherFin")) & "'"
					strSQL = strSQL & ", OtherPSS = '"& Cstr(Request.Form("txtOtherPSS")) & "'"
					strSQL = strSQL & ", ItemsPending = '"& Cstr(newstr(Request.Form("txtItemsPending"))) & "'"
					If Request.Form("txtPendingCarePlan") = 1 Then
					strSQL = strSQL & ", PendingCarePlan = 1 "
					Else
					strSQL = strSQL & ", PendingCarePlan = 0 "
					End If
					If Request.Form("txtPendingAdvDirective") = 1 Then
					strSQL = strSQL & ", PendingAdvDirective = 1 "
					Else
					strSQL = strSQL & ", PendingAdvDirective = 0 "
					End If
					If Request.Form("txtPendingHLA") = 1 Then
					strSQL = strSQL & ", PendingHLA = 1 "
					Else
					strSQL = strSQL & ", PendingHLA = 0 "
					End If
					If Request.Form("txtPendingPFTs") = 1 Then
					strSQL = strSQL & ", PendingPFTs = 1 "
					Else
					strSQL = strSQL & ", PendingPFTs = 0 "
					End If
					If Request.Form("txtPendingLowBMI") = 1 Then
					strSQL = strSQL & ", PendingLowBMI = 1 "
					Else
					strSQL = strSQL & ", PendingLowBMI = 0 "
					End If
					If Request.Form("txtPendingHighBMI") = 1 Then
					strSQL = strSQL & ", PendingHighBMI = 1 "
					Else
					strSQL = strSQL & ", PendingHighBMI = 0 "
					End If
					If Request.Form("txtPending6minWalk") = 1 Then
					strSQL = strSQL & ", Pending6minWalk = 1 "
					Else
					strSQL = strSQL & ", Pending6minWalk = 0 "
					End If
					If Request.Form("txtPendingIns") = 1 Then
					strSQL = strSQL & ", PendingIns = 1 "
					Else
					strSQL = strSQL & ", PendingIns = 0 "
					End If
					If Request.Form("txtPendingUpdLab") = 1 Then
					strSQL = strSQL & ", PendingUpdLab = 1 "
					Else
					strSQL = strSQL & ", PendingUpdLab = 0 "
					End If
					If Request.Form("txtPendingCMSDoc") = 1 Then
					strSQL = strSQL & ", PendingCMSDoc = 1 "
					Else
					strSQL = strSQL & ", PendingCMSDoc = 0 "
					End If


					strSQL = strSQL & ", OrganSubType = '"& Cstr(Request.Form("txtOrganSubType")) & "'"

					If Request.Form("txtHRisk") = 1 Then
					strSQL = strSQL & ", HRisk = 1 "
					Else
					strSQL = strSQL & ", HRisk = 0 "
					End If
					strSQL = strSQL & ", HRiskIssue = '"& Cstr(Request.Form("txtHRiskIssue")) & "'"
					strSQL = strSQL & ", HRiskOtherIssue = '"& Cstr(Request.Form("txtHRiskOtherIssue")) & "'"
					strSQL = strSQL & ", HRiskFreq = '"& Cstr(Request.Form("txtHRiskFreq")) & "'"
					If Request.Form("txtHRiskReport") = 1 Then
					strSQL = strSQL & ", HRiskReport = 1 "
					Else
					strSQL = strSQL & ", HRiskReport = 0 "
					End If
					If Request.Form("txtPsyReport") = 1 Then
					strSQL = strSQL & ", PsyReport = 1 "
					Else
					strSQL = strSQL & ", PsyReport = 0 "
					End If
					strSQL = strSQL & ", PsyReportFreq = '" &Cstr(Request.Form("txtPsyReportFreq")) & "'"
					If Request.Form("txtNutritionReport") = 1 Then
					strSQL = strSQL & ", NutritionReport = 1 "
					Else
					strSQL = strSQL & ", NutritionReport = 0 "
					End If
					strSQL = strSQL & ", NutritionReportFreq = '" &Cstr(Request.Form("txtNutritionReportFreq")) & "'"
					If Request.Form("txtCardiacReport") = 1 Then
					strSQL = strSQL & ", CardiacReport = 1 "
					Else
					strSQL = strSQL & ", CardiacReport = 0 "
					End If
					strSQL = strSQL & ", CardiacReportFreq = '" &Cstr(Request.Form("txtCardiacReportFreq")) & "'"
					strSQL = strSQL & ", OtherReport = '" &Cstr(Request.Form("txtOtherReport")) & "'"
					strSQL = strSQL & ", OtherReportFreq = '" &Cstr(Request.Form("txtOtherReportFreq")) & "'"
					If Request.Form("txtReasonMedCommodities") = 1 Then
					strSQL = strSQL & ", ReasonMedCommodities = 1 "
					Else
					strSQL = strSQL & ", ReasonMedCommodities = 0 "
					End If
					If Request.Form("txtReasonRenal") = 1 Then
					strSQL = strSQL & ", ReasonRenal = 1 "
					Else
					strSQL = strSQL & ", ReasonRenal = 0 "
					End If
					If Request.Form("txtReasonHepatology") = 1 Then
					strSQL = strSQL & ", ReasonHepatology = 1 "
					Else
					strSQL = strSQL & ", ReasonHepatology = 0 "
					End If
					If Request.Form("txtReasonETOH") = 1 Then
					strSQL = strSQL & ", ReasonETOH = 1 "
					Else
					strSQL = strSQL & ", ReasonETOH = 0 "
					End If
					If Request.Form("txtReasonDrug") = 1 Then
					strSQL = strSQL & ", ReasonDrug = 1 "
					Else
					strSQL = strSQL & ", ReasonDrug = 0 "
					End If
					If Request.Form("txtReasonPsychSo") = 1 Then
					strSQL = strSQL & ", ReasonPsychSo = 1 "
					Else
					strSQL = strSQL & ", ReasonPsychSo = 0 "
					End If
					If Request.Form("txtReasonWeight") = 1 Then
					strSQL = strSQL & ", ReasonWeight = 1 "
					Else
					strSQL = strSQL & ", ReasonWeight = 0 "
					End If
					If Request.Form("txtReasonFin") = 1 Then
					strSQL = strSQL & ", ReasonFin = 1 "
					Else
					strSQL = strSQL & ", ReasonFin = 0 "
					End If
					If Request.Form("txtReasonSmoking") = 1 Then
					strSQL = strSQL & ", ReasonSmoking = 1 "
					Else
					strSQL = strSQL & ", ReasonSmoking = 0 "
					End If
					If Request.Form("txtReasonCancer") = 1 Then
					strSQL = strSQL & ", ReasonCancer = 1 "
					Else
					strSQL = strSQL & ", ReasonCancer = 0 "
					End If
					If Request.Form("txtReasonCardiac") = 1 Then
					strSQL = strSQL & ", ReasonCardiac = 1 "
					Else
					strSQL = strSQL & ", ReasonCardiac = 0 "
					End If
					If Request.Form("txtReasonNonCompl") = 1 Then
					strSQL = strSQL & ", ReasonNonCompl = 1 "
					Else
					strSQL = strSQL & ", ReasonNonCompl = 0 "
					End If
					If Request.Form("txtReasonPsychia") = 1 Then
					strSQL = strSQL & ", ReasonPsychia = 1 "
					Else
					strSQL = strSQL & ", ReasonPsychia = 0 "
					End If
					If Request.Form("txtReasonTooEarly") = 1 Then
					strSQL = strSQL & ", ReasonTooEarly = 1 "
					Else
					strSQL = strSQL & ", ReasonTooEarly = 0 "
					End If
					If Request.Form("txtReasonNutrition") = 1 Then
					strSQL = strSQL & ", ReasonNutrition = 1 "
					Else
					strSQL = strSQL & ", ReasonNutrition = 0 "
					End If
					If Request.Form("txtReasonHomeSupport") = 1 Then
					strSQL = strSQL & ", ReasonHomeSupport = 1 "
					Else
					strSQL = strSQL & ", ReasonHomeSupport = 0 "
					End If
					If Request.Form("txtReasonNS") = 1 Then
					strSQL = strSQL & ", ReasonNS = 1 "
					Else
					strSQL = strSQL & ", ReasonNS = 0 "
					End If
					If Request.Form("txtReasonAge") = 1 Then
					strSQL = strSQL & ", ReasonAge = 1 "
					Else
					strSQL = strSQL & ", ReasonAge = 0 "
					End If
					If Request.Form("txtReasonOsteo") = 1 Then
					strSQL = strSQL & ", ReasonOsteo = 1 "
					Else
					strSQL = strSQL & ", ReasonOsteo = 0 "
					End If
					If Request.Form("txtReasonUpdateLabs") = 1 Then
					strSQL = strSQL & ", ReasonUpdateLabs = 1 "
					Else
					strSQL = strSQL & ", ReasonUpdateLabs = 0 "
					End If
					strSQL = strSQL & ", OtherReason = '" &Cstr(newstr(Request.Form("txtOtherReason"))) & "'"

					If Request.Form("txtRecWeightLoss") = 1 Then
					  strSQL = strSQL & ", RecWeightLoss = 1 "
					Else
					  strSQL = strSQL & ", RecWeightLoss = 0 "
					End If
					If Request.Form("txtRecWeightGain") = 1 Then
					  strSQL = strSQL & ", RecWeightGain = 1 "
					Else
					  strSQL = strSQL & ", RecWeightGain = 0 "
					End If
					If Request.Form("txtRecNutrition") = 1 Then
					  strSQL = strSQL & ", RecNutrition = 1 "
					Else
					  strSQL = strSQL & ", RecNutrition = 0 "
					End If
					If Request.Form("txtRecPulmonary") = 1 Then
					  strSQL = strSQL & ", RecPulmonary = 1 "
					Else
					  strSQL = strSQL & ", RecPulmonary = 0 "
					End If
					If Request.Form("txtRecHepA") = 1 Then
					  strSQL = strSQL & ", RecHepA = 1 "
					Else
					  strSQL = strSQL & ", RecHepA = 0 "
					End If
					If Request.Form("txtRecHepB") = 1 Then
					  strSQL = strSQL & ", RecHepB = 1 "
					Else
					  strSQL = strSQL & ", RecHepB = 0 "
					End If
					If Request.Form("txtRecHepAB") = 1 Then
					  strSQL = strSQL & ", RecHepAB = 1 "
					Else
					  strSQL = strSQL & ", RecHepAB = 0 "
					End If
					If Request.Form("txtRecAlcoholAbs") = 1 Then
					  strSQL = strSQL & ", RecAlcoholAbs = 1 "
					Else
					  strSQL = strSQL & ", RecAlcoholAbs = 0 "
					End If
					If Request.Form("txtRecRecovery") = 1 Then
					  strSQL = strSQL & ", RecRecovery = 1 "
					Else
					  strSQL = strSQL & ", RecRecovery = 0 "
					End If
					If Request.Form("txtRecNicotine") = 1 Then
					  strSQL = strSQL & ", RecNicotine = 1 "
					Else
					  strSQL = strSQL & ", RecNicotine = 0 "
					End If
					If Request.Form("txtRecChemDepend") = 1 Then
					  strSQL = strSQL & ", RecChemDepend = 1 "
					Else
					  strSQL = strSQL & ", RecChemDepend = 0 "
					End If
					If Request.Form("txtRecGerdEvalPreTx") = 1 Then
					  strSQL = strSQL & ", RecGerdEvalPreTx = 1 "
					Else
					  strSQL = strSQL & ", RecGerdEvalPreTx = 0 "
					End If
					If Request.Form("txtRecGerdEvalPostTx") = 1 Then
					  strSQL = strSQL & ", RecGerdEvalPostTx = 1 "
					Else
					  strSQL = strSQL & ", RecGerdEvalPostTx = 0 "
					End If
					If Request.Form("txtRecEndocrine") = 1 Then
					  strSQL = strSQL & ", RecEndocrine = 1 "
					Else
					  strSQL = strSQL & ", RecEndocrine = 0 "
					End If
					If Request.Form("txtRecClinicFUAppt") = 1 Then
					  strSQL = strSQL & ", RecClinicFUAppt = 1 "
					Else
					  strSQL = strSQL & ", RecClinicFUAppt = 0 "
					End If
					If Request.Form("txtEvalComplete") = "Y" Then
					  strSQL = strSQL & ", EvalComplete = 1 "
					ElseIf Request.Form("txtEvalComplete") = "N" Then
					  strSQL = strSQL & ", EvalComplete = 0 "
					Else
					  strSQL = strSQL & ", EvalComplete = null "
					End If
					strSQL = strSQL & ", RecOther = '" &Cstr(newstr(Request.Form("txtRecOther"))) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (ConfID =" & Request.QueryString("Conf")&") "

					'Create the command object
					Set objCmd4 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd4.ActiveConnection = conn_max
					objCmd4.CommandText = strSQL
					objCmd4.CommandType = adCmdText

					'Execute the command
					objCmd4.Execute

					'Close and dereference database objects
					Set objCmd4 = Nothing

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LungPatientStatus = '" &Cstr(Request.Form("txtPatientStatus")) & "'"
					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "


					'Create the command object
					Set objCmd4 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd4.ActiveConnection = conn_max
					objCmd4.CommandText = strSQL
					objCmd4.CommandType = adCmdText

					'Execute the command
					objCmd4.Execute

					'Close and dereference database objects
					Set objCmd4 = Nothing

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing



' *******************************************************************************************************
' * Step1: Update Referral status in WorkupLung table of each referral for the patient
' *******************************************************************************************************

				Set objCmd = Server.CreateObject("ADODB.command")
				Set objParm = Server.CreateObject("ADODB.Parameter")
				Set objRS = Server.CreateObject("ADODB.recordset")

				Set objCmd.ActiveConnection = conn_max
				objCmd.CommandText = "qLungUpdateStatus"
				objCmd.CommandType = adCmdStoredProc

				objParm.Name = "ID"
				objParm.Type = adInteger
				objParm.Direction = adParamInput
				objParm.Value = Request.QueryString("ID")
				objCmd.Parameters.Append objParm

				Set objRS = objCmd.Execute

				adCmdText = 1


				Do While not objRS.EOF
					strSQL3 = "Select * from qLungWUWaitlist Where ReferralID =" & objRS("ReferralID") &" order by StartDate desc"
				Set objRS3 = Server.CreateObject("ADODB.Recordset")
				objRS3.Open strSQL3, conn_max, 1, 3


			' *******************************************************************************************************
			' *  Update transplant table with a failure date if the event graft loss occured
			' *******************************************************************************************************

		If Len(objRS("LungType"))>0 then
				strSQL4 = "Select * from Events Where PatientID =" & Request.QueryString ("ID") &" and Type='Lung graft loss' and EventDate>'"&objRS("TxDate")&"' "
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, conn_max, 1, 3

				If objRS4.EOF then
					strSQL5 = "UPDATE LungTransplants set Failure= Null Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = conn_max
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing
				Else
					strSQL5 = "UPDATE LungTransplants set Failure= '"&objRS4("EventDate")&"' Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = conn_max
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing

				End If

					objRS4.Close
					Set objRS4 = Nothing
		End If

					If not Len(objRS("DeathDate"))=0 Then
						strSQL = "UPDATE WorkupLung SET Status = 'Died'"
					ElseIf 	objRS("Decision")="Denied"  or not Len(objRS("Transferred"))=0 Then
						strSQL = "UPDATE WorkupLung SET Status = 'Inactive'"
						If objRS("Status") <> "Inactive" Then
							sendMail Session("user_id")&"@uw.edu","parvani@uw.edu","kpesce@uw.edu,kpesce@uw.edu,"&Session("user_id")&"@uw.edu","Lung Tx Referral Inactivated","Lung Tx Referral Inactivated on Patient U" & Replace(objRS2("HospitalNum"),"-","")
						End If
					ElseIf 	not Len(objRS("Failure"))=0 Then
						strSQL = "UPDATE WorkupLung SET Status = 'Graft Failure'"
					ElseIf not Len(objRS("TxDate"))=0 Then
						strSQL = "UPDATE WorkupLung SET Status = 'Transplanted'"
					ElseIf not objRS3.EOF and not Len(objRS3("StopDate"))=0 Then
						strSQL = "UPDATE WorkupLung SET Status = 'In Workup'"
					ElseIf not objRS3.EOF and not Len(objRS3("StartDate"))=0 Then
						strSQL = "UPDATE WorkupLung SET Status = 'Activated'"
					Else
						strSQL = "UPDATE WorkupLung SET Status = 'In Workup'"
					End If

					'Set the Where clause
					strSQL = strSQL & " Where ReferralID =" & objRS("ReferralID") &" "
					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = conn_max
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


End If

' *******************************************************************************************************
' * Step2: Display the Tx Committee screen list of a selected patient from scrollbar
' *******************************************************************************************************


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = conn_max
					objCmd3.CommandText = "qLungCommittee"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDConf"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Conf")

					objCmd3.Parameters.Append objParm
					Set objRS = objCmd3.Execute
					If objRS("organSubType") = "Heart-Lung" Then ost = "hl-"
					%>
					<input type=hidden name=ost value=<%=ost%>>
					<table border=0 cellpadding="2" cellspacing="0" width="100%" style="font:10pt Arial">
						<tr>
							<td><form action="committee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update"></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
							<tr><td colspan=3><hr></td></tr>
						</tr>
					</table>
					<%
					Set rsMD = conn_max.Execute("Select * from LungEmployees where Inactive=0 and (Job='MD' or (Job='Nurse' and Prefixe='MD')) Order by  EmployLName, EmployFName")
					Set rsPH = conn_max.Execute("Select * from LungEmployees where Inactive=0 and Prefixe='Pharm.D' Order by EmployLName, EmployFName")
					Set rsSW = conn_max.Execute("Select * from LungEmployees where Inactive=0 and Job='SW' Order by  EmployLName, EmployFName")
					Set rsDiet = conn_max.Execute("Select * from LungEmployees where Inactive=0 and Job='Dietitian' Order by  EmployLName, EmployFName")
					Set rsTx = conn_max.Execute("Select * from LungEmployees where Inactive=0 and Title='Transplant Coordinator' Order by EmployLName, EmployFName")
					Set rsFin = conn_max.Execute("Select * from LungEmployees where Inactive=0 and Job='Financial Counselor' Order by EmployLName, EmployFName")
					Set rsPss = conn_max.Execute("Select * from LungEmployees where Inactive=0 and Prefixe in ('PSS','PCC') Order by EmployLName, EmployFName")
					%>
					<Table border=0 cellpadding="0" cellspacing="1" style="font:10pt Arial">
						<tr>
								<td bgcolor="#dbdbdb" align=right>Conference Date:</td>
								<td><input type=text name=txtCommittee onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("Committee")%>></td>
						</tr>
						<tr></tr>
						<tr>
								<td bgcolor="#dbdbdb" align=right>Tx Type:</td>
								<td><Select name=txtOrganSubType >
											<Option <% If objRS("organSubType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("organSubType")="Left" Then Response.Write "Selected"%>>Left
											<Option <% If objRS("organSubType")="Left or bilateral" Then Response.Write "Selected"%>>Left or bilateral
											<Option <% If objRS("organSubType")="Right" Then Response.Write "Selected"%>>Right
											<Option <% If objRS("organSubType")="Right or bilateral" Then Response.Write "Selected"%>>Right or bilateral
											<Option <% If objRS("organSubType")="Bilateral" Then Response.Write "Selected"%>>Bilateral
											<Option <% If objRS("organSubType")="Single lung - Either" Then Response.Write "Selected"%>>Single lung - Either
											<Option <% If objRS("organSubType")="Heart-Lung" Then Response.Write "Selected"%>>Heart-Lung
											<Option <% If objRS("organSubType")="All" Then Response.Write "Selected"%>>All
								</Select></td>
						</tr>
						<tr></tr>
						<tr>
								<td bgcolor="#dbdbdb" align=right>Decision:</td>
								<td><Select name=txtDecision>
											<Option <% If objRS("Decision")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Decision")="Approved Pending" Then Response.Write "Selected"%>>Approved Pending
											<Option <% If objRS("Decision")="Deferred - Evaluation Incomplete/Further Testing Necessary" Then Response.Write "Selected"%>>Deferred - Evaluation Incomplete/Further Testing Necessary
											<Option <% If objRS("Decision")="Deferred - Too Well" Then Response.Write "Selected"%>>Deferred - Too Well
											<Option <% If objRS("Decision")="Denied" Then Response.Write "Selected"%>>Denied
											<Option <% If objRS("Decision")="Proceed with Full Evaluation" Then Response.Write "Selected"%>>Proceed with Full Evaluation
											<Option <% If objRS("Decision")="Remain Actively Listed" Then Response.Write "Selected"%>>Remain Actively Listed
											<Option <% If objRS("Decision")="Status 7" Then Response.Write "Selected"%>>Status 7
											<Option <% If objRS("Decision")="Remove from Transplant List" Then Response.Write "Selected"%>>Remove from Transplant List
											<Option <% If objRS("Decision")="Remove from Transplant List (too well)" Then Response.Write "Selected"%>>Remove from Transplant List (too well)
								</Select></td>
						</tr>
						<tr></tr>
						<tr><td bgcolor="#dbdbdb" align=right>Patient Status:</td>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select distinct * from LungPatientStatus order by status", conn_max, 1, 3
							%>
							<td><Select name=txtPatientStatus ID="Select1">
							<option></option>
							<%
							'Loop through the recordset adding each status to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("Status")%>" <% If objRS("LungPatientStatus")=objRS4("Status") Then Response.Write "Selected"%> >
							<%=objRS4("Status")%></option>
							<%
							objRS4.MoveNext
							Loop
							objRS4.Close
							Set objRS4 = Nothing%>
							</select>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" align=right>Full Evaluation Completed?</td>
							<td><input type=radio name=txtEvalComplete value=Y <%If objRS("EvalComplete") Then Response.Write "checked"%>>Yes
							<input type=radio name=txtEvalComplete value=N <%If Not objRS("EvalComplete") Then Response.Write "checked"%>>No</td>
						</tr>
						<tr></tr>
						<tr valign=top>
								<td bgcolor="#dbdbdb" align=right>Comments:</td>
								<td><textarea rows=10 cols=70 name=txtCommComments style="font:10pt Arial"><%=objRS("CommComments")%></textarea></td>
						</tr>
						<tr></tr>
						</table>
					<table border=0 cellpadding=1 cellspacing=1 style='font:8pt Arial'>
						<tr bgcolor="#dbdbdb"><td colspan=8 align=center style="font:8pt Arial;color:red">Attendees may be maintained at conference date level via <a target=_blank href=<%=Session("max2Url")%>lung/default.aspx?tab=com&page=vbs/lung/committeeList.asp><font color=red><u>Tx Committees</u></a>, which overrides any changes below.</td></tr>
						<tr bgcolor="#dbdbdb">
								<td align=center colspan=2>Attendings</td>
								<td align=center>Pharmacists</td>
								<td align=center>Social Workers</td>
								<td align=center>Dietitians</td>
								<td align=center>Tx Coordinators</td>
								<td align=center>Financial Counselors</td>
								<td align=center>PSS</td>
						</tr>
						<tr>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD1>
							<option></option>
							<%Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If objRS("MD1ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD5>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If objRS("MD5ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtPH1>
							<option></option>
							<%Do While Not rsPH.EOF%>
							  <option value="<%=rsPH("EmployeeID")%>" <%If objRS("PH1ID")=rsPH("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsPH("EmployLName")%></option>
							  <%rsPH.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtSW1>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not rsSW.EOF%>
							<option value="<%=rsSW("EmployeeID")%>" <% If objRS("SW1ID")=rsSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsSW("EmployLName")%></option>

							<%
							rsSW.MoveNext
							Loop


							rsSW.MoveFirst


							%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtDiet1>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not rsDiet.EOF%>
							<option value="<%=rsDiet("EmployeeID")%>" <% If objRS("Diet1ID")=rsDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsDiet("EmployLName")%></option>

							<%
							rsDiet.MoveNext
							Loop


							rsDiet.MoveFirst


							%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtTxCoord1>
							<option></option>
							<%
							'Loop through the recordset adding each TxCoord to the combo box
							Do While Not rsTx.EOF%>
							<option value="<%=rsTx("EmployeeID")%>" <% If objRS("TxCoord1ID")=rsTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsTx("EmployLName")%></option>

							<%
							rsTx.MoveNext
							Loop


							rsTx.MoveFirst


							%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtFin1>
							<option></option>
							<%Do While Not rsFin.EOF%>
								<option value=<%=rsFin("EmployeeID")%><%If objRS("Fin1ID")=rsFin("EmployeeID") Then Response.Write " selected"%>><%=rsFin("EmployLName")%></option>
								<%rsFin.MoveNext
							Loop
							rsFin.MoveFirst%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtPss1>
							<option></option>
							<%Do While Not rsPss.EOF%>
								<option value=<%=rsPss("EmployeeID")%><%If objRS("Pss1ID")=rsPss("EmployeeID") Then Response.Write " selected"%>><%=rsPss("EmployLName")%></option>
								<%rsPss.MoveNext
							Loop
							rsPss.MoveFirst%>
							</select>
							</td>
						</tr>
						<tr>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD2>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If objRS("MD2ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD6>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If objRS("MD6ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtPH2>
							<option></option>
							<%rsPH.MoveFirst
							Do While Not rsPH.EOF%>
							  <option value="<%=rsPH("EmployeeID")%>" <%If objRS("PH2ID")=rsPH("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsPH("EmployLName")%></option>
							  <%rsPH.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtSW2>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not rsSW.EOF%>
							<option value="<%=rsSW("EmployeeID")%>" <% If objRS("SW2ID")=rsSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsSW("EmployLName")%></option>

							<%
							rsSW.MoveNext
							Loop


							rsSW.MoveFirst


							%>
							</select>
							</td>

							<td align=center>
							<select style='font:8pt Arial' name=txtDiet2>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not rsDiet.EOF%>
							<option value="<%=rsDiet("EmployeeID")%>" <% If objRS("Diet2ID")=rsDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsDiet("EmployLName")%></option>

							<%
							rsDiet.MoveNext
							Loop


							rsDiet.MoveFirst


							%>
							</select>
							</td>

							<td align=center>
							<select style='font:8pt Arial' name=txtTxCoord2>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not rsTx.EOF%>
							<option value="<%=rsTx("EmployeeID")%>" <% If objRS("TxCoord2ID")=rsTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsTx("EmployLName")%></option>

							<%
							rsTx.MoveNext
							Loop


							rsTx.MoveFirst


							%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtFin2>
							<option></option>
							<%Do While Not rsFin.EOF%>
								<option value=<%=rsFin("EmployeeID")%><%If objRS("Fin2ID")=rsFin("EmployeeID") Then Response.Write " selected"%>><%=rsFin("EmployLName")%></option>
								<%rsFin.MoveNext
							Loop
							rsFin.MoveFirst%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtPss2>
							<option></option>
							<%Do While Not rsPss.EOF%>
								<option value=<%=rsPss("EmployeeID")%><%If objRS("Pss2ID")=rsPss("EmployeeID") Then Response.Write " selected"%>><%=rsPss("EmployLName")%></option>
								<%rsPss.MoveNext
							Loop
							rsPss.MoveFirst%>
							</select>
							</td>
						</tr>
						<tr>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD3>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If objRS("MD3ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD7>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If objRS("MD7ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtPH3>
							<option></option>
							<%rsPH.MoveFirst
							Do While Not rsPH.EOF%>
							  <option value="<%=rsPH("EmployeeID")%>" <%If objRS("PH3ID")=rsPH("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsPH("EmployLName")%></option>
							  <%rsPH.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtSW3>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not rsSW.EOF%>
							<option value="<%=rsSW("EmployeeID")%>" <% If objRS("SW3ID")=rsSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsSW("EmployLName")%></option>

							<%
							rsSW.MoveNext
							Loop


							rsSW.MoveFirst


							%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtDiet3>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not rsDiet.EOF%>
							<option value="<%=rsDiet("EmployeeID")%>" <% If objRS("Diet3ID")=rsDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsDiet("EmployLName")%></option>

							<%
							rsDiet.MoveNext
							Loop


							rsDiet.MoveFirst


							%>
							</select>
							</td>

							<td align=center>
							<select style='font:8pt Arial' name=txtTxCoord3>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not rsTx.EOF%>
							<option value="<%=rsTx("EmployeeID")%>" <% If objRS("TxCoord3ID")=rsTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsTx("EmployLName")%></option>

							<%
							rsTx.MoveNext
							Loop


							rsTx.MoveFirst


							%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtFin3>
							<option></option>
							<%Do While Not rsFin.EOF%>
								<option value=<%=rsFin("EmployeeID")%><%If objRS("Fin3ID")=rsFin("EmployeeID") Then Response.Write " selected"%>><%=rsFin("EmployLName")%></option>
								<%rsFin.MoveNext
							Loop
							rsFin.MoveFirst%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtPss3>
							<option></option>
							<%Do While Not rsPss.EOF%>
								<option value=<%=rsPss("EmployeeID")%><%If objRS("Pss3ID")=rsPss("EmployeeID") Then Response.Write " selected"%>><%=rsPss("EmployLName")%></option>
								<%rsPss.MoveNext
							Loop
							rsPss.MoveFirst%>
							</select>
							</td>
						</tr>

						<tr>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD4>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If objRS("MD4ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD8>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If objRS("MD8ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtPH4>
							<option></option>
							<%rsPH.MoveFirst
							Do While Not rsPH.EOF%>
							  <option value="<%=rsPH("EmployeeID")%>" <%If objRS("PH4ID")=rsPH("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsPH("EmployLName")%></option>
							  <%rsPH.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtSW4>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not rsSW.EOF%>
							<option value="<%=rsSW("EmployeeID")%>" <% If objRS("SW4ID")=rsSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsSW("EmployLName")%></option>

							<%
							rsSW.MoveNext
							Loop

							'Close and dereference database objects
							rsSW.Close
							Set rsSW = Nothing

							%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtDiet4>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not rsDiet.EOF%>
							<option value="<%=rsDiet("EmployeeID")%>" <% If objRS("Diet4ID")=rsDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsDiet("EmployLName")%></option>

							<%
							rsDiet.MoveNext
							Loop

							'Close and dereference database objects
							rsDiet.Close
							Set rsDiet = Nothing

							%>
							</select>
							</td>

							<td align=center>
							<select style='font:8pt Arial' name=txtTxCoord4>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not rsTx.EOF%>
							<option value="<%=rsTx("EmployeeID")%>" <% If objRS("TxCoord4ID")=rsTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsTx("EmployLName")%></option>

							<%
							rsTx.MoveNext
							Loop
							rsTx.MoveFirst
							%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtFin4>
							<option></option>
							<%Do While Not rsFin.EOF%>
								<option value=<%=rsFin("EmployeeID")%><%If objRS("Fin4ID")=rsFin("EmployeeID") Then Response.Write " selected"%>><%=rsFin("EmployLName")%></option>
								<%rsFin.MoveNext
							Loop
							rsFin.MoveFirst%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtPss4>
							<option></option>
							<%Do While Not rsPss.EOF%>
								<option value=<%=rsPss("EmployeeID")%><%If objRS("Pss4ID")=rsPss("EmployeeID") Then Response.Write " selected"%>><%=rsPss("EmployLName")%></option>
								<%rsPss.MoveNext
							Loop
							rsPss.MoveFirst%>
							</select>
							</td>
						</tr>
						<tr valign=top>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD9>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If objRS("MD9ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD11>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If objRS("MD11ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center rowspan=3><textarea rows=3 cols=22 name=txtOtherPH style="font:8pt Arial"><%=objRS("OtherPH")%></textarea></td>
							<td align=center rowspan=3><textarea rows=3 cols=22 name=txtOtherSW style="font:8pt Arial"><%=objRS("OtherSW")%></textarea></td>
							<td align=center rowspan=3><textarea rows=3 cols=22 name=txtOtherDiet style="font:8pt Arial"><%=objRS("OtherDiet")%></textarea></td>
							<td align=center>
							<select style='font:8pt Arial' name=txtTxCoord5>
							<option></option>
							<%Do While Not rsTx.EOF%>
								<option value=<%=rsTx("EmployeeID")%><%If objRS("TxCoord5ID")=rsTx("EmployeeID") Then Response.Write " selected"%>><%=rsTx("EmployLName")%></option>
								<%rsTx.MoveNext
							Loop
							rsTx.MoveFirst%>
							</select>
							</td>
							<td align=center rowspan=3><textarea rows=3 cols=22 name=txtOtherFin style="font:8pt Arial"><%=objRS("OtherFin")%></textarea></td>
							<td align=center rowspan=3><textarea rows=3 cols=22 name=txtOtherPSS style="font:8pt Arial"><%=objRS("OtherPSS")%></textarea></td>
						</tr>
						<tr>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD10>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If objRS("MD10ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD12>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If objRS("MD12ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtTxCoord6>
							<option></option>
							<%Do While Not rsTx.EOF%>
								<option value=<%=rsTx("EmployeeID")%><%If objRS("TxCoord6ID")=rsTx("EmployeeID") Then Response.Write " selected"%>><%=rsTx("EmployLName")%></option>
								<%rsTx.MoveNext
							Loop
							rsTx.Close
							Set rsTx = Nothing%>
							</select>
							</td>
						</tr>
						<tr valign=top>
							<td colspan=2 align=center><textarea rows=5 cols=25 name=txtOtherMD style="font:8pt Arial"><%=objRS("OtherMD")%></textarea></td>
							<td align=center><textarea rows=3 cols=22 name=txtOtherTx style="font:8pt Arial"><%=objRS("OtherTx")%></textarea></td>
						</tr>
						</table>
						<table style="font:8pt Arial" border=1 cellpadding=1 cellspacing=0>
						<tr bgcolor=#dbdbdb><td align=center colspan=2>Indication</td><td align=center>Comments</td></tr>
						<%Set rs = conn_max.Execute("SELECT a.codeName,a.codeDesc,b.Code,b.Comment" & _
						" FROM ddCode a LEFT JOIN LungConfInd b ON a.codeName = b.Code AND b.ConfID = " & Request.QueryString("Conf") & _
						" WHERE a.codeType = '"&ost&"ind'" & _
						" ORDER BY a.codeName")
						Do While Not rs.EOF%>
							<tr valign=top><td align=center><input type=checkbox name=<%=rs("codeName")%> value=1 <%If Len(rs("Code")) > 0 Or Request("txtDecision") = "Approved Pending" Or objRS("Decision") = "Approved Pending" Then Response.Write "checked"%>></td>
							<td><%=rs("codeDesc")%></td>
							<td><textarea rows=2 cols=70 name=<%=rs("codeName")%>Comment style="font:8pt Arial"><%=rs("Comment")%></textarea></td></tr>
							<%rs.MoveNext
						Loop
						rs.Close
						Set rs = Nothing%>
						</table><br>
						<table style="font:8pt Arial" border=1 cellpadding=1 cellspacing=0>
						<tr bgcolor=#dbdbdb><td align=center colspan=2>Inclusion Criteria</td><td align=center>Comments</td></tr>
						<%
						Set rs = conn_max.Execute("SELECT a.codeName,a.codeDesc,b.Code,b.Comment" & _
						" FROM ddCode a LEFT JOIN LungConfInCrit b ON a.codeName = b.Code AND b.ConfID = " & Request.QueryString("Conf") & _
						" WHERE a.codeType = '"&ost&"gic'" & _
						" ORDER BY a.codeName")
						Do While Not rs.EOF%>
							<tr valign=top><td align=center><input type=checkbox name=<%=rs("codeName")%> value=1 <%If Len(rs("Code")) > 0 Or Request("txtDecision") = "Approved Pending" Or objRS("Decision") = "Approved Pending" Then Response.Write "checked"%>></td>
							<td><%=rs("codeDesc")%></td>
							<td><textarea rows=2 cols=70 name=<%=rs("codeName")%>Comment style="font:8pt Arial"><%=rs("Comment")%></textarea></td></tr>
							<%rs.MoveNext
						Loop
						rs.Close
						Set rs = Nothing%>
						</table><br>
						<table style="font:8pt Arial" border=1 cellpadding=1 cellspacing=0>
						<tr bgcolor=#dbdbdb><td align=center>Item</td><td align=center>Section</td><td align=center>Facility</td><td align=center>Comments</td></tr>
						<%
						Set rs = conn_max.Execute("SELECT a.Study,b.StudyOth,b.Section,b.Facility,b.Comment" & _
						" FROM LungStudyCode a LEFT JOIN LungStudyCom b ON a.Study = b.Study" & _
						" AND b.PatientID = " & Request.QueryString("ID") & _
						" AND b.ConfID = " & Request.QueryString("Conf") & _
						" ORDER BY Replace(Replace(a.Study,'24','T'),'Other ','ZOther ')")
						Do While Not rs.EOF%>
							<tr valign=top><td><%=rs("Study")%>
							<%If Mid(rs("Study"),1,5) = "Other" Then%>
								<input type=text name="other<%=rs("Study")%>" value="<%=rs("StudyOth")%>" size=35 maxlength=50 style="font:8pt Arial">
							<%End If%>
							</td>
							<td><select name="section<%=rs("Study")%>" style="font:8pt Arial">
							<option></option>
							<option <%If rs("Section") = "Pending" Then Response.Write "selected"%>>Pending</option>
							<option <%If rs("Section") = "Before Listing" Then Response.Write "selected"%>>Before Listing</option>
							<option <%If rs("Section") = "Recommendations" Then Response.Write "selected"%>>Recommendations</option>
							</select></td>
							<td><select name="facility<%=rs("Study")%>" style="font:8pt Arial">
							<option></option>
							<option <%If rs("Facility") = "UWMC" Then Response.Write "selected"%>>UWMC</option>
							<option <%If rs("Facility") = "Local" Then Response.Write "selected"%>>Local</option>
							</select></td>
							<td><textarea rows=2 cols=70 name="comment<%=rs("Study")%>" style="font:8pt Arial"><%=rs("Comment")%></textarea></td></tr>
							<%rs.MoveNext
						Loop
						rs.Close
						Set rs = Nothing%>
						</table><br>
						<table style="font:8pt Arial" border=1 cellpadding=1 cellspacing=0>
						<tr bgcolor=#dbdbdb><td align=center colspan=2>Absolute Contraindication</td><td align=center>Amenable</td><td align=center>Plan</td></tr>
						<%Set rs = conn_max.Execute("SELECT a.codeName,a.codeDesc,b.Code,b.PlanDesc,b.Amenable" & _
						" FROM ddCode a LEFT JOIN LungConfAbsCon b ON a.codeName = b.Code AND b.ConfID = " & Request.QueryString("Conf") & _
						" WHERE a.codeType = '"&ost&"cabs'" & _
						" ORDER BY a.codeName")
						Do While Not rs.EOF%>
							<tr valign=top><td align=center><input type=checkbox name=<%=rs("codeName")%> value=1 <%If Len(rs("Code")) > 0 Then Response.Write "checked"%>></td>
							<td><%=rs("codeDesc")%></td>
							<td align=center><input type=checkbox name=<%=rs("codeName")%>Amenable value=1 <%If rs("Amenable") Then Response.Write "checked"%>></td>
							<td><textarea rows=2 cols=70 name=<%=rs("codeName")%>PlanDesc style="font:8pt Arial"><%=rs("PlanDesc")%></textarea></td></tr>
							<%rs.MoveNext
						Loop
						rs.Close
						Set rs = Nothing%>
						</table><br>
						<table style="font:8pt Arial" border=1 cellpadding=1 cellspacing=0>
						<tr bgcolor=#dbdbdb><td align=center colspan=2>Relative Contraindication</td></tr>
						<%Set rs = conn_max.Execute("SELECT a.codeName,a.codeDesc,b.Code" & _
						" FROM ddCode a LEFT JOIN LungConfRelCon b ON a.codeName = b.Code AND b.ConfID = " & Request.QueryString("Conf") & _
						" WHERE a.codeType = '"&ost&"crel'" & _
						" ORDER BY a.codeName")
						Do While Not rs.EOF%>
							<tr valign=top><td align=center><input type=checkbox name=<%=rs("codeName")%> value=1 <%If Len(rs("Code")) > 0 Then Response.Write "checked"%>></td>
							<td><%=rs("codeDesc")%></td></tr>
							<%rs.MoveNext
						Loop
						rs.Close
						Set rs = Nothing%>
						</table><br>
						<table border=0 cellpadding="0" cellspacing="0" style="font:10pt Arial">
						<tr><td>
							<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
							<%End If%>
							</form></td><td width=10></td><td>
							<form target="report" action="../reports/committeeLetter.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post><input type=submit name=btnSubmit value="Patient Letter"></form>
							</td><td width=10></td><td>
							<form target="report" action="../reports/committeeSummary.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post><input type=submit name=btnSubmit value="Committee Summary"></form>
						</td></tr>
						</table>
						<%
		End If
		objRS.Close
		Set objRS = Nothing
		Set objParm = Nothing
		Set objCmd3 = Nothing
		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		conn_max.Close
		Set conn_max = Nothing
			%>
			</p>
			</td>
			</tr>
		</table>
	</body>
</html>