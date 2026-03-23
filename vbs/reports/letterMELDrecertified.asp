<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LetterPatient"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtRefID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>
						</p>
						<br>
						<br>
						<br>
						<br>
						<%=Date%>
						<br>
						<br>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
				
						<br>It is a requirement for UNOS that you update your MELD score within the UNOS UNET system 
							to remain active on the transplant list.  The MELD score is based on current laboratory testing.
						<br>
						<br>Your MELD score will need to be re-certified by  <%=Request.Form("txtDate")%>.
						Please take the enclosed lab slip either to your physician's office <b>OR</b> here to the UWMC 
						outpatient laboratory and have laboratory testing done <b>at least 3-5 days BEFORE</b> the due 
						date.  This is to accommodate for the turn around time for the results and the time it takes to have the results faxed to our 
						office.  <u>These labs <i>may not</i> necessarily coincide with a clinic appointment.</u>  Enclosed is a lab slip 
						with the tests needed for the re-certification.  
						<br>
						<br><b>Please contact your nurse coordinator, <%=objRS("EmployFName")&" "& objRS("EmployLName")%> at <%=objRS("Phone")%> to confirm that you received this notice AND to let them know what day you will be going in for labs.</b>
						  If your labs are not received within 48 hours of the day they are drawn, we may not be able to use them to re-certify you. This is why it is important to call your coordinator to let them
						 know what day you will be going in for labs.  
	 					<br>
						<br>Please have lab results faxed to (206) 598-5334.  If the lab results are not entered into UNOS by the 
						due date, <u><i>your score will automatically decrease and your status will be lowered.  </i></u>
						<br>
						<br>If you have any concerns or grievances with your transplant program you are always welcome to call the Transplant Team at the 
						UWMC 206-598-8882. The United Network for Organ Sharing provides a toll-free patient services line to help transplant candidates, recipients, and family 
						members understand organ allocation practices and transplantation data. You may also call this number to discuss a problem you may be experiencing with your 
						transplant center or the transplantation system in general. The toll-free patient services line number is 1-888-894-6361.
						<br>
						<br>You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time.You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact a liver transplant coordinator at 206-598-8882.
						<br>
						<br>
						<br>
						<br>
						<br>
					
						<br>Thank you,
						<br>
						
						<br>
						<br>University of Washington Liver Transplant Program
						<br>
						<br>
						<br>CC: Dr. <%=objRS("ReferrerFName")&" "& objRS("ReferrerLName")%>
						<br><%=objRS("ReferrerAgency")&" "&objRS("ReferrerAddress")%>
						<br><%=objRS("ReferrerCity")&", "&objRS("ReferrerState")&"  "&objRS("ReferrerZip")%>
						<br>
				


				<%	End If

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
