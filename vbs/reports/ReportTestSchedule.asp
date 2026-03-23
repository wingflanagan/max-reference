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
					Dim objCmd
					Dim objCmd1
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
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


				<%Set objCmd1 = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = "qTestSchedule"
					objCmd1.CommandType = adCmdStoredProc

					objParm1.Name = "IDPatient"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("ID")

					objCmd1.Parameters.Append objParm1

					Set objRS1 = objCmd1.Execute%>

					<font face="Arial Black">List of Tests Scheduled</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
							<tr><td bgcolor="#dbdbdb"  align="center">Done</td>
							    <td bgcolor="#dbdbdb"  align="center">Test Name <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb"  align="center">Due Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb"  align="center">To be Scheduled by</td>
								<td bgcolor="#dbdbdb"  align="center">Date Scheduled</td>
								<td bgcolor="#dbdbdb"  align="center">Result Reviewed by</td>
								<td bgcolor="#dbdbdb"  align="center">Comments</td>
								
							</tr>


						<%Do While not objRS1.EOF%>
						<tr><td align="center"><input type=checkbox  <% If objRS1("Completed") Then Response.Write "CHECKED"%> ID="Checkbox1"></td>
							
								<td align="center"><%=objRS1("TestName")&" "&objRS1("Other")%></td>
								<td align="center"><%=objRS1("TestDueDate")%>&nbsp; </td>
								<td align="center"><%=objRS1("ScheduledBy")%>&nbsp; </td>
								<td align="center"><%=objRS1("DateScheduled")%>&nbsp; </td>
								<td align="center"><%=objRS1("ReviewedBy")%>&nbsp; </td>
								<td align="center"><%=objRS1("Comments")%>&nbsp; </td>
								</tr>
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
