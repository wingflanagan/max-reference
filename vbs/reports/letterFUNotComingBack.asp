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
					objCmd3.CommandText = "LettertxPatient"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtTxID")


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
						<br>We, at the University of Washington kidney/pancreas transplant program, are very interested in your long-term health
						and transplant outcome.  It is unfortunate that you are unable to return for a clinic visit, but we are still interested in your well-being.
						We would appreciate it if you would fill out the enclosed questionnaire and return it in the envelope provided.
						<br>
						<br>Please let us know what type of activities you are participating in, and how the transplant has affected your life.
						We are interested in your other medical problems or hospitalizations, but rely on you and your doctor  to handle those issues
						such as hypertension, heart problems, etc.  If you are diabetic remember to have an eye exam with your regular eye doctor and
						request that a report be sent to us.
						<br>
						<br>We will be contacting your primary physician to request your most current lab results and clinic notes.
						<br>
						<br>If you have any concerns or grievances with your transplant program you are always welcome to call the Transplant Team at the UWMC <%=objRS("Phone")%>.
						The United Network for Organ Sharing provides a toll-free patient services line to help transplant candidates, recipients, and family members understand organ allocation practices and transplantation data. 
						You may also call this number to discuss a problem you may be experiencing with your transplant center or the transplantation system in general. The toll-free patient services line number is 1-888-894-6361.

						<br>
						<br>We appreciate the time it takes to participate in the program.  Thank you..
						<br>
					<%End If%>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						<td width="50%"><%=objRS("EmployFName")&" "& objRS("EmployLName")%>, <%=objRS("Prefixe")%></td>
						<td width="50%">cc: <%=objRS("Center")%></td>
						</tr>
						<tr>
						<td><%=objRS("Title")%></td>
						<td><%=objRS("DialysisAddress")%></td>
						</tr>
						<tr>
						<td>UWMC Transplant Services</td>
						<td><%=objRS("DialysisCity")&", "&objRS("DialysisState")&"  "&objRS("DialysisZip")%></td>
						</tr>
						<tr>
						<tr></tr>
						<tr></tr>
						<td></td>
						<td>Dr. <%=objRS("ReferrerFName")&" "& objRS("ReferrerLName")%></td>
						</tr>
						<tr>
						<td></td>
						<td><%=objRS("ReferrerAgency")&" "&objRS("ReferrerAddress")%></td>
						</tr>
						<tr>
						<td></td>
						<td><%=objRS("ReferrerCity")&", "&objRS("ReferrerState")&"  "&objRS("ReferrerZip")%></td>
						</tr>
						</table>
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
