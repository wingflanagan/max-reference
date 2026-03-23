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
						<%If objRS("Organ")="Liver" then%>
						<%Else%>
						</p>
						<br>
						<br>
						<%=Date%>
						<br>
						<br>
						<br>INSURANCE NAME:
						<br>Attn:
						<br>Address:
						<br>Phone:
						<br>Fax:

						<br>
						<br>
						<br>Re: <%=objRS("FirstName")&" "& objRS("LastName")%>
						<br>Social Security #: <%=objRS("SSN")%>
						<br>Subscriber:
						<br>Subscriber ID #:
						<br>Policy holder:
						<br>Group #:
						<br>
						<br>
						<br>Subject: Approval of Living Kidney Donation
						<br>
						<br>
						<br>To Whom It May Concern:
						<br>
						<br><%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>, per your correspondence dated <%=Request.Form("txtInitialDate")%>  has met the requirements to qualify for contract benefits for kidney transplantation.
						<br>
						<br><%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>'s relative has contacted our facility requesting medical work-up as a potential living kidney donor. After review of the initial demographic and health history, further
						medical work-up of this potential living kidney donor is warranted.
						<br>
						<br>We are now requesting verification of insurance coverage for the medical evaluation of potential kidney donors (ICD-9 code V70.8) and donor nephrectomy under <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>'s medical plan.
						Please fax this information along with any restrictions or limitations to my attention at (206)598-8416.
						<br>
						<br>If you have any additional questions, please contact me at (206)598-3627.
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>Dixie Zappala, CMA
						<br>Living Donor Program


						<%End IF%>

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
