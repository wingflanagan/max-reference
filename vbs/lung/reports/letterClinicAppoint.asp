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




					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objParm1
					Dim objCmd1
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

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LetterLungPatient"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute



						If not objRS.EOF then%>

						<%If Request.Form("Action") = "Update" Then%>
						<br>
						<br>
						<table ID="Table1">
						<tr><td width="65%"></td>
						<td width="35%" align=right><img src="UWMedicine.gif"></td></tr>
						<tr><td></td>
						<td align=right><i><b style='mso-bidi-font-weight:normal'><istyle='mso-bidi-font-style:normal'><span style='font-size:16.0pt;font-family:
"Franklin Gothic Medium";mso-fareast-font-family:"Times New Roman";mso-bidi-font-family:
"Times New Roman";mso-ansi-language:EN-US;mso-fareast-language:EN-US;
mso-bidi-language:AR-SA'>Department of Surgery</span></i></b></td></tr>
						<tr>
						<tr></tr>
						<td></td>
						<td><b style='mso-bidi-font-weight:normal'><span
							style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Lung Transplant Program<o:p></o:p></span></b></td>
						</tr>
						<tr><td></td>
						<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>University of Washington Medical Center</span></td></tr>
						<tr><td>Date <%=Date%></td>
						<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Box 356175<br>Seattle, WA 98195-6175</span></td>
						</tr>
						<tr><td></td>
						<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Phone: (206)598-5277<br>Fax: (206)598-3425</span></td>
						</tr>
						</table>

						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. "%><%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>

						<br>This is your confirmation letter for your initial appointment with the Lung Transplant Program at the University of Washington. Your appointment is set
						for <%=objRS("ClinicAppointDate")%> at <%=objRS("ClinicAppointStart")%>, in the Medical Specialties Clinic on the 3rd floor of the UW Medical Center.
						<br>
						<%If objRS("ClinicWithCT") or objRS("ClinicWithPFTs") or objRS("ClinicWithLabs") then%>
						<br>In addition to the appointment with your transplant pulmonologist, you have also been scheduled for the following:
							<%If objRS("ClinicWithCT") then%>
							<br><%=Request.Form("txtCTComments")%>
							<%end If%>
							<%If objRS("ClinicWithPFTs") then%>
							<br><%=Request.Form("txtPFTComments")%>
							<%end If%>
							<%If objRS("ClinicWithLabs") then%>
							<br><%=Request.Form("txtLabComments")%>
							<%end If%>

						<br>
						<%End If%>
						<br>Several Metro Transit buses, which stop directly in front of the main entrance, serve the University of Washington Medical Center.
						If you drive, please review the Maps and Directions brochure included with this packet of information for directions to the Medical Center and the Pavillion Parking Garage.
						<br>
						<br>Please check in at the reception desk in the clinic 30 minutes prior to your appointment.  You should be prepared to spend approximately three hours at the Medical Center,
						to allow time for a thorough evaluation.
						<br>
						<br>Some Important Reminders:
						<br>
						<br> 1. To maintain accurate records, UW Medicine will request verification of registration information at each visit.
						Please bring your current insurance card with you to every clinic visit.
						<br>
						<br> 2. Enclosed is a brief medical history form.  Please bring the completed form and all your medications in
						their original containers with you to the clinic.  This will help your visit run more smoothly.
						<br>
						<br> 3. Enclosed you will find copies of two documents that explain important information about transplantation at
						the University of Washington Medical Center (UWMC):  The Patient Acknowledgement and Selection Criteria.  Please review these
						carefully prior to your first appointment.  We encourage you to ask questions about this information during your appointments at UWMC.
						<br>
						<br> 4. You may have been instructed to bring a CD of your radiology studies (chest x-ray, CT scan, etc.) with you to this appointment.
						Please give it to your doctor in the Medical Specialties Clinic.
						<br>
						<br> 5. Please bring this envelope and all the enclosed documents to your first appointment.
						<br>
						<br>To cancel or reschedule your appointment, please contact the Pre-Lung Transplant Office at 206-598-5277.
						Transplant related appointments are always made and changed through the transplant office.
						<br>
						<br>Thank you for choosing the University of Washington for your medical care.  We look forward to seeing you.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>UW Medicine Lung Transplant Team
						<br>
						<br>
						<br>CC: UW Medicine Medical Records (U<%=objRS("HospitalNum")%>)
						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute

							Do While Not objRS1.EOF%>

								<br>
								<br><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%>
								<%if Len(objRS1("Address1"))>0 then response.Write "<br>"&objRS1("Address1")%>
								<%if Len(objRS1("Address2"))>0 then response.Write "<br>"&objRS1("Address2")%>
								<br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%>
								<%
								objRS1.MoveNext


							Loop%>
							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>
						<%Else%>
						<br>
						<br>
						<table>
						<tr><td width="65%"></td>
						<td width="35%" align=right><img src="UWMedicine.gif"></td></tr>
						<tr><td></td>
						<td align=right><i><b style='mso-bidi-font-weight:normal'><istyle='mso-bidi-font-style:normal'><span style='font-size:16.0pt;font-family:
"Franklin Gothic Medium";mso-fareast-font-family:"Times New Roman";mso-bidi-font-family:
"Times New Roman";mso-ansi-language:EN-US;mso-fareast-language:EN-US;
mso-bidi-language:AR-SA'>Department of Surgery</span></i></b></td></tr>
						<tr>
						<tr></tr>
						<td></td>
						<td><b style='mso-bidi-font-weight:normal'><span
							style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Lung Transplant Program<o:p></o:p></span></b></td>
						</tr>
						<tr><td></td>
						<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>University of Washington Medical Center</span></td></tr>
						<tr><td>Date <%=Date%></td>
						<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Box 356175<br>Seattle, WA 98195-6175</span></td>
						</tr>
						<tr><td></td>
						<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Phone: (206)598-5277<br>Fax: (206)598-3425</span></td>
						</tr>
						</table>

						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
						<form action="letterClinicAppoint.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay >
						<input type="hidden" name="Action" value="Update" >
						<br>This is your confirmation letter for your initial appointment with the Lung Transplant Program at the University of Washington. Your appointment is set
						for <%=objRS("ClinicAppointDate")%> at <%=objRS("ClinicAppointStart")%>, in the Medical Specialties Clinic on the 3rd floor of the UW Medical Center.
						<br>
						<%If objRS("ClinicWithCT") or objRS("ClinicWithPFTs") or objRS("ClinicWithLabs") then%>
						<br>In addition to the appointment with your transplant pulmonologist, you have also been scheduled for the following:
							<%If objRS("ClinicWithCT") then%>
							<br><textarea rows=2 cols=100 name="txtCTComments" >- CT scan, Radiology Department, 2nd floor</textarea>
							<%end If%>
							<%If objRS("ClinicWithPFTs") then%>
							<br><textarea rows=2 cols=100 name="txtPFTComments" >- Pulmonary Function Tests, PFT Diagnostic Lab, Room EC-236, 2nd floor</textarea>
							<%end If%>
							<%If objRS("ClinicWithLabs") then%>
							<br><textarea rows=2 cols=100 name="txtLabComments" >- stop by the Blood Draw Lab, located on the 3rd floor (next to the Cascade Elevators), and get your lab work done</textarea>
							<%end If%>

						<br>
						<%End If%>
						<br>Several Metro Transit buses, which stop directly in front of the main entrance, serve the University of Washington Medical Center.
						If you drive, please review the Maps and Directions brochure included with this packet of information for directions to the Medical Center and the Pavillion Parking Garage.
						<br>
						<br>Please check in at the reception desk in the clinic 30 minutes prior to your appointment.  You should be prepared to spend approximately three hours at the Medical Center,
						to allow time for a thorough evaluation.
						<br>
						<br>Some Important Reminders:
						<br>
						<br> 1. To maintain accurate records, UW Medicine will request verification of registration information at each visit.
						Please bring your current insurance card with you to every clinic visit.
						<br>
						<br> 2. Enclosed is a brief medical history form.  Please bring the completed form and all your medications in
						their original containers with you to the clinic.  This will help your visit run more smoothly.
						<br>
						<br> 3. Enclosed you will find copies of two documents that explain important information about transplantation at
						the University of Washington Medical Center (UWMC):  The Patient Acknowledgement and Selection Criteria.  Please review these
						carefully prior to your first appointment.  We encourage you to ask questions about this information during your appointments at UWMC.
						<br>
						<br> 4. You may have been instructed to bring a CD of your radiology studies (chest x-ray, CT scan, etc.) with you to this appointment.
						Please give it to your doctor in the Medical Specialties Clinic.
						<br>
						<br> 5. Please bring this envelope and all the enclosed documents to your first appointment.
						<br>
						<br>To cancel or reschedule your appointment, please contact the Pre-Lung Transplant Office at 206-598-5277.
						Transplant related appointments are always made and changed through the transplant office.
						<br>
						<br>Thank you for choosing the University of Washington for your medical care.  We look forward to seeing you.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>UW Medicine Lung Transplant Team
						<br>
						<br>
						<br>CC: UW Medicine Medical Records (U<%=objRS("HospitalNum")%>)
						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute

							Do While Not objRS1.EOF%>

								<br>
								<br><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%>
								<%if Len(objRS1("Address1"))>0 then response.Write "<br>"&objRS1("Address1")%>
								<%if Len(objRS1("Address2"))>0 then response.Write "<br>"&objRS1("Address2")%>
								<br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%>
								<%
								objRS1.MoveNext


							Loop%>
							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>

						<br><br><input type=submit name=btnSubmit value="Print Preview" >
						</form>

				<%End If

				End If

				'Close and dereference database objects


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

