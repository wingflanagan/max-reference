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
					Dim objRS3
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
					Dim objUser
					Dim adParamInput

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
							<td><font size=+1><%=objRS2("EmployFName")&" "&objRS2("EmployLName")%>, <%=objRS2("Title")%></td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						
						<tr><td><b>PHONE AND FAX NUMBERS:</td>
							<td><b>SENDERS PHONE AND FAX NUMBERS:</td>
						</tr>
						<tr>
							<td><font size=+1>Telephone: <%=objRS("ReferrerPhone")%></td>
							<td><font size=+1>Telephone: <%If objRS2("EmployeeLogin")="gibbok" then response.write "206-598-1330" else response.write objRS2("Phone")%></td>
						</tr>
						<tr><td ><br></td>
							<td ></td>
						</tr>
						<tr>
							<td><font size=+1>FAX: <%=objRS("ReferrerFax")%></td>
							<td><font size=+1>FAX: <%If objRS2("EmployeeLogin")="gibbok" then response.write "206-598-3551" else response.write objRS2("Fax")%></td>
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

						
						<%if objRS("NotSeenUnreached") then%>
						<br>We are sorry to inform you that we have been unable to contact your patient despite multiple attempts over the past 90 days. <b>We will need to terminate the referral for this patient. Should you wish to re-refer your patient in the future, please contact our
						referral coordinator at <%If objRS2("EmployeeLogin")="gibbok" then response.write "206-598-1330" else response.write objRS2("Phone")%> (phone) or 206-598-4287 (fax).</b> 
						Please feel free to discuss the care of your patients with our physicians who are always available via MEDCON at 1-800-326-5300.
						<%end If%>
						<%if objRS("NotSeenDeclined") then%>
						<br>Thank you for referring your patient to the Liver Care Line Program at the University of Washington Medical Center. This confirms that we've attempted to offer an appointment for your patient.
						 Unfortunately, we've been unable to schedule <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%> because
						<%if objRS("Gender")="F" then response.write "she" else if objRS("Gender")="M" then response.write "he"%> declined the appointment.
						<br>
						<br>If circumstances change and your patient reconsiders, please feel free to re-refer <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%>  
						to our program. Our liver care clinic's new patient scheduler can be contacted directly at <%If objRS2("EmployeeLogin")="gibbok" then response.write "206-598-1330" else response.write objRS2("Phone")%> with any questions or concerns. Thank you again for your referral. 
						<%end If%>
						<%if objRS("NotSeenIns") then%>
						 Unfortunately, we've been unable to schedule <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%> because
						 UWMC is not a contracted facility with the patient's insurance plan. The patient would not have medical coverage under <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "his"%> insurance for the transplant related services we would be providing.
						<br>
						<br>If your patient's insurance changes, please feel free to re-refer <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%>  
						to our program. 
						<br />
						<br />Thank you again for your referral. 
						<%end If%>
						<br>
						<br>
						<br>
						<br><i>Scott W. Biggins, MD</i>
						<br><i>Director, Liver Care Line</i>
						<br><i>Chief, Hepatology</i>
						<br><i>University of Washington Medical Center</i>
						<br><br>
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
						
				<%ElseIf objRS("Organ")="Intestine" then%>
						</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						<tr>
						    <td ><font size=+1><i>Intestine Care Line </i>APPOINTMENT NOTIFICATION</font></td>
											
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
							<td><font size=+1>FAX: 206-598-4287</td>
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

						
						<%if objRS("NotSeenUnreached") then%>
						<br>We are sorry to inform you that we have been unable to contact your patient despite multiple attempts over the past 90 days. <b>We will need to terminate the referral for this patient. Should you wish to re-refer your patient in the future, please contact our
						referral coordinator at 206-598-8288 (phone) or 206-598-4287 (fax).</b> 
						Please feel free to discuss the care of your patients with our physicians who are always available via MEDCON at 1-800-326-5300.
						<%end If%>
						<%if objRS("NotSeenDeclined") then%>
						<br>Thank you for referring your patient to the Intestine Care Line Program at the University of Washington Medical Center. This confirms that we've attempted to offer an appointment for your patient.
						 Unfortunately, we've been unable to schedule <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%> because
						<%if objRS("Gender")="F" then response.write "she" else if objRS("Gender")="M" then response.write "he"%> declined the appointment.
						<br>
						<br>If circumstances change and your patient reconsiders, please feel free to re-refer <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%>  
						to our program. Our intestine care clinic's new patient scheduler can be contacted directly at 206-598-8288 with any questions or concerns. Thank you again for your referral. 
						<%end If%>
						<%if objRS("NotSeenIns") then%>
						 Unfortunately, we've been unable to schedule <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%> because
						 UWMC is not a contracted facility with the patient's insurance plan. The patient would not have medical coverage under <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "his"%> insurance for the transplant related services we would be providing.
						<br>
						<br>If your patient's insurance changes, please feel free to re-refer <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%>  
						to our program. 
						<br />
						<br />Thank you again for your referral. 
						<%end If%>
						<br>
						<br>
						<br>
						<br><i>Jorge Reyes, MD</i>
						<br><i>Intestine Care Line Director</i>
						<br><i>University of Washington Medical Center</i>
						<br><br>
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
						Thank you for referring your patient to Kidney Care Services at University of Washington Medical Center (UWMC). 
						 
						<%if objRS("KPNotSeenUnreached") then%>
						 Unfortunately, we've been unable to schedule <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%> because
						<%if objRS("Gender")="F" then response.write "she" else if objRS("Gender")="M" then response.write "he"%> has been unreachable. We have attempted by phone and by certified mail to reach <%if objRS("Gender")="F" then response.write "Ms. " else if objRS("Gender")="M" then response.write "Mr. "%> <%=objRS("LastName")%>.
						<br>
						<br>We will keep the requisition and records on file for 45 days. Should you or your patient wish to reschedule an appointment, please do not hesitate to call us.
						<br>
						<br>Thank you again for your referral. We hope arrangements can be made so that we're able to participate in your patient's care.
						Our kidney care clinic's new patient scheduler can be contacted directly at <%=objUser("Phone")%> with any questions or concerns.
						<%end If%>
						<%if objRS("KPNotSeenDeclined") then%>
						 Unfortunately, <%if objRS("Gender")="F" then response.write "she" else if objRS("Gender")="M" then response.write "he"%> declined the appointment.
						<br>
						<br>If circumstances change and your patient reconsiders, please feel free to re-refer <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%>  
						to our program. Our kidney care clinic's new patient scheduler can be contacted directly at <%=objUser("Phone")%> with any questions or concerns. Thank you again for your referral. 
						<%end If%>
						<%if objRS("KPNotSeenInsurance") then%>
						 Unfortunately, we've been unable to schedule <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%> because
						 UWMC is not a contracted facility with the patient's insurance plan. The patient would not have medical coverage under <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "his"%> insurance for the transplant related services we would be providing.
						<br>
						<br>If your patient's insurance changes, please feel free to re-refer <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%>  
						to our program. 
						<br />
						<br />Thank you again for your referral. 
						<%end If%>
						<%if objRS("NotSeenWrong") then%>
						 <br /><br /><b> After evaluation of the referral we will forward your referral to <%=objRS("KPPatientNotSeenNote")%>, UWMC, which we feel is the appropriate clinic for your patient.
						</b><br>
						
						<br>If circumstances change, please feel free to re-refer <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%>  
						to our program. Thank you for letting the University of Washington Medical Center be part of your patient's care.
						<%end If%>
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
					   
						<table border=1 ID="Table6">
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
						
					<%Set objRS3 = Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select * From qDialysis Where ReferralID="&Request.QueryString("Referral")&" " , oConn, 1, 3
					 
					 If not objRS3.EOF then%>
					    <%If Len(objRS3("Center"))>0 then%>
					 
					 <br><p style="page-break-before: always">
					 
					 
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table8">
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
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
						
						<tr><td width="50%"><font ><b>DATE: <%=Date%></b></td>
							<td width="50%"></td>
						</tr>
						
						<tr><td width="50%"><font ><b><br />TO:</b></td>
							<td width="50%"><font ><b><br />FROM:</td>
						</tr>
						<tr><td > <font ><font ><%=objRS3("Center")%></td>
							<td><font ><font ><%=objUser("EmployFname")&" "&objUser("EmployLname")%></td>
						</tr>
						<tr><td > <font ><font ><%=objRS3("Address")&", "&objRS3("City")&", "&objRS3("State")&", "&objRS3("Zip")%><%if len(objRS3("Comments"))>0 then response.write "<br>"&objRS3("Comments") %></td>
						    <td><font ><font ><%=objRS("Organ")%> Care Services</td>
							
						</tr>
						
						<tr><td><font ><b><br />PHONE AND FAX NUMBERS:</td>
							<td><font ><b><br />SENDER'S PHONE AND FAX NUMBERS:</td>
						</tr>
						<tr>
							<td><font >Telephone: <%=objRS3("Phone")%></td>
							<td><font >Telephone: <%=objUser("Phone")%></td>
						</tr>
						
						<tr>
							<td><font >FAX: <%=objRS3("Fax")%></td>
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
						Thank you for referring your patient to Kidney Care Services at University of Washington Medical Center (UWMC). 
						 
						<%if objRS("KPNotSeenUnreached") then%>
						 Unfortunately, we've been unable to schedule <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%> because
						<%if objRS("Gender")="F" then response.write "she" else if objRS("Gender")="M" then response.write "he"%> has been unreachable. We have attempted by phone and by certified mail to reach <%if objRS("Gender")="F" then response.write "Ms. " else if objRS("Gender")="M" then response.write "Mr. "%> <%=objRS("LastName")%>.
						<br>
						<br>We will keep the requisition and records on file for 45 days. Should you or your patient wish to reschedule an appointment, please do not hesitate to call us.
						<br>
						<br>Thank you again for your referral. We hope arrangements can be made so that we're able to participate in your patient's care.
						Our kidney care clinic's new patient scheduler can be contacted directly at <%=objUser("Phone")%> with any questions or concerns.
						<%end If%>
						<%if objRS("KPNotSeenDeclined") then%>
						 Unfortunately, <%if objRS("Gender")="F" then response.write "she" else if objRS("Gender")="M" then response.write "he"%> declined the appointment.
						<br>
						<br>If circumstances change and your patient reconsiders, please feel free to re-refer <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%>  
						to our program. Our kidney care clinic's new patient scheduler can be contacted directly at <%=objUser("Phone")%> with any questions or concerns. Thank you again for your referral. 
						<%end If%>
						<%if objRS("KPNotSeenInsurance") then%>
						 Unfortunately, we've been unable to schedule <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%> because
						 UWMC is not a contracted facility with the patient's insurance plan. The patient would not have medical coverage under <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "his"%> insurance for the transplant related services we would be providing.
						<br>
						<br>If your patient's insurance changes, please feel free to re-refer <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%>  
						to our program. 
						<br />
						<br />Thank you again for your referral. 
						<%end If%>
						<%if objRS("NotSeenWrong") then%>
						 <br /><br /><b> After evaluation of the referral we will forward your referral to <%=objRS("KPPatientNotSeenNote")%>, UWMC, which we feel is the appropriate clinic for your patient.
						</b><br>
						
						<br>If circumstances change, please feel free to re-refer <%if objRS("Gender")="F" then response.write "her" else if objRS("Gender")="M" then response.write "him"%>  
						to our program. Thank you for letting the University of Washington Medical Center be part of your patient's care.
						<%end If%>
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
					   
						<table border=1 ID="Table10">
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
					 
					 <% End If
					 End IF
					 
					 objRS3.Close
					Set objRS3 = Nothing%>		
						
				<%	End If

				'Close and dereference database objects
                    objRS1.Close
					Set objRS1 = Nothing
					 objRS2.Close
					Set objRS2 = Nothing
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
