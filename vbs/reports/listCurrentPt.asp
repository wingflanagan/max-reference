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
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim oRSNC
					Dim Counter
					Dim sqltext

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>All Current Patients as of <%=Date%> </font></center>
						<br>
						<br>

	<%If Len(Request.Form("txtType"))>0 then
		Set objRS1 = Server.CreateObject("ADODB.Recordset")
		strOpen = "Select * from ListCurrentPt "
		strOpen = strOpen & " where PatientType='"&Request.Form("txtType")&"' "
	Else
	Set objRS1 = Server.CreateObject("ADODB.Recordset")
	strOpen = "Select * from ListCurrentPt "
	End If
	If Len(Request.Form("txtSort"))>0 then
		If Request.Form("txtSort")="PatientName" then
		strOpen = strOpen & " order by "&Request.Form("txtSort")&" "
		Else
		strOpen = strOpen & " order by "&Request.Form("txtSort")&", PatientName "
		End If
	End If
	objRS1.Open strOpen , Oconn, 1, 3

	%>
	<table border=1 cellpadding="0" cellspacing="0" width="100%">
	<%For each ofield in objRS1.Fields%>
	<th><%=ofield.name%></th>
	<%next%>

	<%Do while not objRS1.EOF
	Response.write "<tr>"
	For each ofield in objRS1.Fields
	Response.write "<td>"&ofield.value & "&nbsp;</td>"
	next

	objRS1.MoveNext
	Response.write "</tr>"
	Loop%>
	</table>
	<%'Close and dereference database objects
	objRS1.Close
	Set objRS1 = Nothing




					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
