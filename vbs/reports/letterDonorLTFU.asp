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
					objCmd3.CommandText = "LetterDonated"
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
					<%If objRS("Organ")="Kidney" then%>
						<%=Date%>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
						<br>Happy Kidney Donor Anniversary! We hope you are doing well after giving your gift of life to <%=objRS("RecipientFN")&" "& objRS("RecipientLN")%>.
						<br>
						<br>We would like to ask a few questions which may help improve the donation process. We will be sending you these
						letters periodically following donation. We would appreciate if you would take a moment to fill out this form and return
						it to us in the postage-paid envelope.
						<br>
						<br>Today's Date: _________________     Date of last clinic visit: __________________
						<br>
						<br>Name of current physician: _____________________________________________
						<br>
						<br>Any blood pressure problems?
						<br>If yes, please list medications___________________________________________
						<br>
						<br>Any change in kidney function (elevated creatinine, kidney stones, etc.)?
						<br>If yes, please explain_________________________________________________
						<br>__________________________________________________________________
						<br>
						<br>Last serum creatinine________________  Date ____________________
						<br>Last blood pressure  ________________ Date____________________
						<br>
						<br>Any hospitalizations or surgeries?
						<br>If yes, please tell us the dates and what happened ___________________________
						<br>__________________________________________________________________
						<br>
						<br>How do you view your overall health since donation?_________________________
						<br>__________________________________________________________________
						<br>
						<br>Any feedback you would like to provide the transplant team?
						<br>
						<br>
						<br>
						<br>Thank you for your help and your gift of life!

				<%	End If
		End If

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
