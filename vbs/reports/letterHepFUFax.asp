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
						<br><center><font size=+3>Visit Follow-up Recommendations</font></center>
					
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td ></td>
							<td align=right><b>CONFIDENTIAL</td>
						</tr>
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
						
						<tr><td >Regarding patient:</td>
							<td >Charles Calhoun, Patient Care Coord.</td>
						</tr>
						<tr><td ><hr align="left" width="35%"></td>
							<td >New Appointments: 206-598-2217</td>
						</tr>

						<tr><td><%=objRS("FirstName")&" "& objRS("LastName")%> </td>
							<td>Fax: 206-598-3551</td>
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
						Your patient, <%=objRS("FirstName")&" "& objRS("LastName")%>, was seen today in the Liver Care Center at the University
						of Washington Medical Center.
					
						<table>
						<tr><td><b>Diagnosis:</b></td>
							<td><b>1)</b>_____________________________________________________________________</td>
						</tr>
						<tr><td></td>
							<td><b>2)</b>_____________________________________________________________________</td>
						</tr>
						<tr><td></td>
							<td><b>3)</b>_____________________________________________________________________</td>
						</tr>
						<tr><td><b>Recommendations:</b></td>
							<td><b>1)</b>_____________________________________________________________________</td>
						</tr>
						<tr><td></td>
							<td><b>2)</b>_____________________________________________________________________</td>
						</tr>
						<tr><td></td>
							<td><b>3)</b>_____________________________________________________________________</td>
						</tr>
						<tr><td></td>
							<td><b>4)</b>_____________________________________________________________________</td>
						</tr>
						</table><b>A correspondence detailing my impressions will be forwarded to you shortly.</b>
						<br>If you are interested in the results of testing obtained at the University of Washington,
						 please contact our Patient Care Coordinator, Charles Calhoun at 206-598-2217.
						 <br>For more immediate viewing of notes and reports, please go to U-Link. To obtain an agreement form and enroll
						 in U-Link call 206-598-5693 or download form from www.UWMedicineReferral.org, click on U-Link.
						<br>Thank you for referring your patient to the Liver Care Center of the University of Washington.
						<br>Sincerely,
						<br>
						<br><center><font size=-2>ATTENDING PHYSICIAN</font></center>
						<hr><center><font size=-2>Disclaimer: This facsimile is a privileged communication and is transmitted for the exclusive use of the receiving addressee.
						It has been disclosed to you from medical records whose confidentiality is protected by state law. State law prohibits you from copying or making any further
						disclosure of it without the specific written consent of the person to whom it pertains, or as otherwise permitted by state law. A general authorization for
						release of medical or other information is NOT sufficient for this purpose(RCW 70.24 Sec.94).
						If this fax was sent to the wrong number, please call 206-598-2217 and mail the communication back to us.
						<br>
						DO NOT SCAN/FILE IN MEDICAL RECORD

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
