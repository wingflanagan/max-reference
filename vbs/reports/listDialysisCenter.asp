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
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim strOpen
					Dim objParm
					Dim objRS
					Dim adText
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adText = 200
					adParamInput = 1


	If Request.Form("cboCenter")="NWKC" then
	       Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objRS = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListDialysisCenterNWKC"
		objCmd.CommandType = adCmdStoredProc

		Set objRS = objCmd.Execute%>


	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Pre-transplant Patients for Northwest Dialysis Centers as of <%=Date%> </font></center>
						<br>
						<br>
	<table border=1 cellpadding="0" cellspacing="0" width="100%">
<%For each ofield in objRS.Fields%>
<th><%=ofield.name%></th>
<%next
Do while not objRS.EOF
Response.write "<tr>"
For each ofield in objRS.Fields
Response.write "<td>"&ofield.value & "&nbsp;</td>"
next
objRS.MoveNext
Response.write "</tr>"
Loop%>
</table>
				<%'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objCmd = Nothing
			
		Else				
	
		Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objRS = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListDialysisCenter"
		objCmd.CommandType = adCmdStoredProc

		objParm2.Name = "Center"
		objParm2.Type = adText
		objParm2.Size = 50
		objParm2.Direction = adParamInput
		objParm2.Value = Request.Form("cboCenter")
		objCmd.Parameters.Append objParm2

		Set objRS = objCmd.Execute%>


	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Pre-transplant Patients for Dialysis Center <%=Request.Form("cboCenter")%> as of <%=Date%> </font></center>
						<br>
						<br>
	<table border=1 cellpadding="0" cellspacing="0" width="100%">
<%For each ofield in objRS.Fields%>
<th><%=ofield.name%></th>
<%next
Do while not objRS.EOF
Response.write "<tr>"
For each ofield in objRS.Fields
Response.write "<td>"&ofield.value & "&nbsp;</td>"
next
objRS.MoveNext
Response.write "</tr>"
Loop%>
</table>
				<%'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing

					Set objCmd = Nothing
					Set objParm2 = Nothing
					
End If					
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>


</html>
