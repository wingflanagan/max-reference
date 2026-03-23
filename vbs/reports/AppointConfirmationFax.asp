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
					Dim objRS1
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
					Dim objUser

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set objRS2 =  Server.CreateObject("ADODB.Recordset")
	                objRS2.Open "Select * from Employees Where EmployeeLogin='"&Session("user_id")&"' ", Oconn, 1, 3


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					Set objUser=Server.CreateObject("ADODB.recordset")
					Set objUser = oConn.Execute("SELECT EmployFName, EmployLName, Prefixe, Fax, Phone, Title  FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
					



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
					
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From qPhysicians Where PatientID="&Request.QueryString("ID")&" and Referring = 1 " , oConn, 1, 3
					

					If objRS("Organ")="Liver" then%>
						</p>
						
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						<tr>
						    <td ><font size=+1><i>Liver Care Line </i>APPOINTMENT CONFIRMATION</font></td>
											
						</tr>
						</table>
						<br>
						
						<br><font size=-1>This announcement is for notification purpose only. It is intended to keep you informed of your patient's progress. No action needs to be taken on your part at this point.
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

						
						<br>Thank you for referring your patient to the Liver Care Program at the University of Washington Medical Center. This confirms that we've scheduled an appointment for your patient.
						 <%if objRS("Gender")="F" then response.write "She" else if objRS("Gender")="M" then response.write "He"%> will be seen in the liver care clinic on <%=FormatDateTime(objRS("LiverClinicDate"),1)%>.
						<br>
						<br>Thank you again for your referral. We look forward to participating in your patient's care and will send <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "his"%>
						consultation results to your office as soon as they are documented. Similarly, please send us any pertinent new medical records if they become available prior to this appointment.
						Our liver care clinic's new patient scheduler can be contacted directly at <%=objRS2("Phone")%> with any questions or concerns.
						<br>
						<br>
						<br>
						<br><i>Scott W. Biggins, MD</i>
						<br><i>Director, Liver Care Line</i>
						<br><i>Chief, Hepatology</i>
						<br><i>University of Washington Medical Center</i>
						<br>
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
						
			<%	ElseIf objRS("Organ")="Intestine" then%>
						</p>
						
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						<tr>
						    <td ><font size=+1><i>Intestine Care Line </i>APPOINTMENT CONFIRMATION</font></td>
											
						</tr>
						</table>
						<br>
						
						<br><font size=-1>This announcement is for notification purpose only. It is intended to keep you informed of your patient's progress. No action needs to be taken on your part at this point.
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
							<td><font size=+1>Terry Way, Program Coordinator</td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						
						<tr><td><b>PHONE AND FAX NUMBERS:</td>
							<td><b>SENDERS PHONE AND FAX NUMBERS:</td>
						</tr>
						<tr>
							<td><font size=+1>Telephone: <%=objRS("ReferrerPhone")%></td>
							<td><font size=+1>Telephone: 206-598-8288</td>
						</tr>
						<tr><td ><br></td>
							<td ></td>
						</tr>
						<tr>
							<td><font size=+1>FAX: <%=objRS("ReferrerFax")%></td>
							<td><font size=+1>FAX: 206-598-3551</td>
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

						
						<br>Thank you for referring your patient to the Intestine Care Program at the University of Washington Medical Center. This confirms that we've scheduled an appointment for your patient.
						 <%if objRS("Gender")="F" then response.write "She" else if objRS("Gender")="M" then response.write "He"%> will be seen in the intestine care clinic on <%=FormatDateTime(objRS("IntestineClinicDate"),1)%>.
						<br>
						<br>Thank you again for your referral. We look forward to participating in your patient's care and will send <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "his"%>
						consultation results to your office as soon as they are documented. Similarly, please send us any pertinent new medical records if they become available prior to this appointment.
						Our intestine care clinic's new patient scheduler can be contacted directly at 206-598-8288 with any questions or concerns.
						<br>
						<br>
						<br>
						<br><i>Jorge Reyes, MD</i>
						<br><i>Intestine Care Line Director</i>
						<br><i>University of Washington Medical Center</i>
						<br>
						<br><br><hr>
						
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr><td width="70%"><font size=-1>Note: this transmission may contain confidential medical information. If received in error, please return by mail to this address.</font></td>
							<td width="30%" align="right"><font size=-1>Intestine Care & Transplantation
																		<br>UWMC Box 356175
																		<br>1959 NE Pacific Street
																		<br>Seattle, WA 98195
																		<br>206-598-8882</font></td>
						</tr>
						</table>		
						
				<%Else%>
						</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr><td width="70%" ><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
							<td width="30%" ></td>
						</tr>
						<tr><td><font size=+2>CONFIDENTIAL</font>
										<br><font size=+1>KIDNEY CARE SERVICES
										<br>1959 NE Pacific Street, 
										 Box 356174
										
										<br>Seattle, WA 98195</font></td>
							<td></td>
						</tr>
						</table>
						<hr size=5 color=black>
						<center><font face=Arial size=+2><b>Facsimile Cover Sheet</b></font></center>
					
						
						
						<br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						
						<tr><td width="50%"><font ><b>DATE: <%=Date%></b></td>
							<td width="50%"></td>
						</tr>
						
						<tr><td width="50%"><font ><b><br />TO:</b></td>
							<td width="50%"><font ><b><br />FROM:</td>
						</tr>
						<tr><td > <font ><font ><%=objRS1("FName")&" "& objRS1("LName")&", "%><% if Len(objRS1("Prefixe"))>0 then response.write objRS1("Prefixe") else response.write "MD"%></td>
							<td><font ><font ><%=objUser("EmployFname")&" "&objUser("EmployLname")%></td>
						</tr>
						<tr><td > <font ><font >NPI: <%=objRS1("NPI")%></td>
						    <td><font ><font ><%=objRS("Organ")%> Care Services</td>
							
						</tr>
						
						<tr><td><font ><b><br />PHONE AND FAX NUMBERS:</td>
							<td><font ><b><br />SENDER'S PHONE AND FAX NUMBERS:</td>
						</tr>
						<tr>
							<td><font >Telephone: <%=objRS1("Phone")%></td>
							<td><font >Telephone: <%=objUser("Phone")%></td>
						</tr>
						
						<tr>
							<td><font >FAX: <%=objRS1("Fax")%></td>
							<td><font >FAX: 206-598-7176</td>
						</tr>
						
						<tr>
							<td colspan="2"><font ><b><br />REGARDING PATIENT: </b>
							<br><font ><%=objRS("FirstName")&" "& objRS("LastName")%><%=", DOB: "&objRS("DOB")%></td>

						</tr>
												
						
						</table>
						<hr />
                        <font size=+1>
                        <br />

						
						<br>Thank you for referring your patient to the Kidney Care Program at the University of Washington Medical Center. This confirms that we've scheduled an appointment for your patient.
						 <%if objRS("Gender")="F" then response.write "She" else if objRS("Gender")="M" then response.write "He"%> will be seen in the kidney care clinic on <b><%=FormatDateTime(objRS("ClinicAppointDate"),1)%></b>.
						<br>
						<br>Thank you again for your referral. We look forward to participating in your patient's care and will send <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "his"%>
						consultation results to your office as soon as they are documented. Similarly, please send us any pertinent new medical records if they become available prior to this appointment.
						Our kidney care clinic's new patient scheduler, <%=objUser("EmployFname")&" "&objUser("EmployLname")%>, can be contacted directly at <%=objUser("Phone")%> with any questions or concerns.
						<br>
						<br>
						<br>
						<%If objRS("NephrologyOnly") then %>
						<br><i>Kidney Care Team</i>
						<%else %>
						<br><i>Kidney Transplant Team</i>
						<%end If %>
						<br><i>University of Washington Medical Center</i>
						<br>
					   </font>
					    <br />
					    <br />
					   
						<table border=1 ID="Table1">
					<tr><td>
					<font size=-2>IMPORTANT WARNING: This facsimile is a confidential communication and is transmitted for the exclusive use of the person or entity to which it is addressed. If you are not
						the intended recipient you are hereby notified that any disclosure, copying or distribution of this information is STRICTLY prohibited. If you have received this facsimile communication 
						in error, please notify us immediately by telephone and mail that communication to us at our address printed on the top of this form or destroy this facsimile.
						<br><br><b>To the extent that </b>Protected Health Information (PHI) is enclosed, please be advised that it is being faxed to you after appropriate authorization from the individual or under circumstances
						that do not require authorization. It has been disclosed to you from a designated record set whose confidentiality is protected by state and federal law. You, the recipient, are expected to maintain this information is a safe, secure and confidential manner.
						In addition, federal regulation (42 CFR part 2) prohibit any further disclosure of drug and alcohol abuse treatment information except with specific written consent of the person to whom the information pertains or the parent or legal guardian of a minor child
						to whom it pertains, unless otherwise permitted by federal law. A general authorization for the release of information is NOT sufficient for this purpose. State law (RCW 70.24.105) prohibits any further disclosure of sexually transmitted disease information, including HIV/AIDS, without specific written consent of the person to whom
						the information pertains, or the parent or legal guardian of a minor child to whom it pertains, unless otherwise permitted by state law. A general authorization to release information is NOT sufficient for this purpose. A general authorization for the release of information is NOT sufficient for this purpose.
					</td></tr>
								
					</table>	
								
						
				<%	End If

				'Close and dereference database objects
                    objUSER.Close
					Set objUSER = Nothing
					objRS2.Close
					Set objRS2 = Nothing
					
                    objRS1.Close
					Set objRS1 = Nothing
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
