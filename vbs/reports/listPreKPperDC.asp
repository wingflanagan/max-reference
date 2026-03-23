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
					Dim strSQL4
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim objRS2
					Dim objRS3
					Dim strSQL2
					Dim strSQL3
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim strSQL5
					Dim objRS5
					Dim strSQL6
					Dim MDName
					Dim objRS6
					Dim PtStatus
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

<%

		Set objRS =  Server.CreateObject("ADODB.Recordset")
		If Request.Form("cboCenter") = "NWKC" then
		objRS.Open "Select * from max_adm.listKPperNCperDC where DialysisCenter in ('NKC Auburn','NKC Kirkland','NKC Broadway','NKC Bellevue','NKC Elliott Bay','NKC Enumclaw','NKC Kent','NKC Lake Washington','NKC Lake City', 'NKC Port Angeles','NKC Snoqualmie','NKC Renton','NKC Scribner','NKC SeaTac','NKC Seattle','NKC Seattle - Home Hemo','NKC Seattle - PD','NKC Kirkland','NKC Burien','NKC Enumclaw','NKC Federal Way East','NKC Federal Way West','NKC Fife','NKC Rainier Beach','Auburn KC','NKC Kirkland','Broadway KC','Elliott Bay KC','Enumclaw Kidney Center','Kent K Center','LWKC','NKC Lake City KC', 'NKC Port Angeles','NKC Snoqualmie','Renton KC','Scribner','SeaTac KC','Seattle KC','Seattle KC - Home Hemo','Seattle KC - PD','Kirkland KC','West Seattle KC','Enumclaw KC','NWKC-PD','NKC Bellevue')  ORDER BY DialysisCenter, Status, PatientStatus", Oconn, 1, 3
	    Else
	    objRS.Open "Select * from max_adm.listKPperNCperDC where DialysisCenter = '"&Request.Form("cboCenter")&"'  ORDER BY DialysisCenter, Status, PatientStatus", Oconn, 1, 3
	    
	    End If
	
	
	    If objRS.EOF then
	    response.write "<font color=red>NO PATIENTS FOUND</font>"
	    Else
		MDName = objRS("DialysisCenter")
		
		
		%>


	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Pre-transplant Patients for Dialysis Center - <%=Request.Form("cboCenter")%> as of <%=Date%> </font></center>
						<br>
						<br>
	<table border=0 cellpadding="0" cellspacing="0" width="100%">		
	<tr><td colspan="7"><font face="Arial Black"><%=objRS("DialysisCenter")&" Dialysis Center"%><br /><br /></font></td></tr>
  
			
			<tr><td><font size=-2><font face="Arial Black">Patient Name</font></td>
				<td><font size=-2><font face="Arial Black">Organ Referral</font></td>
				<td><font size=-2><font face="Arial Black">Patient Status</font></td>
				<td><font size=-2><font face="Arial Black">UW Visits</font></td>
				<td><font size=-2><font face="Arial Black">WU Pending</font></td>
				
			</tr>
			<tr><td colspan="7"><hr></td></tr>			
						
	<%Do while not objRS.EOF 
	if not MDName = objRS("DialysisCenter") then
	    MDName = objRS("DialysisCenter")
	 %>				
	<tr><td colspan="7"><font face="Arial Black"><%=objRS("DialysisCenter")&" Dialysis Center"%><br /><br /></font></td></tr>
  
			
			<tr ><td><font size=-2><font face="Arial Black">Patient Name</font></td>
				<td><font size=-2><font face="Arial Black">Organ Referral</font></td>
				<td><font size=-2><font face="Arial Black">Patient Status</font></td>
				<td><font size=-2><font face="Arial Black">UW Visits</font></td>
				<td><font size=-2><font face="Arial Black">WU Pending</font></td>
				
			</tr>
			<tr><td colspan="7"><hr></td></tr>
		<%End if
			
			strSQL2 = "Select StudyDate from AdditionalStudies Where ReferralID =" &objRS("ReferralID")&" and study = 'Tx Nephrology Visit' order by StudyDate desc "
			Set objRS2 = Server.CreateObject("ADODB.Recordset")
			objRS2.Open strSQL2, Oconn, 1, 3
			
			strSQL3 = "Select StudyDate from AdditionalStudies Where ReferralID =" &objRS("ReferralID")&" and study = 'Tx Team Visit' order by StudyDate desc "
			Set objRS3 = Server.CreateObject("ADODB.Recordset")
			objRS3.Open strSQL3, Oconn, 1, 3
			
			
			strSQL5 = "Select * from AdditionalStudies Where ReferralID =" &objRS("ReferralID")&"  and (StudyDate is Null) and (atUW is null or atUW=0)"
			Set objRS5 = Server.CreateObject("ADODB.Recordset")
			objRS5.Open strSQL5, Oconn, 1, 3

			strSQL6 = "Select StartDate from qWUWaitlist Where ReferralID =" &objRS("ReferralID")&"  order by StartDate asc"
			Set objRS6 = Server.CreateObject("ADODB.Recordset")
			objRS6.Open strSQL6, Oconn, 1, 3
			
			%>
			<%if objRS("Status")="Activated" then %>
			<tr bgcolor="#CEE3F6">
			<%elseif  InStr(objRS("PatientStatus"),"Deferred")>0 or InStr(objRS("PatientStatus"),"Pending")>0 then %>
			<tr bgcolor="#F8E0EC">
			<%else %>
			<tr bgcolor="#F5ECCE">
			<%end if %>
				<td width="10%"><font size=-2><font face="Arial Black"><a target=Patient href=<%=Session("max2Url")%>default.aspx?tab=demog&page=vbs/patient/summary.asp&ID=<%=objRS("PatientID")%>&MRN=U<%=Replace(objRS("HospitalNum"),"-","")%>><%=objRS("PatientName")%></a><br />DOB: <%=objRS("DOB")%></font></td>
				<td width="15%"><font size=-2><%=objRS("ReferralDate")&" for "&objRS("Organ")%></td>
				<td width="15%"><font size=-2><%=objRS("PatientStatus")%><%If not objRS6.EOF and objRS("Status")="Activated" then Response.Write "<br>Listing date: "&objRS6("StartDate")%><%if Len(objRS("FirstDialysis"))>0 then response.write "<br>Dialysis start: "&objRS("FirstDialysis")  %></td>
				<td width="15%"><font size=-2>
				Neph. Visit: <%if not objRS2.EOF then response.write objRS2("StudyDate") %>
				<br />Team Visit: <%if not objRS3.EOF then response.write objRS3("StudyDate") %></td>
				
				<td width="15%"><font size=-2>
				<%Do while not objRS5.EOF
				If objRS5("Study")="Other specify" then%>
					<br><%=objRS5("Other")%>
				<%Else%>
				 <br><%=objRS5("Study")&" "&objRS5("Other")%>
				<%End IF%>
				<%objRS5.MoveNext
					Loop
					
				objRS5.Close
				Set objRS5 = Nothing	
				%>
				 </td>
				
				 
			</tr>
			<tr><td colspan="7"><hr></td></tr>
			<%	objRS2.Close
				Set objRS2 = Nothing
				objRS3.Close
				Set objRS3 = Nothing		
				objRS6.Close
				Set objRS6 = Nothing
			
			objRS.MoveNext
			
			Loop%>
			</table>
<%

		'Close and dereference database objects
				objRS.Close
					Set objRS = Nothing

	End If

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
