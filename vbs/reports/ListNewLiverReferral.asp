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
					Dim objParm
					Dim ObjRS
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Liver Transplant Program</font></center>
						<center><font size=+1>New Liver Referral Intake List between <%= Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%> as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from ListLiverReferral where ReferralDate  between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' "
If Len(Request.Form("txtSort"))>0 then
	If Request.Form("txtSort")="PatientName" then
	strOpen = strOpen & " order by LastName, FirstName "
	Elseif Request.Form("txtSort")="ReferringMD" then
	strOpen = strOpen & " order by ReferringMD, LastName, FirstName "
	Else
	strOpen = strOpen & " order by ReferralDate desc,LastName, FirstName "
	End If
End If


objRS1.Open strOpen , Oconn, 1, 3
Counter=0
	%>
<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">

<th >#</th>
<%For each ofield in objRS1.Fields%>
<th><font size=-2><%=ofield.name%></th>
<%next
Do while not objRS1.EOF
Counter = Counter+1
Response.write "<tr><td>"&Counter&"</td>"

For each ofield in objRS1.Fields
Response.write "<td><font size=-2>"&ofield.value & "&nbsp;</td>"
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
