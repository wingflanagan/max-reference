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
						</p>
						<br>
						<br>
						<%=Date%>
						<br>
						<br>
						<br>
						<br>Re: <%=objRS("FirstName")&" "& objRS("LastName")%>
						<br>
						<br>Insurance Name:
						<br>Subscriber:
						<br>Policy #:
						<br>
						<br>To Whom It May Concern:
						<br>
						<br>I am writing to request authorization for <%=objRS("Organ")%> transplantation
						for <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>, a
						<%If objRS("Gender")="M" then Response.write "male" else Response.Write "female"%> born on <%=objRS("DOB")%> diagnosed with end stage <%=objRS("Organ")%> disease.
						<br>
						<br>Dr. <%=objRS("ReferrerLName")%> initially referred <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>
						to the University of Washington Medical Center for possible <%=objRS("Organ")%> transplantation on <%=objRS("ReferralDate")%>. His pre-transplant evaluation has revealed no
						contraindications to <%=objRS("Organ")%> transplantation. Specially, his renal, cardiac, and pulmonary function are within normal limits.
						Evaluation studies, including social work, are enclosed for your review.
						<br>
						<br>Currently, <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%> is suffering multiple complications of
						<%=objRS("Organ")%> disease. Overall, we consider <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>
						to be an acceptable candidate for <%=objRS("Organ")%> transplantation. <%If objRS("Gender")="M" then Response.write "He " else Response.Write "She "%>has been
						approved by our transplant committee and we plan to place <%If objRS("Gender")="M" then Response.write "his" else Response.Write "her"%> name on the active waiting
						list as soon as authorization is obtained from your agency.
						<br>
						<br>Please do not hesitate to contact me at <%=objRS("Phone")%> if any questions arise. Thank you very much for your prompt attention to
						<%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>'s case.

						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br><%=objRS("EmployFName")&" "& objRS("EmployLName")%>, <%=objRS("Prefixe")%>
						<br>Clinical Transplant Coordinator
						<br>Fax: 206-598-6706
						<%Else%>
						</p>
						<br>
						<br>
						<br>
						<%=Date%>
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
						<br>Insurance Name:
						<br>Subscriber:
						<br>Subscriber ID #:
						<br>Group Name:
						<br>Group #:
						<br>
						<br>To Whom It May Concern:
						<br>
						<br>I am writing to you regarding <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>, a <%=Round((Date()-objRS("DOB"))/365.25,0)%>-year old
						<%If objRS("Gender")="M" then Response.write "gentleman " else Response.Write "woman "%> who suffers from <%=objRS("KPrimDx")&" "&objRS("KPrimDxSpecify")&" "&objRS("PPrimDx")&" "&objRS("PPrimDxSpecify")%>. The Transplant Service at the University of Washington Medical Center has been evaluating
						<%=objRS("FirstName")&" "& objRS("LastName")%> for <%=objRS("Organ")%> transplantation.
						<br>
						<br>Members of the transplant team evaluated <%=objRS("FirstName")&" "& objRS("LastName")%>. <%If objRS("Gender")="M" then Response.write "His " else Response.Write "Her "%>case was reviewed at Transplant Selection Conference and
						<%If objRS("Gender")="M" then Response.write "he " else Response.Write "she "%>was "accepted" for transplant by the committee. <%If objRS("Gender")="M" then Response.write "His " else Response.Write "Her "%>evaluation included a psychosocial assessment and serologic screening, specifically:
						<br>
						<br><b>- Jeff Harder, MSW interviewed <%=objRS("FirstName")&" "& objRS("LastName")%> in the Transplant Clinic:</b> From a psychosocial point of view <%=objRS("FirstName")&" "& objRS("LastName")%> appears to be a good candidate for
						a <%=objRS("Organ")%> transplant. There are no apparent issues that would interfere with <%If objRS("Gender")="M" then Response.write "his " else Response.Write "her "%>ability to understand  transplant educational material or to comply with
						post-transplant self-care guidelines and medication management.
						<br>
						<br><b>- <%If objRS("Gender")="M" then Response.write "His " else Response.Write "Her "%>recent serologies were reviewed and do not preclude transplantation.</b>
						<br>
						<br>We appreciate your review of the enclosed information and will await your decision regarding funding for the <%=objRS("Organ")%> transplant. If you need any additional information,
						please do not hesitate to contact <%=Request.Form("txtContact")%>, at 1(800)669-8962.
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>Dr. <%=objRS("Name")%>
						<br>Transplant Division of Surgery
						<br>
						<br>cc: Financial Counseling
						<br>Debbie Sweeney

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
