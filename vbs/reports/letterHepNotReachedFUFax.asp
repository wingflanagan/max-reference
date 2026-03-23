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
						<center><font size=+2>University of Washington Medical Center</font></center>
						<center><font size=+1>Liver Care Center</font></center>
						<br><hr width="75%">
						<br><center><font size=+3>Referral Status</font></center>
								
						<br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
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
							<td><font size=+1>To: Dr. <%=objRS("ReferrerFName")&" "& objRS("ReferrerLName")%></font>
							</td>
							<td>1959 NE Pacific Street</td>
						</tr>
						<tr>
							<td><font size=+1>Fax#: <%=objRS("ReferrerFax")%></font></td>
							<td>Box 356174</td>
						</tr>
						<tr><td ></td>
							<td >Seattle, WA 98195-6174</td>
						</tr>
						<tr><td ><br></td>
							<td ></td>
						</tr>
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
						<table><tr><td>Our mutual patient is due for: </td>
						<td><input type=checkbox ID="Checkbox1" NAME="Checkbox1"> liver biopsy</td>
						</tr>
						<tr>
						<td></td>
						<td><input type=checkbox ID="Checkbox2" NAME="Checkbox1"> abdominal ultrasound or CT</td></tr> 
						<tr><td></td>
						<td><input type=checkbox ID="Checkbox3" NAME="Checkbox1"> clinic follow-up</td></tr> 
						<tr><td></td>
						<td><input type=checkbox ID="Checkbox5" NAME="Checkbox1"> other________________________________________</td></tr> 
						</table>
					
						<b>We have made several attempts to contact this patient. Calls were made and a letter was sent. We have to date not received any response. If you have any new information regarding whether
						your patient is continuing care with the University of Washington Liver Care Services or if they have established care elsewhere, could you please let us know. We plan to discontinue our
						attempts to contact the patient at this time.</b>
						<br>
												
						<br>Thank you very much for allowing us to participate in this patient's care. 
						<br>
						<br><i>Scott W. Biggins, MD</i>
						<br><i>Director, Liver Care Line</i>
						<br><i>Chief, Hepatology</i>
						<br><i>UWMC Liver Care Services</i>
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
