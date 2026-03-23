<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS2
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					 Set objRS2 =  Server.CreateObject("ADODB.Recordset")
	                objRS2.Open "Select * from Employees Where EmployeeLogin='"&Session("user_id")&"' ", Oconn, 1, 3


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LetterPatient"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")



					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If objRS("Organ")="Liver" then%>
						</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						<tr>
						    <td ><font size=+1><i>Liver Care Line </i>APPOINTMENT NOTIFICATION</font></td>
											
						</tr>
						</table>
						<br>
						
						<br><font size=-1>This announcement includes a request for provider feedback. Please respond so that we may act accordingly.
						For additional information please visit http://www.uwmedicine.org/.</font>
						<br>
						<br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						<tr><td width="50%"><b>DATE: <%=Date%></b></td>
							<td width="50%"></td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						<tr><td width="50%"><b>TO:</b></td>
							<td width="50%"><b>FROM:</td>
						</tr>
						<tr><td > <font size=+1><%=objRS("ReferrerFName")&" "& objRS("ReferrerLName") &", "%><% if Len(objRS("ReferrerPrefixe"))>0 then response.write objRS("ReferrerPrefixe") else response.write "MD"%></td>
							<td><font size=+1><%=objRS("Organ")%> Care Line</td>
						</tr>
						<tr><td > <font size=+1>NPI: <%=objRS("ReferrerNPI")%></td>
							<td><font size=+1><%=objRS2("EmployFName")&" "&objRS2("EmployLName")%>, Program Coordinator</td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						
						<tr><td><b>PHONE AND FAX NUMBERS:</td>
							<td><b>SENDERS PHONE AND FAX NUMBERS:</td>
						</tr>
						<tr>
							<td><font size=+1>Telephone: <%=objRS("ReferrerPhone")%></td>
							<td><font size=+1>Telephone: <%=objRS2("Phone")%></td>
						</tr>
						<tr><td ><br></td>
							<td ></td>
						</tr>
						<tr>
							<td><font size=+1>FAX: <%=objRS("ReferrerFax")%></td>
							<td><font size=+1>FAX: <%=objRS2("Fax")%></td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						<tr>
							<td colspan="2"><b>PATIENT: </b>
							<br><font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%>
							<br><font size=+1><%="DOB: "&objRS("DOB")%></td>

						</tr>
						<tr>
							<td colspan="2" ><font size=+1>Telephone: <%=objRS("HomePhone")%></td>

						</tr>
						
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						</table>

						<br>Thank you for referring your patient to the Liver Care Line Program at the University of Washington Medical Center. This comminucation is to notify you that
						<b>we have attempted to schedule your patient three times, and have been unable to contact <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%>.
						Please encourage your patient to call our scheduler at <%=objRS2("Phone")%></b> so that we can schedule a clinic appointment. If we do not hear from your patient, one additional attempt to contact
						 <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%> will be made in 30 days. If that attempt is also unsuccessful, the referral will need to be closed.
						 
						<br>
						<br>Thank you again for referring your patient to our program. We look forward to partnering with you in the care of this patient.
						
						<br>
						<br>
						<br><i>Scott W. Biggins, MD</i>
						<br><i>Director, Liver Care Line</i>
						<br><i>Chief, Hepatology</i>
						<br><i>University of Washington Medical Center</i>
						
						<br><br><hr>
						
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="70%"><font size=-1>Note: this transmission may contain confidential medical information. If received in error, please return by mail to this address.</font></td>
							<td width="30%" align="right"><font size=-1>Liver Care & Transplantation
																		<br>UWMC Box 356175
																		<br>1959 NE Pacific Street
																		<br>Seattle, WA 98195
																		<br>206-598-8882</font></td>
						</tr>
						</table>
						
				<%Else%>
						</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr><td width="70%"><font size=+1><i>Kidney Care Services </i>APPOINTMENT NOTIFICATION</font></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>
							
						</tr>
						</table>
						<br>
						
						<br><font size=-1>This announcement includes a request for provider feedback. Please respond so that we may act accordingly.
						For additional information please visit http://www.uwmedicine.org/.</font>
						<br>
						<br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						<tr><td width="50%"><b>DATE: <%=Date%></b></td>
							<td width="50%"></td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						<tr><td width="50%"><b>TO:</b></td>
							<td width="50%"><b>FROM:</td>
						</tr>
						<tr><td > <font size=+1><%=objRS("ReferrerFName")&" "& objRS("ReferrerLName") &", "%><% if Len(objRS("ReferrerPrefixe"))>0 then response.write objRS("ReferrerPrefixe") else response.write "MD"%></td>
							<td><font size=+1><%=objRS("Organ")%> Care Services</td>
						</tr>
						<tr><td > <font size=+1>NPI: <%=objRS("ReferrerNPI")%></td>
							<td><font size=+1>Eloise Mudaliar, Patient Care Coordinator</td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						
						<tr><td><b>PHONE AND FAX NUMBERS:</td>
							<td><b>SENDERS PHONE AND FAX NUMBERS:</td>
						</tr>
						<tr>
							<td><font size=+1>Telephone: <%=objRS("ReferrerPhone")%></td>
							<td><font size=+1>Telephone: 206-598-0667</td>
						</tr>
						<tr><td ><br></td>
							<td ></td>
						</tr>
						<tr>
							<td><font size=+1>FAX: <%=objRS("ReferrerFax")%></td>
							<td><font size=+1>FAX: 206-598-2208</td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						<tr>
							<td colspan="2"><b>PATIENT: </b>
							<br><font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%>
							<br><font size=+1><%="DOB: "&objRS("DOB")%></td>

						</tr>
						<tr>
							<td colspan="2" ><font size=+1>Telephone: <%=objRS("HomePhone")%></td>

						</tr>
						
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						</table>

						<br>Thank you for referring your patient to the Kidney Care Services at the University of Washington Medical Center. This confirms that we've attempted on numerous occasions to offer an appointment for your patient.
						 
						<%if objRS("KPNotSeenUnreached") then%>
						 Unfortunately, we've been unable to schedule <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%> because
						<%if objRS("Gender")="F" then response.write "she" else if objRS("Gender")="M" then response.write "he"%> has been unreachable. 
						<br>
						<br>We will keep the requisition and records on file for 45 days. Should you or your patient wish to reschedule an appointment, please do not hesitate to call us.
						<br>
						<br>Thank you again for your referral. We hope arrangements can be made so that we're able to participate in your patient's care.
						Our kidney care clinic's new patient scheduler can be contacted directly at 206-598-0667 with any questions or concerns.
						<%end If%>
						<%if objRS("KPNotSeenDeclined") then%>
						 Unfortunately, we've been unable to schedule <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%> because
						<%if objRS("Gender")="F" then response.write "she" else if objRS("Gender")="M" then response.write "he"%> declined the appointment.
						<br>
						<br>If circumstances change and your patient reconsiders, please feel free to re-refer <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%>  
						to our program. Our kidney care clinic's new patient scheduler can be contacted directly at 206-598-0667 with any questions or concerns. Thank you again for your referral. 
						<%end If%>
						<br>
						<br>
						<br>
						<br><i>Connie Davis, MD</i>
						<br><i>Kidney Care Services Director</i>
						<br><i>University of Washington Medical Center</i>
						
						<br><br><hr>
						
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr><td width="70%"><font size=-1>Note: this transmission may contain confidential medical information. If received in error, please return by mail to this address.</font></td>
							<td width="30%" align="right"><font size=-1>Kidney Care & Transplantation
																		<br>UWMC Box 356175
																		<br>1959 NE Pacific Street
																		<br>Seattle, WA 98195
																		<br>206-598-8882</font></td>
						</tr>
						</table>		
						
				<%	End If

				'Close and dereference database objects
                    objRS2.Close
					Set objRS2 = Nothing

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
