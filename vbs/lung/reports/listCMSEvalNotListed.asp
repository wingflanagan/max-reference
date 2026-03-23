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
					Dim Counter,sqlw

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>UW Medicine Transplant Program</font></center>
						<center><font size=+2>List #4 of <%=Request.Form("txtOrgan")%> Transplant Patients Evaluated but not Listed Within the last 12 Months as of <%=Date%> </font></center>
						<br>
						<br>
<%if Request.Form("txtOrgan")="Lung" then
    if Request.Form("workup") = "full" then
       sqlw = " WHERE EvalComplete = 1"
    elseif Request.Form("workup") = "part" then
       sqlw = " WHERE EvalComplete = 0"
    end if
    Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.listCMSLungEvalNotListed "&sqlw&" order by " & Request("sortBy")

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

else %>

<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.listCMSEvalNotListed "
strOpen = strOpen & " where Organ='"&Request.Form("txtOrgan")&"' order by " & Request("sortBy")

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

End If

					oConn.Close
					Set oConn = Nothing%>

<br>CONFIDENTIAL:  This document has been created as part of a Quality Improvement Work Product at the University of Washington
Medical Center under the Protection of RCW 4.24.250 & 70.41.200(3). NOT FOR PLACEMENT IN PATIENT'S CHART.
					</p>
	</body>

</html>
