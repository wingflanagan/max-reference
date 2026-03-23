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
					Dim adDate
					Dim adParamInput
					Dim objRSIm
					Dim adCmdText
					Dim objCmd2
					Dim objRS4bis
					Dim objCmd
					Dim objRSMed
					Dim ofield
					Dim strSQL
					Dim strSQL2
					Dim ObjRS2
					Dim iReason
					Dim objRSTx
					Dim objRS1
					Dim objRS3
					Dim objRS6
					Dim objRS5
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

<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Patients Not Wanting to be Contacted for Research as of <%=Date%> </font></center>
						<br>
						<br>

						<%

						Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * From max_adm.listNoContactResearch "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>

						<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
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
	
					
					<%objRS.Close
					Set objRS = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
