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
					Dim PersonCounter
					Dim ObjRS
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Distribution of Donor Types as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS = Server.CreateObject("ADODB.Recordset")
strOpen = "Select Count(PatientName) as TotalDonors from max_adm.ListDonorType "
objRS.Open strOpen , Oconn, 1, 3	%>




<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select *  from max_adm.ListDonorType where DonorAgree like '%Directed%' order by DonorAgree, PAtientStatus, PatientName "
objRS1.Open strOpen , Oconn, 1, 3	
PersonCounter=0%>

<font size=+1>Donor Type: Directed</font>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th >#</th>
<%For each ofield in objRS1.Fields%>
<th><%=ofield.name%></th>
<%next
Do while not objRS1.EOF
PersonCounter = PersonCounter+1
			Response.write "<tr><td>"&PersonCounter&"</td>"
For each ofield in objRS1.Fields
Response.write "<td>"&ofield.value & "&nbsp;</td>"
next
objRS1.MoveNext
Response.write "</tr>"
Loop%>
<tr><td colspan="4">Percentage is <%=PersonCounter %>/<%=objRS("TotalDonors") %> = <%=FormatPercent(PersonCounter/objRS("TotalDonors"))%></td></tr>
</table>


<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing%>

<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select *  from max_adm.ListDonorType where DonorAgree like '%SCH%' order by DonorAgree, PAtientStatus, PatientName "
objRS1.Open strOpen , Oconn, 1, 3	
PersonCounter=0%>

<br /><br /><font size=+1>Donor Type: SCH</font>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th >#</th>
<%For each ofield in objRS1.Fields%>
<th><%=ofield.name%></th>
<%next
Do while not objRS1.EOF
PersonCounter = PersonCounter+1
			Response.write "<tr><td>"&PersonCounter&"</td>"
For each ofield in objRS1.Fields
Response.write "<td>"&ofield.value & "&nbsp;</td>"
next
objRS1.MoveNext
Response.write "</tr>"
Loop%>
<tr><td colspan="4">Percentage is <%=PersonCounter %>/<%=objRS("TotalDonors") %> = <%=FormatPercent(PersonCounter/objRS("TotalDonors"))%></td></tr>
</table>


<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing%>

<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select *  from max_adm.ListDonorType where DonorAgree like '%NKR%' order by DonorAgree, PAtientStatus, PatientName "
objRS1.Open strOpen , Oconn, 1, 3	
PersonCounter=0%>

<br /><br /><font size=+1>Donor Type: NKR</font>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th >#</th>
<%For each ofield in objRS1.Fields%>
<th><%=ofield.name%></th>
<%next
Do while not objRS1.EOF
PersonCounter = PersonCounter+1
			Response.write "<tr><td>"&PersonCounter&"</td>"
For each ofield in objRS1.Fields
Response.write "<td>"&ofield.value & "&nbsp;</td>"
next
objRS1.MoveNext
Response.write "</tr>"
Loop%>
<tr><td colspan="4">Percentage is <%=PersonCounter %>/<%=objRS("TotalDonors") %> = <%=FormatPercent(PersonCounter/objRS("TotalDonors"))%></td></tr>
</table>


<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing%>

<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select *  from max_adm.ListDonorType where DonorAgree like '%Non-directed%' order by DonorAgree, PAtientStatus, PatientName "
objRS1.Open strOpen , Oconn, 1, 3	
PersonCounter=0%>

<br /><br /><font size=+1>Donor Type: Non-directed</font>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th >#</th>
<%For each ofield in objRS1.Fields%>
<th><%=ofield.name%></th>
<%next
Do while not objRS1.EOF
PersonCounter = PersonCounter+1
			Response.write "<tr><td>"&PersonCounter&"</td>"
For each ofield in objRS1.Fields
Response.write "<td>"&ofield.value & "&nbsp;</td>"
next
objRS1.MoveNext
Response.write "</tr>"
Loop%>
<tr><td colspan="4">Percentage is <%=PersonCounter %>/<%=objRS("TotalDonors") %> = <%=FormatPercent(PersonCounter/objRS("TotalDonors"))%></td></tr>
</table>


<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing%>


<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select *  from max_adm.ListDonorType where DonorAgree like '%Local lab%' order by DonorAgree, PAtientStatus, PatientName "
objRS1.Open strOpen , Oconn, 1, 3	
PersonCounter=0%>

<br /><br /><font size=+1>Donor Type: Local lab (King County)</font>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th >#</th>
<%For each ofield in objRS1.Fields%>
<th><%=ofield.name%></th>
<%next
Do while not objRS1.EOF
PersonCounter = PersonCounter+1
			Response.write "<tr><td>"&PersonCounter&"</td>"
For each ofield in objRS1.Fields
Response.write "<td>"&ofield.value & "&nbsp;</td>"
next
objRS1.MoveNext
Response.write "</tr>"
Loop%>
<tr><td colspan="4">Percentage is <%=PersonCounter %>/<%=objRS("TotalDonors") %> = <%=FormatPercent(PersonCounter/objRS("TotalDonors"))%></td></tr>
</table>


<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing%>

<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select *  from max_adm.ListDonorType where DonorAgree like '%Outside lab%' order by DonorAgree, PAtientStatus, PatientName "
objRS1.Open strOpen , Oconn, 1, 3	
PersonCounter=0%>

<br /><br /><font size=+1>Donor Type: Outside lab</font>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th >#</th>
<%For each ofield in objRS1.Fields%>
<th><%=ofield.name%></th>
<%next
Do while not objRS1.EOF
PersonCounter = PersonCounter+1
			Response.write "<tr><td>"&PersonCounter&"</td>"
For each ofield in objRS1.Fields
Response.write "<td>"&ofield.value & "&nbsp;</td>"
next
objRS1.MoveNext
Response.write "</tr>"
Loop%>
<tr><td colspan="4">Percentage is <%=PersonCounter %>/<%=objRS("TotalDonors") %> = <%=FormatPercent(PersonCounter/objRS("TotalDonors"))%></td></tr>
</table>


<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing%>

<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select *  from max_adm.ListDonorType where Len(DonorAgree)=0 or DonorAgree is Null order by DonorAgree, PAtientStatus, PatientName "
objRS1.Open strOpen , Oconn, 1, 3	
PersonCounter=0%>

<br /><br /><font size=+1>Donor Type: <i>Missing</i></font>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th >#</th>
<%For each ofield in objRS1.Fields%>
<th><%=ofield.name%></th>
<%next
Do while not objRS1.EOF
PersonCounter = PersonCounter+1
			Response.write "<tr><td>"&PersonCounter&"</td>"
For each ofield in objRS1.Fields
Response.write "<td>"&ofield.value & "&nbsp;</td>"
next
objRS1.MoveNext
Response.write "</tr>"
Loop%>
<tr><td colspan="4">Percentage is <%=PersonCounter %>/<%=objRS("TotalDonors") %> = <%=FormatPercent(PersonCounter/objRS("TotalDonors"))%></td></tr>
</table>


<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing%>


<%objRS.Close
Set objRS = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
