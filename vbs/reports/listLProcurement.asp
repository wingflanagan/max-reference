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
					Dim objRS4
					Dim objCmd
					Dim YearCounter
					Dim PersonCounter
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objRS1
					Dim objParm1
					Dim ObjRS
					Dim Counter
					Dim TotalCounter
					Dim LastYear

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adDate = 7
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Liver Living Donor Program</font></center>
						<center><font size=+1>Procurements as of <%=Date%> </font></center>

<%


PersonCounter=0		%>
		<%Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm1 = Server.CreateObject("ADODB.Parameter")
		
		Set objRS1 = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListLProcurement"
		objCmd.CommandType = adCmdStoredProc

		
		Set objRS1 = objCmd.Execute

		If not objRS1.EOF then	%>
			
			<table border=1 cellpadding="0" cellspacing="0" width="100%">
			<th ><font size=-1>total#</font></th></font>
			
			<%For each ofield in objRS1.Fields%>
			<th><font size=-1><%=ofield.name%></font></th>
			<%next%>
			<%Do while not objRS1.EOF
			PersonCounter = PersonCounter+1
			
			Response.write "<tr><td><font size=-2>"&PersonCounter&"</font></td>"
			
			For each ofield in objRS1.Fields
			Response.write "<td><font size=-2>"&ofield.value & "&nbsp;</font></td>"
			next
			objRS1.MoveNext
			Response.write "</tr>"
			Loop%>
			</table>
		<%ENd If
		'Close and dereference database objects
		objRS1.Close
		Set objRS1 = Nothing
		Set objParm1 = Nothing
		Set objCmd = Nothing

		

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
