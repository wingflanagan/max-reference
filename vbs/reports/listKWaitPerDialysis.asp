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
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objRS1
					Dim strOpen
					Dim objParm1
					Dim PersonCounter
					Dim ObjRS
					Dim Counter
					Dim adText

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					adText = 200
			


					%>
	<br><center><font size=+2>UWMC Kidney Transplant Program</font></center>
						<center><font size=+1>Patients on the Waiting List with <%=Request.Form("txtDialysis")%> as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm1 = Server.CreateObject("ADODB.Parameter")
		Set objRS = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListWaitKP"
		objCmd.CommandType = adCmdStoredProc

		objParm1.Name = "WhatOrgan"
		objParm1.Type = adText
		objParm1.Direction = adParamInput
		objParm1.Size = 50
		objParm1.Value = "Kidney"
		objCmd.Parameters.Append objParm1

		Set objRS = objCmd.Execute
		
		PersonCounter=0
		%>
	<table border=1 cellpadding="0" cellspacing="0" width="100%">	
		<th>#</th>
		<th>NC</th>
		<th>UNOS Status</th>
		<th>Patient Name</th>
		<th>Hospital Num</th>
		<th>Blood Type</th>
		<th>Weight</th>
		<th>Age</th>
		<th>Dialysis Center</th>
		<%Do while not objRS.EOF %>
			<%if objRS("DialysisType")=Request.Form("txtDialysis") then%>
			<%PersonCounter = PersonCounter+1%>
			<tr><td><%=PersonCounter%></td>
		    	<td><%=objRS("EmployFName")%></td>
				<td>&nbsp;<%=objRS("UNOSStatus")%></td>
				<td><%=objRS("PatientName")%></td>
				<td><%=objRS("HospitalNum")%></td>
				<td>&nbsp;<%=objRS("ABO")%></td>
				<td>&nbsp;<% If Len(objRS("kgWeight"))>0 then response.write Round(objRS("kgWeight"))%></td>
				<td>&nbsp;<%=objRS("Age")%></td>
				<td>&nbsp;<%=objRS("DialysisCenter")%></td>
			</tr>
			<%End If%>
		<%objRS.MoveNext
		Loop%>
</table>
<%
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
