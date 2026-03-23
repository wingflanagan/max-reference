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
					Dim objRS2
					Dim objRS3
					Dim strSQL2
					Dim strSQL3
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim apptDt
					Dim strSQL5
					Dim objRS5
					Dim strSQL6
					Dim sql
					Dim MDName
					Dim objRS6
					Dim objCmd3
					Dim PtStatus
					Dim objRS
					Dim adText
					DIm strSQL
					Dim conn_mind
					Dim Counter
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					
					adCmdStoredProc = 4
					adInteger = 3
					adText = 200
					adParamInput = 1

                   

					%>

<%

		
        Set objRS =  Server.CreateObject("ADODB.Recordset")
		objRS.Open "Select * from max_adm.qPreKPWeeklySchedule where DateScheduled between  '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' ORDER BY PatientName, DateScheduled, TimeScheduled", Oconn, 1, 3
	
	    If objRS.EOF then
	    response.write "<font color=red>NO PATIENTS FOUND</font>"
	    Else
		MDName = objRS("PatientName")
		End If

	%>


	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Pre-KP Patient Weekly Schedule from <%=Request.Form("txtStart")%> to <%=Request.Form("txtEnd")%> as of <%=Date%> </font></center>
						<br>
						<br>
	<%Do while not objRS.EOF%>
	
	<br><p style="page-break-before: always">
	
		<font size=+1 face="Arial Black"><%=objRS("PatientName")%>&nbsp;&nbsp;&nbsp; <%=objRS("PatientStatus") %> &nbsp;&nbsp;&nbsp; U<%=objRS("HospitalNum") %>&nbsp;&nbsp;&nbsp;DOB: <%=objRS("DOB")%></font>		
		<br /><br />
		<table border=1 cellpadding="0" cellspacing="0" width="100%">		
				  
			<tr bgcolor="#dbdbdb"><td><font ><font face="Arial Black">TESTS/PROCEDURES</font></td>
			    <td><font ><font face="Arial Black">PLACE</font></td>
				<td align="center"><font ><font face="Arial Black">SCHEDULED<br />(Dated or X <br />are items to be completed)</font></td>
			
			</tr>			
		    <%Do while ( MDName = objRS("PatientName") )%>							
			  
			<tr>
			
				<td width="20%"><font ><font face="Arial Black"><%=objRS("TestName")&" "&objRS("Other")%></font></td>
				
				<%if objRS("TestName")="ECHO" or objRS("TestName")="EKG" or objRS("TestName")="Stress ECHO"  or InStr(objRS("TestName"),"Cardiac Consult")>0 then %>
				<td width="15%"><font >Regional Heart Center - 3rd Floor</td>
				<%elseif objRS("TestName")="CXR" or InStr(objRS("TestName"),"US")>0  or InStr(objRS("TestName"),"MRI")>0 or objRS("TestName")="Renal US" or  InStr(objRS("TestName"),"Cardiac Stress")>0 or objRS("TestName")="CT KUB" or InStr(objRS("TestName"),"CT")>0 then %>
				<td width="15%"><font >Radiology - 2nd Floor Pacific Elevators</td>
				<%elseif InStr(objRS("TestName"),"Arter")>0 then %>
				<td width="15%"><font >Vascular Lab - 1st floor, in the Surgery Pavilion</td>
				<%elseif objRS("TestName")="ID Consult" or objRS("TestName")="Social Work" or objRS("TestName")="Dietary"  or objRS("TestName")="Tx Surgeon Visit" or objRS("TestName")="Tx Team Visit" or objRS("TestName")="Tx Nephrology Visit" or objRS("TestName")="Psych Consult" then %>
				<td width="15%">Transplant Clinic</td>
				<%elseif objRS("TestName")="24CrCL/Total Protein" then %>
				<td>Blood Draw - 3rd Floor, next to Pharmacy</td>
				<%elseif   objRS("TestName") = "Colonoscopy" then %>
				<td>Digestive Disease Center - 3rd Floor, in the Surgery Pavilion</td>
				<%elseif objRS("TestName") = "Urology Consult"  then%>
				<td>Urology Clinic - 1st Floor, in the Surgery Pavilion</td>
				<%else %>
				<td width="15%"><font >&nbsp;</td>
				<%end if %>
				<td width="15%" align="center"><%=FormatDateTime(objRS("DateScheduled"),1)%><br><%if Len(objRS("TimeScheduled"))>0 then response.write FormatDateTime(objRS("TimeScheduled"),3) %></td>
	 	    </tr>
	 	   
			
	 <%				
			objRS.MoveNext
			If  objRS.EOF then exit do%>
		
				<%loop
			%>	
			<tr>
	 	        <td><font face="Arial Black">Labs</font></td>
	 	        <td>Blood Draw - 3rd Floor, next to Pharmacy</td>
	 	        <td>&nbsp;</td>
	 	    </tr>
			 <tr>
	 	        <td><font face="Arial Black">Vaccines</font></td>
	 	        <td>Transplant Clinic</td>
	 	        <td>&nbsp;</td>
	 	    </tr>
	 	    <tr>
	 	        <td><font face="Arial Black">Consents/Demographics</font></td>
	 	        <td>Signed and returned today</td>
	 	        <td>&nbsp;</td>
	 	    </tr>
	 	     <tr>
	 	        <td><font face="Arial Black">Bladder Scan</font></td>
	 	        <td>Transplant Clinic: DO NOT leave until completed</td>
	 	        <td>&nbsp;</td>
	 	    </tr>	
		</table>					
		<br /><br />	
		<%if not objRS.EOF then
		   MDName = objRS("PatientName")
		Else
		Exit Do
		End if
		
		Loop
		

		'Close and dereference database objects
				objRS.Close
				Set objRS = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
