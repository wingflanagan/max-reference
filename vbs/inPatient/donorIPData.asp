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
' * Step4: If the admission reason is donor
' *******************************************************************************************************
If objRS2("Reason")="Donor" Then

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
					strSQL = "UPDATE DischargeLDonor SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					strSQL = strSQL & ", BileLeak = '"& Cstr(Request.Form("txtBileLeak")) & "'"
					strSQL = strSQL & ", BileLeakYes = '"& Cstr(Request.Form("txtBileLeakYes")) & "'"
					strSQL = strSQL & ", BileLeakSpecify = '"& Cstr(newstr(Request.Form("txtBileLeakSpecify"))) & "'"
					strSQL = strSQL & ", VascularYes = '"& Cstr(Request.Form("txtVascularYes")) & "'"
					strSQL = strSQL & ", VascularSpecify = '"& Cstr(newstr(Request.Form("txtVascularSpecify"))) & "'"
					strSQL = strSQL & ", HepResection = '"& Cstr(Request.Form("txtHepResection")) & "'"
					strSQL = strSQL & ", OtherComplication = '"& Cstr(Request.Form("txtOtherComplication")) & "'"
					strSQL = strSQL & ", OtherComplicationYes = '"& Cstr(Request.Form("txtOtherComplicationYes")) & "'"
					strSQL = strSQL & ", OtherComplicationSpecify = '"& Cstr(newstr(Request.Form("txtOtherComplicationSpecify"))) & "'"
					strSQL = strSQL & ", ReturnOR = '"& Cstr(Request.Form("txtReturnOR")) & "'"
					strSQL = strSQL & ", ReopReason = '"& Cstr(Request.Form("txtReopReason")) & "'"
					strSQL = strSQL & ", ReopReasonSpecify = '"& Cstr(newstr(Request.Form("txtReopReasonSpecify"))) & "'"
					strSQL = strSQL & ", OtherProcedure = '"& Cstr(Request.Form("txtOtherProcedure")) & "'"
					strSQL = strSQL & ", OtherProcedureSpecify = '"& Cstr(newstr(Request.Form("txtOtherProcedureSpecify"))) & "'"
					strSQL = strSQL & ", Readmit = '"& Cstr(Request.Form("txtReadmit")) & "'"
					strSQL = strSQL & ", ReadmitYes = '"& Cstr(Request.Form("txtReadmitYes")) & "'"
					strSQL = strSQL & ", ReadmitSpecify = '"& Cstr(newstr(Request.Form("txtReadmitSpecify"))) & "'"
					If Len(Request.Form("txtUNOSLastSeen"))=0 Then
						strSQL = strSQL & ", UNOSLastSeen = Null"
					Else
						strSQL = strSQL & ", UNOSLastSeen = '"& Cstr(Request.Form("txtUNOSLastSeen"))& "'"
					End If					
					If Len(Request.Form("txtkgWeight"))=0 Then
						strSQL = strSQL & ", lbsWeight = Null"
				    Else
						strSQL = strSQL & ", kgWeight = "& CDbl(Request.Form("txtkgWeight"))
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
					If Len(Request.Form("txtkgWeight"))=0 Then
						strSQL = strSQL & ", lbsWeight = Null"
				    Else
						strSQL = strSQL & ", kgWeight = "& CDbl(Request.Form("txtkgWeight"))
					End If
					strSQL = strSQL & ", OtherProcedure = '"& Cstr(Request.Form("txtOtherProcedure")) & "'"
					strSQL = strSQL & ", OtherProcedureSpecify = '"& Cstr(Request.Form("txtOtherProcedureSpecify")) & "'"
					If Len(Request.Form("txtUNOSLastSeen"))=0 Then
						strSQL = strSQL & ", UNOSLastSeen = Null"
					Else
						strSQL = strSQL & ", UNOSLastSeen = '"& Cstr(Request.Form("txtUNOSLastSeen"))& "'"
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

			
					Set objRS2 = objCmd2.Execute
				End If

				If objRS2("Program")="Liver" Then
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From DischargeLDonor Where InPatientID="&Request.QueryString("IPID")&" " , oConn, 1, 3%>

				
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="donorIPData.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="UpdateL"></td>
							<td colspan="2"></td>

						</tr>
						<tr>
							<td width="32%"><p><font face="Arial Black">Date Last Seen to Report on TIEDI Form LDR</font></p></td>
							<td width="32%"><input type=text name=txtUNOSLastSeen size=10 onBlur="validate_date(this,'Date Last Seen ')" maxlength=10 value=<%=objRS("UNOSLastSeen")%>></td>
							<td width="32%" bgcolor="#dbdbdb"><%If Len(objRS2("DischargeDate"))>0 Then%>
							Discharge Date: <%=objRS2("DischargeDate")%>
							<%End If%>
							</td>
						</tr>
						
					</table>
                        
                        <HR />
										
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">

									
					<tr><td width="22%"><p><font face="Arial Black">Weight</font></p></td>
						<td ><input type=text name=txtkgWeight size=4 value=<%=objRS("kgWeight")%>>kg</td>
						
					</tr>
					</table>
                    <hr />
				
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr><td width="22%"><p><font face="Arial Black">Post-Op Complications (before discharged)</font></p></td>
						<td width="20%" bgcolor="#dbdbdb">Biliary Complications:</td>
						<td width="58%"><input type=radio name=txtBileLeak value="Yes" <% If objRS("BileLeak")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtBileLeak value="No" <% If objRS("BileLeak")="No" Then Response.Write "CHECKED"%>> No
							
								If Yes:<Select name="txtBileLeakYes">
											<Option <% If objRS("BileLeakYes")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("BileLeakYes")="Grade 1 - Bilious JP drainage more than 10 days" Then Response.Write "Selected"%>>Grade 1 - Bilious JP drainage more than 10 days
											<Option <% If objRS("BileLeakYes")="Grade 2 - Interventional procedure (ERCP, PTC, percutaneous drainage, etc.)" Then Response.Write "Selected"%>>Grade 2 - Interventional procedure (ERCP, PTC, percutaneous drainage, etc.)
											<Option <% If objRS("BileLeakYes")="Grade 3 - Surgical Intervention" Then Response.Write "Selected"%>>Grade 3 - Surgical Intervention
											<Option <% If objRS("BileLeakYes")="Other, specify" Then Response.Write "Selected"%>>Other, specify
										</Select>
								<br />Date of surgery:<input type=text name="txtBileLeakSpecify" size=45 value="<%=objRS("BileLeakSpecify")%>">
								</td>

					</tr>
					
					<tr><td></td><td colspan="2"><hr /></td></tr>
					<tr><td ></td>
						<td  bgcolor="#dbdbdb">Vascular Complications Requiring Intervention:</td>
						<td><input type=radio name=txtHepResection value="Yes" <% If objRS("HepResection")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtHepResection value="No" <% If objRS("HepResection")="No" Then Response.Write "CHECKED"%>> No
							If Yes:<Select name="txtVascularYes">
											<Option <% If objRS("VascularYes")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("VascularYes")="Portal Vein" Then Response.Write "Selected"%>>Portal Vein
											<Option <% If objRS("VascularYes")="Hepatic Vein" Then Response.Write "Selected"%>>Hepatic Vein
											<Option <% If objRS("VascularYes")="Hepatic Artery" Then Response.Write "Selected"%>>Hepatic Artery
											<Option <% If objRS("VascularYes")="Pulmonary Embolus" Then Response.Write "Selected"%>>Pulmonary Embolus
											<Option <% If objRS("VascularYes")="Deep Vein Thrombosis" Then Response.Write "Selected"%>>Deep Vein Thrombosis
											<Option <% If objRS("VascularYes")="Other, specify" Then Response.Write "Selected"%>>Other, specify
										</Select>
								<br />Specify:<input type=text name="txtVascularSpecify" size=45 value="<%=objRS("VascularSpecify")%>">
								</td>

					</tr>
					<tr><td></td><td colspan="2"><hr /></td></tr>
					<tr><td></td>
						<td bgcolor="#dbdbdb">Other Requiring Intervention:</td>
						<td><input type=radio name=txtOtherComplication value="Yes" <% If objRS("OtherComplication")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtOtherComplication value="No" <% If objRS("OtherComplication")="No" Then Response.Write "CHECKED"%>> No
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
								<br />Specify:<input type=text name="txtOtherComplicationSpecify" size=45 value="<%=objRS("OtherComplicationSpecify")%>">
								</td>

					</tr>
					<tr><td></td><td colspan="2"><hr /></td></tr>
					<tr><td ></td>
						<td  bgcolor="#dbdbdb">Reoperation:</td>
						<td><input type=radio name=txtReturnOR value="Yes" <% If objRS("ReturnOR")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtReturnOR value="No" <% If objRS("ReturnOR")="No" Then Response.Write "CHECKED"%>> No
							<input type=radio name=txtReturnOR value="Unk" <% If objRS("ReturnOR")="Unk" Then Response.Write "CHECKED"%>> Unk
							If Yes, reason:<Select name="txtReopReason">
											<Option <% If objRS("ReopReason")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ReopReason")="Liver Failure Requiring Transplant" Then Response.Write "Selected"%>>Liver Failure Requiring Transplant
											<Option <% If objRS("ReopReason")="Bleeding" Then Response.Write "Selected"%>>Bleeding
											<Option <% If objRS("ReopReason")="Hernia Repair" Then Response.Write "Selected"%>>Hernia Repair
											<Option <% If objRS("ReopReason")="Bowel Obstruction" Then Response.Write "Selected"%>>Bowel Obstruction
											<Option <% If objRS("ReopReason")="Vascular Complications" Then Response.Write "Selected"%>>Vascular Complications
											<Option <% If objRS("ReopReason")="Other, specify" Then Response.Write "Selected"%>>Other, specify
										</Select>
								<br />Specify:<input type=text name="txtReopReasonSpecify" size=45 value="<%=objRS("ReopReasonSpecify")%>">
								</td>
					</tr>
					<tr><td></td><td colspan="2"><hr /></td></tr>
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
								<br />Specify:<input type=text name="txtReadmitSpecify" size=45 value="<%=objRS("ReadmitSpecify")%>">
								</td>
					</tr>
					<tr><td></td><td colspan="2"><hr /></td></tr>
					<tr><td ></td>
						<td  bgcolor="#dbdbdb">Other Interventional Procedures:</td>
						<td><input type=radio name=txtOtherProcedure value="Yes" <% If objRS("OtherProcedure")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtOtherProcedure value="No" <% If objRS("OtherProcedure")="No" Then Response.Write "CHECKED"%>> No
							<input type=radio name=txtOtherProcedure value="Unk" <% If objRS("OtherProcedure")="Unk" Then Response.Write "CHECKED"%>> Unk
						<br />Specify:<input type=text name="txtOtherProcedureSpecify" size=45 value="<%=objRS("OtherProcedureSpecify")%>">
								</td>
					</tr>
					
					<tr><td colspan="3"><hr /></td></tr>
					
					</Table>
					

					<table>
					<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form>
							</td>
							
						</tr>
					</table>

			<%ElseIf objRS2("Program")="Kidney/Pancreas" Then
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From DischargeKPDonor Where InPatientID="&Request.QueryString("IPID")&" " , oConn, 1, 3%>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="donorIPData.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="UpdateKP"></td>
							<td colspan="2"></td>

						</tr>
						<tr>
							<td width="32%"><p><font face="Arial Black">Date Last Seen to Report on TIEDI Form LDR</font></p></td>
							<td width="32%"><input type=text name=txtUNOSLastSeen size=10 onBlur="validate_date(this,'Date Last Seen ')" maxlength=10 value=<%=objRS("UNOSLastSeen")%>></td>
							<td width="32%" bgcolor="#dbdbdb"><%If Len(objRS2("DischargeDate"))>0 Then%>
							Discharge Date: <%=objRS2("DischargeDate")%>
							<%End If%>
							</td>
						</tr>
						
					</table>
                        
                        <HR />
										
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">

					<tr><td width="22%"><p><font face="Arial Black">Blood Pressure</font></p></td>
						<td width="25%" bgcolor="#dbdbdb">Systolic at Discharge</td>
						<td width="20%"><input type=text name=txtSystolicDischarge size=6 value=<%=objRS("SystolicDischarge")%>>mm/Hg</td>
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
						<td ><input type=text name=txtDiastolicDischarge size=6 value=<%=objRS("DiastolicDischarge")%>>mm/Hg</td>
						<td bgcolor="#dbdbdb">ST=</td>
						<td align="left"><Select name="txtDiastolicDischargeST">
											<Option <% If objRS("DiastolicDischargeST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DiastolicDischargeST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("DiastolicDischargeST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("DiastolicDischargeST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("DiastolicDischargeST")="Not done" Then Response.Write "Selected"%>>Not done

									</Select></td>
					</tr>
					<tr></tr>
					<tr><td><p><font face="Arial Black">Weight</font></p></td>
						<td ><input type=text name=txtkgWeight size=4 value=<%=objRS("kgWeight")%>>kg</td>
						
					</tr>
					</table>
                    <hr />
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td width="20%"><p><font face="Arial Black">Post-Op Complications (before discharged)</font></p></td>
						<td width="20%" bgcolor="#dbdbdb">Vascular Complications Requiring Intervention:</td>
						<td width="60%"><input type=radio name=txtVascular value="Yes" <% If objRS("Vascular")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtVascular value="No" <% If objRS("Vascular")="No" Then Response.Write "CHECKED"%>> No
							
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
								<br />Specify:<input type=text name="txtVascularSpecify" size=37 value="<%=objRS("VascularSpecify")%>">
								</td>

					</tr>
					<tr><td></td><td colspan="2"><hr /></td></tr>
					<tr><td></td>
						<td bgcolor="#dbdbdb">Other Requiring Intervention:</td>
						<td><input type=radio name=txtOtherComplication value="Yes" <% If objRS("OtherComplication")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtOtherComplication value="No" <% If objRS("OtherComplication")="No" Then Response.Write "CHECKED"%>> No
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
								<br />Specify:<input type=text name="txtOtherComplicationSpecify" size=37 value="<%=objRS("OtherComplicationSpecify")%>">
								</td>

					</tr>
					<tr><td></td><td colspan="2"><hr /></td></tr>
					<tr><td ></td>
						<td  bgcolor="#dbdbdb">Reoperation:</td>
						<td><input type=radio name=txtReturnOR value="Yes" <% If objRS("ReturnOR")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtReturnOR value="No" <% If objRS("ReturnOR")="No" Then Response.Write "CHECKED"%>> No
							<input type=radio name=txtReturnOR value="Unk" <% If objRS("ReturnOR")="Unk" Then Response.Write "CHECKED"%>> Unk
							If Yes, reason:<Select name="txtReopReason">
											<Option <% If objRS("ReopReason")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ReopReason")="Bleeding" Then Response.Write "Selected"%>>Bleeding
											<Option <% If objRS("ReopReason")="Hernia Repair" Then Response.Write "Selected"%>>Hernia Repair
											<Option <% If objRS("ReopReason")="Bowel Obstruction" Then Response.Write "Selected"%>>Bowel Obstruction
											<Option <% If objRS("ReopReason")="Vascular" Then Response.Write "Selected"%>>Vascular
											<Option <% If objRS("ReopReason")="Other, specify" Then Response.Write "Selected"%>>Other, specify
										</Select>
								<br />Specify:<input type=text name="txtReopReasonSpecify" size=37 value="<%=objRS("ReopReasonSpecify")%>">
								</td>
					</tr>
					<tr><td></td><td colspan="2"><hr /></td></tr>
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
								<br />Specify:<input type=text name="txtReadmitSpecify" size=37 value="<%=objRS("ReadmitSpecify")%>">
								</td>
					</tr>
					<tr><td></td><td colspan="2"><hr /></td></tr>
					<tr><td ></td>
						<td  bgcolor="#dbdbdb">Other Interventional Procedures:</td>
						<td><input type=radio name=txtOtherProcedure value="Yes" <% If objRS("OtherProcedure")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtOtherProcedure value="No" <% If objRS("OtherProcedure")="No" Then Response.Write "CHECKED"%>> No
							<input type=radio name=txtOtherProcedure value="Unk" <% If objRS("OtherProcedure")="Unk" Then Response.Write "CHECKED"%>> Unk
						<br />Specify:<input type=text name="txtOtherProcedureSpecify" size=37 value="<%=objRS("OtherProcedureSpecify")%>">
								</td>
					</tr>
					<tr><td></td><td colspan="2"><hr /></td></tr>
					<tr><td ></td>
						<td  bgcolor="#dbdbdb">Developed HTN Requiring Med.:</td>
						<td><input type=radio name=txtHypertension value="Yes" <% If objRS("Hypertension")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtHypertension value="No" <% If objRS("Hypertension")="No" Then Response.Write "CHECKED"%>> No
							<input type=radio name=txtHypertension value="Unk" <% If objRS("Hypertension")="Unk" Then Response.Write "CHECKED"%>> Unk
						</td>
					</tr>
					<tr><td colspan="3"><hr /></td></tr>
					</table>
									

					<table>
					<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
							
						</tr>
					</table>

			<%End If%>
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

