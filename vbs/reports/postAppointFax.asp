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

					If not objRS.EOF then%>
						</p>
						<br><center><font size=+2>University of Washington Medical Center</font></center>
						<center><font size=+1>Transplant Services Clinic</font></center>
						<br><br>
						<br><center><font size=+1>FACSIMILE TRANSMITTAL SHEET</font></center>


						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						<tr><td width="50%">TO:</td>
							<td width="50%">FROM:</td>
						</tr>
						<tr><td >__________________________________________</td>
							<td><b><%=objRS("Organ")%> Transplant Clinic</td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						<tr><td >FAX NUMBER:</td>
							<td >TOTAL NO. OF PAGES INCLUDING COVER:</td>
						</tr>
						<tr>
							<td>__________________________________________</td>
							<td>__________________________________________</td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						<tr><td>PHONE AND FAX NUMBERS:</td>
							<td>SENDERS PHONE AND FAX NUMBERS:</td>
						</tr>
						<tr>
							<td>Telephone:_________________________________</td>
							<td>Telephone: 206-598-6700</td>
						</tr>
						<tr><td ><br></td>
							<td ></td>
						</tr>
						<tr>
							<td>FAX:_______________________________________</td>
							<td>FAX: 206-598-6706</td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						<tr>
							<td colspan="2">REGARDING: <%=objRS("FirstName")&" "& objRS("LastName")&" "&objRS("DOB")%></td>

						</tr>
						<tr>
							<td colspan="2" ><%=objRS("Address")&" "&objRS("Address2")&", "&objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%></td>

						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						</table>

						<br>
						Date: <%=Date%>
						<br>
						<br>Dear Dr. <%=objRS("ReferrerFName")&" "& objRS("ReferrerLName")%>
						<br>
						<br>Your patient, <%=objRS("FirstName")&" "& objRS("LastName")%> was seen in Transplant Clinic today.
						Accompanying this fax are copies of today's clinic notes, current medications list, and today's laboratory results.
						We will notify you when your patient is ready to return to your care.
						<br>
						<br>Please feel free to contact us if you have any further questions or concerns regarding this patient.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br><%=objRS("Organ")%> Transplant Team
						<br>
						<br>
						<br>
						<br>
						<br><font size=-1>Note: this transmission may contain confidential medical information. If received in error, please return by mail to above address.</font>
						<br><br><hr>
						<br>
						<br><center><font size=+1>UNIVERSITY OF WASHINGTON MEDICAL CENTER
						<br>1959 NE PACIFIC STREET, BOX 356174
						<br>SEATTLE, WA 98195-6174</font></center>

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
