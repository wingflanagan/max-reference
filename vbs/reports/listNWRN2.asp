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
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim adDate
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adDate = 7
					adText = 200
					adParamInput = 1


					%>
	<br><center>University of Washington Medical Center</center>
						<br>
						<br>
						<br>
						<br>
<%Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm1 = Server.CreateObject("ADODB.Parameter")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objParm3 = Server.CreateObject("ADODB.Parameter")
		Set objRS1 = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListNWRN2"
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

		objParm1.Name = "Program"
		objParm1.Type = adText
		objParm1.Direction = adParamInput
		objParm1.Size = 50
		objParm1.Value = Request.Form("txtProgram")
		objCmd.Parameters.Append objParm1


		Set objRS1 = objCmd.Execute

	%>
<table border=0 cellpadding="0" cellspacing="0" width="100%">
<%
Do while not objRS1.EOF%>
<tr><td width="15%"></td>
<td width="85%"><font size=-1><%=objRS1("PatientName")%>&nbsp;</td>
</tr>
<tr><td>&nbsp;</td>
<td>&nbsp;</td></tr>
<tr><td></td>
<td><font size=-1><%=objRS1("Address")%>&nbsp;</td>
</tr>
<tr><td>&nbsp;</td>
<td>&nbsp;</td></tr>

<tr><td></td>
<td ><font size=-1><%=objRS1("City")&", "&objRS1("State")&" "&objRS1("Zip")&" "&objRS1("Zipext")%>&nbsp;</td>
</tr>
<tr><td>&nbsp;</td>
<td>&nbsp;</td></tr>

<tr><td><font size=-1>Ref MD Name</td>
<td ><font size=-1><%=objRS1("ReferringMD")%>&nbsp;</td>
</tr>
<tr><td>&nbsp;</td>
<td>&nbsp;</td></tr>
<tr><td>&nbsp;</td>
<td>&nbsp;</td></tr>

<%objRS1.MoveNext
Response.write "</tr>"
Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

					Set objParm1 = Nothing
					Set objCmd = Nothing
					Set objParm2 = Nothing
					Set objParm3 = Nothing
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
