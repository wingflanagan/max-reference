<%Option Explicit%>
<html>
	<head>
		<title>MAX Report</title>
	</head>
	<body bgcolor=white>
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

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				    objRS1.Open "Select * from qPhysicians where PatientID ="&objRS("PatientID")&"  order by Referring desc, PhysicianID desc ", Oconn, 1, 3
					%>
						<div style="font:10pt Arial">
						<center><img src="UWMedicine.gif"><hr noshade size=1>
						<font size=+1>Appointment Notification</font></center><br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" style="font:10pt Arial">
						<tr><td width="60%"></td>
							<td width="40%"></td>
						</tr>
						<tr><td>Date: <%=Date%> </td>
							<td><font size=+1><b>Department of Surgery</td>
						</tr>
						<tr><td></td>
							<td><font size=+1>Lung Transplant Program</font><br>&nbsp</td>
						</tr>
						<tr><td></td>
							<td>University of Washington Medical Center</td></tr>
						<tr>
							<td><b>Please deliver this fax to your physician:</td>
							<td>Box 356175<br>Seattle, WA 98195-6175</td>
						</tr>
						<tr>
							<td><b>Referring Provider: Dr. <%=objRS1("FName")&" "& objRS1("LName")%></td>
							<td>Phone: 206-598-5277<br>Fax: 206-598-3425</td>
						</tr>
						<%If Len(objRS1("Fax")) > 0 Then%>
						  <tr>
							  <td><b>Fax#: <%=objRS1("Fax")%></td>
							  <td></td>
						  </tr>
						<%End If%>
						<tr><td><br></td>
							<td></td>
						</tr>
						<tr><td><br></td>
							<td></td>
						</tr>
						<tr>
							<td>Regarding Patient:</td>
							<td></td>
						</tr>
						<tr>
							<td><hr align="left" width="35%"></td>
							<td></td>
						</tr>
						<tr><td><%=objRS("FirstName")&" "& objRS("LastName")%><br>
							Birth Date: <%=objRS("DOB")%><br>
						    <%=objRS("Address")&" "&objRS("Address2")%><br>
							<%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%></td>
							<td></td>
						</tr>
						<tr>
							<td><hr align="left" width="35%"></td>
							<td></td>
						</tr>
						</table>
						<br>
						<br>Dear <%if objRS1("Prefixe")="MD" or objRS1("Prefixe")="DO" then response.write "Dr. " else response.write "Mr./Ms. "%><%=objRS1("LName")%>,
						<br>
						<br>Thank you for referring <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%> to the University of Washington Medical Center (UWMC) as a possible lung transplant candidate.
						<br>
						<br>Your patient has been contacted by the Nurse Coordinator, and has received a thorough overview of lung transplant and the evaluation process.
						<br>
						<br>We have scheduled an initial consultation appointment for <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%> in the UW Medicine Lung Transplant Clinic on <%=FormatDateTime(objRS("ClinicAppointDate"),1)%><%if Len(objRS("ClinicAppointStart")) > 0 then Response.Write " at " & objRS("ClinicAppointStart")%>.
						<br>
						<br>We appreciate your referral to the University of Washington Lung Transplant Program, and we look forward to working together with you as we consider your patient for transplant.
						If you have any questions or concerns, please do not hesitate to contact us at 206-598-5277.
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>Lung Transplant Team
						<br>
						<br><hr><center>Please contact 206-598-5277 if this fax was sent to the wrong number or you have questions about this form.</center>
						</div>
				<%
					objRS.Close
					Set objRS = Nothing
					objRS1.Close
					Set objRS1 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
	</body>
</html>