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
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
					<%If objRS("Organ")="Liver" then%>

					<%Else%>
						<br>Your file has been reviewed and your current status is ACTIVE on the cadaveric <%=objRS("Organ")%> waiting list.
						This list is maintained and governed by the United Network of Organ Sharing (UNOS) for the entire United States. Enclosed,
						please find your UNOS registration information. We transplant coordinators use this form to locate you and your doctor when your donor comes up.
						Please review and notify me immediately if there are any errors or changes such as:
						<br>
						<br>- new address or phone numbers
						<br>- new doctor
						<br>- new dialysis type, unit or schedule
						<br>- new insurance coverage
						<br>- major changes in your health such as abdominal surgery, heart problems, infection, cancer, blood transfusions
						<br>
						<br>You can write in changes on the form and mail back or call me. Unfortunately, it is impossible to predict when donors will come up and
						impossible to identify "what number" on the list any person is. In general and providing for variables, you do move up the list for your
						blood type as time passes and folks get transplanted. We sincerely hope your wait will not be too much longer, but if you have any questions
						or you would like to speak to a transplant surgeon, please call for an appointment at (206) 598-4819 or 1-800-669-UWMC.

						<br>
						<br>If you have any concerns or grievances with your transplant program you are always welcome to call the Transplant Team at the UWMC <%=objRS("Phone")%>.
						The United Network for Organ Sharing provides a toll-free patient services line to help transplant candidates, recipients, and family members understand organ allocation practices and transplantation data. 
						You may also call this number to discuss a problem you may be experiencing with your transplant center or the transplantation system in general. The toll-free patient services line number is 1-888-894-6361.


						<br>
					<%End If%>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br><%=objRS("EmployFName")&" "& objRS("EmployLName")%>, <%=objRS("Prefixe")%>
						<br><%=objRS("Title")%>
						<br>UWMC Transplant Services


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
