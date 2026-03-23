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
					Dim objRSSW
					Dim objRSDiet
					Dim objRSTx
					Dim oConn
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
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute

If objRS2("PatientType")="Outside Tx" then					%>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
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



<%Else%>

	<body onUnload=mindscape.close() bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" background="../images/template/bg.gif">
		<table border="0" cellpadding="0" cellspacing="0">
			<tr>
				<td colspan="2" valign="top"><img src="../images/template/top.gif" border="0" width="737" height="57"></td>
			</tr>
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
<%End If

			'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing


' *******************************************************************************************************
' * Step1: Display the Outcome data of a selected recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" Then

			If Request.Form("Action") = "Update" Then

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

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
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need Patient report on high risk behavior'"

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

					'Delete all reminders.
					If Request.Form("txtHRiskReport") = 0 and objRS("HRiskReport") Then

						'Set required variables
						adCmdText = 1

						'Start building the SQL string to update insurance table
						strSQL = "DELETE Reminder where PatientID =" &Request.QueryString("ID")&" and Reminder = 'Need Patient report on high risk behavior'"

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strSQL
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing

					End If

			'Psycho/Social report reminder
					'Add one reminder for the next time then reminder is added when this one gets deleted in Reminder Screen until activated or In Workup status finished.
					If Request.Form("txtPsyReport") = 1 and objRS("PsyReport")= 0 and Len(Request.Form("txtPsyReportFreq"))>0 Then

						'Set required variables
						adCmdText = 1

						If Request.Form("txtPsyReportFreq")="monthly" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 30& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need monthly psycho/social report'"
						ElseIf Request.Form("txtPsyReportFreq")="every 3 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 90& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every 3 months psycho/social report'"
						ElseIf Request.Form("txtPsyReportFreq")="every 6 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 180& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every 6 months psycho/social report'"
						ElseIf	Request.Form("txtPsyReportFreq")="yearly" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 365& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need yearly psycho/social report'"
						ElseIf	Request.Form("txtPsyReportFreq")="yearly" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 365& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need yearly psycho/social report'"
						ElseIf Request.Form("txtPsyReportFreq")="every other year" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 730& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every other year psycho/social report'"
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

					'Delete all reminders.
					If Request.Form("txtPsyReport") = 0 and objRS("PsyReport") Then

						'Set required variables
						adCmdText = 1

						'Start building the SQL string to update insurance table
						strSQL = "DELETE Reminder where PatientID =" &Request.QueryString("ID")&" and (Reminder = 'Need every 6 months psycho/social report' or Reminder = 'Need yearly psycho/social report' or Reminder = 'Need every other year psycho/social report')"

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strSQL
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing

					End If

			'Nutrition report reminder
					'Add one reminder for the next time then reminder is added when this one gets deleted in Reminder Screen until activated or In Workup status finished.
					If Request.Form("txtNutritionReport") = 1 and objRS("NutritionReport")= 0 and Len(Request.Form("txtNutritionReportFreq"))>0 Then

						'Set required variables
						adCmdText = 1

						If Request.Form("txtNutritionReportFreq")="monthly" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 30& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need monthly nutrition report'"
						ElseIf Request.Form("txtNutritionReportFreq")="every 3 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 90& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every 3 months nutrition report'"
						ElseIf Request.Form("txtNutritionReportFreq")="every 6 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 180& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every 6 months nutrition report'"
						ElseIf	Request.Form("txtNutritionReportFreq")="yearly" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 365& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need yearly nutrition report'"
						ElseIf Request.Form("txtNutritionReportFreq")="every other year" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 730& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every other year nutrition report'"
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

					'Delete all reminders.
					If Request.Form("txtNutritionReport") = 0 and objRS("NutritionReport") Then

						'Set required variables
						adCmdText = 1

						'Start building the SQL string to update insurance table
						strSQL = "DELETE Reminder where PatientID =" &Request.QueryString("ID")&" and (Reminder = 'Need every 6 months nutrition report' or Reminder = 'Need yearly nutrition report' or Reminder = 'Need every other year nutrition report')"

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strSQL
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing

					End If

			'Cardiac Testing report reminder
					'Add one reminder for the next time then reminder is added when this one gets deleted in Reminder Screen until activated or In Workup status finished.
					If Request.Form("txtCardiacReport") = 1 and objRS("CardiacReport")= 0 and Len(Request.Form("txtCardiacReportFreq"))>0 Then

						'Set required variables
						adCmdText = 1

						If Request.Form("txtCardiacReportFreq")="monthly" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 30& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need monthly cardiac testing report'"
						ElseIf Request.Form("txtCardiacReportFreq")="every 3 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 90& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every 3 months cardiac testing report'"
						ElseIf Request.Form("txtCardiacReportFreq")="every 6 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 180& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every 6 months cardiac testing report'"
						ElseIf	Request.Form("txtCardiacReportFreq")="yearly" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 365& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need yearly cardiac testing report'"
						ElseIf Request.Form("txtCardiacReportFreq")="every other year" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 730& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every other year cardiac testing report'"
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

					'Delete all reminders.
					If Request.Form("txtCardiacReport") = 0 and objRS("CardiacReport") Then

						'Set required variables
						adCmdText = 1

						'Start building the SQL string to update insurance table
						strSQL = "DELETE Reminder where PatientID =" &Request.QueryString("ID")&" and (Reminder = 'Need every 6 months cardiac testing report' or Reminder = 'Need yearly cardiac testing report' or Reminder = 'Need every other year cardiac testing report')"

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strSQL
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing

					End If

			'High Risk reminder
					'Add one reminder for the next time then reminder is added when this one gets deleted in Reminder Screen until activated or In Workup status finished.
					If Request.Form("txtHRisk") = 1 and objRS("HRisk")= 0 and Len(Request.Form("txtHRiskFreq"))>0 Then

						'Set required variables
						adCmdText = 1

						If Request.Form("txtHRiskFreq")="monthly" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 30& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need monthly high risk issues checked'"
						ElseIf Request.Form("txtHRiskFreq")="every 3 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 90& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every 3 months high risk issue checked'"
						ElseIf Request.Form("txtHRiskFreq")="every 6 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 180& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every 6 months high risk issue checked'"
						ElseIf	Request.Form("txtHRiskFreq")="yearly" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 365& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need yearly high risk issue checked'"
						ElseIf Request.Form("txtHRiskFreq")="every other year" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 730& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every other year high risk issue checked'"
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

					'Delete all reminders.
					If Request.Form("txtHRisk") = 0 and objRS("HRisk") Then

						'Set required variables
						adCmdText = 1

						'Start building the SQL string to update insurance table
						strSQL = "DELETE Reminder where PatientID =" &Request.QueryString("ID")&" and (Reminder = 'Need every 6 months high risk issue checked' or Reminder = 'Need yearly high risk issue checked' or Reminder = 'Need every other year high risk issue checked')"

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strSQL
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing

					End If


			'Other report reminder
					'Add one reminder for the next time then reminder is added when this one gets deleted in Reminder Screen until activated or In Workup status finished.
					If Len(Request.Form("txtOtherReport"))>0 and Len(objRS("OtherReport"))=0 and Len(Request.Form("txtOtherReportFreq"))>0 Then

						'Set required variables
						adCmdText = 1

						If Request.Form("txtOtherReportFreq")="monthly" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 30& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need monthly "& Request.Form("txtOtherReport")&"'"
						ElseIf Request.Form("txtOtherReportFreq")="every 3 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 90& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every 3 months "& Request.Form("txtOtherReport")&"'"
						ElseIf Request.Form("txtOtherReportFreq")="every 6 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 180& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every 6 months "& Request.Form("txtOtherReport")&"'"
						ElseIf	Request.Form("txtOtherReportFreq")="yearly" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 365& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need yearly "& Request.Form("txtOtherReport")&"'"
						ElseIf Request.Form("txtOtherReportFreq")="every other year" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 730& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every other year "& Request.Form("txtOtherReport")&"'"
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

					'Delete all reminders.
					If Len(Request.Form("txtOtherReport")) = 0 and Len(objRS("OtherReport"))>0 Then

						'Set required variables
						adCmdText = 1

						'Start building the SQL string to update insurance table
						strSQL = "DELETE Reminder where PatientID =" &Request.QueryString("ID")&" and (Reminder = 'Need every 6 months "& objRS("OtherReport")&"' or Reminder = 'Need yearly "& objRS("OtherReport")&"' or Reminder = 'Need every other year "& objRS("OtherReport")&"')"

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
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
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Deferring period of Committee approval ends'"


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

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Workup SET "

					'Add the value to the SQL string
					strSQL = strSQL & "WLastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtCommittee"))=0 Then
						strSQL = strSQL & ", Committee = Null"
					Else
						strSQL = strSQL & ", Committee = '"
						strSQL = strSQL & Cstr(Request.Form("txtCommittee")) & "'"
					End If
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
					strSQL = strSQL & ", OtherMD1 = '"& Cstr(Request.Form("txtOtherMD1")) & "'"
					strSQL = strSQL & ", OtherMD2 = '"& Cstr(Request.Form("txtOtherMD2")) & "'"
					strSQL = strSQL & ", OtherMD3 = '"& Cstr(Request.Form("txtOtherMD3")) & "'"
					strSQL = strSQL & ", OtherMD4 = '"& Cstr(Request.Form("txtOtherMD4")) & "'"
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


					strSQL = strSQL & ", ItemsPending = '"& Cstr(newstr(Request.Form("txtItemsPending"))) & "'"
					strSQL = strSQL & ", OrganSubType = '"& Cstr(Request.Form("txtOrganSubType")) & "'"
					If Len(Request.Form("txtApprovalDate"))=0 Then
						strSQL = strSQL & ", ApprovalDate = Null"
					Else
						strSQL = strSQL & ", ApprovalDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtApprovalDate")) & "'"
					End If
					strSQL = strSQL & ", Approved = '"& Cstr(Request.Form("txtApproved")) & "'"
					strSQL = strSQL & ", Delayed = '"& Cstr(Request.Form("txtDelayed")) & "'"
					If Len(Request.Form("txtPendingDate"))=0 Then
						strSQL = strSQL & ", PendingDate = Null"
					Else
						strSQL = strSQL & ", PendingDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtPendingDate")) & "'"
					End If
					strSQL = strSQL & ", Pending = '"& Cstr(Request.Form("txtPending")) & "'"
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

					If Len(Request.Form("txtDenied"))=0 Then
						strSQL = strSQL & ", Denied = Null"
					Else
						strSQL = strSQL & ", Denied = '"
						strSQL = strSQL & Cstr(Request.Form("txtDenied")) & "'"
					End If
					strSQL = strSQL & ", DenyOption = '" &Cstr(Request.Form("txtDenyOption")) & "'"
					If Len(Request.Form("txtDeferred"))=0 Then
						strSQL = strSQL & ", Deferred = Null"
					Else
						strSQL = strSQL & ", Deferred = '"
						strSQL = strSQL & Cstr(Request.Form("txtDeferred")) & "'"
					End If
					strSQL = strSQL & ", DeferredDays = '" &Cstr(Request.Form("txtDeferredDays")) & "'"

					If Request.Form("txtReasonMedical") = 1 Then
					strSQL = strSQL & ", ReasonMedical = 1 "
					Else
					strSQL = strSQL & ", ReasonMedical = 0 "
					End If
					If Request.Form("txtReasonMedInd") = 1 Then
					strSQL = strSQL & ", ReasonMedInd = 1 "
					Else
					strSQL = strSQL & ", ReasonMedInd = 0 "
					End If
					If Request.Form("txtReasonHCC") = 1 Then
					strSQL = strSQL & ", ReasonHCC = 1 "
					Else
					strSQL = strSQL & ", ReasonHCC = 0 "
					End If
					If Request.Form("txtReasonPulmonary") = 1 Then
					strSQL = strSQL & ", ReasonPulmonary = 1 "
					Else
					strSQL = strSQL & ", ReasonPulmonary = 0 "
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

					strSQL = strSQL & ", OtherReason = '" &Cstr(newstr(Request.Form("txtOtherReason"))) & "'"
					If Len(Request.Form("txtTransferred"))=0 Then
						strSQL = strSQL & ", Transferred = Null"
					Else
						strSQL = strSQL & ", Transferred = '"
						strSQL = strSQL & Cstr(Request.Form("txtTransferred")) & "'"
					End If
					strSQL = strSQL & ", TransferList = '" &Cstr(Request.Form("txtTransferList")) & "'"
					strSQL = strSQL & ", TransferReason = '" &Cstr(newstr(Request.Form("txtTransferReason"))) & "'"
					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

					'Create the command object
					Set objCmd4 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = strSQL
					objCmd4.CommandType = adCmdText

					'Execute the command
					objCmd4.Execute

					'Close and dereference database objects
					Set objCmd4 = Nothing

					

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					strSQL = strSQL & "PatientStatus = '" &Cstr(Request.Form("txtPatientStatus")) & "'"
					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "


					'Create the command object
					Set objCmd4 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd4.ActiveConnection = oConn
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
					objCmd5.Execute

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
					objCmd5.Execute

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
					objCmd5.Execute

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
					objCmd5.Execute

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
					objCmd5.Execute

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
					objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing

				End If

					objRS4.Close
					Set objRS4 = Nothing
		End If


					If not Len(objRS("DeathDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Died'"
					ElseIf 	not Len(objRS("Denied"))=0 or not Len(objRS("Transferred"))=0 Then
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
' * Step2: Display the Tx Committee screen list of a selected patient from scrollbar
' *******************************************************************************************************


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					if objRS("Organ")="Intestine" then
					
					Else%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="preTxOutcome.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("WLastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
			<%If objRS("Organ")="Liver" Then%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td width="20%" bgcolor="#dbdbdb"><font face="Arial Black">Review Date</font></td>
								<td width="20%" ><input type=text name=txtCommittee onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("Committee")%>></td>
								<td width="20%" bgcolor="#dbdbdb"><font face="Arial Black">Approved?</font></td>
								<td width="40%"><input type=radio name=txtApproved value=Yes <% If objRS("Approved")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtApproved value=No <% If objRS("Approved")="No" Then Response.Write "CHECKED"%>> No</td>
						</tr>
						<tr></tr>
						<tr>
								<td></td>
								<td colspan="2" align="right" bgcolor="#dbdbdb"><font face="Arial Black">With Delayed Work-up?</font></td>
								<td><input type=radio name=txtDelayed value=Yes <% If objRS("Delayed")="Yes" Then Response.Write "CHECKED"%>> Yes
									<input type=radio name=txtDelayed value=No <% If objRS("Delayed")="No" Then Response.Write "CHECKED"%>> No</td>
						</tr>
						<tr></tr>
						<tr>
								<td bgcolor="#dbdbdb">Comments:</td>
								<td colspan="3"><textarea rows=3 cols=50 name=txtCommComments><%=objRS("CommComments")%></textarea></td>
						</tr>


						</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td width="30%" bgcolor="#dbdbdb"><font face="Arial Black">Approval Pending?</font></td>
								<td width="18%"><input type=radio name=txtPending value=Yes <% If objRS("Pending")="Yes" Then Response.Write "CHECKED"%>> Yes
													<input type=radio name=txtPending value=No <% If objRS("Pending")="No" Then Response.Write "CHECKED"%>> No</td>
								<td width="10%"  bgcolor="#dbdbdb">Date:</td>
								<td width="42%"><input type=text name=txtPendingDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("PendingDate")%>></td>
						</tr>
						<tr></tr>
						<tr>
								<td bgcolor="#dbdbdb">Items pending :</td>
								<td colspan="3"><textarea rows=3 cols=40 name=txtItemsPending><%=objRS("ItemsPending")%></textarea></td>
						</tr>


						</table>

			<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td colspan="2" bgcolor="#dbdbdb"><font face="Arial Black">Selection Conference Date</font></td>
								<td colspan="2" ><input type=text name=txtCommittee onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("Committee")%>></td>
								<td ></td>
						</tr>
						<tr></tr>
						<tr>
								<td width="20%" bgcolor="#dbdbdb">Attendings</td>
								<td width="23%" bgcolor="#dbdbdb">Other Attendings</td>
								<td width="20%" bgcolor="#dbdbdb">Social Workers</td>
								<td width="17%" bgcolor="#dbdbdb">Dieticians</td>
								<td width="20%" bgcolor="#dbdbdb">Tx Coordinators</td>
						</tr>

						<%Set objRSMD =  Server.CreateObject("ADODB.Recordset")
							objRSMD.Open "Select * from Employees where Inactive=0 and Job='MD' Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSSW =  Server.CreateObject("ADODB.Recordset")
						    objRSSW.Open "Select * from Employees where Inactive=0 and Job='SW' Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSDiet =  Server.CreateObject("ADODB.Recordset")
						    objRSDiet.Open "Select * from Employees where Inactive=0 and Job='Dietician' Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSTx =  Server.CreateObject("ADODB.Recordset")
						    objRSTx.Open "Select * from Employees where Inactive=0 and (Job='Nurse' or Job='PCC') Order by  EmployLName, EmployFName", Oconn, 1, 3
									%>
						<tr>
							<td >
							<select name=txtMD1>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD1ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD1 maxlength=50 size=20 value="<%=objRS("OtherMD1")%>"></td>
							<td >
							<select name=txtSW1>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW1ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtDiet1>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet1ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtTxCoord1>
							<option></option>
							<%
							'Loop through the recordset adding each TxCoord to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord1ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>

						</tr>
						<tr>
							<td >
							<select name=txtMD2>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD2ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD2 maxlength=50 size=20 value="<%=objRS("OtherMD2")%>"></td>
							<td >
							<select name=txtSW2>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW2ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>

							<td >
							<select name=txtDiet2>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet2ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>

							<td >
							<select name=txtTxCoord2>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord2ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>

						</tr>
						<tr>
							<td >
							<select name=txtMD3>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD3ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD3 maxlength=50 size=20 value="<%=objRS("OtherMD3")%>"></td>
							<td >
							<select name=txtSW3>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW3ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtDiet3>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet3ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>

							<td >
							<select name=txtTxCoord3>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord3ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>

						</tr>

						<tr>
							<td >
							<select name=txtMD4>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD4ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop

							'Close and dereference database objects
							objRSMD.Close
							Set objRSMD = Nothing

							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD4 maxlength=50 size=20 value="<%=objRS("OtherMD4")%>"></td>
							<td >
							<select name=txtSW4>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW4ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop

							'Close and dereference database objects
							objRSSW.Close
							Set objRSSW = Nothing

							%>
							</select>
							</td>
							<td >
							<select name=txtDiet4>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet4ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop

							'Close and dereference database objects
							objRSDiet.Close
							Set objRSDiet = Nothing

							%>
							</select>
							</td>

							<td >
							<select name=txtTxCoord4>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord4ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop

							'Close and dereference database objects
							objRSTx.Close
							Set objRSTx = Nothing

							%>
							</select>
							</td>

						</tr>



						</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td width="30%" bgcolor="#dbdbdb"><font face="Arial Black">Approval Pending?</font></td>
								<td width="18%"><input type=radio name=txtPending value=Yes <% If objRS("Pending")="Yes" Then Response.Write "CHECKED"%>> Yes
													<input type=radio name=txtPending value=No <% If objRS("Pending")="No" Then Response.Write "CHECKED"%>> No</td>
								<td width="10%"  bgcolor="#dbdbdb">Date:</td>
								<td width="42%"><input type=text name=txtPendingDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("PendingDate")%>></td>
						</tr>
						<tr></tr>
						<tr>
								<td bgcolor="#dbdbdb">Items pending :</td>
								<td colspan="3"><textarea rows=3 cols=40 name=txtItemsPending><%=objRS("ItemsPending")%></textarea></td>
						</tr>


						</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>		<td width="20%" bgcolor="#dbdbdb"><font face="Arial Black">Approved?</font></td>
								<td width="20%"><input type=radio name=txtApproved value=Yes <% If objRS("Approved")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtApproved value=No <% If objRS("Approved")="No" Then Response.Write "CHECKED"%>> No</td>
								<td width="10%" bgcolor="#dbdbdb">Date:</td>
								<td width="50%" ><input type=text name=txtApprovalDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("ApprovalDate")%>></td>

						</tr>
						<tr></tr>
						<tr>
								<td bgcolor="#dbdbdb">Comments:</td>
								<td colspan="3"><textarea rows=3 cols=50 name=txtCommComments><%=objRS("CommComments")%></textarea></td>
						</tr>

						<%If objRS("Organ")="Kidney" Then%>
							<tr></tr>
							<tr>

								<td align="right" bgcolor="#dbdbdb">For Kidney</td>
								<td colspan="3"><Select name=txtOrganSubType >
											<Option <% If objRS("OrganSubType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("OrganSubType")="Cadaveric" Then Response.Write "Selected"%>>Cadaveric
											<Option <% If objRS("OrganSubType")="Living" Then Response.Write "Selected"%>>Living
											</Select></td>

							</tr>
						<%End If%>
						<%If objRS("Organ")="Pancreas" Then%>
							<tr></tr>
							<tr>

								<td align="right" bgcolor="#dbdbdb">For Pancreas</td>
								<td colspan="3"><Select name=txtOrganSubType >
											<Option <% If objRS("OrganSubType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("OrganSubType")="Preuremic" Then Response.Write "Selected"%>>Preuremic
											<Option <% If objRS("OrganSubType")="PAK" Then Response.Write "Selected"%>>PAK
											</Select></td>

							</tr>
						<%End If%>
						<%If objRS("Organ")="Islet" Then%>
							<tr></tr>
							<tr>

								<td align="right" bgcolor="#dbdbdb">For Pancreas Islet</td>
								<td colspan="3"><Select name=txtOrganSubType >
											<Option <% If objRS("OrganSubType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("OrganSubType")="Alone" Then Response.Write "Selected"%>>Alone
											<Option <% If objRS("OrganSubType")="After Kidney" Then Response.Write "Selected"%>>After Kidney
											</Select></td>

							</tr>
						<%End If%>
						<%If objRS("Organ")="Kidney&Pancreas" Then%>
							<tr></tr>
							<tr>

								<td align="right" bgcolor="#dbdbdb">For K/P</td>
								<td colspan="3"><Select name=txtOrganSubType >
											<Option <% If objRS("OrganSubType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("OrganSubType")="Cadaveric" Then Response.Write "Selected"%>>Cadaveric
											<Option <% If objRS("OrganSubType")="CAD P/LRD K" Then Response.Write "Selected"%>>CAD P/LRD K
											</Select></td>

							</tr>
						<%End If%>
						</table>
			<%end If%>
						<hr>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>	<td bgcolor="#dbdbdb" width="34%"><font face="Arial Black">F/U Evaluation Requested</font></td>
								<td align="right" width="7%"><input type=checkbox name="txtHRiskReport" value=1 <%if objRS("HRiskReport") then Response.Write "CHECKED"%>></td>
								<td colspan="2">Random high risk alcohol, smoking, drug behavior report</td>

						</tr>
						<tr>	<td ></td>
								<td align="right" width="7%"><input type=checkbox name="txtPsyReport" value=1 <%if objRS("PsyReport") then Response.Write "CHECKED"%>></td>
								<td width="30%">Psycho/social report</td>
								<td width="29%"><Select name=txtPsyReportFreq >
											<Option <% If objRS("PsyReportFreq")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PsyReportFreq")="monthly" Then Response.Write "Selected"%>>monthly
											<Option <% If objRS("PsyReportFreq")="every 3 months" Then Response.Write "Selected"%>>every 3 months
											<Option <% If objRS("PsyReportFreq")="every 6 months" Then Response.Write "Selected"%>>every 6 months
											<Option <% If objRS("PsyReportFreq")="yearly" Then Response.Write "Selected"%>>yearly
											<Option <% If objRS("PsyReportFreq")="every other year" Then Response.Write "Selected"%>>every other year
											</Select></td>
						</tr>
						<tr>	<td ></td>
								<td align="right"><input type=checkbox name="txtNutritionReport" value=1 <%if objRS("NutritionReport") then Response.Write "CHECKED"%>></td>
								<td>Nutrition report</td>
								<td><Select name=txtNutritionReportFreq >
											<Option <% If objRS("NutritionReportFreq")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("NutritionReportFreq")="monthly" Then Response.Write "Selected"%>>monthly
											<Option <% If objRS("NutritionReportFreq")="every 3 months" Then Response.Write "Selected"%>>every 3 months
											<Option <% If objRS("NutritionReportFreq")="every 6 months" Then Response.Write "Selected"%>>every 6 months
											<Option <% If objRS("NutritionReportFreq")="yearly" Then Response.Write "Selected"%>>yearly
											<Option <% If objRS("NutritionReportFreq")="every other year" Then Response.Write "Selected"%>>every other year
											</Select></td>
						</tr>
						<tr>	<td ></td>
								<td align="right"><input type=checkbox name="txtCardiacReport" value=1 <%if objRS("CardiacReport") then Response.Write "CHECKED"%>></td>
								<td>Cardiac Testing report</td>
								<td><Select name=txtCardiacReportFreq>
											<Option <% If objRS("CardiacReportFreq")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CardiacReportFreq")="monthly" Then Response.Write "Selected"%>>monthly
											<Option <% If objRS("CardiacReportFreq")="every 3 months" Then Response.Write "Selected"%>>every 3 months
											<Option <% If objRS("CardiacReportFreq")="every 6 months" Then Response.Write "Selected"%>>every 6 months
											<Option <% If objRS("CardiacReportFreq")="yearly" Then Response.Write "Selected"%>>yearly
											<Option <% If objRS("CardiacReportFreq")="every other year" Then Response.Write "Selected"%>>every other year
											</Select></td>
						</tr>
						<tr>	<td ></td>
								<td colspan="2">Other:<textarea rows=3 cols=40 name=txtOtherReport><%=objRS("OtherReport")%></textarea></td>
								<td><Select name=txtOtherReportFreq >
											<Option <% If objRS("OtherReportFreq")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("OtherReportFreq")="monthly" Then Response.Write "Selected"%>>monthly
											<Option <% If objRS("OtherReportFreq")="every 3 months" Then Response.Write "Selected"%>>every 3 months
											<Option <% If objRS("OtherReportFreq")="every 6 months" Then Response.Write "Selected"%>>every 6 months
											<Option <% If objRS("OtherReportFreq")="yearly" Then Response.Write "Selected"%>>yearly
											<Option <% If objRS("OtherReportFreq")="every other year" Then Response.Write "Selected"%>>every other year
											</Select></td>
						</tr>
						</table>
						<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td width="30%" bgcolor="#dbdbdb"><font face="Arial Black">High Risk?</font></td>
								<td width="18%"><input type=checkbox name="txtHRisk" value=1 <%if objRS("HRisk") then Response.Write "CHECKED"%>></td>
								<td width="10%"  bgcolor="#dbdbdb">Issues:</td>
								<td width="42%"><Select name=txtHRiskIssue >
											<Option <% If objRS("HRiskIssue")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HRiskIssue")="Drug abuse" Then Response.Write "Selected"%>>Drug abuse
											<Option <% If objRS("HRiskIssue")="Psychosocial" Then Response.Write "Selected"%>>Psychosocial
											<Option <% If objRS("HRiskIssue")="Weight limit" Then Response.Write "Selected"%>>Weight limit
											<Option <% If objRS("HRiskIssue")="Medical issues" Then Response.Write "Selected"%>>Medical issues
											</Select></td>
						</tr>
						<tr>
								<td bgcolor="#dbdbdb" align="right" >Other issues:</td>
								<td colspan="2"><textarea rows=2 cols=40 name=txtHRiskOtherIssue><%=objRS("HRiskOtherIssue")%></textarea></td>
								<td><Select name=txtHRiskFreq >
											<Option <% If objRS("HRiskFreq")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HRiskFreq")="monthly" Then Response.Write "Selected"%>>monthly
											<Option <% If objRS("HRiskFreq")="every 3 months" Then Response.Write "Selected"%>>every 3 months
											<Option <% If objRS("HRiskFreq")="every 6 months" Then Response.Write "Selected"%>>every 6 months
											<Option <% If objRS("HRiskFreq")="yearly" Then Response.Write "Selected"%>>yearly
											<Option <% If objRS("HRiskFreq")="every other year" Then Response.Write "Selected"%>>every other year
											</Select></td>
						</tr>


						</table>

						<hr>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>	<td bgcolor="#dbdbdb"  width="20%"><font face="Arial Black">Denied</font></td>
								<td bgcolor="#dbdbdb" align="right"  width="5%">Date:</td>
								<td  width="18%"><input type=text name=txtDenied onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("Denied")%>></td>
								<td bgcolor="#dbdbdb" ><font face="Arial Black">Deferred</font></td>
								<td bgcolor="#dbdbdb" align="right">Date:</td>
								<td><input type=text name=txtDeferred size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("Deferred")%>></td>
						</tr>

						<tr>
								<td colspan="3"><Select name=txtDenyOption>
											<Option <% If objRS("DenyOption")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DenyOption")="Can be re-referred if issues resolved" Then Response.Write "Selected"%>>Can be re-referred if issues resolved
											<Option <% If objRS("DenyOption")="Cannot be re-referred" Then Response.Write "Selected"%>>Cannot be re-referred
											<Option <% If objRS("DenyOption")="Can send records to other tx program" Then Response.Write "Selected"%>>Can send records to other tx program
											</Select></td>
								<td></td>
								<td></td>
								<td>For <input type=text name=txtDeferredDays maxlength=50 size=3 value=<%=objRS("DeferredDays")%>> days</td>

						</tr>
						<tr>
								<td bgcolor="#dbdbdb"  width="10%">Reason(s):</td>
								<td colspan="5"></td>
						</tr>
						<tr>
								<td colspan="2" ><input type=checkbox name="txtReasonCancer" value=1 <%if objRS("ReasonCancer") then Response.Write "CHECKED"%>>Cancer</td>
								<td><input type=checkbox name="txtReasonDrug" value=1 <%if objRS("ReasonDrug") then Response.Write "CHECKED"%>>Illicit drug</td>
								<td colspan="3"><input type=checkbox name="txtReasonWeight" value=1 <%if objRS("ReasonWeight") then Response.Write "CHECKED"%>>Overweight</td>
						</tr>
						<tr>
								<td colspan="2"> <input type=checkbox name="txtReasonCardiac" value=1 <%if objRS("ReasonCardiac") then Response.Write "CHECKED"%>>Cardiac</td>
								<td><input type=checkbox name="txtReasonMedical" value=1 <%if objRS("ReasonMedical") then Response.Write "CHECKED"%>>Medical</td>
								<td colspan="3"> <input type=checkbox name="txtReasonPsychia" value=1 <%if objRS("ReasonPsychia") then Response.Write "CHECKED"%>>Psychiatric</td>
						</tr>
						<tr>
								<td colspan="2"><input type=checkbox name="txtReasonETOH" value=1 <%if objRS("ReasonETOH") then Response.Write "CHECKED"%>>ETOH</td>
								<td><input type=checkbox name="txtReasonTooEarly" value=1 <%if objRS("ReasonTooEarly") then Response.Write "CHECKED"%>>Medically too early</td>
								<td colspan="3"><input type=checkbox name="txtReasonPsychSo" value=1 <%if objRS("ReasonPsychSo") then Response.Write "CHECKED"%>>Psychosocial</td>
						</tr>
						<tr>
								<td colspan="2"><input type=checkbox name="txtReasonFin" value=1 <%if objRS("ReasonFin") then Response.Write "CHECKED"%>>Financial</td>
								<td><input type=checkbox name="txtReasonMedInd" value=1 <%if objRS("ReasonMedInd") then Response.Write "CHECKED"%>>No medical indications</td>
								<td colspan="3"><input type=checkbox name="txtReasonPulmonary" value=1 <%if objRS("ReasonPulmonary") then Response.Write "CHECKED"%>>Pulmonary</td>
						</tr>
						<tr>
								<td colspan="2"><input type=checkbox name="txtReasonHCC" value=1 <%if objRS("ReasonHCC") then Response.Write "CHECKED"%>>HCC</td>
								<td><input type=checkbox name="txtReasonNonCompl" value=1 <%if objRS("ReasonNonCompl") then Response.Write "CHECKED"%>>Noncompliance</td>
								<td colspan="3"><input type=checkbox name="txtReasonSmoking" value=1 <%if objRS("ReasonSmoking") then Response.Write "CHECKED"%>>Smoking</td>
						</tr>
						<tr>
								<td colspan="2"><input type=checkbox name="txtReasonHomeSupport" value=1 <%if objRS("ReasonHomeSupport") then Response.Write "CHECKED"%>>Home support</td>
								<td><input type=checkbox name="txtReasonNutrition" value=1 <%if objRS("ReasonNutrition") then Response.Write "CHECKED"%>>Nutritional high risk</td>
								<td colspan="3"><input type=checkbox name="txtReasonNS" value=1 <%if objRS("ReasonNS") then Response.Write "CHECKED"%>>Not stated</td>
						</tr>
						<tr>
								<td bgcolor="#dbdbdb">Other reason:</td>
								<td colspan="5"><textarea rows=3 cols=50 name=txtOtherReason><%=objRS("OtherReason")%></textarea></td>
						</tr>
						</table>
						<hr>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="2" bgcolor="#dbdbdb" width="20%"><font face="Arial Black">Withdrew from UW Program</font></td>
							<td colspan="2"></td>
						</tr>
						<tr>
								<td bgcolor="#dbdbdb" width="5%" align="right">Date:</td>
								<td width="18%"><input type=text name=txtTransferred size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("Transferred")%>></td>
								<td width="10%" bgcolor="#dbdbdb">Reason:</td>
								<td width="67%"><Select name=txtTransferList >
											<Option <% If objRS("TransferList")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TransferList")="Not a candidate" Then Response.Write "Selected"%>>Not a candidate
											<Option <% If objRS("TransferList")="Unable to comply with UWMC policies" Then Response.Write "Selected"%>>Unable to comply with UWMC policies
											<Option <% If objRS("TransferList")="Transfer to another transplant program" Then Response.Write "Selected"%>>Transfer to another transplant program
											<Option <% If objRS("TransferList")="Moved to another state" Then Response.Write "Selected"%>>Moved to another state
											<Option <% If objRS("TransferList")="No contact/response" Then Response.Write "Selected"%>>No contact/response
											<Option <% If objRS("TransferList")="Died" Then Response.Write "Selected"%>>Died
											<Option <% If objRS("TransferList")="Not stated" Then Response.Write "Selected"%>>Not stated
											</Select></td>
						</tr>
						<tr>		<td bgcolor="#dbdbdb">Other</td>
								<td colspan="3"><textarea rows=3 cols=50 name=txtTransferReason><%=objRS("TransferReason")%></textarea></td>
						</tr>
					</Table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td bgcolor="#dbdbdb" width="20%"><font face="Arial Black">Patient Status</font></td>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select distinct * from PatientStatus order by status", Oconn, 1, 3
								%>
							<td ><Select name=txtPatientStatus >
							<option></option>
							<%
							'Loop through the recordset adding each status to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("Status")%>" <% If objRS("PatientStatus")=objRS4("Status") Then Response.Write "Selected"%> >
							<%=objRS4("Status")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							</td>

						</tr>
						
					</Table>
					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>


						</tr>
					</table>

				<%	'Close and dereference database objects
				End If
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step2: Display the outcome data of a selected donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" Then

				If Request.Form("Action") = "Update" Then

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qDonorPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute


			'Psycho/Social report reminder
					'Add one reminder for the next time then reminder is added when this one gets deleted in Reminder Screen until activated or In Workup status finished.
					If Request.Form("txtPsyReport") = 1 and objRS("PsyReport")= 0 and Len(Request.Form("txtPsyReportFreq"))>0 Then

						'Set required variables
						adCmdText = 1

						If Request.Form("txtPsyReportFreq")="monthly" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 30& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need monthly psycho/social report'"
						ElseIf Request.Form("txtPsyReportFreq")="every 3 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 90& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every 3 months psycho/social report'"
						ElseIf Request.Form("txtPsyReportFreq")="every 6 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 180& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every 6 months psycho/social report'"
						ElseIf	Request.Form("txtPsyReportFreq")="yearly" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 365& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need yearly psycho/social report'"
						ElseIf Request.Form("txtPsyReportFreq")="every other year" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 730& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every other year psycho/social report'"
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

					'Delete all reminders.
					If Request.Form("txtPsyReport") = 0 and objRS("PsyReport") Then

						'Set required variables
						adCmdText = 1

						'Start building the SQL string to update insurance table
						strSQL = "DELETE Reminder where PatientID =" &Request.QueryString("ID")&" and (Reminder = 'Need every 6 months psycho/social report' or Reminder = 'Need yearly psycho/social report' or Reminder = 'Need every other year psycho/social report')"

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strSQL
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing

					End If

			'Nutrition report reminder
					'Add one reminder for the next time then reminder is added when this one gets deleted in Reminder Screen until activated or In Workup status finished.
					If Request.Form("txtNutritionReport") = 1 and objRS("NutritionReport")= 0 and Len(Request.Form("txtNutritionReportFreq"))>0 Then

						'Set required variables
						adCmdText = 1

						If Request.Form("txtNutritionReportFreq")="monthly" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 30& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need monthly nutrition report'"
						ElseIf Request.Form("txtNutritionReportFreq")="every 3 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 90& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every 3 months nutrition report'"
						ElseIf Request.Form("txtNutritionReportFreq")="every 6 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 180& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every 6 months nutrition report'"
						ElseIf	Request.Form("txtNutritionReportFreq")="yearly" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 365& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need yearly nutrition report'"
						ElseIf Request.Form("txtNutritionReportFreq")="every other year" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 730& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every other year nutrition report'"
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

					'Delete all reminders.
					If Request.Form("txtNutritionReport") = 0 and objRS("NutritionReport") Then

						'Set required variables
						adCmdText = 1

						'Start building the SQL string to update insurance table
						strSQL = "DELETE Reminder where PatientID =" &Request.QueryString("ID")&" and (Reminder = 'Need every 6 months nutrition report' or Reminder = 'Need yearly nutrition report' or Reminder = 'Need every other year nutrition report')"

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strSQL
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing

					End If

			'Cardiac Testing report reminder
					'Add one reminder for the next time then reminder is added when this one gets deleted in Reminder Screen until activated or In Workup status finished.
					If Request.Form("txtCardiacReport") = 1 and objRS("CardiacReport")= 0 and Len(Request.Form("txtCardiacReportFreq"))>0 Then

						'Set required variables
						adCmdText = 1

						If Request.Form("txtCardiacReportFreq")="monthly" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 30& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need monthly cardiac testing report'"
						ElseIf Request.Form("txtCardiacReportFreq")="every 3 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 90& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every 3 months cardiac testing report'"
						ElseIf Request.Form("txtCardiacReportFreq")="every 6 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 180& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every 6 months cardiac testing report'"
						ElseIf	Request.Form("txtCardiacReportFreq")="yearly" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 365& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need yearly cardiac testing report'"
						ElseIf Request.Form("txtCardiacReportFreq")="every other year" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 730& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every other year cardiac testing report'"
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

					'Delete all reminders.
					If Request.Form("txtCardiacReport") = 0 and objRS("CardiacReport") Then

						'Set required variables
						adCmdText = 1

						'Start building the SQL string to update insurance table
						strSQL = "DELETE Reminder where PatientID =" &Request.QueryString("ID")&" and (Reminder = 'Need every 6 months cardiac testing report' or Reminder = 'Need yearly cardiac testing report' or Reminder = 'Need every other year cardiac testing report')"

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strSQL
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing

					End If

			'Other report reminder
					'Add one reminder for the next time then reminder is added when this one gets deleted in Reminder Screen until activated or In Workup status finished.
					If Len(Request.Form("txtOtherReport"))>0 and Len(objRS("OtherReport"))=0 and Len(Request.Form("txtOtherReportFreq"))>0 Then

						'Set required variables
						adCmdText = 1

						If Request.Form("txtOtherReportFreq")="monthly" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 30& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need monthly "& Request.Form("txtOtherReport")&"'"
						ElseIf Request.Form("txtOtherReportFreq")="every 3 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 90& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every 3 months "& Request.Form("txtOtherReport")&"'"
						ElseIf Request.Form("txtOtherReportFreq")="every 6 months" then
						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 180& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every 6 months "& Request.Form("txtOtherReport")&"'"
						ElseIf	Request.Form("txtOtherReportFreq")="yearly" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 365& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need yearly "& Request.Form("txtOtherReport")&"'"
						ElseIf Request.Form("txtOtherReportFreq")="every other year" then
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&Date + 730& _
									"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Need every other year "& Request.Form("txtOtherReport")&"'"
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

					'Delete all reminders.
					If Len(Request.Form("txtOtherReport"))=0 and Len(objRS("OtherReport"))>0 Then

						'Set required variables
						adCmdText = 1

						'Start building the SQL string to update insurance table
						strSQL = "DELETE Reminder where PatientID =" &Request.QueryString("ID")&" and (Reminder = 'Need every 6 months "& objRS("OtherReport")&"' or Reminder = 'Need yearly "& objRS("OtherReport")&"' or Reminder = 'Need every other year "& objRS("OtherReport")&"')"

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strSQL
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing

					End If


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing



					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Workup SET "

					'Add the value to the SQL string
					strSQL = strSQL & "WLastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtCommittee"))=0 Then
						strSQL = strSQL & ", Committee = Null"
					Else
						strSQL = strSQL & ", Committee = '"
						strSQL = strSQL & Cstr(Request.Form("txtCommittee")) & "'"
					End If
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
					strSQL = strSQL & ", OtherMD1 = '"& Cstr(Request.Form("txtOtherMD1")) & "'"
					strSQL = strSQL & ", OtherMD2 = '"& Cstr(Request.Form("txtOtherMD2")) & "'"
					strSQL = strSQL & ", OtherMD3 = '"& Cstr(Request.Form("txtOtherMD3")) & "'"
					strSQL = strSQL & ", OtherMD4 = '"& Cstr(Request.Form("txtOtherMD4")) & "'"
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
					strSQL = strSQL & ", Approved = '"& Cstr(Request.Form("txtApproved")) & "'"
					If Len(Request.Form("txtApprovalDate"))=0 Then
						strSQL = strSQL & ", ApprovalDate = Null"
					Else
						strSQL = strSQL & ", ApprovalDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtApprovalDate")) & "'"
					End If
					If Len(Request.Form("txtPendingDate"))=0 Then
						strSQL = strSQL & ", PendingDate = Null"
					Else
						strSQL = strSQL & ", PendingDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtPendingDate")) & "'"
					End If
					strSQL = strSQL & ", Pending = '"& Cstr(Request.Form("txtPending")) & "'"
					strSQL = strSQL & ", ItemsPending = '"& Cstr(newstr(Request.Form("txtItemsPending"))) & "'"
					If Len(Request.Form("txtDenied"))=0 Then
						strSQL = strSQL & ", Denied = Null"
					Else
						strSQL = strSQL & ", Denied = '"
						strSQL = strSQL & Cstr(Request.Form("txtDenied")) & "'"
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

					strSQL = strSQL & ", OtherReason = '" &Cstr(newstr(Request.Form("txtOtherReason"))) & "'"
					If Request.Form("txtReasonMedical") = 1 Then
					strSQL = strSQL & ", ReasonMedical = 1 "
					Else
					strSQL = strSQL & ", ReasonMedical = 0 "
					End If
					If Request.Form("txtReasonAge") = 1 Then
					strSQL = strSQL & ", ReasonAge = 1 "
					Else
					strSQL = strSQL & ", ReasonAge = 0 "
					End If
					If Request.Form("txtReasonHTN") = 1 Then
					strSQL = strSQL & ", ReasonHTN = 1 "
					Else
					strSQL = strSQL & ", ReasonHTN = 0 "
					End If
					If Request.Form("txtReasonLabs") = 1 Then
					strSQL = strSQL & ", ReasonLabs = 1 "
					Else
					strSQL = strSQL & ", ReasonLabs = 0 "
					End If
					If Request.Form("txtReasonABO") = 1 Then
					strSQL = strSQL & ", ReasonABO = 1 "
					Else
					strSQL = strSQL & ", ReasonABO = 0 "
					End If
					If Request.Form("txtReasonXMatch") = 1 Then
					strSQL = strSQL & ", ReasonXMatch = 1 "
					Else
					strSQL = strSQL & ", ReasonXMatch = 0 "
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
					If Request.Form("txtReasonRecUndecided") = 1 Then
					strSQL = strSQL & ", ReasonRecUndecided = 1 "
					Else
					strSQL = strSQL & ", ReasonRecUndecided = 0 "
					End If
					If Request.Form("txtReasonNS") = 1 Then
					strSQL = strSQL & ", ReasonNS = 1 "
					Else
					strSQL = strSQL & ", ReasonNS = 0 "
					End If

					If Len(Request.Form("txtDeferred"))=0 Then
						strSQL = strSQL & ", Deferred = Null"
					Else
						strSQL = strSQL & ", Deferred = '"
						strSQL = strSQL & Cstr(Request.Form("txtDeferred")) & "'"
					End If
					If Len(Request.Form("txtTransferred"))=0 Then
						strSQL = strSQL & ", Transferred = Null"
					Else
						strSQL = strSQL & ", Transferred = '"
						strSQL = strSQL & Cstr(Request.Form("txtTransferred")) & "'"
					End If
					strSQL = strSQL & ", TransferList = '" &Cstr(Request.Form("txtTransferList")) & "'"
					strSQL = strSQL & ", TransferReason = '" &Cstr(newstr(Request.Form("txtTransferReason"))) & "'"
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
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					strSQL = strSQL & "PatientStatus = '" &Cstr(Request.Form("txtPatientStatus")) & "'"
					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "


					'Create the command object
					Set objCmd4 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = strSQL
					objCmd4.CommandType = adCmdText

					'Execute the command
					objCmd4.Execute

					'Close and dereference database objects
					Set objCmd4 = Nothing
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
					objCmd5.Execute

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
					objCmd5.Execute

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
					objCmd5.Execute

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
					objCmd5.Execute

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
					objCmd5.Execute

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
					objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing

				End If

					objRS4.Close
					Set objRS4 = Nothing
		End If


					If not Len(objRS("DeathDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Died'"
					ElseIf 	not Len(objRS("Denied"))=0 or not Len(objRS("Transferred"))=0 Then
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
' * Step2: Display the Tx Committee list of a selected patient from scrollbar
' *******************************************************************************************************

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qDonorPreTxClinical"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute
					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="preTxOutcome.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("WLastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td colspan="2" bgcolor="#dbdbdb"><font face="Arial Black">Selection Conference Date</font></td>
								<td colspan="2" ><input type=text name=txtCommittee onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("Committee")%>></td>
								<td  ></td>
							
						</tr>
						<tr></tr>
						<tr>
								<td width="20%" bgcolor="#dbdbdb">Attendings</td>
								<td width="23%" bgcolor="#dbdbdb">Other Attendings</td>
								<td width="20%" bgcolor="#dbdbdb">Social Workers</td>
								<td width="17%" bgcolor="#dbdbdb">Dieticians</td>
								<td width="20%" bgcolor="#dbdbdb">Tx Coordinators</td>
						</tr>

						<%Set objRSMD =  Server.CreateObject("ADODB.Recordset")
							objRSMD.Open "Select * from Employees where Inactive=0 and Job='MD' Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSSW =  Server.CreateObject("ADODB.Recordset")
						    objRSSW.Open "Select * from Employees where Inactive=0 and Job='SW' Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSDiet =  Server.CreateObject("ADODB.Recordset")
						    objRSDiet.Open "Select * from Employees where Inactive=0 and Job='Dietician' Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSTx =  Server.CreateObject("ADODB.Recordset")
						    objRSTx.Open "Select * from Employees where Inactive=0 and (Job='Nurse' or Job='PCC') Order by  EmployLName, EmployFName", Oconn, 1, 3
									%>
						<tr>
							<td >
							<select name=txtMD1>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD1ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD1 maxlength=50 size=20 value="<%=objRS("OtherMD1")%>"></td>
							<td >
							<select name=txtSW1>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW1ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtDiet1>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet1ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtTxCoord1>
							<option></option>
							<%
							'Loop through the recordset adding each TxCoord to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord1ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>

						</tr>
						<tr>
							<td >
							<select name=txtMD2>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD2ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD2 maxlength=50 size=20 value="<%=objRS("OtherMD2")%>"></td>
							<td >
							<select name=txtSW2>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW2ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>

							<td >
							<select name=txtDiet2>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet2ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>

							<td >
							<select name=txtTxCoord2>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord2ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>

						</tr>
						<tr>
							<td >
							<select name=txtMD3>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD3ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD3 maxlength=50 size=20 value="<%=objRS("OtherMD3")%>"></td>
							<td >
							<select name=txtSW3>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW3ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtDiet3>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet3ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>

							<td >
							<select name=txtTxCoord3>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord3ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>

						</tr>

						<tr>
							<td >
							<select name=txtMD4>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS("MD4ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop

							'Close and dereference database objects
							objRSMD.Close
							Set objRSMD = Nothing

							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD4 maxlength=50 size=20 value="<%=objRS("OtherMD4")%>"></td>
							<td >
							<select name=txtSW4>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS("SW4ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop

							'Close and dereference database objects
							objRSSW.Close
							Set objRSSW = Nothing

							%>
							</select>
							</td>
							<td >
							<select name=txtDiet4>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS("Diet4ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop

							'Close and dereference database objects
							objRSDiet.Close
							Set objRSDiet = Nothing

							%>
							</select>
							</td>

							<td >
							<select name=txtTxCoord4>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS("TxCoord4ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop

							'Close and dereference database objects
							objRSTx.Close
							Set objRSTx = Nothing

							%>
							</select>
							</td>

						</tr>


						</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td width="30%" bgcolor="#dbdbdb"><font face="Arial Black">Approval Pending?</font></td>
								<td width="18%"><input type=radio name=txtPending value=Yes <% If objRS("Pending")="Yes" Then Response.Write "CHECKED"%>> Yes
													<input type=radio name=txtPending value=No <% If objRS("Pending")="No" Then Response.Write "CHECKED"%>> No</td>
								<td width="10%"  bgcolor="#dbdbdb">Date:</td>
								<td width="42%"><input type=text name=txtPendingDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("PendingDate")%>></td>
						</tr>
						<tr></tr>
						<tr>
								<td bgcolor="#dbdbdb">Items pending :</td>
								<td colspan="3"><textarea rows=3 cols=40 name=txtItemsPending><%=objRS("ItemsPending")%></textarea></td>
						</tr>


						</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>		<td width="20%" bgcolor="#dbdbdb"><font face="Arial Black">Approved?</font></td>
								<td width="20%"><input type=radio name=txtApproved value=Yes <% If objRS("Approved")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtApproved value=No <% If objRS("Approved")="No" Then Response.Write "CHECKED"%>> No</td>
								<td width="10%" bgcolor="#dbdbdb">Date:</td>
								<td width="50%" ><input type=text name=txtApprovalDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("ApprovalDate")%>></td>

						</tr>
						<tr></tr>
						<tr>
								<td bgcolor="#dbdbdb">Comments:</td>
								<td colspan="3"><textarea rows=3 cols=50 name=txtCommComments><%=objRS("CommComments")%></textarea></td>
						</tr>

						</table>
						<hr>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>	<td bgcolor="#dbdbdb" width="34%"><font face="Arial Black">F/U Evaluation Requested</font></td>
								<td align="right" width="7%"><input type=checkbox name="txtPsyReport" value=1 <%if objRS("PsyReport") then Response.Write "CHECKED"%>></td>
								<td width="30%">Psycho/social report</td>
								<td width="29%"><Select name=txtPsyReportFreq >
											<Option <% If objRS("PsyReportFreq")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PsyReportFreq")="monthly" Then Response.Write "Selected"%>>monthly
											<Option <% If objRS("PsyReportFreq")="every 3 months" Then Response.Write "Selected"%>>every 3 months
											<Option <% If objRS("PsyReportFreq")="every 6 months" Then Response.Write "Selected"%>>every 6 months
											<Option <% If objRS("PsyReportFreq")="yearly" Then Response.Write "Selected"%>>yearly
											<Option <% If objRS("PsyReportFreq")="every other year" Then Response.Write "Selected"%>>every other year
											</Select></td>
						</tr>
						<tr>	<td ></td>
								<td align="right"><input type=checkbox name="txtNutritionReport" value=1 <%if objRS("NutritionReport") then Response.Write "CHECKED"%>></td>
								<td>Nutrition report</td>
								<td><Select name=txtNutritionReportFreq >
											<Option <% If objRS("NutritionReportFreq")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("NutritionReportFreq")="monthly" Then Response.Write "Selected"%>>monthly
											<Option <% If objRS("NutritionReportFreq")="every 3 months" Then Response.Write "Selected"%>>every 3 months
											<Option <% If objRS("NutritionReportFreq")="every 6 months" Then Response.Write "Selected"%>>every 6 months
											<Option <% If objRS("NutritionReportFreq")="yearly" Then Response.Write "Selected"%>>yearly
											<Option <% If objRS("NutritionReportFreq")="every other year" Then Response.Write "Selected"%>>every other year
											</Select></td>
						</tr>
						<tr>	<td ></td>
								<td align="right"><input type=checkbox name="txtCardiacReport" value=1 <%if objRS("CardiacReport") then Response.Write "CHECKED"%>></td>
								<td>Cardiac Testing report</td>
								<td><Select name=txtCardiacReportFreq>
											<Option <% If objRS("CardiacReportFreq")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CardiacReportFreq")="monthly" Then Response.Write "Selected"%>>monthly
											<Option <% If objRS("CardiacReportFreq")="every 3 months" Then Response.Write "Selected"%>>every 3 months
											<Option <% If objRS("CardiacReportFreq")="every 6 months" Then Response.Write "Selected"%>>every 6 months
											<Option <% If objRS("CardiacReportFreq")="yearly" Then Response.Write "Selected"%>>yearly
											<Option <% If objRS("CardiacReportFreq")="every other year" Then Response.Write "Selected"%>>every other year
											</Select></td>
						</tr>
						<tr>	<td ></td>
								<td>Other:</td>
								<td ><input type=text name="txtOtherReport" maxlength=50 size=20 value="<%=objRS("OtherReport")%>"></td>
								<td><Select name=txtOtherReportFreq >
											<Option <% If objRS("OtherReportFreq")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("OtherReportFreq")="monthly" Then Response.Write "Selected"%>>monthly
											<Option <% If objRS("OtherReportFreq")="every 3 months" Then Response.Write "Selected"%>>every 3 months
											<Option <% If objRS("OtherReportFreq")="every 6 months" Then Response.Write "Selected"%>>every 6 months
											<Option <% If objRS("OtherReportFreq")="yearly" Then Response.Write "Selected"%>>yearly
											<Option <% If objRS("OtherReportFreq")="every other year" Then Response.Write "Selected"%>>every other year
											</Select></td>
						</tr>
						</table>
						<hr>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>	<td bgcolor="#dbdbdb" width="18%"><font face="Arial Black">Denied</font></td>
								<td bgcolor="#dbdbdb" width="5%" align="right">Date:</td>
								<td width="18%"><input type=text name=txtDenied onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("Denied")%>></td>
								<td bgcolor="#dbdbdb" width="12%">Reason(s):</td>
								<td width="47%">
								Medical<input type=checkbox name="txtReasonMedical" value=1 <%if objRS("ReasonMedical") then Response.Write "CHECKED"%>>
								Abnormal labs<input type=checkbox name="txtReasonLabs" value=1 <%if objRS("ReasonLabs") then Response.Write "CHECKED"%>>
								ABO incomp<input type=checkbox name="txtReasonABO" value=1 <%if objRS("ReasonABO") then Response.Write "CHECKED"%>>
								</td>
						</tr>
						<tr>	<td colspan="3"></td>
								<td colspan="2">
								Age<input type=checkbox name="txtReasonAge" value=1 <%if objRS("ReasonAge") then Response.Write "CHECKED"%>>
								Positive crossmatch<input type=checkbox name="txtReasonXMatch" value=1 <%if objRS("ReasonXMatch") then Response.Write "CHECKED"%>>
								Psychosocial<input type=checkbox name="txtReasonPsychSo" value=1 <%if objRS("ReasonPsychSo") then Response.Write "CHECKED"%>>
								</td>
						</tr>
						<tr></tr>
						<tr>	<td bgcolor="#dbdbdb" ><font face="Arial Black">Deferred</font></td>
								<td bgcolor="#dbdbdb" align="right">Date:</td>
								<td><input type=text name=txtDeferred size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("Deferred")%>></td>
								<td colspan="2">
								HTN<input type=checkbox name="txtReasonHTN" value=1 <%if objRS("ReasonHTN") then Response.Write "CHECKED"%>>
								Financial<input type=checkbox name="txtReasonFin" value=1 <%if objRS("ReasonFin") then Response.Write "CHECKED"%>>
								Smoking<input type=checkbox name="txtReasonSmoking" value=1 <%if objRS("ReasonSmoking") then Response.Write "CHECKED"%>>
								</td>
						</tr>
						<tr>	<td colspan="3"></td>
								<td colspan="2">
								Weight<input type=checkbox name="txtReasonWeight" value=1 <%if objRS("ReasonWeight") then Response.Write "CHECKED"%>>
								Recipient indecision<input type=checkbox name="txtReasonRecUndecided" value=1 <%if objRS("ReasonRecUndecided") then Response.Write "CHECKED"%>>
								Not stated<input type=checkbox name="txtReasonNS" value=1 <%if objRS("ReasonNS") then Response.Write "CHECKED"%>>
								</td>
						</tr>
						<tr>	<td colspan="3"></td>
								<td bgcolor="#dbdbdb">Other reason:</td>
								<td><input type=text name=txtOtherReason maxlength=50 size=30 value="<%=objRS("OtherReason")%>"></td>
						</tr>
						</table>
						<hr>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>	<td bgcolor="#dbdbdb" width="18%"><font face="Arial Black">Withdrew from UW Program</font></td>
								<td bgcolor="#dbdbdb" width="5%" align="right">Date:</td>
								<td width="18%"><input type=text name=txtTransferred size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("Transferred")%>></td>
								<td width="12%" bgcolor="#dbdbdb">Reason:</td>
								<td width="47%"><Select name=txtTransferList >
											<Option <% If objRS("TransferList")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TransferList")="Not interested" Then Response.Write "Selected"%>>Not interested
											<Option <% If objRS("TransferList")="Transferred to another medical center" Then Response.Write "Selected"%>>Transferred to another medical center
											<Option <% If objRS("TransferList")="Moved to another state" Then Response.Write "Selected"%>>Moved to another state
											<Option <% If objRS("TransferList")="No contact/response" Then Response.Write "Selected"%>>No contact/response
											<Option <% If objRS("TransferList")="Recipient had CAD tx" Then Response.Write "Selected"%>>Recipient had CAD tx
											<Option <% If objRS("TransferList")="Recipient had another LD tx" Then Response.Write "Selected"%>>Recipient had another LD tx
											<Option <% If objRS("TransferList")="Recipient withdrew" Then Response.Write "Selected"%>>Recipient withdrew
											<Option <% If objRS("TransferList")="Not stated" Then Response.Write "Selected"%>>Not stated
											</Select></td>
						</tr>
						<tr>	<td colspan="3"></td>
								<td bgcolor="#dbdbdb">Other</td>
								<td><input type=text name=txtTransferReason size=30 maxlength=50 value="<%=objRS("TransferReason")%>"></td>
						</tr>
					</Table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td bgcolor="#dbdbdb" width="20%"><font face="Arial Black">Patient Status</font></td>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select distinct * from PatientStatus order by status", Oconn, 1, 3
								%>
							<td ><Select name=txtPatientStatus >
							<option></option>
							<%
							'Loop through the recordset adding each status to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("Status")%>" <% If objRS("PatientStatus")=objRS4("Status") Then Response.Write "Selected"%> >
							<%=objRS4("Status")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							</td>

						</tr>
						
					</Table>
					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>

						</tr>
					</table>

		<%			'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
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

