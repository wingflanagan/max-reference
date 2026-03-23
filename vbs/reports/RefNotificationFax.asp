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
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="70%" ><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
							<td width="30%" ></td>
						</tr>
						</table>
						<br>
					
						<%if objRS("AcknowNeedNone") then %>
						<br><font size=-1>This announcement is for notification purpose only. It is intended to keep you informed of referral progress through our system. No action needs to be taken on your part at this point.
						You'll receive another notification when an appointment is scheduled. For additional information please visit http://www.uwmedicine.org/.</font>
						<%Else%>
						<br><font size=-1>This announcement includes a request for additional patient information. Please inform us if the request is unable to be fulfilled. Exceptions can be granted, but only on a discretionary basis.
						For additional information please visit http://www.uwmedicine.org/.</font>
						
						<%end If%>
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
						<tr><td > <font ><%=objRS("ReferrerFName")&" "& objRS("ReferrerLName") &", "%><% if Len(objRS("ReferrerPrefixe"))>0 then response.write objRS("ReferrerPrefixe") else response.write "MD"%></td>
							<td><font ><%=objRS("Organ")%> Care Line</td>
						</tr>
						<tr><td > <font >NPI: <%=objRS("ReferrerNPI")%></td>
							<td></td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						
						<tr><td><b>PHONE AND FAX NUMBERS:</td>
							<td><b>SENDERS PHONE AND FAX NUMBERS:</td>
						</tr>
						<tr>
							<td><font >Telephone: <%=objRS("ReferrerPhone")%></td>
							<td>Telephone: 206-598-8288</td>
						</tr>
						<tr><td ><br></td>
							<td ></td>
						</tr>
						<tr>
							<td><font >FAX: <%=objRS("ReferrerFax")%></td>
							<td>FAX: 206-598-4287</td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						<tr>
							<td colspan="2"><b>PATIENT: </b>
							<br><font ><%=objRS("FirstName")&" "& objRS("LastName")%>
							<br><font ><%="DOB: "&objRS("DOB")%></td>

						</tr>
						<tr>
							<td colspan="2" ><font >Telephone: <%=objRS("HomePhone")%></td>

						</tr>
						
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						</table>

						<br>Thank you for your referral to the Liver Care Line at the University of Washington Medical Center. This confirms that we've received referral paperwork for your patient. 
						<%if objRS("AcknowNeedNone") then %>
						Sufficient records were included; the referral is now complete.
						<%Else%>
						To complete the referral please fax<%if objRS("AcknowNeedNotes") then response.Write ", progress notes including height and weight"%>
						<%if objRS("AcknowNeedDemo") then response.Write ", demographics"%>
						<%if objRS("AcknowNeedDx") then response.Write ", consult reason"%>
						<%if objRS("AcknowNeedLabs") then response.Write ", labs studies"%>
						<%if objRS("AcknowNeedReports") then response.Write ", radiology/pathology reports"%>
						<%if objRS("AcknowNeedIns") then response.Write ", insurance information (including copy of patient's insurance card or policy ID number)"%>
						<%if objRS("AcknowNeedAlcohol") then response.Write ", alcohol history"%>
						to our referral coordinator at 206-598-4287.
						<%end If%>
						<br>
						<br>We are in the process of logging information, reviewing records, and verifying insurance. Our goal is to contact <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%> within two weeks to make an
						appointment. We'll forward the appointment details to your office after scheduling.
						<br>
						<br>Thank you again for your referral. We look forward to participating in your patient's care and will make sure to keep you informed of <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "his"%>
						progress through our system. Please feel free to contact our referral coordinator directly at 206-598-8288 with any questions or concerns regarding this patient.
						<br>
						<br>
						<br>
						<br><i>Liver Care Line</i>		
						<br><i>University of Washington Medical Center</i>
						<br>
						<br><br><br><hr>
						<br>
						<br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="70%"><font size=-1>Note: this transmission may contain confidential medical information. If received in error, please return by mail to this address.</font></td>
							<td width="30%" align="right"><font size=-1>Liver Care & Transplantation
																		<br>UWMC Box 356175
																		<br>1959 NE Pacific Street
																		<br>Seattle, WA 98195
																		
						</tr>
						</table>
				<%ElseIf objRS("Organ")="Intestine" then%>
						</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr><td width="70%" ><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
							<td width="30%" ></td>
						</tr>
						</table>
						<br>
					
						<%if objRS("AcknowNeedNone") then %>
						<br><font size=-1>This announcement is for notification purpose only. It is intended to keep you informed of referral progress through our system. No action needs to be taken on your part at this point.
						You'll receive another notification when an appointment is scheduled. For additional information please visit http://www.uwmedicine.org/.</font>
						<%Else%>
						<br><font size=-1>This announcement includes a request for additional patient information. Please inform us if the request is unable to be fulfilled. Exceptions can be granted, but only on a discretionary basis.
						For additional information please visit http://www.uwmedicine.org/.</font>
						
						<%end If%>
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
						<tr><td > <font ><%=objRS("ReferrerFName")&" "& objRS("ReferrerLName") &", "%><% if Len(objRS("ReferrerPrefixe"))>0 then response.write objRS("ReferrerPrefixe") else response.write "MD"%></td>
							<td><font ><%=objRS("Organ")%> Care Line</td>
						</tr>
						<tr><td > <font >NPI: <%=objRS("ReferrerNPI")%></td>
							<td></td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						
						<tr><td><b>PHONE AND FAX NUMBERS:</td>
							<td><b>SENDERS PHONE AND FAX NUMBERS:</td>
						</tr>
						<tr>
							<td><font >Telephone: <%=objRS("ReferrerPhone")%></td>
							<td>Telephone: 206-598-8288</td>
						</tr>
						<tr><td ><br></td>
							<td ></td>
						</tr>
						<tr>
							<td><font >FAX: <%=objRS("ReferrerFax")%></td>
							<td>FAX: 206-598-4287</td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						<tr>
							<td colspan="2"><b>PATIENT: </b>
							<br><font ><%=objRS("FirstName")&" "& objRS("LastName")%>
							<br><font ><%="DOB: "&objRS("DOB")%></td>

						</tr>
						<tr>
							<td colspan="2" ><font >Telephone: <%=objRS("HomePhone")%></td>

						</tr>
						
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						</table>

						<br>Thank you for your referral to the Intestine Care Line at the University of Washington Medical Center. This confirms that we've received referral paperwork for your patient. 
						<%if objRS("AcknowNeedNone") then %>
						Sufficient records were included; the referral is now complete.
						<%Else%>
						To complete the referral please fax<%if objRS("AcknowNeedNotes") then response.Write ", progress notes including height and weight"%>
						<%if objRS("AcknowNeedDemo") then response.Write ", demographics"%>
						<%if objRS("AcknowNeedDx") then response.Write ", consult reason"%>
						<%if objRS("AcknowNeedLabs") then response.Write ", labs studies"%>
						<%if objRS("AcknowNeedReports") then response.Write ", radiology/pathology reports"%>
						<%if objRS("AcknowNeedIns") then response.Write ", insurance information (including copy of patient's insurance card or policy ID number)"%>
						<%if objRS("AcknowNeedAlcohol") then response.Write ", alcohol history"%>
						to our referral coordinator at 206-598-4287.
						<%end If%>
						<br>
						<br>We are in the process of logging information, reviewing records, and verifying insurance. Our goal is to contact <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%> within two weeks to make an
						appointment. We'll forward the appointment details to your office after scheduling.
						<br>
						<br>Thank you again for your referral. We look forward to participating in your patient's care and will make sure to keep you informed of <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "his"%>
						progress through our system. Please feel free to contact our referral coordinator directly at 206-598-8288 with any questions or concerns regarding this patient.
						<br>
						<br>
						<br>
						<br><i>Intestine Care Line</i>		
						<br><i>University of Washington Medical Center</i>
						<br>
						<br><br><br><hr>
						<br>
						<br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr><td width="70%"><font size=-1>Note: this transmission may contain confidential medical information. If received in error, please return by mail to this address.</font></td>
							<td width="30%" align="right"><font size=-1>Intestine Care & Transplantation
																		<br>UWMC Box 356175
																		<br>1959 NE Pacific Street
																		<br>Seattle, WA 98195
																		
						</tr>
						</table>		
						
				<%Else%>
						</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr >
						    <td width="70%" ><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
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
                       
						<br><font size=+1>Thank you for your referral to Kidney Care Services at University of Washington Medical Center. This message confirms that we've received referral paperwork for your patient, <%=objRS("FirstName")&" "& objRS("LastName")%>. 
						
						<br />Our goal is to contact your patient as soon as possible
						to make an appointment. We'll forward the appointment details to your office after scheduling.
						
						<%if objRS("KPAcknowNeedNone") then %>
						<%Else%>
						<br>
						<br><b>We are requesting that you please fax the following to our referral coordinator, <%=objUser("EmployFname")&" "&objUser("EmployLname")%> at 206-598-7176 as soon as possible:
						<%if objRS("AcknowNeedHP") then response.Write "<br>- Clinic Notes"%>
						<%if objRS("AcknowNeedCXR") then response.Write "<br>- Tests report"%>
						<%if objRS("KPAcknowNeedLabs") then response.Write "<br>- Labs studies"%>
						<%if objRS("AcknowNeedPath") then response.Write "<br>- Renal Pathology report"%>
						<%end If%>
						</b><br>
						<br>Thank you again for your referral. We look forward to participating in your patient's care and will make sure to keep you informed of <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "his"%>
						progress through our system. 
						
						<br />Please feel free to contact our referral coordinator directly at <%=objUser("Phone")%> with any questions or concerns regarding this patient.
						<br>
						
						<%If objRS("NephrologyOnly") then %>
						<br><i>Kidney Care Team</i>
						<%else %>
						<br><i>Kidney Transplant Team</i>
						<%end If %>
						<br><i>University of Washington Medical Center</i>
						<br></font>
					    <br />
					   
					
						<table border=1 ID="Table5">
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
                    objRS1.Close
					Set objRS1 = Nothing
					
					 objUSER.Close
					Set objUSER = Nothing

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
