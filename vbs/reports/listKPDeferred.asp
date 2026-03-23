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

<%
		Set objRS1 = Server.CreateObject("ADODB.recordset")

		strOpen = "Select * from max_adm.qKPDeferredColorFlag order by EmployFName, DaysSinceDeferred "
		objRS1.Open strOpen , Oconn, 1, 3

	

	%>
<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Pre-transplant KP Deferred Patients with Last Communication as of <%=Date%> </font>
						<br /><font size=-1>(Patients with current KP referral, PatientStatus = Deferred or Approved Pending, and Date Deferred = last KP committee conference presenting the patient) </font></center>
						<br>
						<br>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>NC</th>
<th>Days Since Deferred</th>
<th>Date Deferred</th>
<th>Organ</th>
<th>PatientName</th>
<th>HospitalNum</th>
<th>PatientStatus</th>
<th>Communication Date</th>
<th>LastCommunication</th>
<%
Do while not objRS1.EOF
If objRS1("DaysSinceDeferred")<=60 then
Response.write "<tr bgcolor=#98FB98>"
Elseif objRS1("DaysSinceDeferred")>=121 then
Response.write "<tr bgcolor=#FFB6C1>"
Else
Response.write "<tr bgcolor=#FAFAD2>"
End If
Response.write "<td>"&objRS1("EmployFName")& "&nbsp;</td>"
Response.write "<td>"&objRS1("DaysSinceDeferred")& "&nbsp;</td>"
Response.write "<td>"&objRS1("CommDate")& "&nbsp;</td>"
Response.write "<td>"&objRS1("Organ")& "&nbsp;</td>"
Response.write "<td>"&objRS1("LastName")& ", "&objRS1("FirstName")&"&nbsp;</td>"
Response.write "<td>"&objRS1("HospitalNum")& "&nbsp;</td>"
Response.write "<td>"&objRS1("PatientStatus")& "&nbsp;</td>"
Response.write "<td>"&objRS1("ComDate")& "&nbsp;</td>"
Response.write "<td>"&objRS1("Message")& "&nbsp;</td>"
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
