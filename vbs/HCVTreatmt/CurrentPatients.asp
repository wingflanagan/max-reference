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
						<center><font size=+1>Patients Currently Treated with <%=Request.Form("txtProvider")%> as of <%=Date%> </font></center>
						<br>
						<br>
<%	Set objRS = Server.CreateObject("ADODB.Recordset")
	If len(Request.Form("txtProvider"))>0 then
	strSQL = "Select * from max_adm.qHCVTreatmtList where ProviderName = '"&Request.Form("txtProvider")&"' and TerminatedDate IS NULL and SOTDate Is NOT NULL order by  Lastname, Firstname "
	Else
	strSQL = "Select * from max_adm.qHCVTreatmtList where TerminatedDate IS NULL and SOTDate Is NOT NULL order by ProviderName, Lastname, Firstname "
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
		<th>Protocol</th>
		<th>Next Due</th>
		<%Do while not objRS.EOF %>
			
			<%PersonCounter = PersonCounter+1%>
			<tr><td><%=PersonCounter%></td>
				<td>&nbsp;<%=objRS("ProviderName")%></td>
				<td><%=objRS("LastName")&", "&objRS("FirstName")%></td>
				<td><%=objRS("HospitalNum")%></td>
				<td>&nbsp;<%=objRS("SOTDate")%></td>
				<td>&nbsp;<%=objRS("TreatmtType")%></td>
				<td>&nbsp;<%=objRS("ProtocolMed1")&" "&objRS("ProtocolMed2")&" "&objRS("ProtocolMed3")&" "&objRS("ProtocolMed4")&" "&objRS("ProtocolMed5")%></td>
				<td>&nbsp;<%If Len(objRS("SVRDate"))>0 then response.write "" Else If Len(objRS("SVR12Date"))>0 then response.write DateAdd("ww",12, objRS("SVR12Date") )&" for SVR-24" Else If Len(objRS("EOTDate"))>0 then response.write DateAdd("ww",12, objRS("EOTDate") )&" for SVR-12" else if Len(objRS("Week48"))>0 then response.write DateAdd("ww",72, objRS("SOTDate") )&" for Week 72" else if Len(objRS("Week24"))>0 then response.write DateAdd("ww",48, objRS("SOTDate") )&" for Week 48" else if Len(objRS("Week12"))>0 then response.write DateAdd("ww",24, objRS("SOTDate") )&" for Week 24" else if Len(objRS("Week8"))>0 then response.write DateAdd("ww",12, objRS("SOTDate") )&" for Week 12" else if Len(objRS("Week4"))>0 then response.write DateAdd("ww",8, objRS("SOTDate") )&" for Week 8" else if Len(objRS("SOTDate"))>0 then response.write DateAdd("ww",4, objRS("SOTDate") )&" for Week 4" %></td>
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
