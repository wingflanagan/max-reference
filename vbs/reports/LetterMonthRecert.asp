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
	strOpen = "Select * from max_adm.ListWaitRecert"
		strOpen = strOpen & " where recertMonth='"&Request.Form("txtMonth")&"' "
	
	objRS.Open strOpen , Oconn, 1, 3
	
	
		Do while not objRS.EOF %>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>
							
						</tr>
						</table>
						<br><hr>
						
						
						<br>
						<%=FormatDateTime(Date,1)%>
						<br>
						<p>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. "%><%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
						<br>It is a requirement for UNOS that you update your MELD score within the UNOS UNET system to remain active on the transplant list. The MELD score is based on current laboratory testing.
						<br>
						<br>Your MELD score will need to be re-certified by <b><%=objRS("RecertDate")%></b>. Please take the enclosed lab slip either to your local physician's office <b>OR</b> here to the UWMC outpatient laboratory and have laboratory testing done anytime 
						between <%=objRS("TestStartDate")%> and <%=objRS("TestEndDate")%>. This is to accommodate for the turn around time for the results and the time it takes to have the results faxed to our office. 
						<br>
						<br><b>Please contact your transplant coordinator, <%=objRS("EmployFName")&" "& objRS("EmployLName")%>, <%=objRS("Prefixe")%> at <%=objRS("Phone")%> to confirm that you have received this notice AND to let her know what day you will be going in for labs and the location of the lab draw.</b> If your labs are not received within 48 hours of the day they are drawn, we may not be able
						to use them to re-certify you. This is why it is important to call your coordinator to let them know what day you will be going in for labs and the location of the lab draw. 
						<br>
						<br>Please have lab results faxed to (206)598-5334. If the lab results are not entered into UNOS by the due date, <u><i>your score will automatically decrease and your status will be lowered.</i></u>
						<br>
						<br><b>Attached is a letter from the United Network for Organ Sharing (UNOS). It describes the services and information offered to patients by UNOS and the Organ Procurement and Transplantation Network.</b>
							
						<br>
						<br>Sincerely,
						<br>
						<br>
						<b>Liver Transplant Selection Committee
						<br>University of Washington Medical Center
						<br>Liver Transplant Program</b>
						<br>
						<br>
						<font size=-2>If you have any concerns or grievances with your transplant program you are always welcome to call the Transplant Team at the 
						UWMC 1-206-598-0554. The United Network for Organ Sharing provides a toll-free patient services line to help transplant candidates, recipients, and family 
						members understand organ allocation practices and transplantation data. You may also call this number to discuss a problem you may be experiencing with your 
						transplant center or the transplantation system in general. The toll-free patient services line number is 1-888-894-6361.
						<br>
						<br>
						You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time.You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact a liver transplant coordinator at 206-598-0554.
						
						<br>
						<br>
						In compliance with UNOS Bylaws, the University of Washington Medical
Center Liver Care Line has established on-call coverage plan which
provides coverage for the liver/kidney transplant programs, including
transplant surgeon and transplant physician support and availability for
365 a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
schedule provides for a transplant surgeon and a transplant physician to
be on the premises within one hour ground transportation time to address
urgent patient issues and facilitate organ acceptance, procurement, and
implantation.</font>
						<br>
						<br>
						<br>CC: UMWC Medical Records (U<%=objRS("HospitalNum")%>)
							
						<br><p style="page-break-before: always">
<%objRS.MoveNext
			Loop

'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing
		
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
