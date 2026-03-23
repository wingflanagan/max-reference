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
					Dim objParm1
					Dim objCmd1
					Dim objRS2
					Dim objCmd3
					Dim oConn
					Dim adVarChar
					Dim adDate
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

					Set objRS = objCmd3.Execute%>



						<%If Request.Form("Action") = "Update" Then%>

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
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>

						<br>This letter is to confirm your appointments at the University of Washington Medical Center for pre-lung transplant testing.
						This letter contains important information for your review. Please read each section carefully, and call us if you have questions.
						You may park in the Patient and Visitors' Parking Lot (Triangle Parking Garage) adjacent to the hospital. Remember to have your parking
						validated before you leave the medical center. If you need directions to the locations of any of your appointments, you can go to the
						Information Desk in the main lobby on the 3rd floor of the medical center.

						<%=Replace(Request.Form("txtComments"),vbCrLf,"<BR>")%>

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

						<table ID="Table2">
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
						<form action="letterWorkupConsultsPatient.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
						<input type="hidden" name="Action" value="Update" >
						<br>This letter is to confirm your appointments at the University of Washington Medical Center for pre-lung transplant testing.
						This letter contains important information for your review. Please read each section carefully, and call us if you have questions.
						You may park in the Patient and Visitors' Parking Lot (Triangle Parking Garage) adjacent to the hospital. Remember to have your parking
						validated before you leave the medical center. If you need directions to the locations of any of your appointments, you can go to the
						Information Desk in the main lobby on the 3rd floor of the medical center.
						<br>
						<br>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					adVarChar = 200
					adDate = 7


					'Our ConsultDate field
        				objRS1.Fields.Append "ConsultDate", adDate, 50

					'Our ConsultTime field
        				objRS1.Fields.Append "ConsultTime", adDate, 50

					'Our ConsultWith field
        				objRS1.Fields.Append "ConsultWith", adVarChar, 50

        			'Our ConsultText field
        				objRS1.Fields.Append "ConsultText", adVarChar, 5000


					'Open the recordset
					objRS1.Open%>

						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
						objRS2.Open "Select *  from WorkupLung Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

						If objRS2("SocialWorkNA") and Len(objRS2("SocialWorkDate"))>0 then
							objRS1.AddNew
							objRS1("ConsultDate") = objRS2("SocialWorkDate")
							objRS1("ConsultTime") = objRS2("SocialWorkTime")
							objRS1("ConsultWith") = objRS2("SocialWorkWith")
							objRS1("ConsultText") = ", Social Worker. Check in at the Social Worker Office, Roome CC-512 (take the Pacific Elevators to the 5th floor; that office is located directly off the elevators). You will need to bring the member(s) of your support group with you to this appointment."
						ENd If
						If objRS2("FinNA") and Len(objRS2("FinDate"))>0 then
							objRS1.AddNew
							objRS1("ConsultDate") = objRS2("FinDate")
							objRS1("ConsultTime") = objRS2("FinTime")
							objRS1("ConsultWith") = objRS2("FinWith")
							objRS1("ConsultText") = ", Financial Counselor, Room BB-306 (3rd floor)."
						ENd If
						If objRS2("NutritionNA") and Len(objRS2("NutritionDate"))>0 then
							objRS1.AddNew
							objRS1("ConsultDate") = objRS2("NutritionDate")
							objRS1("ConsultTime") = objRS2("NutritionTime")
							objRS1("ConsultWith") = objRS2("NutritionWith")
							objRS1("ConsultText") = ", Nutrition Clinic, 7 East (take the Pacific Elevators to the 7th floor; turn right)."
						ENd If
						If objRS2("ThoSurgNA") and Len(objRS2("ThoSurgDate"))>0 then
							objRS1.AddNew
							objRS1("ConsultDate") = objRS2("ThoSurgDate")
							objRS1("ConsultTime") = objRS2("ThoSurgTime")
							objRS1("ConsultWith") = objRS2("ThoSurgWith")
							objRS1("ConsultText") = ", Transplant Surgeon, Thoracic Surgery Clinic. The Thoracic Surgery Clinic is located in the New Surgery Pavilion,  3rd floor (Surgeical Specialties Center)."
						ENd If
						If objRS2("OsteoNA") and Len(objRS2("OsteoDate"))>0 then
							objRS1.AddNew
							objRS1("ConsultDate") = objRS2("OsteoDate")
							objRS1("ConsultTime") = objRS2("OsteoTime")
							objRS1("ConsultWith") = objRS2("OsteoWith")
							objRS1("ConsultText") = ", Metabolic Bone Disease Clinic, Medicine Specialties Clinic, 3rd floor."
						ENd If
						If objRS2("RePulmNA") and Len(objRS2("RePulmDate"))>0 then
							objRS1.AddNew
							objRS1("ConsultDate") = objRS2("RePulmDate")
							objRS1("ConsultTime") = objRS2("RePulmTime")
							objRS1("ConsultWith") = objRS2("RePulmWith")
							objRS1("ConsultText") = ", Pulmonary Clinic, Medicine Specialties Clinic, 3rd floor."
						ENd If
						If objRS2("ClassNA") and Len(objRS2("ClassDate"))>0 then
							objRS1.AddNew
							objRS1("ConsultDate") = objRS2("ClassDate")
							objRS1("ConsultTime") = objRS2("ClassTime")
							objRS1("ConsultWith") = objRS2("ClassWith")
							objRS1("ConsultText") = "Lung Transplant Education Class, Plaza Cafeteria Conference Room, 1st floor (the conference rooms are located across from the eating area). You will need to bring the member(s) of your support group with you to this class."
						ENd If
						If objRS2("OtherNA") and Len(objRS2("OtherDate"))>0 then
							objRS1.AddNew
							objRS1("ConsultDate") = objRS2("OtherDate")
							objRS1("ConsultTime") = objRS2("OtherTime")
							objRS1("ConsultWith") = objRS2("OtherWith")
							objRS1("ConsultText") = objRS2("OtherConsult")
						ENd If

						If not objRS1.EOF  then
								objRS1.Sort = "ConsultDate Asc, ConsultTime Asc"

								objRS1.MoveFirst%>
						<br><textarea align="left" rows=30 cols=100 name="txtComments" >
								<%Do While not objRS1.EOF

								response.write vbCrLf&vbCrLf&FormatDateTime(objRS1("ConsultDate"),1)&" at "&objRS1("ConsultTime")
								response.write vbCrLf&objRS1("ConsultWith")&objRS1("ConsultText")

								objRS1.MoveNext
								Loop%>
						</textarea>

						<%End If%>


						<%objRS1.Close
						Set objRS1 = Nothing
						objRS2.Close
						Set objRS2 = Nothing%>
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
						<br><br><input type=submit name=btnSubmit value="Print Preview" ID="Submit1">
						</form>

				<%End If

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
