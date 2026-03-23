<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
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
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adDate
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim adText
					Dim oRSAg
					Dim objRS4
					Dim VarStatus
					Dim strSQL5
					Dim objRS5
					Dim objCmd
					Dim YearCounter
					Dim PersonCounter
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objRS1
					Dim objParm1
					Dim ObjRS
					Dim oRSBW4
					Dim sqltextBW4
					Dim oRSBW6
					Dim sqltextBW6
					Dim Counter
					Dim LastYear
					Dim sqltextA
					Dim VarABO

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>
	<br><center><font size=+2>University of Washington Medical Center</font></center>
						<center><font size=+1>Kidney Waiting List and Desentization Protocol as of <%=Date%> </font></center>
						<br>
						<br>

		<%Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm1 = Server.CreateObject("ADODB.Parameter")
		Set objRS = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListWaitKPDesentization"
		objCmd.CommandType = adCmdStoredProc

		objParm1.Name = "WhatOrgan"
		objParm1.Type = adText
		objParm1.Direction = adParamInput
		objParm1.Size = 50
		objParm1.Value = "Kidney"
		objCmd.Parameters.Append objParm1

		Set objRS = objCmd.Execute

		If not objRS.EOF then
			VarABO = "None"
			VarStatus = ""%>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
			
			<%Do while not objRS.EOF

			strSQL5 = "Select * from Protocols Where PatientID =" &objRS("PatientID")&" and Type='Kidney Desentization' and StopDate is Null "
			Set objRS5 = Server.CreateObject("ADODB.Recordset")
			objRS5.Open strSQL5, Oconn, 1, 3
			%>
			<%If not objRS("ABO")=VarABO then%>
			<tr><td colspan="6" bgcolor="#dbdbdb"><font size=+1 ><b>Blood Type <%=objRS("ABO")%></b></font></td>
			</tr>
			<tr><td ><font size=+1 >Waiting Days</td>
			    <td ><font size=+1 >Listed Date</td>
				<td ><font size=+1 >Patient Name</td>
				<td ><font size=+1 >Blood type</td>
				<td ><font size=+1 >CPRA</td>
				<td ><font size=+1 >Desentization Protocol</td>
			</tr>
			<%end If%>
			<tr><td ><%=objRS("WaitingTime")%></td>
			    <td><%=objRS("FirstListed")&" "&objRS("UNOSStatus")%></td>
				<td ><%=objRS("PatientName")%> U<%=objRS("HospitalNum")%></td>
				<td ><%=objRS("ABO")%></td>
				<td ><%=objRS("CPRA")%></td>
				<td ><%if not objRS5.EOF then response.write "Yes: "&objRS5("Med1")&" "&objRS5("Med1Dose")&", "&objRS5("Med2")&" "&objRS5("Med2Dose")&", "&objRS5("Med3")&" "&objRS5("Med3Dose")&", "&objRS5("Med4")&" "&objRS5("Med4Dose")%></td>
			</tr>
			
			
				
			<%
			objRS5.Close
			Set objRS5 = Nothing

			VarStatus = objRS("UNOSStatus")
			VarABO = objRS("ABO")

			objRS.MoveNext
			Loop%>
			</table>
		<%ENd If
		'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing
		Set objParm1 = Nothing
		Set objCmd = Nothing

		oConn.Close
		Set oConn = Nothing%>
					</p>
	</body>

</html>
