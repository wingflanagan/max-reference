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


					%>

		<%Set objRS = Server.CreateObject("ADODB.Recordset")
		strOpen = "Select * from max_adm.ListReferringMDAndAttending"
If Len(Request.Form("txtTeam"))>0 then
		if Request.Form("txtTeam")="Liver" then
		strOpen = strOpen & " where Organ='Liver' and  PhysicianID='"&Request.Form("cboProviderID")&"' order by Attending, ReferralDate "
		Else
		strOpen = strOpen & " where Organ<>'Liver'and Organ<>'Intestine' and  PhysicianID='"&Request.Form("cboProviderID")&"' order by Attending, ReferralDate "
		End If

ELSE
strOpen = strOpen & " where PhysicianID='"&Request.Form("cboProviderID")&"' order by Attending, ReferralDate "
End If
objRS.Open strOpen , Oconn, 1, 3

if objRS.EOF then%>
<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center>No Patients referred by this referring provider
<%Else%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>All Patients Referred by <%=objRS("Fname")&" "&objRS("Lname")%> as of <%=Date%> </font></center>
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
				<%
End If				
				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing

					
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>


</html>
