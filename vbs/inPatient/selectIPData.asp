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

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><p>Admit Date: <font color="Red"><%=objRS2("AdmitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td ><p>Admit Reason: <font color="Red"><%=objRS2("Reason")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">

				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing
' *******************************************************************************************************
' * Step0: Patient newly discharged from hospital rounding screen
' *******************************************************************************************************
If Request.Form("Action") = "Discharged" Then
					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE InPatients SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtDischargeDate"))=0 Then
						strSQL = strSQL & ", DischargeDate = Null"
					Else
						strSQL = strSQL & ", DischargeDate = '"& Cstr(Request.Form("txtDischargeDate"))&"'"
					End If

					'Set the Where clause
					strSQL = strSQL & " Where (InPatientID =" & Request.QueryString("IPID")&") "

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
' * Step1: If the admission reason is pre-tx
' *******************************************************************************************************
If objRS2("Reason")="Pre-transplant complication" Then

	If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE InPatients SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtDischargeDate"))=0 Then
						strSQL = strSQL & ", DischargeDate = Null"
					Else
						strSQL = strSQL & ", DischargeDate = '"& Cstr(Request.Form("txtDischargeDate"))&"'"
					End If

					strSQL = strSQL & ", Indication = '"& Cstr(newstr(Request.Form("txtIndication")))&"'"
					strSQL = strSQL & ", Disposition = '"& Cstr(newstr(Request.Form("txtDisposition"))) & "'"
					strSQL = strSQL & ", LocalContact = '" &Cstr(Request.Form("txtLocalContact")) & "' "
					strSQL = strSQL & ", DischargeSurgeonUPIN = '" &Cstr(Request.Form("cboUPIN")) & "'"
					strSQL = strSQL & ", InICU = '"& Cstr(Request.Form("txtInICU")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (InPatientID =" & Request.QueryString("IPID")&") "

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
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From InPatients Where InPatientID="&Request.QueryString("IPID")&" " , oConn, 1, 3%>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><form action="selectIPData.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td colspan="2"><p>To take patient off the In Patient list enter a discharge date</p></td>

						</tr>
						<tr></tr>
						<tr>
							<td width="28%" bgcolor="#dbdbdb"><p><font face="Arial Black" color="Purple">Discharge Date</font></p></td>
							<td width="32%"><input type=text name=txtDischargeDate size=10 onBlur="validate_date(this,'Date')" maxlength=10  value=<%=objRS("DischargeDate")%>></td>
							<td width="40%" bgcolor="#dbdbdb"><%If Len(objRS("DischargeDate"))>0 Then%>
							Length of Stay: <%=DateDiff("d", objRS("AdmitDate"), objRS("DischargeDate"))%> days
							<%End If%>
							</td>
						</tr>
						<tr></tr>
						<tr><td bgcolor="#dbdbdb"><p><font face="Arial Black">Discharge Attending</font></p></td>
							<td >
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
									%>
								<select name=cboUPIN>
								<option></option>
								<%
								'Loop through the recordset adding each coordinators to the combo box
								Do While Not objRS3.EOF%>
								<option value="<%=objRS3("UPIN")%>" <% If objRS("DischargeSurgeonUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
								<%=objRS3("Name")%></option>
								<%
								objRS3.MoveNext
								Loop

								'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								%>
								</select>
								</td>
								<td bgcolor="#dbdbdb">Admit Attending:
								<%If Len(objRS2("AdmitSurgeonUPIN"))>0 Then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings where (UPIN='"&Cstr(objRS("AdmitSurgeonUPIN"))&"') ", Oconn, 1, 3
									%>
								<%If not objRS3.EOF then response.write objRS3("Name")%>
								<%'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								End If%>
								</td>

						</tr>
						<tr></tr>
						<tr>
						<td colspan="3" >Was patient ever in ICU during this hospitalization?
						<input type=radio name=txtInICU value="Yes" <% If objRS("InICU")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtInICU value="No" <% If objRS("InICU")="No" Then Response.Write "CHECKED"%>> No
						</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"><p><font face="Arial Black">Indication</font></p></td>
							<td colspan="2"><textarea rows=2 cols=50 name=txtIndication><%=objRS("Indication")%></textarea></td>
						</tr>
						<tr></tr>
						<tr><td  bgcolor="#dbdbdb"><p><font face="Arial Black">Disposition</font></p></td>
							<td colspan="2"><textarea rows=2 cols=50 name=txtDisposition><%=objRS("Disposition")%></textarea></td>

						</tr>

						<tr></tr>
						<tr><td bgcolor="#dbdbdb"><p><font face="Arial Black">Local Contact</font></p></td>
								<td colspan="2"><textarea rows=2 cols=50 name=txtLocalContact><%=objRS("LocalContact")%></textarea></td>

						</tr>

							<td colspan="2">
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>

							<td<form target="report" action="../reports/DischargeNote.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
							<input type=hidden name=txtIPID value=<%=Request.QueryString("IPID")%>>
							<input type=submit name=btnSubmit value="Discharge Note"></form>
							</td>
						</tr>
					</table>

					<br>

			<%

' *******************************************************************************************************
' * Step2: If the admission reason is tx
' *******************************************************************************************************
ElseIf objRS2("Reason")="Transplant" Then

		If Request.Form("Action") = "UpdateL" Then
					'Add tx registration reminder for UNOS reporting
					'	If IsNull(objRS2("DischargeDate")) and Len(Request.Form("txtDischargeDate"))>0 Then
							'Set required variables
					'			adCmdText = 1

								'Start building the SQL string
					'			strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
					'			strValues = "Values (" &Request.QueryString("ID")& _
					'						",'"&Date& _
					'						"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'UNOS TRR reporting: patient discharged from liver transplant on "&CDate(Request.Form("txtDischargeDate"))&"'"

								'Create the command object
					'			Set objCmd = Server.CreateObject("ADODB.Command")

								'Set the command object properties
					'			Set objCmd.ActiveConnection = oConn
					'			objCmd.CommandText = strInsert &") "& strValues &")"
					'			objCmd.CommandType = adCmdText

								'Execute the command
					'			objCmd.Execute
								'Close and dereference database objects
					'			Set objCmd = Nothing
					'	End If

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE InPatients SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtDischargeDate"))=0 Then
						strSQL = strSQL & ", DischargeDate = Null"
					Else
						strSQL = strSQL & ", DischargeDate = '"& Cstr(Request.Form("txtDischargeDate"))&"'"
					End If
					strSQL = strSQL & ", Disposition = '"& Cstr(newstr(Request.Form("txtDisposition"))) & "'"
					strSQL = strSQL & ", LocalContact = '" &Cstr(Request.Form("txtLocalContact")) & "' "
					strSQL = strSQL & ", DischargeSurgeonUPIN = '" &Cstr(Request.Form("cboUPIN")) & "'"
					strSQL = strSQL & ", InICU = '"& Cstr(Request.Form("txtInICU")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (InPatientID =" & Request.QueryString("IPID")&") "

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
					strSQL = "UPDATE DischargeLTx SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					strSQL = strSQL & ", UnosPatientStatus = '"& Cstr(Request.Form("txtUnosPatientStatus")) & "'"
					strSQL = strSQL & ", AntiRejMed = '"& Cstr(Request.Form("txtAntiRejMed")) & "'"
					strSQL = strSQL & ", Immunosuppres = '"& Cstr(Request.Form("txtImmunosuppres")) & "'"
					If Request.Form("txtPhotopheresis")=1 Then
						strSQL = strSQL & ", Photopheresis = 1"
					Else
					strSQL = strSQL & ", Photopheresis = 0"
					End If
					If Request.Form("txtPlasmapheresis")=1 Then
						strSQL = strSQL & ", Plasmapheresis = 1"
					Else
					strSQL = strSQL & ", Plasmapheresis = 0"
					End If
					If Request.Form("txtTLI")=1 Then
						strSQL = strSQL & ", TLI = 1"
					Else
					strSQL = strSQL & ", TLI = 0"
					End If
					strSQL = strSQL & ", BioAntiViralType = '"& Cstr(Request.Form("txtBioAntiViralType")) & "'"
					strSQL = strSQL & ", OtherBioVaccine = '"& Cstr(Request.Form("txtOtherBioVaccine")) & "'"
					strSQL = strSQL & ", RejectionEpisode = '"& Cstr(Request.Form("txtRejectionEpisode")) & "'"
					strSQL = strSQL & ", LBiopsy = '"& Cstr(Request.Form("txtLBiopsy")) & "'"
					strSQL = strSQL & ", PathDx = '"& Cstr(Request.Form("txtPathDx")) & "'"
					strSQL = strSQL & ", PathDxSpecify = '"& Cstr(Request.Form("txtPathDxSpecify")) & "'"
					strSQL = strSQL & ", BioAntiViral = '"& Cstr(Request.Form("txtBioAntiViral")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (InPatientID =" & Request.QueryString("IPID")&") "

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					If Len(Request.Form("txtDeathDate"))=0 Then
						strSQL = strSQL & "DeathDate = Null"
					Else
						strSQL = strSQL & "DeathDate = '"& Cstr(Request.Form("txtDeathDate"))&"'"
					End If

					strSQL = strSQL & ", CauseDeath ='"&Cstr(Request.Form("txtCauseDeath")) & "' "
					strSQL = strSQL & ", DeathSpec = '" &Cstr(Request.Form("txtDeathSpec")) & "' "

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

					'Close and dereference database objects
					Set objCmd3 = Nothing

					Set objRS2 = objCmd2.Execute
				End If

		If Request.Form("Action") = "UpdateKP" Then

					'Add tx registration reminder for UNOS reporting
					'	If IsNull(objRS2("DischargeDate")) and Len(Request.Form("txtDischargeDate"))>0 Then
							'Set required variables
					'			adCmdText = 1

								'Start building the SQL string
					'			strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
					'			strValues = "Values (" &Request.QueryString("ID")& _
					'						",'"&Date& _
					'						"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'UNOS TRR reporting: patient discharged from transplant on "&CDate(Request.Form("txtDischargeDate"))&"'"

								'Create the command object
					'			Set objCmd = Server.CreateObject("ADODB.Command")

							'Set the command object properties
				'			Set objCmd.ActiveConnection = oConn
				'			objCmd.CommandText = strInsert &") "& strValues &")"
				'			objCmd.CommandType = adCmdText

							'Execute the command
				'			objCmd.Execute
							'Close and dereference database objects
				'			Set objCmd = Nothing
				'	End If


				'Set required variables
				adCmdText = 1

				'Start building the SQL string to update insurance table
				strSQL = "UPDATE InPatients SET "
					'Add the value to the SQL string
				strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtDischargeDate"))=0 Then
						strSQL = strSQL & ", DischargeDate = Null"
					Else
						strSQL = strSQL & ", DischargeDate = '"& Cstr(Request.Form("txtDischargeDate"))&"'"
					End If
					strSQL = strSQL & ", Disposition = '"& Cstr(Request.Form("txtDisposition")) & "'"
					strSQL = strSQL & ", LocalContact = '" &Cstr(Request.Form("txtLocalContact")) & "' "
					strSQL = strSQL & ", DischargeSurgeonUPIN = '" &Cstr(Request.Form("cboUPIN")) & "'"
					strSQL = strSQL & ", InICU = '"& Cstr(Request.Form("txtInICU")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (InPatientID =" & Request.QueryString("IPID")&") "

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
					strSQL = "UPDATE DischargeKPTx SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					strSQL = strSQL & ", UnosPatientStatus = '"& Cstr(Request.Form("txtUnosPatientStatus")) & "'"
					strSQL = strSQL & ", KTreatedRej = '"& Cstr(Request.Form("txtKTreatedRej")) & "'"
					strSQL = strSQL & ", KBiopsy = '"& Cstr(Request.Form("txtKBiopsy")) & "'"
					strSQL = strSQL & ", BANFF = '"& Cstr(Request.Form("txtBANFF")) & "'"
					strSQL = strSQL & ", PTreatedRej = '"& Cstr(Request.Form("txtPTreatedRej")) & "'"
					strSQL = strSQL & ", PBiopsy = '"& Cstr(Request.Form("txtPBiopsy")) & "'"
					strSQL = strSQL & ", AntiRejMed = '"& Cstr(Request.Form("txtAntiRejMed")) & "'"
					strSQL = strSQL & ", Immunosuppres = '"& Cstr(Request.Form("txtImmunosuppres")) & "'"

					strSQL = strSQL & ", Photopheresis = "&Cint(Request.Form("txtPhotopheresis"))&" "
					strSQL = strSQL & ", Plasmapheresis = "&Cint(Request.Form("txtPlasmapheresis"))&" "
					strSQL = strSQL & ", TLI = "&Cint(Request.Form("txtTLI"))&" "

					strSQL = strSQL & ", BioAntiViralType = '"& Cstr(Request.Form("txtBioAntiViralType")) & "'"
					strSQL = strSQL & ", OtherBioVaccine = '"& Cstr(Request.Form("txtOtherBioVaccine")) & "'"
					strSQL = strSQL & ", BioAntiViral = '"& Cstr(Request.Form("txtBioAntiViral")) & "'"

					strSQL = strSQL & ", Urine = '"& Cstr(Request.Form("txtUrine")) & "'"
					strSQL = strSQL & ", Dialysis = '"& Cstr(Request.Form("txtDialysis")) & "'"
					strSQL = strSQL & ", CrDecline = '"& Cstr(Request.Form("txtCrDecline")) & "'"
					strSQL = strSQL & ", PGraft = '" &Cstr(Request.Form("txtPGraft")) & "' "
					strSQL = strSQL & ", PRemoved = '" &Cstr(Request.Form("txtPRemoved")) & "' "
					If Len(Request.Form("txtDatePRemoved"))=0 Then
						strSQL = strSQL & ", DatePRemoved = Null"
					Else
						strSQL = strSQL & ", DatePRemoved = '"& Cstr(Request.Form("txtDatePRemoved"))&"'"
					End If
					If Len(Request.Form("txtDateInsulin"))=0 Then
						strSQL = strSQL & ", DateInsulin = Null"
					Else
						strSQL = strSQL & ", DateInsulin = '"& Cstr(Request.Form("txtDateInsulin"))&"'"
					End If
					If Len(Request.Form("txtInsulinUnits"))=0 Then
						strSQL = strSQL & ", InsulinUnits = Null"
					Else
						strSQL = strSQL & ", InsulinUnits = "& CInt(Request.Form("txtInsulinUnits"))
					End If
					strSQL = strSQL & ", STUnits = '" &Cstr(Request.Form("txtSTUnits")) & "' "
					strSQL = strSQL & ", MedSugar = '" &Cstr(Request.Form("txtMedSugar")) & "' "
					strSQL = strSQL & ", MethodInsulin = '" &Cstr(Request.Form("txtMethodInsulin")) & "' "
					strSQL = strSQL & ", MethodDiet = '" &Cstr(Request.Form("txtMethodDiet")) & "' "
					strSQL = strSQL & ", MethodNoTreat = '" &Cstr(Request.Form("txtMethodNoTreat")) & "' "


					'Set the Where clause
					strSQL = strSQL & " Where (InPatientID =" & Request.QueryString("IPID")&") "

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					If Len(Request.Form("txtDeathDate"))=0 Then
						strSQL = strSQL & "DeathDate = Null"
					Else
						strSQL = strSQL & "DeathDate = '"& Cstr(Request.Form("txtDeathDate"))&"'"
					End If

					strSQL = strSQL & ", CauseDeath ='"&Cstr(Request.Form("txtCauseDeath")) & "' "
					strSQL = strSQL & ", DeathSpec = '" &Cstr(Request.Form("txtDeathSpec")) & "' "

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

					'Close and dereference database objects
					Set objCmd3 = Nothing

					Set objRS2 = objCmd2.Execute
				End If


			If objRS2("Program")="Liver" Then

				Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From DischargeLTx Where InPatientID="&Request.QueryString("IPID")&" " , oConn, 1, 3%>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="selectIPData.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="UpdateL"></td>
							<td colspan="2"><p>To take patient off the In Patient list enter a discharge date</p></td>

						</tr>
						<tr>
							<td width="28%" bgcolor="#dbdbdb"><p><font face="Arial Black" color="Purple">Discharge Date</font></p></td>
							<td width="32%"><input type=text name=txtDischargeDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS2("DischargeDate")%>></td>
							<td width="40%" bgcolor="#dbdbdb"><%If Len(objRS2("DischargeDate"))>0 Then%>
							Length of Stay: <%=DateDiff("d", objRS2("AdmitDate"), objRS2("DischargeDate"))%> days
							<%End If%>
							</td>
						</tr>
						<tr></tr>
						<tr><td bgcolor="#dbdbdb"><p><font face="Arial Black">Discharge Attending</font></p></td>
							<td >
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
									%>
								<select name=cboUPIN>
								<option></option>
								<%
								'Loop through the recordset adding each coordinators to the combo box
								Do While Not objRS3.EOF%>
								<option value="<%=objRS3("UPIN")%>" <% If objRS2("DischargeSurgeonUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
								<%=objRS3("Name")%></option>
								<%
								objRS3.MoveNext
								Loop

								'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								%>
								</select>
								</td>
								<td bgcolor="#dbdbdb">Admit Attending:
								<%If Len(objRS2("AdmitSurgeonUPIN"))>0 Then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings where (UPIN='"&Cstr(objRS2("AdmitSurgeonUPIN"))&"') ", Oconn, 1, 3
									%>
								<%If not objRS3.EOF then response.write objRS3("Name")%>
								<%'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								End If%>
								</td>

						</tr>
					</table>
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td width="15%" bgcolor="#dbdbdb"><font color="Purple">Patient Status</td>
							<td width="45%">
									<Select name="txtUnosPatientStatus">
											<Option <% If objRS("UnosPatientStatus")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("UnosPatientStatus")="Living" Then Response.Write "Selected"%>>Living
											<Option <% If objRS("UnosPatientStatus")="Dead" Then Response.Write "Selected"%>>Dead
											<Option <% If objRS("UnosPatientStatus")="Retransplanted" Then Response.Write "Selected"%>>Retransplanted


									</Select></td>
							<td width="20%" bgcolor="#dbdbdb"><font color="Purple">If dead, Date of death</td>
							<td width="20%"><input type=text name=txtDeathDate size=8 onBlur="validate_date(this,'Date')" maxlength=10
									value=<%=objRS2("DeathDate")%>></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Cause of Death</td>
							<td colspan="2"  bgcolor="#dbdbdb"><font color="Purple">Specify</td>
						</tr>
						<tr>


							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from CauseOfDeath order by Description", oConn, 1, 3
								%>
							<td colspan="2" ><select name=txtCauseDeath>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("Code")&" - "& objRS1("Description")%>" <% If objRS2("CauseDeath")=objRS1("Code")&" - "&objRS1("Description") Then Response.Write "Selected"%>>
							<%=objRS1("Code")&" - "& objRS1("Description")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
							<td colspan="2" ><input type=text name=txtDeathSpec size=22
									value="<%=objRS2("DeathSpec")%>"></td>
						</tr>
						<tr></tr>
					<tr>
					<td bgcolor="#dbdbdb" colspan="2">Was patient ever in ICU during this hospitalization?</td>
						<td colspan="2" ><input type=radio name=txtInICU value="Yes" <% If objRS2("InICU")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtInICU value="No" <% If objRS2("InICU")="No" Then Response.Write "CHECKED"%>> No
						</td>
					</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td width="25%"><p><font face="Arial Black">Immunosuppressive Information</font></p></td>
							<td width="56%" bgcolor="#dbdbdb"><font color="Purple">Are any medications given currently for maintenance or anti-rejection?</td>
							<td width="19%"><input type=radio name=txtAntiRejMed value="Yes" <% If objRS("AntiRejMed")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtAntiRejMed value="No" <% If objRS("AntiRejMed")="No" Then Response.Write "CHECKED"%>> No</td>

					</tr>
					<tr></tr>
					<tr><td ></td>
						<td bgcolor="#dbdbdb"><font color="Purple">Since transplanted, did the patient participate in any clinical research protocol for Immunosuppression?</td>
						<td ><input type=radio name=txtImmunosuppres value="Yes" <% If objRS("Immunosuppres")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtImmunosuppres value="No" <% If objRS("Immunosuppres")="No" Then Response.Write "CHECKED"%>> No
											</td>
					</TR>

					</table>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td><p><font face="Arial Black"><font color="Purple">Biological/Anti-viral Therapy</font></p></td>
							<td colspan="2"><input type=radio name=txtBioAntiViral value=Yes <% If objRS("BioAntiViral")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtBioAntiViral value=No <% If objRS("BioAntiViral")="No" Then Response.Write "CHECKED"%>> No
										<input type=radio name=txtBioAntiViral value="Unknown/Cannot disclose" <% If objRS("BioAntiViral")="Unknown/Cannot disclose" Then Response.Write "CHECKED"%>> Unknown/Cannot disclose</td>


					</tr>
					<tr></tr>
					<tr><td width="25%"></td>
							<td width="25%" bgcolor="#dbdbdb"><font color="Purple">Bio Anti Viral Type</td>
							<td width="50%"><Select name="txtBioAntiViralType">
											<Option <% If objRS("BioAntiViralType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("BioAntiViralType")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS("BioAntiViralType")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS("BioAntiViralType")="Gamimune" Then Response.Write "Selected"%>>Gamimune
											<Option <% If objRS("BioAntiViralType")="Gammagard" Then Response.Write "Selected"%>>Gammagard
											<Option <% If objRS("BioAntiViralType")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS("BioAntiViralType")="Valgancyclovir" Then Response.Write "Selected"%>>Valgancyclovir
											<Option <% If objRS("BioAntiViralType")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS("BioAntiViralType")="Lamivudine" Then Response.Write "Selected"%>>Lamivudine
											<Option <% If objRS("BioAntiViralType")="Valacyclovir" Then Response.Write "Selected"%>>Valacyclovir
											<Option <% If objRS("BioAntiViralType")="Flu Vaccine" Then Response.Write "Selected"%>>Flu Vaccine
											<Option <% If objRS("BioAntiViralType")="Other, Specify" Then Response.Write "Selected"%>>Other, Specify
											
									</Select></td>

					</tr>
					<tr></tr>
					<tr>	<td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Other</td>
							<td><input type=text name=txtOtherBioVaccine size=30 maxlength=50 value="<%=objRS("OtherBioVaccine")%>"></td>

					</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td width="25%"><p><font face="Arial Black">Other Therapies</font></p></td>
							<td width="30%" bgcolor="#dbdbdb"><font color="Purple">Photopheresis</td>
							<td width="45%"><input type=checkbox name=txtPhotopheresis value=1
										<% If objRS("Photopheresis") then Response.Write "Checked"%>></td>

					</tr>
					<tr></tr>
					<tr>	<td></td>
							<td bgcolor="#dbdbdb">Plasmapheresis</td>
							<td><input type=checkbox name=txtPlasmapheresis value=1
										<% If objRS("Plasmapheresis") then Response.Write "Checked"%>></td>

					</tr>
					<tr></tr>
					<tr>	<td></td>
							<td bgcolor="#dbdbdb">Total Lymphoid Irradiation(TLI)</td>
							<td><input type=checkbox name=txtTLI value=1
										<% If objRS("TLI") then Response.Write "Checked"%>></td>

					</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td width="25%"><p><font face="Arial Black">Pathology</font></p></td>
							<td width="75%" bgcolor="#dbdbdb">Confirmed liver diagnosis at hospital discharge</td>

					</tr>
					<tr>	<td></td>
							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from LDiagnosis", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtPathDx>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("LDxCode")&" - "& objRS1("LDx")%>" <% If objRS("PathDx")=objRS1("LDxCode")&" - "& objRS1("LDx") Then Response.Write "Selected"%>>
							<%=objRS1("LDxCode")&" - "& objRS1("LDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
					</tr>
					<tr><td></td>
						<td>Specify:<input type=text name=txtPathDxSpecify maxlength=50 size=44 value="<%=objRS("PathDxSpecify")%>"></td>
					</tr>
					<tr></tr>
					<tr><td ><p><font face="Arial Black">Liver Rejection</font></p></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Any acute rejection episodes between tx and discharge?
							<Select name="txtRejectionEpisode">
											<Option <% If objRS("RejectionEpisode")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("RejectionEpisode")="Yes, at least one episode treated with anti-rejection agent" Then Response.Write "Selected"%>>Yes, at least one episode treated with anti-rejection agent
											<Option <% If objRS("RejectionEpisode")="Yes, none treated with additional anti-rejection agent" Then Response.Write "Selected"%>>Yes, none treated with additional anti-rejection agent
											<Option <% If objRS("RejectionEpisode")="No" Then Response.Write "Selected"%>>No

									</Select></td>


					</tr>
					<tr></tr>
					<tr><td ></td>
						<td bgcolor="#dbdbdb"><font color="Purple">Was biopsy done to confirm rejection?
						<Select name="txtLBiopsy">
											<Option <% If objRS("LBiopsy")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LBiopsy")="Biopsy not done" Then Response.Write "Selected"%>>Biopsy not done
											<Option <% If objRS("LBiopsy")="Yes, rejection confirmed" Then Response.Write "Selected"%>>Yes, rejection confirmed
											<Option <% If objRS("LBiopsy")="Yes, rejection not confirmed" Then Response.Write "Selected"%>>Yes, rejection not confirmed

									</Select></td>

					</TR>

					<tr><td><p><font face="Arial Black">Disposition</font></p></td>
							<td ><textarea rows=2 cols=50 name=txtDisposition><%=objRS2("Disposition")%></textarea></td>

					</tr>

					<tr><td><p><font face="Arial Black">Local Contact</font></p></td>
							<td ><textarea rows=2 cols=50 name=txtLocalContact><%=objRS2("LocalContact")%></textarea></td>

					</tr>
					</table>

					<table>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
							<td><form target="report" action="../reports/DischargeNote.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
			<input type=hidden name=txtIPID value=<%=Request.QueryString("IPID")%>>
			<input type=submit name=btnSubmit value="Discharge Note"></form></td>
						</tr>
					</table>
			<%ElseIf objRS2("Program")="Kidney/Pancreas" then
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From DischargeKPTx Where InPatientID="&Request.QueryString("IPID")&" " , oConn, 1, 3%>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="selectIPData.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="UpdateKP"></td>
							<td colspan="2"><p>To take patient off the In Patient list enter a discharge date</p></td>

						</tr>
						<tr>
							<td width="28%" bgcolor="#dbdbdb"><p><font face="Arial Black" color="Purple">Discharge Date</font></p></td>
							<td width="32%"><input type=text name=txtDischargeDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS2("DischargeDate")%>></td>
							<td width="40%" bgcolor="#dbdbdb"><%If Len(objRS2("DischargeDate"))>0 Then%>
							Length of Stay: <%=DateDiff("d", objRS2("AdmitDate"), objRS2("DischargeDate"))%> days
							<%End If%>
							</td>
						</tr>
						<tr></tr>
						<tr><td bgcolor="#dbdbdb"><p><font face="Arial Black">Discharge Attending</font></p></td>
							<td >
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
									%>
								<select name=cboUPIN>
								<option></option>
								<%
								'Loop through the recordset adding each coordinators to the combo box
								Do While Not objRS3.EOF%>
								<option value="<%=objRS3("UPIN")%>" <% If objRS2("DischargeSurgeonUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
								<%=objRS3("Name")%></option>
								<%
								objRS3.MoveNext
								Loop

								'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								%>
								</select>
								</td>
								<td bgcolor="#dbdbdb">Admit Attending:
								<%If Len(objRS2("AdmitSurgeonUPIN"))>0 Then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings where (UPIN='"&Cstr(objRS2("AdmitSurgeonUPIN"))&"') ", Oconn, 1, 3
									%>
								<%If not objRS3.EOF then response.write objRS3("Name")%>
								<%'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								End If%>
								</td>

						</tr>
					</table>
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td width="15%" bgcolor="#dbdbdb"><font color="Purple">Patient Status</td>
							<td width="45%">
									<Select name="txtUnosPatientStatus">
											<Option <% If objRS("UnosPatientStatus")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("UnosPatientStatus")="Living" Then Response.Write "Selected"%>>Living
											<Option <% If objRS("UnosPatientStatus")="Dead" Then Response.Write "Selected"%>>Dead
											<Option <% If objRS("UnosPatientStatus")="Retransplanted" Then Response.Write "Selected"%>>Retransplanted

									</Select></td>
							<td width="20%" bgcolor="#dbdbdb"><font color="Purple">If dead, Date of death</td>
							<td width="20%"><input type=text name=txtDeathDate size=8 onBlur="validate_date(this,'Date')" maxlength=10
									value=<%=objRS2("DeathDate")%>></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Cause of Death</td>
							<td colspan="2"  bgcolor="#dbdbdb"><font color="Purple">Specify</td>
						</tr>
						<tr>


							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from CauseOfDeath order by Description", oConn, 1, 3
								%>
							<td colspan="2" ><select name=txtCauseDeath>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("Code")&" - "& objRS1("Description")%>" <% If objRS2("CauseDeath")=objRS1("Code")&" - "&objRS1("Description") Then Response.Write "Selected"%>>
							<%=objRS1("Code")&" - "& objRS1("Description")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
							<td colspan="2" ><input type=text name="txtDeathSpec" size=22 maxlength=50
									value="<%=objRS2("DeathSpec")%>"></td>
						</tr>
						<tr></tr>
					<tr>
					<td bgcolor="#dbdbdb" colspan="2">Was patient ever in ICU during this hospitalization?</td>
						<td colspan="2" ><input type=radio name=txtInICU value="Yes" <% If objRS2("InICU")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtInICU value="No" <% If objRS2("InICU")="No" Then Response.Write "CHECKED"%>> No
						</td>
					</tr>
					</table>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td width="25%"><p><font face="Arial Black">Immunosuppressive Information</font></p></td>
							<td width="55%" bgcolor="#dbdbdb"><font color="Purple">Are any medications given currently for maintenance or anti-rejection?</td>
							<td width="20
							%"><input type=radio name=txtAntiRejMed value="Yes" <% If objRS("AntiRejMed")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtAntiRejMed value="No" <% If objRS("AntiRejMed")="No" Then Response.Write "CHECKED"%>> No</td>

					</tr>
					<tr></tr>
					<tr><td ></td>
						<td bgcolor="#dbdbdb"><font color="Purple">Since transplanted, did the patient participate in any clinical research protocol for Immunosuppression?</td>
						<td ><input type=radio name=txtImmunosuppres value="Yes" <% If objRS("Immunosuppres")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtImmunosuppres value="No" <% If objRS("Immunosuppres")="No" Then Response.Write "CHECKED"%>> No
											</td>
					</TR>

					</table>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td width="25%"><p><font face="Arial Black">Other therapy</font></p></td>
							<td width="40%" bgcolor="#dbdbdb"><font color="Purple">Photopheresis</td>
							<td width="35%"><input type=radio name=txtPhotopheresis value=1 <% If objRS("Photopheresis")=True Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtPhotopheresis value=0 <% If objRS("Photopheresis")=False Then Response.Write "CHECKED"%>> No</td>

					</tr>
					<tr></tr>
					<tr>	<td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Plasmapheresis</td>
							<td><input type=radio name=txtPlasmapheresis value=1 <% If objRS("Plasmapheresis")=True Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtPlasmapheresis value=0 <% If objRS("Plasmapheresis")=False Then Response.Write "CHECKED"%>> No</td>

					</tr>
					<tr></tr>
					<tr>	<td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Total Lymphoid Irradiation(TLI)</td>
							<td><input type=radio name=txtTLI value=1 <% If objRS("TLI")=True Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtTLI value=0 <% If objRS("TLI")=False Then Response.Write "CHECKED"%>> No</td>

					</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td><p><font face="Arial Black"><font color="Purple">Biological/Anti-viral Therapy</font></p></td>
							<td colspan="2"><input type=radio name=txtBioAntiViral value=Yes <% If objRS("BioAntiViral")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtBioAntiViral value=No <% If objRS("BioAntiViral")="No" Then Response.Write "CHECKED"%>> No
										<input type=radio name=txtBioAntiViral value="Unknown/Cannot disclose" <% If objRS("BioAntiViral")="Unknown/Cannot disclose" Then Response.Write "CHECKED"%>> Unknown/Cannot disclose</td>


					</tr>
					<tr></tr>
					<tr><td width="25%"></td>
							<td width="25%" bgcolor="#dbdbdb"><font color="Purple">Bio Anti Viral Type</td>
							<td width="50%"><Select name="txtBioAntiViralType">
											<Option <% If objRS("BioAntiViralType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("BioAntiViralType")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS("BioAntiViralType")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS("BioAntiViralType")="Gamimune" Then Response.Write "Selected"%>>Gamimune
											<Option <% If objRS("BioAntiViralType")="Gammagard" Then Response.Write "Selected"%>>Gammagard
											<Option <% If objRS("BioAntiViralType")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS("BioAntiViralType")="Valgancyclovir" Then Response.Write "Selected"%>>Valgancyclovir
											<Option <% If objRS("BioAntiViralType")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS("BioAntiViralType")="Lamivudine" Then Response.Write "Selected"%>>Lamivudine
											<Option <% If objRS("BioAntiViralType")="Valacyclovir" Then Response.Write "Selected"%>>Valacyclovir
											<Option <% If objRS("BioAntiViralType")="Flu Vaccine" Then Response.Write "Selected"%>>Flu Vaccine
											<Option <% If objRS("BioAntiViralType")="Other, Specify" Then Response.Write "Selected"%>>Other, Specify
											
									</Select></td>
					</tr>
					<tr></tr>

					<tr>	<td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Other</td>
							<td><input type=text name=txtOtherBioVaccine size=30 maxlength=50 value="<%=objRS("OtherBioVaccine")%>"></td>

					</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>

					<tr>
					<td width="25%"><p><font face="Arial Black">Kidney Functions</font></p></td>
					<td width="55%" bgcolor="#dbdbdb"><font color="Purple">Kidney produced >40 ml of urine in first 24 hours?</td>
						<td width="20%"><input type=radio name=txtUrine value="Yes" <% If objRS("Urine")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtUrine value="No" <% If objRS("Urine")="No" Then Response.Write "CHECKED"%>> No
						</td>
					</tr>
					<tr></tr>
					<tr>
					<td></td>
					<td bgcolor="#dbdbdb"><font color="Purple">Patient needed dialysis within first week?</td>
						<td ><input type=radio name=txtDialysis value="Yes" <% If objRS("Dialysis")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtDialysis value="No" <% If objRS("Dialysis")="No" Then Response.Write "CHECKED"%>> No
						</td>
					</tr>
					<tr></tr>
					<tr>
					<td></td>
					<td bgcolor="#dbdbdb"><font color="Purple">Creatinine decline by 25% or more in first 24 hours on 2 separate samples taken within the first 24 hours?</td>
						<td ><input type=radio name=txtCrDecline value="Yes" <% If objRS("CrDecline")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtCrDecline value="No" <% If objRS("CrDecline")="No" Then Response.Write "CHECKED"%>> No
						</td>
					</tr>
					<tr></tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td ><p><font face="Arial Black">Kidney Rejection Information</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Any acute rejection episodes between tx and discharge?</td>

				</tr>
					<tr><td ></td>
						<td colspan="2"><Select name="txtKTreatedRej">
											<Option <% If objRS("KTreatedRej")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KTreatedRej")="Yes, at least one episode treated with anti-rejection agent" Then Response.Write "Selected"%>>Yes, at least one episode treated with anti-rejection agent
											<Option <% If objRS("KTreatedRej")="Yes, none treated with additional anti-rejection agent" Then Response.Write "Selected"%>>Yes, none treated with additional anti-rejection agent
											<Option <% If objRS("KTreatedRej")="No" Then Response.Write "Selected"%>>No

									</Select></td>

					</tr>

					<tr></tr>
					<tr><td ></td>
						<td bgcolor="#dbdbdb"><font color="Purple">Was biopsy done to confirm rejection?</td>
						<td><Select name="txtKBiopsy">
											<Option <% If objRS("KBiopsy")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KBiopsy")="Biopsy not done" or objRS("KBiopsy")="No" Then Response.Write "Selected"%>>Biopsy not done
											<Option <% If objRS("KBiopsy")="Yes, rejection confirmed" Then Response.Write "Selected"%>>Yes, rejection confirmed
											<Option <% If objRS("KBiopsy")="Yes, rejection not confirmed" Then Response.Write "Selected"%>>Yes, rejection not confirmed

									</Select></td>

					</TR>

					<tr></tr>
					<tr><td width="25%"></td>
						<td bgcolor="#dbdbdb" width="40%">BANFF Level</td>
						<td width="35%"><Select name=txtBANFF>
											<Option <% If objRS("BANFF")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("BANFF")="Stage 1A" Then Response.Write "Selected"%>>Stage 1A
											<Option <% If objRS("BANFF")="Stage 1B" Then Response.Write "Selected"%>>Stage 1B
											<Option <% If objRS("BANFF")="Stage 2" Then Response.Write "Selected"%>>Stage 2
											<Option <% If objRS("BANFF")="Stage 3" Then Response.Write "Selected"%>>Stage 3
											</Select></td>
					</TR>
					<tr></tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
					<td width="25%"><p><font face="Arial Black">Pancreas Functions</font></p></td>
					<td  bgcolor="#dbdbdb"><font color="Purple">Pancreas Graft Status:</td>
					<td colspan="2" ><input type=radio name=txtPGraft value=Functionning <% If objRS("PGraft")="Functionning" Then Response.Write "CHECKED"%>>Functionning
							<input type=radio name=txtPGraft value="Partial Function" <% If objRS("PGraft")="Partial Function" Then Response.Write "CHECKED"%>>Partial Function
										<input type=radio name=txtPGraft value=Failed <% If objRS("PGraft")="Failed" Then Response.Write "CHECKED"%>>Failed</td>
					</tr>
					<tr></tr>
					<tr><td></td>
						  <td  bgcolor="#dbdbdb" ><font color="Purple">Pancreas graft removed:</td>
						<td colspan="2"><Select name=txtPRemoved>
											<Option <% If objRS("PRemoved")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PRemoved")="Yes" Then Response.Write "Selected"%>>Yes
											<Option <% If objRS("PRemoved")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("PRemoved")="Unk" Then Response.Write "Selected"%>>Unk
											</Select>
							<font color="Purple">If Yes, date:<input type=text name=txtDatePRemoved size=11 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("DatePRemoved")%>></td>
						<tr></tr>
						<tr><td></td>
						    <td colspan="3" bgcolor="#dbdbdb"><font color="Purple">Date insulin/medication first resumed:
							<input type=text name=txtDateInsulin size=13 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("DateInsulin")%>></td>
						<tr></tr>
						<tr>
						<td  width="25%"></td>
						    <td  width="30%" bgcolor="#dbdbdb"><font color="Purple">Method of blood sugar control:
							<td  width="20%"><font color="Purple">Insulin</td>
							<td  width="25%"><input type=radio name=txtMethodInsulin value=Yes <% If objRS("MethodInsulin")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtMethodInsulin value=No <% If objRS("MethodInsulin")="No" Then Response.Write "CHECKED"%>>No</td>
							</tr>
						<tr></tr>
						<tr><td colspan="2"></td>
						    <td ><font color="Purple">Oral medication</td>
							<td><input type=radio name=txtMedSugar value=Yes <% If objRS("MedSugar")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtMedSugar value=No <% If objRS("MedSugar")="No" Then Response.Write "CHECKED"%>>No</td>
							</tr>
						<tr></tr>
						<tr><td colspan="2"></td>
						    <td ><font color="Purple">Diet</td>
							<td><input type=radio name=txtMethodDiet value=Yes <% If objRS("MethodDiet")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtMethodDiet value=No <% If objRS("MethodDiet")="No" Then Response.Write "CHECKED"%>>No</td>
							</tr>
						<tr></tr>
						<tr><td colspan="2"></td>
						    <td ><font color="Purple">No treatment</td>
							<td><input type=radio name=txtMethodNoTreat value=Yes <% If objRS("MethodNoTreat")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtMethodNoTreat value=No <% If objRS("MethodNoTreat")="No" Then Response.Write "CHECKED"%>>No</td>
							</tr>

						<tr></tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td ><p><font face="Arial Black">Pancreas Rejection Information</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Any acute rejection episodes between tx and discharge?</td>

				</tr>
					<tr><td ></td>
						<td colspan="2"><Select name="txtPTreatedRej">
											<Option <% If objRS("PTreatedRej")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PTreatedRej")="Yes, at least one episode treated with anti-rejection agent" Then Response.Write "Selected"%>>Yes, at least one episode treated with anti-rejection agent
											<Option <% If objRS("PTreatedRej")="Yes, none treated with additional anti-rejection agent" Then Response.Write "Selected"%>>Yes, none treated with additional anti-rejection agent
											<Option <% If objRS("PTreatedRej")="No" Then Response.Write "Selected"%>>No

									</Select></td>

					</tr>

					<tr></tr>
					<tr><td width="25%"></td>
						<td width="40%" bgcolor="#dbdbdb"><font color="Purple">Was biopsy done to confirm rejection?</td>
						<td width="35%"><Select name="txtPBiopsy">
											<Option <% If objRS("PBiopsy")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PBiopsy")="Biopsy not done" or objRS("PBiopsy")="No" Then Response.Write "Selected"%>>Biopsy not done
											<Option <% If objRS("PBiopsy")="Yes, rejection confirmed" Then Response.Write "Selected"%>>Yes, rejection confirmed
											<Option <% If objRS("PBiopsy")="Yes, rejection not confirmed" Then Response.Write "Selected"%>>Yes, rejection not confirmed

									</Select></td>

					</TR>

					<tr></tr>
					</table>

				<Table border=0 cellpadding="0" cellspacing="0" width="100%">

					<tr><td width="25%"><p><font face="Arial Black">Disposition</font></p></td>
							<td width="75%"><textarea rows=2 cols=50 name=txtDisposition><%=objRS2("Disposition")%></textarea></td>

					</tr>

					<tr><td><p><font face="Arial Black">Local Contact</font></p></td>
							<td ><textarea rows=2 cols=50 name=txtLocalContact><%=objRS2("LocalContact")%></textarea></td>

					</tr>
					</table>

					<table>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
							<td><form target="report" action="../reports/DischargeNote.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
			<input type=hidden name=txtIPID value=<%=Request.QueryString("IPID")%>>
			<input type=submit name=btnSubmit value="Discharge Note"></form>
							</td>
						</tr>
					</table>
			<%End If%>
					<br>


			<%
' *******************************************************************************************************
' * Step3: If the admission reason is post-tx
' *******************************************************************************************************
ElseIf objRS2("Reason")="Post-transplant complication" Then

		If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE InPatients SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtDischargeDate"))=0 Then
						strSQL = strSQL & ", DischargeDate = Null"
					Else
						strSQL = strSQL & ", DischargeDate = '"& Cstr(Request.Form("txtDischargeDate"))&"'"
					End If

					strSQL = strSQL & ", Indication = '"& Cstr(Request.Form("txtIndication"))&"'"
					strSQL = strSQL & ", Disposition = '"& Cstr(Request.Form("txtDisposition")) & "'"
					strSQL = strSQL & ", LocalContact = '" &Cstr(Request.Form("txtLocalContact")) & "' "
					strSQL = strSQL & ", DischargeSurgeonUPIN = '" &Cstr(Request.Form("cboUPIN")) & "'"
					strSQL = strSQL & ", InICU = '"& Cstr(Request.Form("txtInICU")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (InPatientID =" & Request.QueryString("IPID")&") "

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
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From InPatients Where InPatientID="&Request.QueryString("IPID")&" " , oConn, 1, 3%>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="selectIPData.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update"></td>
							<td colspan="2"><p>To take patient off the In Patient list enter a discharge date</p></td>

						</tr>
						<tr>
							<td width="28%" bgcolor="#dbdbdb"><p><font face="Arial Black">Discharge Date</font></p></td>
							<td width="32%"><input type=text name=txtDischargeDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("DischargeDate")%>></td>
							<td width="40%" bgcolor="#dbdbdb"><%If Len(objRS("DischargeDate"))>0 Then%>
							Length of Stay: <%=DateDiff("d", objRS("AdmitDate"), objRS("DischargeDate"))%> days
							<%End If%>
							</td>
						</tr>
						<tr></tr>
						<tr><td bgcolor="#dbdbdb"><p><font face="Arial Black">Discharge Attending</font></p></td>
							<td >
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
									%>
								<select name=cboUPIN>
								<option></option>
								<%
								'Loop through the recordset adding each coordinators to the combo box
								Do While Not objRS3.EOF%>
								<option value="<%=objRS3("UPIN")%>" <% If objRS("DischargeSurgeonUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
								<%=objRS3("Name")%></option>
								<%
								objRS3.MoveNext
								Loop

								'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								%>
								</select>
								</td>
								<td bgcolor="#dbdbdb">Admit Attending:
								<%If Len(objRS2("AdmitSurgeonUPIN"))>0 Then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings where (UPIN='"&Cstr(objRS("AdmitSurgeonUPIN"))&"') ", Oconn, 1, 3
									%>
								<%If not objRS3.EOF then response.write objRS3("Name")%>
								<%'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								End If%>
								</td>

						</tr>
						<tr></tr>
						<tr>
						<td colspan="3" >Was patient ever in ICU during this hospitalization?
						<input type=radio name=txtInICU value="Yes" <% If objRS("InICU")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtInICU value="No" <% If objRS("InICU")="No" Then Response.Write "CHECKED"%>> No
						</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"><p><font face="Arial Black">Indication</font></p></td>
							<td colspan="2"><textarea rows=2 cols=50 name=txtIndication><%=objRS("Indication")%></textarea></td>
						</tr>
						<tr></tr>
						<tr><td  bgcolor="#dbdbdb"><p><font face="Arial Black">Disposition</font></p></td>
							<td colspan="2"><textarea rows=2 cols=50 name=txtDisposition><%=objRS("Disposition")%></textarea></td>

						</tr>

						<tr></tr>
						<tr><td bgcolor="#dbdbdb"><p><font face="Arial Black">Local Contact</font></p></td>
								<td colspan="2"><textarea rows=2 cols=50 name=txtLocalContact><%=objRS("LocalContact")%></textarea></td>

						</tr>
						<tr>

							<td colspan="2">
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
							<td><form target="report" action="../reports/DischargeNote.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
								<input type=hidden name=txtIPID value=<%=Request.QueryString("IPID")%>>
								<input type=submit name=btnSubmit value="Discharge Note"></form></td>
								</tr>
					</table>

					<br>


			<%
' *******************************************************************************************************
' * Step4: If the admission reason is donor
' *******************************************************************************************************
ElseIf objRS2("Reason")="Donor" Then

	If Request.Form("Action") = "UpdateL" Then

					'Add tx registration reminder for UNOS reporting
						If IsNull(objRS2("DischargeDate")) and Len(Request.Form("txtDischargeDate"))>0 Then
							'Set required variables
								adCmdText = 1

								'Start building the SQL string
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&Date& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'UNOS LDR reporting: living donor discharged on "&CDate(Request.Form("txtDischargeDate"))&"'"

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
					strSQL = "UPDATE InPatients SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtDischargeDate"))=0 Then
						strSQL = strSQL & ", DischargeDate = Null"
					Else
						strSQL = strSQL & ", DischargeDate = '"& Cstr(Request.Form("txtDischargeDate"))&"'"
					End If

					strSQL = strSQL & ", Disposition = '"& Cstr(newstr(Request.Form("txtDisposition"))) & "'"
					strSQL = strSQL & ", LocalContact = '" &Cstr(Request.Form("txtLocalContact")) & "' "
					strSQL = strSQL & ", DischargeSurgeonUPIN = '" &Cstr(Request.Form("cboUPIN")) & "'"
					strSQL = strSQL & ", InICU = '"& Cstr(Request.Form("txtInICU")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (InPatientID =" & Request.QueryString("IPID")&") "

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
					strSQL = "UPDATE DischargeLDonor SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					strSQL = strSQL & ", LProcedure = '"& Cstr(Request.Form("txtLProcedure")) & "'"
					strSQL = strSQL & ", BileLeak = '"& Cstr(Request.Form("txtBileLeak")) & "'"
					strSQL = strSQL & ", HepResection = '"& Cstr(Request.Form("txtHepResection")) & "'"
					strSQL = strSQL & ", AbdAbscess = '"& Cstr(Request.Form("txtAbdAbscess")) & "'"
					strSQL = strSQL & ", LFailure = '"& Cstr(Request.Form("txtLFailure")) & "'"
					strSQL = strSQL & ", AddUNOS = '"& Cstr(Request.Form("txtAddUNOS")) & "'"
					strSQL = strSQL & ", Transfusion = '"& Cstr(Request.Form("txtTransfusion")) & "'"
					strSQL = strSQL & ", Infection = '"& Cstr(Request.Form("txtInfection")) & "'"
					strSQL = strSQL & ", PulmEmbolism = '"& Cstr(Request.Form("txtPulmEmbolism")) & "'"
					strSQL = strSQL & ", ReturnOR = '"& Cstr(Request.Form("txtReturnOR")) & "'"
					strSQL = strSQL & ", RecoverOutUS = '"& Cstr(Request.Form("txtRecoverOutUS")) & "'"
					strSQL = strSQL & ", RecoverCountry = '"& Cstr(Request.Form("txtRecoverCountry")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (InPatientID =" & Request.QueryString("IPID")&") "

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


		If Len(Request.Form("cboRecipientID"))>0 Then
					'Open LivingDonors table check if donor and recipient already in a record then update
					'else create a new one
					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select* from LivingDonors where DonorPatientID="&Request.QueryString("ID")&" and PatientID="&Request.Form("cboRecipientID")&" ", oConn, 1, 3

					If objRS1.EOF Then
						'Set required variables
						adCmdText = 1

						'Start building the SQL string
						strInsert = "Insert into LivingDonors (PatientID, DonorPatientID, ReUnrelated, Specify, Organ, Donated) "&_
						"Values (" &CStr(Request.Form("cboRecipientID")) & "," &CStr(Request.QueryString("ID"))&",'" & Cstr(Request.Form("txtRelated")) & "', '"& Cstr(Request.Form("txtRelation")) & "', 'Liver', 'Yes')"


						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing
					Else

						'Set required variables
						adCmdText = 1

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE LivingDonors SET "

						'Add the value to the SQL string
						strSQL = strSQL & " ReUnrelated = '" & Cstr(Request.Form("txtRelated")) & "'"
						strSQL = strSQL & ", Specify = '"& Cstr(Request.Form("txtRelation")) & "'"
						strSQL = strSQL & ", Organ = 'Liver'"
						strSQL = strSQL & ", Donated = 'Yes'"
						'Set the Where clause
						strSQL = strSQL & " Where DonorPatientID="&Request.QueryString("ID")&" and PatientID="&Request.Form("cboRecipientID")&" "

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

					objRS1.Close
					set objRS1 = Nothing
			End If
					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					If Len(Request.Form("txtDeathDate"))=0 Then
						strSQL = strSQL & "DeathDate = Null"
					Else
						strSQL = strSQL & "DeathDate = '"& Cstr(Request.Form("txtDeathDate"))&"'"
					End If

					strSQL = strSQL & ", CauseDeath ='"&Cstr(Request.Form("txtCauseDeath")) & "' "
					strSQL = strSQL & ", DeathSpec = '" &Cstr(Request.Form("txtDeathSpec")) & "' "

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

					'Close and dereference database objects
					Set objCmd3 = Nothing

					Set objRS2 = objCmd2.Execute


				ElseIf Request.Form("Action") = "UpdateKP" Then

					'Add tx registration reminder for UNOS reporting
						If IsNull(objRS2("DischargeDate")) and Len(Request.Form("txtDischargeDate"))>0 Then
							'Set required variables
								adCmdText = 1

								'Start building the SQL string
								strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
								strValues = "Values (" &Request.QueryString("ID")& _
											",'"&Date& _
											"','" &objRS2("EmployFName")&" "&objRS2("EmployLName")& "', 'UNOS LDR reporting: living donor discharged on "&CDate(Request.Form("txtDischargeDate"))&"'"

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
					strSQL = "UPDATE InPatients SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtDischargeDate"))=0 Then
						strSQL = strSQL & ", DischargeDate = Null"
					Else
						strSQL = strSQL & ", DischargeDate = '"& Cstr(Request.Form("txtDischargeDate"))&"'"
					End If

					strSQL = strSQL & ", Disposition = '"& Cstr(Request.Form("txtDisposition")) & "'"
					strSQL = strSQL & ", LocalContact = '" &Cstr(Request.Form("txtLocalContact")) & "' "
					strSQL = strSQL & ", DischargeSurgeonUPIN = '" &Cstr(Request.Form("cboUPIN")) & "'"
					strSQL = strSQL & ", InICU = '"& Cstr(Request.Form("txtInICU")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (InPatientID =" & Request.QueryString("IPID")&") "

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
					strSQL = "UPDATE DischargeKPDonor SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					If Len(Request.Form("txtSystolicDischarge"))=0 Then
						strSQL = strSQL & ", SystolicDischarge = Null"
					Else
						strSQL = strSQL & ", SystolicDischarge = "& Cdbl(Request.Form("txtSystolicDischarge"))
					End If
					strSQL = strSQL & ", SystolicDischargeST = '"& Cstr(Request.Form("txtSystolicDischargeST")) & "'"
					If Len(Request.Form("txtDiastolicDischarge"))=0 Then
						strSQL = strSQL & ", DiastolicDischarge = Null"
					Else
						strSQL = strSQL & ", DiastolicDischarge = "& Cdbl(Request.Form("txtDiastolicDischarge"))
					End If
					strSQL = strSQL & ", DiastolicDischargeST = '"& Cstr(Request.Form("txtDiastolicDischargeST")) & "'"
					strSQL = strSQL & ", Vascular = '"& Cstr(Request.Form("txtVascular")) & "'"
					strSQL = strSQL & ", VascularYes = '"& Cstr(Request.Form("txtVascularYes")) & "'"
					strSQL = strSQL & ", VascularSpecify = '"& Cstr(Request.Form("txtVascularSpecify")) & "'"
					strSQL = strSQL & ", OtherComplication = '"& Cstr(Request.Form("txtOtherComplication")) & "'"
					strSQL = strSQL & ", OtherComplicationYes = '"& Cstr(Request.Form("txtOtherComplicationYes")) & "'"
					strSQL = strSQL & ", OtherComplicationSpecify = '"& Cstr(Request.Form("txtOtherComplicationSpecify")) & "'"
					strSQL = strSQL & ", ReopReason = '"& Cstr(Request.Form("txtReopReason")) & "'"
					strSQL = strSQL & ", ReopReasonSpecify = '"& Cstr(Request.Form("txtReopReasonSpecify")) & "'"
					strSQL = strSQL & ", ReturnOR = '"& Cstr(Request.Form("txtReturnOR")) & "'"
					strSQL = strSQL & ", Readmit = '"& Cstr(Request.Form("txtReadmit")) & "'"
					strSQL = strSQL & ", ReadmitYes = '"& Cstr(Request.Form("txtReadmitYes")) & "'"
					strSQL = strSQL & ", ReadmitSpecify = '"& Cstr(Request.Form("txtReadmitSpecify")) & "'"
					strSQL = strSQL & ", Hypertension = '"& Cstr(Request.Form("txtHypertension")) & "'"
					strSQL = strSQL & ", MaritalStatus = '"& Cstr(Request.Form("txtMaritalStatus")) & "'"
					strSQL = strSQL & ", STSerumCr = '" &Cstr(Request.Form("txtSTSerumCr")) & "' "
					If Len(Request.Form("txtSerumCr"))=0 Then
						strSQL = strSQL & ", SerumCr = Null"
					Else
						strSQL = strSQL & ", SerumCr = "& CDbl(Request.Form("txtSerumCr"))
					End If
					strSQL = strSQL & ", UrineProtein = '" &Cstr(Request.Form("txtUrineProtein")) & "' "
					strSQL = strSQL & ", ProteinRatio = '" &Cstr(Request.Form("txtProteinRatio")) & "' "
					If Len(Request.Form("txtLabDate"))=0 Then
						strSQL = strSQL & ", LabDate = Null"
					Else
						strSQL = strSQL & ", LabDate = '"& Cstr(Request.Form("txtLabDate"))&"'"
					End If
					If Len(Request.Form("txtRecoveryDate"))=0 Then
						strSQL = strSQL & ", RecoveryDate = Null"
					Else
						strSQL = strSQL & ", RecoveryDate = '"& Cstr(Request.Form("txtRecoveryDate"))&"'"
					End If

					'Set the Where clause
					strSQL = strSQL & " Where (InPatientID =" & Request.QueryString("IPID")&") "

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

			If Len(Request.Form("cboRecipientID"))>0 Then
					'Open LivingDonors table check if donor and recipient already in a record then update
					'else create a new one
					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select* from LivingDonors where DonorPatientID="&Request.QueryString("ID")&" and PatientID="&Request.Form("cboRecipientID")&" ", oConn, 1, 3

					If objRS1.EOF Then
						'Set required variables
						adCmdText = 1

						'Start building the SQL string
						strInsert = "Insert into LivingDonors (PatientID, DonorPatientID, ReUnrelated, Specify, Organ, Donated) "&_
						"Values (" &CStr(Request.Form("cboRecipientID")) & "," &CStr(Request.QueryString("ID"))&",'" & Cstr(Request.Form("txtRelated")) & "', '"& Cstr(Request.Form("txtRelation")) & "', 'Kidney', 'Yes')"


						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing
					Else

						'Set required variables
						adCmdText = 1

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE LivingDonors SET "

						'Add the value to the SQL string
						strSQL = strSQL & " ReUnrelated = '" & Cstr(Request.Form("txtRelated")) & "'"
						strSQL = strSQL & ", Specify = '"& Cstr(Request.Form("txtRelation")) & "'"
						strSQL = strSQL & ", Organ = 'Kidney'"
						strSQL = strSQL & ", Donated = 'Yes'"
						'Set the Where clause
						strSQL = strSQL & " Where DonorPatientID="&Request.QueryString("ID")&" and PatientID="&Request.Form("cboRecipientID")&" "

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

					objRS1.Close
					set objRS1 = Nothing
			End If


					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					If Len(Request.Form("txtDeathDate"))=0 Then
						strSQL = strSQL & "DeathDate = Null"
					Else
						strSQL = strSQL & "DeathDate = '"& Cstr(Request.Form("txtDeathDate"))&"'"
					End If

					strSQL = strSQL & ", DeathSpec = '" &Cstr(Request.Form("txtDeathSpec")) & "' "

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

					'Close and dereference database objects
					Set objCmd3 = Nothing

					Set objRS2 = objCmd2.Execute
				End If

				If objRS2("Program")="Liver" Then
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From DischargeLDonor Where InPatientID="&Request.QueryString("IPID")&" " , oConn, 1, 3%>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="selectIPData.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="UpdateL"></td>
							<td colspan="2"><p>To take patient off the In Patient list enter a discharge date</p></td>

						</tr>
						<tr>
							<td width="28%" bgcolor="#dbdbdb"><p><font face="Arial Black">Discharge Date</font></p></td>
							<td width="32%"><input type=text name=txtDischargeDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS2("DischargeDate")%>></td>
							<td width="40%" bgcolor="#dbdbdb"><%If Len(objRS2("DischargeDate"))>0 Then%>
							Length of Stay: <%=DateDiff("d", objRS2("AdmitDate"), objRS2("DischargeDate"))%> days
							<%End If%>
							</td>
						</tr>
						<tr></tr>
						<tr><td bgcolor="#dbdbdb"><p><font face="Arial Black">Discharge Attending</font></p></td>
							<td >
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
									%>
								<select name=cboUPIN>
								<option></option>
								<%
								'Loop through the recordset adding each coordinators to the combo box
								Do While Not objRS3.EOF%>
								<option value="<%=objRS3("UPIN")%>" <% If objRS2("DischargeSurgeonUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
								<%=objRS3("Name")%></option>
								<%
								objRS3.MoveNext
								Loop

								'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								%>
								</select>
								</td>
								<td bgcolor="#dbdbdb">Admit Attending:
								<%If Len(objRS2("AdmitSurgeonUPIN"))>0 Then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings where (UPIN='"&Cstr(objRS2("AdmitSurgeonUPIN"))&"') ", Oconn, 1, 3
									%>
								<%If not objRS3.EOF then response.write objRS3("Name")%>
								<%'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								End If
								%>
								</td>

						</tr>
					</table>
					<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select* from LivingDonors where DonorPatientID="&Request.QueryString("ID")&" and Donated='Yes' ", oConn, 1, 3

					If objRS1.EOF Then%>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="22%"><p><font face="Arial Black">Recipient info</font></p></td>

						<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select* from qRecipients", oConn, 1, 3%>

						<td width="6%" bgcolor="#dbdbdb">Name</td>
						<td width="22%"><select name=cboRecipientID>
						<option></option>
						<%
						'Loop through the recordset adding each recipient to the combo box
						Do While Not objRS3.EOF
						%>
						<option value="<%=objRS3("PatientID")%>">
						<%=objRS3("LastName")%>, <%=objRS3("FirstName")%></option>
						<%
						objRS3.MoveNext
						Loop
						objRS3.Close
						Set objRS3 = Nothing
						%>
						</select></td>
						<td width="12%" bgcolor="#dbdbdb">Relationship</td>
						<td width="38%" ><Select name=txtRelated >
							<Option >
							<Option value="Biological, blood related Parent" >Parent
							<Option value="Biological, blood related Child" >Child
							<Option value="Biological, blood related Identical Twin" >Identical Twin
							<Option value="Biological, blood related Full Sibling" >Full Sibling
							<Option value="Biological, blood related Half Sibling" >Half Sibling
							<Option value="Biological, blood related Other Relative" >Other Relative
							<Option value="Non-Biological, Spouse" >Spouse
							<Option value="Non-Biological, Life Partner">Life Partner
							<Option value="Non-Biological, Unrelated: Paired Exchange" >Unrelated:Paired Exchange
							<Option value="Non-Biological, Unrelated: Non-Directed Donation" >Unrelated:Anonymous Donation
							<Option value="Non-Biological, Living/Deceased Exchange" >Living/Deceased Exchange
							<Option value="Non-Biological, Unrelated: Domino">Unrelated:Domino
							<Option value="Non-Biological, Other Unrelated Directed Donation" >Other Unrelated Directed
							</Select></TD>
					</tr>
					<tr></tr>
					<tr><td colspan="3"></td>
						<td  bgcolor="#dbdbdb">Specify</td>
						<td><input type=text name=txtRelation size=11 maxlength=50> </TD>
					</tr>

					</table>
				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td width="22%"><p><font face="Arial Black">Recipient info</font></p></td>

						<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select* from qRecipients where (PatientID="&objRS1("PatientID")&")", oConn, 1, 3%>

						<td width="6%" bgcolor="#dbdbdb">Name</td>
						<td width="22%"><%=objRS3("FirstName")&" "&objRS3("LastName")%></td>

						<td width="12%" bgcolor="#dbdbdb">Relationship</td>
						<td width="38%" ><Select name=txtRelated >
							<Option <% If objRS1("ReUnrelated")="" Then Response.Write "Selected"%>>
							<Option value="Biological, blood related Parent"<% If objRS1("ReUnrelated")="Biological, blood related Parent" or objRS1("ReUnrelated")="Parent" Then Response.Write "Selected"%>>Parent
							<Option value="Biological, blood related Child"<% If objRS1("ReUnrelated")="Biological, blood related Child" or objRS1("ReUnrelated")="Child" Then Response.Write "Selected"%>>Child
							<Option value="Biological, blood related Identical Twin"<% If objRS1("ReUnrelated")="Biological, blood related Identical Twin" or objRS1("ReUnrelated")="Identical Twin" Then Response.Write "Selected"%>>Identical Twin
							<Option value="Biological, blood related Full Sibling"<% If objRS1("ReUnrelated")="Biological, blood related Full Sibling" or objRS1("ReUnrelated")="Full Sibling" Then Response.Write "Selected"%>>Full Sibling
							<Option value="Biological, blood related Half Sibling"<% If objRS1("ReUnrelated")="Biological, blood related Half Sibling" or objRS1("ReUnrelated")="Half Sibling" Then Response.Write "Selected"%>>Half Sibling
							<Option value="Biological, blood related Other Relative"<% If objRS1("ReUnrelated")="Biological, blood related Other Relative" or objRS1("ReUnrelated")="Other Relative" Then Response.Write "Selected"%>>Other Relative
							<Option value="Non-Biological, Spouse"<% If objRS1("ReUnrelated")="Non-Biological, Spouse" or objRS1("ReUnrelated")="Spouse: Unrelated" Then Response.Write "Selected"%>>Spouse: Unrelated
							<Option value="Non-Biological, Life Partner" <% If objRS1("ReUnrelated")="Non-Biological, Life Partner" Then Response.Write "Selected"%>>Life Partner
							<Option value="Non-Biological, Unrelated: Paired Exchange"<% If objRS1("ReUnrelated")="Non-Biological, Unrelated: Paired Exchange" or objRS1("ReUnrelated")="Unrelated:Paired Exchange" Then Response.Write "Selected"%>>Unrelated:Paired Exchange
							<Option value="Non-Biological, Unrelated: Non-Directed Donation"<% If objRS1("ReUnrelated")="Non-Biological, Unrelated: Non-Directed Donation" or objRS1("ReUnrelated")="Unrelated:Anonymous Donation" Then Response.Write "Selected"%>>Unrelated:Anonymous Donation
							<Option value="Non-Biological, Living/Deceased Exchange"<% If objRS1("ReUnrelated")="Non-Biological, Living/Deceased Exchange" Then Response.Write "Selected"%>>Living/Deceased Exchange
							<Option value="Non-Biological, Unrelated: Domino"<% If objRS1("ReUnrelated")="Non-Biological, Unrelated: Domino" Then Response.Write "Selected"%>>Unrelated:Domino
							<Option value="Non-Biological, Other Unrelated Directed Donation"<% If objRS1("ReUnrelated")="Non-Biological, Other Unrelated Directed Donation" or objRS1("ReUnrelated")="Other Specify: Unrelated" Then Response.Write "Selected"%>>Other Unrelated Directed
							</Select> &nbsp;</TD>
					</tr>
					<tr></tr>
					<tr><td colspan="3"></td>
						<td  bgcolor="#dbdbdb">Specify</td>
						<td><input type=text name=txtRelation size=11 maxlength=50
									value=<%=objRS1("Specify")%>> &nbsp;</TD>
					</tr>
					<%objRS1.Close
					set objRS1 = Nothing%>
					</table>
				<%End If%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr><td colspan="2"><p><font face="Arial Black">Donor Marital Status at Time of Donation</font></p></td>
						<td>><Select name=txtMaritalStatus >
							<Option <% If objRS("MaritalStatus")="" Then Response.Write "Selected"%>>
							<Option <% If objRS("MaritalStatus")="Single" Then Response.Write "Selected"%>>Single
							<Option <% If objRS("MaritalStatus")="Married" Then Response.Write "Selected"%>>Married
							<Option <% If objRS("MaritalStatus")="Divorced" Then Response.Write "Selected"%>>Divorced
							<Option <% If objRS("MaritalStatus")="Separated" Then Response.Write "Selected"%>>Separated
							<Option <% If objRS("MaritalStatus")="Life Partner" Then Response.Write "Selected"%>>Life Partner
							<Option <% If objRS("MaritalStatus")="Unknown" Then Response.Write "Selected"%>>Unknown
							</Select> </td>
					</tr>
					<tr><td ><p><font face="Arial Black">Liver Procedure</font></p></td>
						<td colspan="2">
									<Select name="txtLProcedure">
											<Option <% If objRS("LProcedure")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LProcedure")="Transabdominal" Then Response.Write "Selected"%>>Transabdominal
											<Option <% If objRS("LProcedure")="Laparoscopic" Then Response.Write "Selected"%>>Laparoscopic

									</Select></td>
					</tr>
					<tr><td width="20%"><p><font face="Arial Black">Complications</font></p></td>
						<td width="55%" bgcolor="#dbdbdb">Bile Leak</td>
						<td width="25%"><input type=radio name=txtBileLeak value="Yes" <% If objRS("BileLeak")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtBileLeak value="No" <% If objRS("BileLeak")="No" Then Response.Write "CHECKED"%>> No</td>

					</tr>
					<tr></tr>
					<tr><td ></td>
						<td  bgcolor="#dbdbdb">Requiring more Hepatic Resection</td>
						<td><input type=radio name=txtHepResection value="Yes" <% If objRS("HepResection")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtHepResection value="No" <% If objRS("HepResection")="No" Then Response.Write "CHECKED"%>> No</td>

					</tr>
					<tr></tr>
					<tr><td ></td>
						<td  bgcolor="#dbdbdb">Abdominal Abscess</td>
						<td><input type=radio name=txtAbdAbscess value="Yes" <% If objRS("AbdAbscess")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtAbdAbscess value="No" <% If objRS("AbdAbscess")="No" Then Response.Write "CHECKED"%>> No</td>

					</tr>
					<tr></tr>
					<tr><td ></td>
						<td  bgcolor="#dbdbdb">Liver Failure</td>
						<td><input type=radio name=txtLFailure value="Yes" <% If objRS("LFailure")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtLFailure value="No" <% If objRS("LFailure")="No" Then Response.Write "CHECKED"%>> No</td>

					</tr>
					<tr></tr>
					<tr><td ></td>
						<td  bgcolor="#dbdbdb">Added to UNOS liver transplant candidate waitng list</td>
						<td><input type=radio name=txtAddUNOS value="Yes" <% If objRS("AddUNOS")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtAddUNOS value="No" <% If objRS("AddUNOS")="No" Then Response.Write "CHECKED"%>> No</td>

					</tr>
					<tr></tr>
					<tr><td ></td>
						<td  bgcolor="#dbdbdb">Bleeding requiring transfusions</td>
						<td><Select name="txtTransfusion">
											<Option <% If objRS("Transfusion")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Transfusion")="None" Then Response.Write "Selected"%>>None
											<Option <% If objRS("Transfusion")="1-5" Then Response.Write "Selected"%>>1-5
											<Option <% If objRS("Transfusion")="6-10" Then Response.Write "Selected"%>>6-10
											<Option <% If objRS("Transfusion")=">10" Then Response.Write "Selected"%>>>10
											<Option <% If objRS("Transfusion")="Unknown" Then Response.Write "Selected"%>>Unknown
									</Select>
					</tr>
					<tr></tr>
					<tr><td ></td>
						<td  bgcolor="#dbdbdb">Infection During Hospitalization</td>
						<td><input type=radio name=txtInfection value="Yes" <% If objRS("Infection")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtInfection value="No" <% If objRS("Infection")="No" Then Response.Write "CHECKED"%>> No</td>

					</tr>
					<tr></tr>
					<tr><td ></td>
						<td  bgcolor="#dbdbdb">Pulmonary Embolism during Hospitalization</td>
						<td><input type=radio name=txtPulmEmbolism value="Yes" <% If objRS("PulmEmbolism")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtPulmEmbolism value="No" <% If objRS("PulmEmbolism")="No" Then Response.Write "CHECKED"%>> No</td>

					</tr>
					<tr></tr>
					<tr><td ></td>
						<td  bgcolor="#dbdbdb">Return to OR after recovery of donor organ</td>
						<td><input type=radio name=txtReturnOR value="Yes" <% If objRS("ReturnOR")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtReturnOR value="No" <% If objRS("ReturnOR")="No" Then Response.Write "CHECKED"%>> No</td>

					</tr>
					<tr></tr>
					<tr><td></td>
						<td bgcolor="#dbdbdb" >Was patient ever in ICU during this hospitalization?</td>
						<td><input type=radio name=txtInICU value="Yes" <% If objRS2("InICU")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtInICU value="No" <% If objRS2("InICU")="No" Then Response.Write "CHECKED"%>> No
						</td>
						</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td width="20%"><p><font face="Arial Black">Death</font></p></td>
						<td width="15%" bgcolor="#dbdbdb">Date of death</td>
						<td width="65%"><input type=text name=txtDeathDate size=8 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS2("DeathDate")%>></td>

					</tr>
					<tr></tr>
					<tr><td ></td>
						<td  bgcolor="#dbdbdb">Cause of death</td>
						<td><input type=radio name=txtCauseDeath value="Donation related" <% If objRS2("CauseDeath")="Donation related" Then Response.Write "CHECKED"%>> Donation related
							<input type=radio name=txtCauseDeath value="Other cause" <% If objRS2("CauseDeath")="Other cause" Then Response.Write "CHECKED"%>> Other cause specify:
							<input type=text name="txtDeathSpec" size=15 maxlength=50 value="<%=objRS2("DeathSpec")%>"></td>

					</tr>
					</table>

					<table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td width="20%"><p><font face="Arial Black">Organ Recovery</font></p></td>
						<td width="30%" bgcolor="#dbdbdb">Recovered outside the U.S.</td>
						<td width="50%"><input type=radio name=txtRecoverOutUS value="Yes" <% If objRS("RecoverOutUS")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtRecoverOutUS value="No" <% If objRS("RecoverOutUS")="No" Then Response.Write "CHECKED"%>> No</td>

					</tr>
					<tr></tr>
					<tr><td ></td>
						<td  bgcolor="#dbdbdb">If Yes, specify country</td>
						<td><input type=text name=txtRecoverCountry size=22 maxlength=50 value="<%=objRS("RecoverCountry")%>"></td>

					</tr>

					<tr><td><p><font face="Arial Black">Disposition</font></p></td>
							<td colspan="2"><textarea rows=2 cols=50 name=txtDisposition><%=objRS2("Disposition")%></textarea></td>

					</tr>

					<tr><td><p><font face="Arial Black">Local Contact</font></p></td>
							<td colspan="2"><textarea rows=2 cols=50 name=txtLocalContact><%=objRS2("LocalContact")%></textarea></td>

					</tr>
					</table>

					<table>
					<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
							<td><form target="report" action="../reports/DischargeNote.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
			<input type=hidden name=txtIPID value=<%=Request.QueryString("IPID")%>>
			<input type=submit name=btnSubmit value="Discharge Note"></form>	</td>
						</tr>
					</table>

			<%ElseIf objRS2("Program")="Kidney/Pancreas" Then
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From DischargeKPDonor Where InPatientID="&Request.QueryString("IPID")&" " , oConn, 1, 3%>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="selectIPData.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="UpdateKP"></td>
							<td colspan="2"><p>To take patient off the In Patient list enter a discharge date</p></td>

						</tr>
						<tr>
							<td width="22%" bgcolor="#dbdbdb"><p><font face="Arial Black">Discharge Date</font></p></td>
							<td width="39%"><input type=text name=txtDischargeDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS2("DischargeDate")%>></td>
							<td width="39%" bgcolor="#dbdbdb"><%If Len(objRS2("DischargeDate"))>0 Then%>
							Length of Stay: <%=DateDiff("d", objRS2("AdmitDate"), objRS2("DischargeDate"))%> days
							<%End If%>
							</td>
						</tr>
						<tr></tr>
						<tr><td bgcolor="#dbdbdb"><p><font face="Arial Black">Discharge Attending</font></p></td>
							<td >
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
									%>
								<select name=cboUPIN>
								<option></option>
								<%
								'Loop through the recordset adding each coordinators to the combo box
								Do While Not objRS3.EOF%>
								<option value="<%=objRS3("UPIN")%>" <% If objRS2("DischargeSurgeonUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
								<%=objRS3("Name")%></option>
								<%
								objRS3.MoveNext
								Loop

								'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								%>
								</select>
								</td>
								<td bgcolor="#dbdbdb">Admit Attending:
								<%If Len(objRS2("AdmitSurgeonUPIN"))>0 Then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select Name, UPIN from Attendings where (UPIN='"&Cstr(objRS2("AdmitSurgeonUPIN"))&"') ", Oconn, 1, 3
										%>
									<%If not objRS3.EOF then response.write objRS3("Name")%>
									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing

								End If %>
								</td>

						</tr>
					</table>

					<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from LivingDonors where DonorPatientID="&Request.QueryString("ID")&" and donated='Yes' ", oConn, 1, 3
					If objRS1.EOF Then%>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="22%"><p><font face="Arial Black">Recipient info</font></p></td>

						<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select* from qRecipients  ", oConn, 1, 3%>

						<td width="6%" bgcolor="#dbdbdb">Name</td>
						<td width="22%"><select name=cboRecipientID>
						<option></option>
						<%
						'Loop through the recordset adding each recipient to the combo box
						Do While Not objRS3.EOF
						%>
						<option value="<%=objRS3("PatientID")%>">
						<%=objRS3("LastName")%>, <%=objRS3("FirstName")%></option>
						<%
						objRS3.MoveNext
						Loop
						objRS3.Close
						Set objRS3 = Nothing
						%>
						</select></td>
						<td width="12%" bgcolor="#dbdbdb">Relationship</td>
						<td width="38%" ><Select name=txtRelated >
							<Option >
							<Option value="Biological, blood related Parent" >Parent
							<Option value="Biological, blood related Child" >Child
							<Option value="Biological, blood related Identical Twin" >Identical Twin
							<Option value="Biological, blood related Full Sibling" >Full Sibling
							<Option value="Biological, blood related Half Sibling" >Half Sibling
							<Option value="Biological, blood related Other Relative" >Other Relative
							<Option value="Non-Biological, Spouse" >Spouse
							<Option value="Non-Biological, Life Partner">Life Partner
							<Option value="Non-Biological, Unrelated: Paired Exchange" >Unrelated:Paired Exchange
							<Option value="Non-Biological, Unrelated: Non-Directed Donation" >Unrelated:Anonymous Donation
							<Option value="Non-Biological, Living/Deceased Exchange" >Living/Deceased Exchange
							<Option value="Non-Biological, Unrelated: Domino">Unrelated:Domino
							<Option value="Non-Biological, Other Unrelated Directed Donation" >Other Unrelated Directed
							</Select></TD>
					</tr>
					<tr></tr>
					<tr><td colspan="3"></td>
						<td  bgcolor="#dbdbdb">Specify</td>
						<td><input type=text name=txtRelation size=11 maxlength=50> </TD>
					</tr>
					</table>
					<%Else%>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="22%"><p><font face="Arial Black">Recipient info</font></p></td>

						<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select* from qRecipients where (PatientID="&objRS1("PatientID")&")", oConn, 1, 3%>

						<td width="6%" bgcolor="#dbdbdb">Name</td>
						<td width="22%"><%=objRS3("FirstName")&" "&objRS3("LastName")%></td>
						<td width="12%" bgcolor="#dbdbdb">Relationship</td>
						<td width="38%" ><Select name=txtRelated >
							<Option <% If objRS1("ReUnrelated")="" Then Response.Write "Selected"%>>
							<Option value="Biological, blood related Parent"<% If objRS1("ReUnrelated")="Biological, blood related Parent" or objRS1("ReUnrelated")="Parent" Then Response.Write "Selected"%>>Parent
							<Option value="Biological, blood related Child"<% If objRS1("ReUnrelated")="Biological, blood related Child" or objRS1("ReUnrelated")="Child" Then Response.Write "Selected"%>>Child
							<Option value="Biological, blood related Identical Twin"<% If objRS1("ReUnrelated")="Biological, blood related Identical Twin" or objRS1("ReUnrelated")="Identical Twin" Then Response.Write "Selected"%>>Identical Twin
							<Option value="Biological, blood related Full Sibling"<% If objRS1("ReUnrelated")="Biological, blood related Full Sibling" or objRS1("ReUnrelated")="Full Sibling" Then Response.Write "Selected"%>>Full Sibling
							<Option value="Biological, blood related Half Sibling"<% If objRS1("ReUnrelated")="Biological, blood related Half Sibling" or objRS1("ReUnrelated")="Half Sibling" Then Response.Write "Selected"%>>Half Sibling
							<Option value="Biological, blood related Other Relative"<% If objRS1("ReUnrelated")="Biological, blood related Other Relative" or objRS1("ReUnrelated")="Other Relative" Then Response.Write "Selected"%>>Other Relative
							<Option value="Non-Biological, Spouse"<% If objRS1("ReUnrelated")="Non-Biological, Spouse" or objRS1("ReUnrelated")="Spouse: Unrelated" Then Response.Write "Selected"%>>Spouse: Unrelated
							<Option value="Non-Biological, Life Partner" <% If objRS1("ReUnrelated")="Non-Biological, Life Partner" Then Response.Write "Selected"%>>Life Partner
							<Option value="Non-Biological, Unrelated: Paired Exchange"<% If objRS1("ReUnrelated")="Non-Biological, Unrelated: Paired Exchange" or objRS1("ReUnrelated")="Unrelated:Paired Exchange" Then Response.Write "Selected"%>>Unrelated:Paired Exchange
							<Option value="Non-Biological, Unrelated: Non-Directed Donation"<% If objRS1("ReUnrelated")="Non-Biological, Unrelated: Non-Directed Donation" or objRS1("ReUnrelated")="Unrelated:Anonymous Donation" Then Response.Write "Selected"%>>Unrelated:Anonymous Donation
							<Option value="Non-Biological, Living/Deceased Exchange"<% If objRS1("ReUnrelated")="Non-Biological, Living/Deceased Exchange" Then Response.Write "Selected"%>>Living/Deceased Exchange
							<Option value="Non-Biological, Unrelated: Domino"<% If objRS1("ReUnrelated")="Non-Biological, Unrelated: Domino" Then Response.Write "Selected"%>>Unrelated:Domino
							<Option value="Non-Biological, Other Unrelated Directed Donation"<% If objRS1("ReUnrelated")="Non-Biological, Other Unrelated Directed Donation" or objRS1("ReUnrelated")="Other Specify: Unrelated" Then Response.Write "Selected"%>>Other Unrelated Directed
							</Select> &nbsp;</TD>
					</tr>
					<tr></tr>
					<tr><td colspan="3"></td>
						<td  bgcolor="#dbdbdb">Specify</td>
						<td><input type=text name=txtRelation size=11 maxlength=50
									value="<%=objRS1("Specify")%>"> &nbsp;</TD>
					</tr>
					</table>
				<% End If
					objRS1.Close
					set objRS1 = Nothing%>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr><td width="50%"><p><font face="Arial Black">Donor Marital Status at Time of Donation</font></p></td>
						<td width="50%"><Select name=txtMaritalStatus >
							<Option <% If objRS("MaritalStatus")="" Then Response.Write "Selected"%>>
							<Option <% If objRS("MaritalStatus")="Single" Then Response.Write "Selected"%>>Single
							<Option <% If objRS("MaritalStatus")="Married" Then Response.Write "Selected"%>>Married
							<Option <% If objRS("MaritalStatus")="Divorced" Then Response.Write "Selected"%>>Divorced
							<Option <% If objRS("MaritalStatus")="Separated" Then Response.Write "Selected"%>>Separated
							<Option <% If objRS("MaritalStatus")="Life Partner" Then Response.Write "Selected"%>>Life Partner
							<Option <% If objRS("MaritalStatus")="Unknown" Then Response.Write "Selected"%>>Unknown
							</Select> </td>
					</tr>
					</table>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%">

					<tr><td width="22%"><p><font face="Arial Black">Blood Pressure</font></p></td>
						<td width="25%" bgcolor="#dbdbdb">Systolic at Discharge</td>
						<td width="20%"><input type=text name=txtSystolicDischarge size=8 value=<%=objRS("SystolicDischarge")%>>mmHg</td>
						<td width="5%" bgcolor="#dbdbdb">ST=</td>
						<td width="28%" align="left"><Select name="txtSystolicDischargeST">
											<Option <% If objRS("SystolicDischargeST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("SystolicDischargeST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("SystolicDischargeST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("SystolicDischargeST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("SystolicDischargeST")="Not done" Then Response.Write "Selected"%>>Not done

									</Select></td>
					</tr>
					<tr></tr>
					<tr><td ></td>
						<td bgcolor="#dbdbdb">Diastolic at Discharge</td>
						<td ><input type=text name=txtDiastolicDischarge size=8 value=<%=objRS("DiastolicDischarge")%>>mmHg</td>
						<td bgcolor="#dbdbdb">ST=</td>
						<td align="left"><Select name="txtDiastolicDischargeST">
											<Option <% If objRS("DiastolicDischargeST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DiastolicDischargeST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("DiastolicDischargeST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("DiastolicDischargeST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("DiastolicDischargeST")="Not done" Then Response.Write "Selected"%>>Not done

									</Select></td>
					</tr>
					</table>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td width="20%"><p><font face="Arial Black">Post-Op Complications (in first 6 weeks)</font></p></td>
						<td width="20%" bgcolor="#dbdbdb">Vascular:</td>
						<td width="60%"><input type=radio name=txtVascular value="Yes" <% If objRS("Vascular")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtVascular value="No" <% If objRS("Vascular")="No" Then Response.Write "CHECKED"%>> No
							<input type=radio name=txtVascular value="Unk" <% If objRS("Vascular")="Unk" Then Response.Write "CHECKED"%>> Unk
								If Yes:<Select name="txtVascularYes">
											<Option <% If objRS("VascularYes")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("VascularYes")="Renal Vein" Then Response.Write "Selected"%>>Renal Vein
											<Option <% If objRS("VascularYes")="Renal Artery" Then Response.Write "Selected"%>>Renal Artery
											<Option <% If objRS("VascularYes")="Aorta" Then Response.Write "Selected"%>>Aorta
											<Option <% If objRS("VascularYes")="Vena Cava" Then Response.Write "Selected"%>>Vena Cava
											<Option <% If objRS("VascularYes")="Pulmonary Embolus" Then Response.Write "Selected"%>>Pulmonary Embolus
											<Option <% If objRS("VascularYes")="Deep Vein Thrombosis" Then Response.Write "Selected"%>>Deep Vein Thrombosis
											<Option <% If objRS("VascularYes")="Other, specify" Then Response.Write "Selected"%>>Other, specify
										</Select>
								Specify:<input type=text name="txtVascularSpecify" size=45 value="<%=objRS("VascularSpecify")%>">
								</td>

					</tr>
					<tr></tr>
					<tr><td></td>
						<td bgcolor="#dbdbdb">Other Requiring Intervention:</td>
						<td><input type=radio name=txtOtherComplication value="Yes" <% If objRS("OtherComplication")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtOtherComplication value="No" <% If objRS("OtherComplication")="No" Then Response.Write "CHECKED"%>> No
							<input type=radio name=txtOtherComplication value="Unk" <% If objRS("OtherComplication")="Unk" Then Response.Write "CHECKED"%>> Unk
								If Yes:<Select name="txtOtherComplicationYes">
											<Option <% If objRS("OtherComplicationYes")="" Then Response.Write "Selected"%>>
											<Option value="Renal insufficiency requiring dialysis"<% If objRS("OtherComplicationYes")="Renal insufficiency requiring dialysis" Then Response.Write "Selected"%>>Renal insuf. req dialysis
											<Option <% If objRS("OtherComplicationYes")="Ascites" Then Response.Write "Selected"%>>Ascites
											<Option <% If objRS("OtherComplicationYes")="Line or IV complication" Then Response.Write "Selected"%>>Line or IV complication
											<Option <% If objRS("OtherComplicationYes")="Pneumothorax" Then Response.Write "Selected"%>>Pneumothorax
											<Option <% If objRS("OtherComplicationYes")="Pneumonia" Then Response.Write "Selected"%>>Pneumonia
											<Option <% If objRS("OtherComplicationYes")="Wound Complication" Then Response.Write "Selected"%>>Wound Complication
											<Option <% If objRS("OtherComplicationYes")="Brachial Nerve Injury" Then Response.Write "Selected"%>>Brachial Nerve Injury
											<Option <% If objRS("OtherComplicationYes")="Other, specify" Then Response.Write "Selected"%>>Other, specify
										</Select>
								Specify:<input type=text name="txtOtherComplicationSpecify" size=45 value="<%=objRS("OtherComplicationSpecify")%>">
								</td>

					</tr>
					<tr></tr>
					<tr><td ></td>
						<td  bgcolor="#dbdbdb">Reoperation:</td>
						<td><input type=radio name=txtReturnOR value="Yes" <% If objRS("ReturnOR")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtReturnOR value="No" <% If objRS("ReturnOR")="No" Then Response.Write "CHECKED"%>> No
							<input type=radio name=txtReturnOR value="Unk" <% If objRS("ReturnOR")="Unk" Then Response.Write "CHECKED"%>> Unk
							If Yes:<Select name="txtReopReason">
											<Option <% If objRS("ReopReason")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ReopReason")="Bleeding" Then Response.Write "Selected"%>>Bleeding
											<Option <% If objRS("ReopReason")="Hernia Repair" Then Response.Write "Selected"%>>Hernia Repair
											<Option <% If objRS("ReopReason")="Bowel Obstruction" Then Response.Write "Selected"%>>Bowel Obstruction
											<Option <% If objRS("ReopReason")="Vascular" Then Response.Write "Selected"%>>Vascular
											<Option <% If objRS("ReopReason")="Other, specify" Then Response.Write "Selected"%>>Other, specify
										</Select>
								Specify:<input type=text name="txtReopReasonSpecify" size=45 value="<%=objRS("ReopReasonSpecify")%>">
								</td>
					</tr>
					<tr></tr>
					<tr><td ></td>
						<td  bgcolor="#dbdbdb">Readmission:</td>
						<td><input type=radio name=txtReadmit value="Yes" <% If objRS("Readmit")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtReadmit value="No" <% If objRS("Readmit")="No" Then Response.Write "CHECKED"%>> No
							<input type=radio name=txtReadmit value="Unk" <% If objRS("Readmit")="Unk" Then Response.Write "CHECKED"%>> Unk
							If Yes:<Select name="txtReadmitYes">
											<Option <% If objRS("ReadmitYes")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ReadmitYes")="Wound Infection" Then Response.Write "Selected"%>>Wound Infection
											<Option <% If objRS("ReadmitYes")="Fever" Then Response.Write "Selected"%>>Fever
											<Option <% If objRS("ReadmitYes")="Bowel Obstruction" Then Response.Write "Selected"%>>Bowel Obstruction
											<Option <% If objRS("ReadmitYes")="Pleural Effusion" Then Response.Write "Selected"%>>Pleural Effusion
											<Option <% If objRS("ReadmitYes")="Vascular Complications" Then Response.Write "Selected"%>>Vascular Complications
											<Option <% If objRS("ReadmitYes")="Other, specify" Then Response.Write "Selected"%>>Other, specify
										</Select>
								Specify:<input type=text name="txtReadmitSpecify" size=45 value="<%=objRS("ReadmitSpecify")%>">
								</td>
					</tr>
					<tr></tr>
					<tr><td ></td>
						<td colspan="2" bgcolor="#dbdbdb">Developped Hypertension Requiring Medication:
						<input type=radio name=txtHypertension value="Yes" <% If objRS("Hypertension")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtHypertension value="No" <% If objRS("Hypertension")="No" Then Response.Write "CHECKED"%>> No
							<input type=radio name=txtHypertension value="Unk" <% If objRS("Hypertension")="Unk" Then Response.Write "CHECKED"%>> Unk
						</td>
					</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td ><p><font face="Arial Black">Labs</font></p></td>

							<td bgcolor="#dbdbdb">Lab date:</td>
							<td><input type=text name=txtLabDate size=11 value=<%=objRS("LabDate")%>></td>

						</tr>
					<tr></tr>
					<tr><td ></td>

							<td bgcolor="#dbdbdb">Serum Creatinine</td>
							<td ><input type=text name=txtSerumCr size=11 value=<%=objRS("SerumCr")%>>mg/dl
							ST=<Select name=txtSTSerumCr >
											<Option <% If objRS("STSerumCr")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("STSerumCr")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("STSerumCr")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("STSerumCr")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("STSerumCr")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
						</tr>
					<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Urinalysis</td>
							<td >Urine Protein:<Select name=txtUrineProtein >
											<Option <% If objRS("UrineProtein")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("UrineProtein")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("UrineProtein")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("UrineProtein")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("UrineProtein")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select>

							or Protein-Creatinine Ratio:<input type=text name=txtProteinRatio size=4 value=<%=objRS("ProteinRatio")%>></td>
						</tr>

					<tr></tr>
					<tr><td width="20%"><p><font face="Arial Black">Death</font></p></td>
						<td width="12%" bgcolor="#dbdbdb">Date of death</td>
						<td width="63%"><input type=text name=txtDeathDate size=8 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS2("DeathDate")%>><%=objRS2("CauseDeath")%></td>

					</tr>
					<tr></tr>
					<tr><td ></td>
						<td  bgcolor="#dbdbdb">Cause of death</td>
						<td><Select name="txtDeathSpec">
											<Option <% If objRS2("DeathSpec")=""  Then Response.Write "Selected"%>>
											<Option <% If objRS2("DeathSpec")="Infection: Donation/Surgery Related" Then Response.Write "Selected"%>>Infection: Donation/Surgery Related
											<Option <% If objRS2("DeathSpec")="Infection: Not Donation/Surgery Related" Then Response.Write "Selected"%>>Infection: Not Donation/Surgery Related
											<Option <% If objRS2("DeathSpec")="Pulmonary Embolism" Then Response.Write "Selected"%>>Pulmonary Embolism
											<Option <% If objRS2("DeathSpec")="Malignancy" Then Response.Write "Selected"%>>Malignancy
											<Option <% If objRS2("DeathSpec")="Cardiovascular" Then Response.Write "Selected"%>>Cardiovascular
											<Option <% If objRS2("DeathSpec")="CVA" Then Response.Write "Selected"%>>CVA
											<Option <% If objRS2("DeathSpec")="Hemorrhage: Donation/Surgery Related" Then Response.Write "Selected"%>>Hemorrhage: Donation/Surgery Related
											<Option <% If objRS2("DeathSpec")="Hemorrhage: Not Donation/Surgery Related" Then Response.Write "Selected"%>>Hemorrhage: Not Donation/Surgery Related
											<Option <% If objRS2("DeathSpec")="Homicide" Then Response.Write "Selected"%>>Homicide
											<Option <% If objRS2("DeathSpec")="Suicide" Then Response.Write "Selected"%>>Suicide
											<Option <% If objRS2("DeathSpec")="Accidental" Then Response.Write "Selected"%>>Accidental
											<Option <% If objRS2("DeathSpec")="Other, Specify" Then Response.Write "Selected"%>>Other, Specify
							</Select>
						</td>

					</tr>
					</table>

					<table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td width="22%"><p><font face="Arial Black">Organ Recovery</font></p></td>
						<td width="20%" bgcolor="#dbdbdb">Recovery Date:</td>
						<td width="58%"><input type=text name=txtRecoveryDate size=11 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("RecoveryDate")%>></td>

					</tr>

					<tr><td><p><font face="Arial Black">Disposition</font></p></td>
							<td colspan="2"><textarea rows=2 cols=50 name=txtDisposition><%=objRS2("Disposition")%></textarea></td>

					</tr>

					<tr><td><p><font face="Arial Black">Local Contact</font></p></td>
							<td colspan="2"><textarea rows=2 cols=50 name=txtLocalContact><%=objRS2("LocalContact")%></textarea></td>

					</tr>
					</table>

					<table>
					<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
							<td><form target="report" action="../reports/DischargeNote.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
			<input type=hidden name=txtIPID value=<%=Request.QueryString("IPID")%>>
			<input type=submit name=btnSubmit value="Discharge Note"></form>
							</td>
						</tr>
					</table>

			<%End If%>
					<br>


			<%
' *******************************************************************************************************
' * Step5: If the admission reason is any other
' *******************************************************************************************************
Else

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE InPatients SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtDischargeDate"))=0 Then
						strSQL = strSQL & ", DischargeDate = Null"
					Else
						strSQL = strSQL & ", DischargeDate = '"& Cstr(Request.Form("txtDischargeDate"))&"'"
					End If

					strSQL = strSQL & ", Indication = '"& Cstr(newstr(Request.Form("txtIndication")))&"'"
					strSQL = strSQL & ", Disposition = '"& Cstr(newstr(Request.Form("txtDisposition"))) & "'"
					strSQL = strSQL & ", LocalContact = '" &Cstr(Request.Form("txtLocalContact")) & "' "
					strSQL = strSQL & ", DischargeSurgeonUPIN = '" &Cstr(Request.Form("cboUPIN")) & "'"
					strSQL = strSQL & ", InICU = '"& Cstr(Request.Form("txtInICU")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (InPatientID =" & Request.QueryString("IPID")&") "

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

			If Len(Request.Form("txtAllergies"))>0 then
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE DischargeOther SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					strSQL = strSQL & ", Allergies = '" &Cstr(Request.Form("txtAllergies")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (InPatientID =" & Request.QueryString("IPID")&") "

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
				Set objRS2 = objCmd2.Execute
		End If
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From DischargeOther Where InPatientID="&Request.QueryString("IPID")&" " , oConn, 1, 3%>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="selectIPData.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update"></td>
							<td colspan="2"><p>To take patient off the In Patient list enter a discharge date</p></td>

						</tr>
						<tr>
							<td width="28%" bgcolor="#dbdbdb"><p><font face="Arial Black">Discharge Date</font></p></td>
							<td width="32%"><input type=text name=txtDischargeDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS2("DischargeDate")%>></td>
							<td width="40%" bgcolor="#dbdbdb"><%If Len(objRS2("DischargeDate"))>0 Then%>
							Length of Stay: <%=DateDiff("d", objRS2("AdmitDate"), objRS2("DischargeDate"))%> days
							<%End If%>
							</td>
						</tr>
						<tr></tr>
						<tr><td bgcolor="#dbdbdb"><p><font face="Arial Black">Discharge Attending</font></p></td>
							<td >
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
									%>
								<select name=cboUPIN>
								<option></option>
								<%
								'Loop through the recordset adding each coordinators to the combo box
								Do While Not objRS3.EOF%>
								<option value="<%=objRS3("UPIN")%>" <% If objRS2("DischargeSurgeonUPIN")=objRS3("UPIN") Then Response.Write "Selected"%>>
								<%=objRS3("Name")%></option>
								<%
								objRS3.MoveNext
								Loop

								'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								%>
								</select>
								</td>
								<td bgcolor="#dbdbdb">Admit Attending:
								<%If Len(objRS2("AdmitSurgeonUPIN"))>0 Then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings where (UPIN='"&Cstr(objRS2("AdmitSurgeonUPIN"))&"') ", Oconn, 1, 3
									%>
								<%If not objRS3.EOF then response.write objRS3("Name")%>
								<%'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								End If %>
								</td>

						</tr>

						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"><p><font face="Arial Black">Allergies</font></p></td>
							<td colspan="2"><input type=text name=txtAllergies size=50 value="<%=objRS("Allergies")%>"></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"><p><font face="Arial Black">Indication</font></p></td>
							<td colspan="2"><textarea rows=2 cols=50 name=txtIndication><%=objRS2("Indication")%></textarea></td>
						</tr>
						<tr></tr>
						<tr><td  bgcolor="#dbdbdb"><p><font face="Arial Black">Disposition</font></p></td>
							<td colspan="2"><textarea rows=2 cols=50 name=txtDisposition><%=objRS2("Disposition")%></textarea></td>

						</tr>

						<tr></tr>
						<tr><td bgcolor="#dbdbdb"><p><font face="Arial Black">Local Contact</font></p></td>
								<td colspan="2"><textarea rows=2 cols=50 name=txtLocalContact><%=objRS2("LocalContact")%></textarea></td>

						</tr>
						<tr>

							<td colspan="2">
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
							<td><form target="report" action="../reports/DischargeNote.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
			<input type=hidden name=txtIPID value=<%=Request.QueryString("IPID")%>>
			<input type=submit name=btnSubmit value="Discharge Note"></form>
							</td>
						</tr>
					</table>

					<br>

			<%
	End If
		'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing


		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		oConn.Close
		Set oConn = Nothing%>


					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

