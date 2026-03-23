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
					Dim objParm3
					Dim ObjRS2
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim PersonCounter
					Dim ObjRS
					Dim adDate
					Dim adText
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adDate = 7
					adText = 200
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+2>Financial Forms Send to Patients in <%=Request.Form("txtOrgan")%> Transplant Program as of <%=Date%> </font></center>
						<br>
						<br>
<%

If Request.Form("txtTeam")="Liver" then

Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objParm3 = Server.CreateObject("ADODB.Parameter")
		Set objRS = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListFinFormL"
		objCmd.CommandType = adCmdStoredProc

		objParm2.Name = "Start"
		objParm2.Type = adText
		objParm2.Size = 50
		objParm2.Direction = adParamInput
		objParm2.Value = Request.Form("txtStart")
		objCmd.Parameters.Append objParm2

		objParm3.Name = "End"
		objParm3.Type = adText
		objParm3.Size = 50
		objParm3.Direction = adParamInput
		objParm3.Value = Request.Form("txtEnd")
		objCmd.Parameters.Append objParm3

		Set objRS = objCmd.Execute
		
ElseIf Request.Form("txtTeam")="KP" then
	Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objParm3 = Server.CreateObject("ADODB.Parameter")
		Set objRS = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListFinFormKP"
		objCmd.CommandType = adCmdStoredProc

		objParm2.Name = "Start"
		objParm2.Type = adText
		objParm2.Size = 50
		objParm2.Direction = adParamInput
		objParm2.Value = Request.Form("txtStart")
		objCmd.Parameters.Append objParm2

		objParm3.Name = "End"
		objParm3.Type = adText
		objParm3.Size = 50
		objParm3.Direction = adParamInput
		objParm3.Value = Request.Form("txtEnd")
		objCmd.Parameters.Append objParm3
		
		Set objRS = objCmd.Execute
ElseIf Request.Form("txtTeam")="Lung" then
		Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objParm3 = Server.CreateObject("ADODB.Parameter")
		Set objRS = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListFinFormLung"
		objCmd.CommandType = adCmdStoredProc

		objParm2.Name = "Start"
		objParm2.Type = adText
		objParm2.Size = 50
		objParm2.Direction = adParamInput
		objParm2.Value = Request.Form("txtStart")
		objCmd.Parameters.Append objParm2

		objParm3.Name = "End"
		objParm3.Type = adText
		objParm3.Size = 50
		objParm3.Direction = adParamInput
		objParm3.Value = Request.Form("txtEnd")
		objCmd.Parameters.Append objParm3

		Set objRS = objCmd.Execute
		
ElseIf Request.Form("txtTeam")="Heart" then
        Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objParm3 = Server.CreateObject("ADODB.Parameter")
		Set objRS = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListFinFormHeart"
		objCmd.CommandType = adCmdStoredProc

		objParm2.Name = "Start"
		objParm2.Type = adText
		objParm2.Size = 50
		objParm2.Direction = adParamInput
		objParm2.Value = Request.Form("txtStart")
		objCmd.Parameters.Append objParm2

		objParm3.Name = "End"
		objParm3.Type = adText
		objParm3.Size = 50
		objParm3.Direction = adParamInput
		objParm3.Value = Request.Form("txtEnd")
		objCmd.Parameters.Append objParm3

		Set objRS = objCmd.Execute
		
End If		%>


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


					oConn.Close
					Set oConn = Nothing%>
					
<br>CONFIDENTIAL:  This document has been created as part of a Quality Improvement Work Product at the University of Washington 
Medical Center under the Protection of RCW 4.24.250 & 70.41.200(3). NOT FOR PLACEMENT IN PATIENT'S CHART.				
					</p>
	</body>

</html>
