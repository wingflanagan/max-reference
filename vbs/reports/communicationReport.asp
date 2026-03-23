<%Option Explicit%>
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">




	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">

					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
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
					Dim adParamInput,rs,msg

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qpagePatientInfo"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute
					%>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS("HospitalNum")%>  DOB: <%=objRS("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
					<%Set objRS1 = oConn.Execute("Select * From qAllCommunications where PatientID = " & Request.QueryString("ID") & " order by ComDate DESC,CreationDate DESC")%>
					<font face="Arial Black">Communication Log</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						<td  bgcolor="#dbdbdb" align="center">Date <font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">Employee</td>
						<td  bgcolor="#dbdbdb" align="center">Type</td>
						<td  bgcolor="#dbdbdb" align="center">Message</td>
						<td  bgcolor="#dbdbdb" align="center">Time/Date Stamp</td>
						</tr>
						<%Do While not objRS1.EOF
							msg = objRS1("Message")
							If objRS1("app") = "lung" And Len(msg) = 4000 Then
							 	Set rs = oConn.Execute("SELECT Message FROM LungCommunication WHERE ComID = " & objRS1("ComID"))
							    If Not rs.EOF Then msg = rs("Message")
								rs.Close
								Set rs = Nothing
							End If%>
							<TR>
							<td align="center"><%=objRS1("ComDate")%></td>
							<td align="center"><%=objRS1("EmployLName")&", "& objRS1("EmployFName")%></td>
							<td align="center"><%=objRS1("Type")%></td>
							<td height="50"><%If Len(msg) > 0 Then Response.Write Replace(msg,vbcrlf,"<br>")%></td>
							<td align="center"><%=objRS1("CreationDate")%></td>
							</TR>
							<%objRS1.MoveNext
						Loop
						objRS1.Close
						Set objRS1 = Nothing
						Set objParm1 = Nothing
						Set objCmd1 = Nothing	%>


					</table>


		<%

					'Close and dereference database objects
						objRS.Close
						Set objRS = Nothing
						Set objParm = Nothing
						Set objCmd = Nothing
						oConn.Close
						Set oConn = Nothing%>
			</p>
	</body>

</html>