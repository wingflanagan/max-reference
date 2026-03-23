<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
<%Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientFUVisit"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "VID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("VID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute%>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
			<tr>
				
				<td valign="top" width="597">



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					%>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><p>Visit Date: <font color="Red"><%=objRS2("VisitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td ><p>Physician: <font color="Red"><%=objRS2("FName")&" "&objRS2("LName")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">
				<%


	If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE FUVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", Impression = '"& Cstr(newstr(Request.Form("txtImpression")))&"'"
					strSQL = strSQL & ", Physical = '"& Cstr(newstr(Request.Form("txtPhysical")))&"'"
					strSQL = strSQL & ", [Plan] = '"& Cstr(newstr(Request.Form("txtPlan"))) & "'"
					strSQL = strSQL & ", PharmNote = '"& Cstr(newstr(Request.Form("txtPharmNote")))&"'"
					strSQL = strSQL & ", PatientTime = '"& Cstr(newstr(Request.Form("txtPatientTime")))&"'"
					strSQL = strSQL & ", TimeSpentFor = '"& Cstr(newstr(Request.Form("txtTimeSpentFor")))&"'"

					'Set the Where clause
					strSQL = strSQL & " Where (VisitID =" & Request.QueryString("VID")&") "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing
		End If
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From FUVisits Where VisitID="&Request.QueryString("VID")&" " , oConn, 1, 3%>


				<p>Enter or update before printing a note</p>
		<table>
			<tr><form action="note.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay>
				<input type="hidden" name="Action" value="Update">
				<td bgcolor="#dbdbdb"><p><font face="Arial Black">Pharmacist Note</font></p></td>
				<td><textarea rows=2 cols=50 name=txtPharmNote><%=objRS("PharmNote")%></textarea></td>
			</tr>
			<tr></tr>
			<tr>
				<td bgcolor="#dbdbdb"><p><font face="Arial Black">Physical Exam</font></p></td>
				<td><textarea rows=2 cols=50 name=txtPhysical><%=objRS("Physical")%></textarea></td>
			</tr>

			<tr></tr>
			<tr>
				<td bgcolor="#dbdbdb"><p><font face="Arial Black">Impression</font></p></td>
				<td><textarea rows=2 cols=50 name=txtImpression><%=objRS("Impression")%></textarea></td>
			</tr>
			<tr></tr>
			<tr><td  bgcolor="#dbdbdb"><p><font face="Arial Black">Plan</font></p></td>
				<td><textarea rows=2 cols=50 name=txtPlan><%=objRS("Plan")%></textarea></td>
			</tr>
			<tr></tr>
			<tr><td  bgcolor="#dbdbdb"><p><font face="Arial Black">Time</font></p></td>
				<td>I spent <input type=text name="txtPatientTime" size=8 maxlength=50 value="<%=objRS("PatientTime")%>"> minutes with patient
				 and the majority of this time was spent counseling/coordinating care for the
					following needs,<textarea rows=2 cols=50 name=txtTimeSpentFor><%=objRS("TimeSpentFor")%></textarea></td>
			</tr>
			<tr><td colspan="2">

				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing

					If FullAccess then%>

						<input type=submit name=btnSubmit value="Save">
					<%End If%>

				</form></td>
			</tr>
			</table>
			<hr>
			<table>
			<tr>
			<td><form target="report" action="clinicNote.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString ("VID")%>" method=post name=frmDisplay>
			<input type=submit name=btnSubmit value="Clinic Note"></form>
			</td>
			</tr>
			</table>

			<%


		'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing


		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		oConn.Close
		Set oConn = Nothing%>


					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

