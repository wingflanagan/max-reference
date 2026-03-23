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
						<br><%=objRS("FirstName")&" "&objRS("MiddleName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>RE: <%=objRS("FirstName")&" "&objRS("MiddleName")&" "& objRS("LastName")%>
						<br />DOB: <%=objRS("DOB")%>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
					<%If objRS("Organ")="Liver" then%>
						<br>If you have any concerns or grievances with your transplant program you are always welcome to call the Transplant Team at the 
						UWMC 1-800-826-1121. The United Network for Organ Sharing provides a toll-free patient services line to help transplant candidates, recipients, and family 
						members understand organ allocation practices and transplantation data. You may also call this number to discuss a problem you may be experiencing with your 
						transplant center or the transplantation system in general. The toll-free patient services line number is 1-888-894-6361.
						<br>
						<br>You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time.You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact a liver transplant coordinator at 800-826-1121.
						<br>
					<%Else%>
						<br>We hope this letter finds you well. We are following up regarding your <%=objRS("ReferralDate")  %> referral to UWMC for transplant evaluation. Quite a bit of time has passed since we last heard from you. We are unable to reach you by phone. Your current transplant listing status at UWMC is deferred, pending completion of work-up.
						
						<br />
						<br />We are wondering if you are still interested in pursuing <%=objRS("Organ") %> Transplantation. If so, is there something we can assist you with to help you work through the process? Please call your nurse coordinator, <%=objRS("EmployFName")&" "&objRS("EmployLName")%> at <%=objRS("Phone")%> to let us know what your plans/needs are. If we do not hear from you by <%=DateAdd("ww",3,Date()) %>, 
						we will assume that you are not interested in pursuing transplantation at this time and close your referral.
						<br />
						<br>Attached is a letter from the United Network for Organ Sharing (UNOS). It describes the services and information offered to 
						patients by UNOS and the Organ Procurement and Transplantation Network.
						
						<br>
						<br>If you have any concerns or grievances with your transplant program you are always welcome to call the Transplant Team at the 
						UWMC 1-800-826-1121. The United Network for Organ Sharing provides a toll-free patient services line to help transplant candidates, recipients, and family 
						members understand organ allocation practices and transplantation data. You may also call this number to discuss a problem you may be experiencing with your 
						transplant center or the transplantation system in general. The toll-free patient services line number is 1-888-894-6361.
						<br>
						<br>You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time. You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact your transplant coordinator at <%=objRS("Phone")%>.
						<br>
					<%End If%>
						<br>Sincerely,
						<br>
						<br>
						<br>
						
						<br>UWMC Transplant Services
						<br>Phone: <%=objRS("Phone")%> Fax: <%=objRS("Fax")%>
						<br>
						<br><br>CC: Dr. <%=objRS("ReferrerFName")&" "& objRS("ReferrerLName")%>
						<br><%=objRS("ReferrerAgency")&" "&objRS("ReferrerAddress")%>
						<br><%=objRS("ReferrerCity")&", "&objRS("ReferrerState")&"  "&objRS("ReferrerZip")%>
						<br />
						<br /><%=objRS("Center")%>
						<br /><%=objRS("DialysisAddress")%>
						<br /><%=objRS("DialysisCity")&" "&objRS("DialysisState")&"  "&objRS("DialysisZip")%>
						
						
						
							<br><p style="page-break-before: always">
			<p><font size=+3><b>OPTN </font>
<br><font size=+2><center>The Organ Procurement and Transplantation Network
<br>Toll-free patient services line:
<br>Your resource for organ transplant information</center></b></font>
<br>
<br>If you have a question regarding your own medical care, you always should call your transplant hospital first. However, for general organ transplant-related information, you can call the Organ Procurement and Transplantation Network (OPTN) toll-free patient services line at <b>1-888-894-6361</b>. Anyone, including potential transplant candidates, candidates, recipients, family members, friends, living donors, and donor family members, can call this number to:
<br>
<br><li>Talk about organ donation, living donation, the transplant process, the donation process, and transplant policies.
<br><li>Get a free patient information kit with helpful booklets, waiting list and transplant information, and a list of all transplant hospitals.
<br><li>Ask questions about the OPTN website (<u>https://optn.transplant.hrsa.gov/</u>), the United Network for Organ Sharings (UNOS) website (<u>https://unos.org/</u>), or the UNOS website for living donors and transplant recipients. (<u>https://www.transplantliving.org/</u>).
<br><li>Learn how the OPTN can help you.
<br><li>Talk about any concerns that you may have with a transplant hospital.
<br />
<br>The nation's transplant system, the OPTN, is managed under federal contract by the United Network for Organ Sharing (UNOS), which is a non-profit charitable organization. The OPTN helps create and define organ sharing policies that make the best use of donated organs. This process continuously evaluating new advances and discoveries so policies can be adapted to best serve patients waiting for transplants. To do so, the OPTN works closely with transplant professionals, transplant patients, transplant candidates, donor families, living donors, and the public. All transplant programs and organ procurement organizations throughout the country are OPTN members and are obligated to follow the policies the OPTN creates for allocating organs.
<br />
<br>The OPTN also is responsible for:
<br />
<br><li>Providing educational material for patients, the public, and professionals.
<br><li>Raising awareness of the need for donated organs and tissue.
<br><li>Coordinating organ procurement, matching, and placement.
<br><li>Collecting information about every organ transplant and donation that occurs in theUnited States.
<br />
<br><i><b>Remember, you should contact your transplant hospital directly if you have questions or concerns about your own medical care including medical records, work-up progress, and test results.</b></i>
<br />
<br>We are not your transplant hospital, and our staff will not be able to answer questions about your case, so please keep your transplant hospital's phone number handy.
<br />
<br>However, while you research your transplant needs and learn as much as you can about transplantation and donation, we welcome your call to our toll-free patient services line at <b>1-888- 894-6361</b>.
<br><br />
Updated 4/1/2019
						
						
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
