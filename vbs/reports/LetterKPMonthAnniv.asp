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
					Dim objCmd1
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
					adInteger = 3
					adText = 200
					adParamInput = 1


					%>
<%Set objRS = Server.CreateObject("ADODB.Recordset")
	strOpen = "Select * from max_adm.ListKPTxAnniv"
		strOpen = strOpen & " where TxMonth='"&Request.Form("txtMonth")&"' order by LastName, FirstName "
	
	objRS.Open strOpen , Oconn, 1, 3
	
								

		Do while not objRS.EOF 
		
		Set objRS1 = Server.CreateObject("ADODB.Recordset")
	objRS1.Open "Select * from FUVisits Where PatientID="&objRS("PatientID")&" Order by VisitDate desc", Oconn, 1, 3
	%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
						<br>
						<%=FormatDateTime(Date,1)%>
						<br>
						<br>
						
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>
						<br><b>Re: Courtesy Reminder for Post-<%=objRS("Organ")%> Transplant Follow-Up</b>
						<br>
						<br>
						<br>Your last long-term follow-up was on <%if not objRS1.EOF then response.Write objRS1("VisitDate")else response.Write "__________________"%>.
						<br>Your records indicate that you are due for the Post-<%=objRS("Organ")%> transplant long term follow-up appointment in <%=Right(Date,4)%> at the University of Washington Medical Center:
						<br>
						
						<br><b>Our schedules always fill up VERY quickly.</b> Please contact me at your earliest convenience to discuss scheduling of these appointments. I can be reached at (206)598-9071.
						<br>
						<br><b><u>Please note:</u></b> If you would like to have your lab studies completed by your local laboratory, please let me know and I will send a request to you with a complete listing
						and orders for the required testing. <b>You will need to make an appointment for the UWMC Transplant Services Clinic in order to have your test results reviewed by our transplant team.</b>
						<br>
							
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						Jestine Quinto-Tila
						<br>Program Coordinator
						<br>Kidney-Pancreas Transplant Team
						<br>Phone: 206-598-9071
						<br>
						<br>
						<br>
						<br>
						<br>
						<br>CC: UMWC Medical Records (U<%=objRS("HospitalNum")%>)
						<br>
						<br>
						<br>
						<br>
						<br>
						<br>
						<br>
						<br><center><b><font size=-2>Transplant Services</font></b>
						<br><font size=-2>1959 NE Pacific Street, Box 356175, Seattle, WA 98195-6175, 206-598-6700</font></center>	
						<p style="page-break-before: always">
						
						
<%objRS1.Close
		Set objRS1 = Nothing
objRS.MoveNext
			Loop

'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing
		
		
'Outside Transplants

	Set objRS = Server.CreateObject("ADODB.Recordset")
	strOpen = "Select * from max_adm.ListKPTxAnnivOutside"
		strOpen = strOpen & " where TxMonth='"&Request.Form("txtMonth")&"' order by LastName, FirstName "
	
	objRS.Open strOpen , Oconn, 1, 3
	
								

		Do while not objRS.EOF 
		
		Set objRS1 = Server.CreateObject("ADODB.Recordset")
	objRS1.Open "Select * from FUVisits Where PatientID="&objRS("PatientID")&" Order by VisitDate desc", Oconn, 1, 3
	%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
						<br>
						<%=FormatDateTime(Date,1)%>
						<br>
						<br>
						
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>
						<br><b>Re: Courtesy Reminder for Post-<%=objRS("Organ")%> Transplant Follow-Up</b>
						<br>
						<br>
						<br>Your last long-term follow-up was on <%if not objRS1.EOF then response.Write objRS1("VisitDate")else response.Write "__________________"%>.
						<br>Your records indicate that you are due for the Post-<%=objRS("Organ")%> transplant long term follow-up appointment in <%=Right(Date,4)%> at the University of Washington Medical Center:
						<br>
						
						<br><b>Our schedules always fill up VERY quickly.</b> Please contact me at your earliest convenience to discuss scheduling of these appointments. I can be reached at (206)598-9071.
						<br>
						<br><b><u>Please note:</u></b> If you would like to have your lab studies completed by your local laboratory, please let me know and I will send a request to you with a complete listing
						and orders for the required testing. <b>You will need to make an appointment for the UWMC Transplant Services Clinic in order to have your test results reviewed by our transplant team.</b>
						<br>
							
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						Jestine Quinto-Tila
						<br>Program Coordinator
						<br>Kidney-Pancreas Transplant Team
						<br>Phone: 206-598-9071
						<br>
						<br>
						<br>
						<br>
						<br>
						<br>CC: UMWC Medical Records (U<%=objRS("HospitalNum")%>)
						<br>
						<br>
						<br>
						<br>
						<br>
						<br>
						<br>
						<br><center><b><font size=-2>Transplant Services</font></b>
						<br><font size=-2>1959 NE Pacific Street, Box 356175, Seattle, WA 98195-6175, 206-598-6700</font></center>	
						<br><p style="page-break-before: always">
						
						
<%objRS1.Close
		Set objRS1 = Nothing
objRS.MoveNext
			Loop

'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing		
		
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
