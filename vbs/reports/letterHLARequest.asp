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
						<br>Enclosed please find a laboratory requisition and instructions. This is for you to take to your laboratory and have a blood specimen drawn.
						If you are on dialysis, your dialysis center can usually draw this for you. This test will identify your blood type and blood antigens.
						This information is critical in order to place your name on the donor organ waiting list.
						<br>
						<br>You do not have to do this if your physician has already tested you.
						<br>
						<br>Please look at the white requisition and write in your birthdate and social security number.  Please verify that your name is spelled correctly
						and correct if necessary.
						<br>
						<br>If the laboratory has any questions they can call the phone number listed on the instructions.
						<br>
						<br>It usually takes three weeks for results to be mailed to us. Thank you for your cooperation.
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
						<br>
						<br>cc: <%=objRS("Center")%>
						<br><%=objRS("DialysisAddress")%>
						<br><%=objRS("DialysisCity")&", "&objRS("DialysisState")&"  "&objRS("DialysisZip")%>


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
