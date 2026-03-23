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
					Dim strSQL
					Dim objParm1
					Dim PersonCounter
					Dim ObjRS
					Dim Counter
					Dim adText

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					adText = 200
			


					%>
	<br><center><font size=+2>UWMC Hepatology - HCV Treatment Program</font></center>
						<center><font size=+1>Patients Ended Treatment with <%=Request.Form("txtProvider")%> as of <%=Date%> </font></center>
						<br>
						<br>
<%	Set objRS = Server.CreateObject("ADODB.Recordset")
    If len(Request.Form("txtProvider"))>0 then
	strSQL = "Select * from max_adm.qHCVTreatmtList where ProviderName = '"&Request.Form("txtProvider")&"' and (TerminatedDate IS NOT NULL or TerminatedDate IS NOT NULL) order by  Lastname, Firstname "
	Else
	strSQL = "Select * from max_adm.qHCVTreatmtList where (TerminatedDate IS NOT NULL or TerminatedDate IS NOT NULL) order by ProviderName, Lastname, Firstname "
	End If
	objRS.Open strSQL, Oconn, 1, 3
		
		PersonCounter=0
		%>
	<table border=1 cellpadding="0" cellspacing="0" width="100%">	
		<th>#</th>
		<th>Provider</th>
		<th>Patient Name</th>
		<th>Hospital Num</th>
		<th>SOT Date</th>
		<th>Type</th>
		<th>EOT Date</th>
		<th>Withdrew Date</th>
		<th>Reason</th>
		<%Do while not objRS.EOF %>
			
			<%PersonCounter = PersonCounter+1%>
			<tr><td><%=PersonCounter%></td>
				<td>&nbsp;<%=objRS("ProviderName")%></td>
				<td><%=objRS("LastName")&", "&objRS("FirstName")%></td>
				<td><%=objRS("HospitalNum")%></td>
				<td>&nbsp;<%=objRS("SOTDate")%></td>
				<td>&nbsp;<%=objRS("TreatmtType")%></td>
				<td>&nbsp;<%=objRS("EOTDate")%></td>
			    <td>&nbsp;<%=objRS("TerminatedDate")%></td>
			    <td>&nbsp;<%=objRS("ReasonTerminated")%><%if len(objRS("ReasonTerminatedComment"))>0 then response.write "; "&objRS("ReasonTerminatedComment")%></td>
			</tr>
			
		<%objRS.MoveNext
		Loop%>
</table>
<%
		'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing
		
		oConn.Close
		Set oConn = Nothing%>
					</p>
	</body>

</html>
