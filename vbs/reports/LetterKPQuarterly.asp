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
					Dim objRS2
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim strSQL5
					Dim objRS5
					Dim strSQL6
					Dim objRS6
					Dim strSQL1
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

    strSQL1 = "Select * from max_adm.listKPQuarterlyMDs order by LName, FName "
	Set objRS1 = Server.CreateObject("ADODB.Recordset")
	objRS1.Open strSQL1, Oconn, 1, 3

    Do While not objRS1.EOF

	    Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objRS = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListQuaterlyKP"
		objCmd.CommandType = adCmdStoredProc

		objParm2.Name = "Physician"
		objParm2.Type = adInteger
		objParm2.Direction = adParamInput
		objParm2.Value = objRS1("PhysicianID")
		objCmd.Parameters.Append objParm2

		Set objRS = objCmd.Execute
		%>

	
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Patient Status Report for <%=objRS("ReferringMD")%> <%If Len(objRS("Prefixe"))>0 then response.write ", "&objRS("Prefixe")%> as of <%=Date%> </font></center>
						<br>
						<br>

			<table border=0 cellpadding="0" cellspacing="0" width="100%">
			<%Do while not objRS.EOF

			strSQL5 = "Select * from AdditionalStudies Where ReferralID =" &objRS("ReferralID")&"  and (StudyDate>'"&Date()&"' or StudyDate is Null) "
			Set objRS5 = Server.CreateObject("ADODB.Recordset")
			objRS5.Open strSQL5, Oconn, 1, 3

			strSQL6 = "Select StartDate from qWUWaitlist Where ReferralID =" &objRS("ReferralID")&"  order by StartDate asc"
			Set objRS6 = Server.CreateObject("ADODB.Recordset")
			objRS6.Open strSQL6, Oconn, 1, 3%>
			<tr><td><font size=-2><font face="Arial Black">Patient Name</font></td>
				<td><font size=-2><font face="Arial Black">Organ</font></td>
				<td><font size=-2><font face="Arial Black">Patient Status</font></td>
				<td><font size=-2><font face="Arial Black">Transplant Date/Tests Needed</font></td>
			</tr>
			<tr>
				<td width="25%"><font size=-2><font face="Arial Black"><%=objRS("PatientName")%></font></td>
				<td width="20%"><font size=-2><%=objRS("Organ")%></td>
				<td width="25%"><font size=-2><%=objRS("Status")&"/"%><%=objRS("PatientStatus")%><%If not objRS6.EOF and objRS("Status")="Activated" then Response.Write " activation date: "&objRS6("StartDate")%></td>
				<td width="30%"><font size=-2><%if Len(objRS("TxDate"))>0 then Response.Write"tx date: "&objRS("TxDate")%>
				<%If not objRS5.EOF then Response.Write "Tests needed:"
				Do while not objRS5.EOF
				If objRS5("Study")="Other specify" then%>
					<br><%=objRS5("Other")%>
				<%Else%>
				 <br><%=objRS5("Study")&" "&objRS5("Other")%>
				<%End IF%>
				<%objRS5.MoveNext
					Loop%>
				 </td>
			</tr>
			<tr><td colspan="4"><hr></td></tr>
			<%objRS5.Close
				Set objRS5 = Nothing
				objRS6.Close
				Set objRS6 = Nothing
			objRS.MoveNext
			Loop%>
			</table>
<%


		objRS.requery%>

				<p style="page-break-before: always">
				
				<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>
							
						</tr>
						</table>
						<br><hr>
						
						<%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br><%=objRS("FName")&" "& objRS("LName")%>, <%if Len(objRS("Prefixe"))>0 then response.Write objRS("Prefixe") else response.Write "M.D."%>
						<%if len(objRS("Address1"))>0 then response.Write "<br>"&objRS("Address1")%>
						<%if len(objRS("Address2"))>0 then response.Write "<br>"&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")%>
						<br>
						<br>
						<br>
						<br>Dear Dr. <%=objRS("LName")%>
						<br>
						<br>I have enclosed a current list of the transplant status of each of your patients here at the University of Washington Medical Center with a copy for your Head Nurse or MA. For your patients that are still in workup for a transplant, please
						let us know if you would like their testing to be coordinated by our office.
						
						<br>
						<br>We would like to again emphasize that transplant outcome is significantly better from a living donor. Please encourage your patients to continue seeking living donors as an option.
						We can be reached at 206-598-6994 if you have any questions.
						<br>
						<br>Thank you for your help.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						Transplant Team
						<br>UWMC Transplant Services
						
<p style="page-break-before: always">
<%
            'Close and dereference database objects
				objRS.Close
				Set objRS = Nothing
				Set objCmd = Nothing
				Set objParm2 = Nothing
					
					
objRS1.MoveNext
Loop					
					
					objRS1.Close
				    Set objRS1 = Nothing
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
