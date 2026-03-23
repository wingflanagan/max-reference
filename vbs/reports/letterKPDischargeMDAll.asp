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
					Dim objCmd1
					Dim objParm
					Dim objParm1
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim  objRS3
					Dim strSQL3
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim RecCMV
					RecCMV=" "
					Dim DonorCMV
					DonorCMV=" "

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
					objCmd3.CommandText = "LetterTxPatient"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtTxID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then
			
				%>
				<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>
							
						</tr>
						</table>
						<br><hr>
						
						
						<br>
						<%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br>
						<br><%=objRS("ReferrerFName")&" "& objRS("ReferrerLName")%>, MD
						<%If Len(objRS("ReferrerAgency"))>0 then response.write"<br>"&objRS("ReferrerAgency")%>
						<br><%=objRS("ReferrerAddress")%>
						<br><%=objRS("ReferrerCity")&", "&objRS("ReferrerState")&"  "&objRS("ReferrerZip")%>
						<br>
						<br>
						<br>Re: <%=objRS("FirstName")&" "& objRS("LastName")&" DOB: "&objRS("DOB")%>
						<br>U<%=objRS("HospitalNum")%>
						<br>
						<br>
						<br>Dear Dr. <%=objRS("ReferrerLName")%>,
						<br>
						<br>Thank you for accepting post transplant return of <%=objRS("FirstName")&" "& objRS("LastName")%>. Enclosed, please find our current immunosuppression protocol and UWMC transplant records including a current list of medications and lab results.
						<br>
						<br>Please send me ongoing lab and progress notes, so we may be compliant with UNOS requirements. Please fax to Colette Haviland, RN, BSN at (206) 598-8740.
						<br>
						<br>Again, please do not hesitate to contact us if you have any questions regarding <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>'s care or issues regarding transplantation.  I look forward to partnering with you in caring for your patient.
						<br>
						<br>
						<br>Thank you for allowing us to participate in the care of this patient.
						<br />
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>Colette, Haviland, RN, BSN
						<br>University of Washington Medical Center
						<br>Transplant Coordinator, Kidney Care
						<br>206-598-4838 - Phone
						<br>206-598-8740 - Fax
				<%End If
				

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
