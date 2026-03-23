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
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>

<%Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm1 = Server.CreateObject("ADODB.Parameter")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objRS1 = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListSteroidFreeProtocol"
		objCmd.CommandType = adCmdStoredProc

		objParm2.Name = "Start"
		objParm2.Type = adText
		objParm2.Size = 50
		objParm2.Direction = adParamInput
		objParm2.Value = Request.Form("txtStart")
		objCmd.Parameters.Append objParm2

		objParm1.Name = "End"
		objParm1.Type = adText
		objParm1.Size = 50
		objParm1.Direction = adParamInput
		objParm1.Value = Request.Form("txtEnd")
		objCmd.Parameters.Append objParm1

		Set objRS1 = objCmd.Execute

	%>
<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>List of Steroid Free Protocol Patients for Patients Transplanted between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%> as of <%=Date%> </font></center>
						<br>
						<br>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<%For each ofield in objRS1.Fields%>
<th><%=ofield.name%></th>
<%next%>
<th>Biopsy date</th>
<%Do while not objRS1.EOF
Response.write "<tr>"
For each ofield in objRS1.Fields
Response.write "<td>"&ofield.value & "&nbsp;</td>"
next%>
<td>
<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
	objRS2.Open "Select * From Events Where PatientID="&objRS1("PatientID")&" and Type='Biopsy performed' order by EventDate" , oConn, 1, 3%>

				<%Do While Not objRS2.EOF%>
				<%=objRS2("EventDate")&" "%>
				<%objRS2.MoveNext
				Loop

		'Close and dereference database objects
		objRS2.Close
		Set objRS2 = Nothing%>
</td>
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
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
