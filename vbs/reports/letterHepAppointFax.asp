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
					Dim objCmd3
					Dim oConn
					Dim objRS1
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
					objParm.Value = Request.Form("txtRefID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then		
					%>
						</p>
						<center><font size=+2>University of Washington Medical Center</font></center>
						<center><font size=+1>Liver Care Center</font></center>
						<br><hr width="75%">
						<br><center><font size=+3>Appointment Notification</font></center>
					
						
						<br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td width="65%"></td>
							<td width="35%"><b>Department of Medicine</td>
						</tr>
						<tr><td >Date: <%=Date%> </td>
							<td ><b>Division of Gastroenterology</td>
						</tr>
						<tr><td ></td>
							<td ><b>Hepatology Service</td>
						</tr>

						<tr><td ><br></td>
							<td></td>
						</tr>
						<tr><td ></td>
							<td >University of Washington</td>
						</tr>
						<tr>
							<td><font size=+1>Please deliver this fax to your physician:</td>
							<td>Department of Medicine</td>
						</tr>
						<tr>
							<td><font size=+1>Referring Provider: Dr. <%=objRS("ReferrerFName")&" "& objRS("ReferrerLName")%></font>
							</td>
							<td>1959 NE Pacific Street</td>
						</tr>
						<tr>
							<td><font size=+1>Fax#: <%=objRS("ReferrerFax")%></font></td>
							<td>Box 356174</td>
						</tr>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From qPCP Where PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3%>
						<%If not objRS1.EOF then%>
							<%If objRS1("PhysicianID")<>objRS("ReferrerID") then%>
							<tr><td ><font size=+1>Primary Care Provider: Dr. <%=objRS1("FName")&" "& objRS1("LName")%></td>
							<td >Seattle, WA 98195-6174</td>
							</tr>
							<tr><td ><font size=+1>Fax#: <%=objRS1("Fax")%></td>
							<td ></td>
							</tr>
							<%Else%>
							<tr><td ></td>
							<td >Seattle, WA 98195-6174</td>
							</tr>
							<tr><td ><br></td>
							<td ></td>
							</tr>
							<%end If%>
						<%Else%>
						<tr><td ></td>
							<td >Seattle, WA 98195-6174</td>
						</tr>
						<tr><td ><br></td>
							<td ></td>
						</tr>	
						<%	End If%>

						<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						
						<tr><td ></td>
							<td >Charles Calhoun, Patient Care Coord.</td>
						</tr>
						<tr><td ></td>
							<td >New Appointments: 206-598-2217</td>
						</tr>

						<tr><td></td>
							<td>Fax: 206-598-3551</td>
						</tr>
						
						<tr>
							<td>Regarding patient:</td>
							<td></td>
						</tr>
						<tr>
							<td><hr align="left" width="35%"></td>
							<td></td>
						</tr>
						<tr><td><%=objRS("FirstName")&" "& objRS("LastName")%> </td>
							<td></td>
						</tr>
						<tr>
							<td><br>Birth date: <%=objRS("DOB")%></td>
							<td></td>
						</tr>
						<tr>
							<td><br><%=objRS("Address")&" "&objRS("Address2")%></td>
							<td></td>
						</tr>
						<tr>
							<td><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
							</td>
							<td></td>
						</tr>
						<tr>
							<td><hr align="left" width="35%"></td>
							<td></td>
						</tr>
						</table>
						<br>Your patient, <%=objRS("FirstName")&" "& objRS("LastName")%>,
						has been scheduled to see one of the physicians in the Liver Care Center at the University
						of Washington Medical Center on:
						<br>
						<br><font size=+1> <%=FormatDateTime(objRS("LiverClinicAppointDate"),1)%></font>.
						<br>
						
						<br>An additional correspondence outlining our impressions will be faxed to you on the day of the appointment. It is our goal to provide you with the most expedient
						feedback regarding your patient. If you have
						any questions about the scheduling of the appointment, please contact our Patient Care Coordinator at 206-598-2217.
						<br>
						<br>Your patient has received a separate notification regarding this appointment.
						<br>
						<br>Please do not hesitate to contact us if you have comments regarding the service provided to you.
						<br>
						<br>Thank you for the referral. We look forward to meeting your patient.
						<br>
		
						<br>
						<br>
						<br><hr><center><font size=+1>Please contact 206-598-2217 if this fax was sent to the wrong number or you have questions about this form.</font></center>

				<%	End If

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
