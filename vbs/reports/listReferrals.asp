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
						<center><font size=+1>New Referrals between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%> as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from ListReferrals "
If Len(Request.Form("txtType"))>0 and  Len(Request.Form("txtOrgan"))>0 and  Len(Request.Form("txtNC"))>0 then
strOpen = strOpen & " where (PatientType='"&Request.Form("txtType")&"' and Organ='"&Request.Form("txtOrgan")&"' and  Nurse='"&Request.Form("txtNC")&"' and (ReferralDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"'))"

ElseIf Len(Request.Form("txtType"))>0 and Len(Request.Form("txtOrgan"))>0 then
strOpen = strOpen & " where PatientType='"&Request.Form("txtType")&"' and Organ='"&Request.Form("txtOrgan")&"' and (ReferralDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"

ElseIf Len(Request.Form("txtType"))>0 and Len(Request.Form("txtNC"))>0 then
strOpen = strOpen & " where PatientType='"&Request.Form("txtType")&"' and Nurse='"&Request.Form("txtNC")&"' and (ReferralDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"') "

ElseIf Len(Request.Form("txtOrgan"))>0 and Len(Request.Form("txtNC"))>0 then
strOpen = strOpen & " where Nurse='"&Request.Form("txtNC")&"' and Organ='"&Request.Form("txtOrgan")&"' and (ReferralDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"

ElseIf Len(Request.Form("txtType"))>0 then
strOpen = strOpen & " where PatientType='"&Request.Form("txtType")&"' and (ReferralDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"

ElseIf Len(Request.Form("txtOrgan"))>0 then
strOpen = strOpen & " where Organ='"&Request.Form("txtOrgan")&"' and (ReferralDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"

ElseIf Len(Request.Form("txtNC"))>0 then
strOpen = strOpen & " where Nurse='"&Request.Form("txtNC")&"' and (ReferralDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"

End If
strOpen = strOpen & " Order by ReferralDate "
objRS1.Open strOpen , Oconn, 1, 3
PersonCounter=0
	%>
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
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing


					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
