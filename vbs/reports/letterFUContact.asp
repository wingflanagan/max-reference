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
			If Len(Request.Form("txtTxID"))>0 then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LetterLivertxPatient"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtTxID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>
						</p>
						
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
						<br>This letter is to confirm your appointment at the University of Washington Medical Center, for post-liver transplant follow-up.
						<br>
						<br>Enclosed is a copy of the letter to your local physician detailing the work-up you will need to complete. Please make sure that the
						results of these tests are faxed to me at 206-598-6706. Please also bring copies of these results with you to your clinic appointment.
						<br>
						<br><%=Request.Form("txtFUDate")&" "&Request.Form("txtFUTime")%> - Transplant Services Clinic Appointment
						<br>- You will meet with the hepatologist and your transplant coordinator. The Transplant Clinic is located on the 3rd floor of the Medical Center.
						<br>
						<br>If you have any questions or concerns, or if you need to reschedule this appointment, please do not hesitate to contact me at <%=objRS("PCCPhone")%>, or toll free at
						(800) 669-8962.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br><%=objRS("PCCFN")&" "& objRS("PCCLN")%>
						<br><%=objRS("PCCTitle")%>
						<br>UWMC Transplant Services
					<%Else%>
						<br>We at the University of Washington kidney/pancreas transplant program are very interested in your long-term health and transplant outcome.
						Therefore, we are looking forward to seeing you in follow up of your transplant.  Be sure to let us know what type of activities you are participating in,
						and how the transplant has affected your life.
						<br>
						<br>We will focus on issues of immunosuppression, graft function (kidney or pancreas), complications of transplant such as rejection, infections, or cancer.
						We are interested in your other medical problems or hospitalizations, but rely on you and your doctor  to handle those issues such as hypertension, heart problems, etc.
						If you are diabetic remember to have an eye exam with your regular eye doctor and request that a report be sent to us.
						<br>
						<br>The "team" looks forward to seeing you in clinic and, at that time, we will take a history, perform a physical exam and review laboratory information which has been obtained
						from your own personal physician and any records you bring with you.
						<br>
						<br>Prior to setting up your clinic appointment, we request copies of these records be sent to us by your M.D.  We are interested in your most current (within 6 months)
						clinic notes and lab reports for the following tests:
						<br>
						<br>1. 24 hour urine for protein and creatinine clearance
						<br>2. liver function tests
						<br>3. lipid panel
						<br>4. Hemoglobin A1C (if diabetic or pancreas transplant patient)
						<br>
						<br>If you prefer, these tests can be scheduled at UWMC on the same day as your appointment.  If your insurance carrier requires a pre-authorization notice or referral
						for services before outside tests can be performed, please secure it prior to scheduling your appointment and send it to us.
						<br>
						<br>Please fill out the enclosed questionnaire and return it to us in the return envelope provided.  Again, thank you very much for the time it takes to participate
						in these visits and the program.  We appreciate seeing you and look forward to this visit..
					
						<br>If you have any concerns or grievances with your transplant program you are always welcome to call the Transplant Team at the UWMC <%=objRS("Phone")%>.
						The United Network for Organ Sharing provides a toll-free patient services line to help transplant candidates, recipients, and family members understand organ allocation practices and transplantation data. 
						You may also call this number to discuss a problem you may be experiencing with your transplant center or the transplantation system in general. The toll-free patient services line number is 1-888-894-6361.

						<br>
						<br>Sincerely,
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
						<%End If%>
				<%	End If

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
		Else
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qpagePatientInfo"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>
					</p>
						<br>
						<br>
						<br>
						<%=Date%>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%=objRS("FirstName")%>,
						<br>
					<%If Request.Form("txtTeam")="Liver" then%>
						<br>This letter is to confirm your appointment at the University of Washington Medical Center, for post-liver transplant follow-up.
						<br>
						<br>Enclosed is a copy of the letter to your local physician detailing the work-up you will need to complete. Please make sure that the
						results of these tests are faxed to me at 206-598-6706. Please also bring copies of these results with you to your clinic appointment.
						<br>
						<br><%=Request.Form("txtFUDate")&" "&Request.Form("txtFUTime")%> - Transplant Services Clinic Appointment
						<br>- You will meet with the hepatologist and your transplant coordinator. The Transplant Clinic is located on the 3rd floor of the Medical Center.
						<br>
						<br>If you have any questions or concerns, or if you need to reschedule this appointment, please do not hesitate to contact me, or toll free at
						(800) 669-8962.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>Patient Care Coordinator
						<br>UWMC Transplant Services
					<%Else%>
						<br>We, at the University of Washington kidney/pancreas transplant program, are very interested in your long-term health and transplant outcome.
						Therefore, we are looking forward to seeing you in follow up of your transplant.  Be sure to let us know what type of activities you are participating in,
						and how the transplant has affected your life.
						<br>
						<br>We will focus on issues of immunosuppression, graft function (kidney or pancreas), complications of transplant such as rejection, infections, or cancer.
						We are interested in your other medical problems or hospitalizations, but rely on you and your doctor  to handle those issues such as hypertension, heart problems, etc.
						If you are diabetic remember to have an eye exam with your regular eye doctor and request that a report be sent to us.
						<br>
						<br>The "team" looks forward to seeing you in clinic and, at that time, we will take a history, perform a physical exam and review laboratory information which has been obtained
						from your own personal physician and any records you bring with you.
						<br>
						<br>Prior to setting up your clinic appointment, we request copies of these records be sent to us by your M.D.  We are interested in your most current (within 6 months)
						clinic notes and lab reports for the following tests:
						<br>
						<br>1. 24 hour urine for protein and creatinine clearance
						<br>2. liver function tests
						<br>3. lipid panel
						<br>4. Hemoglobin A1C (if diabetic or pancreas transplant patient)
						<br>
						<br>If you prefer, these tests can be scheduled at UWMC on the same day as your appointment.  If your insurance carrier requires a pre-authorization notice or referral
						for services before outside tests can be performed, please secure it prior to scheduling your appointment and send it to us.
						<br>
						<br>Please fill out the enclosed questionnaire and return it to us in the return envelope provided.  Again, thank you very much for the time it takes to participate
						in these visits and the program.  We appreciate seeing you and look forward to this visit..
						<br>

						<br>Sincerely,
						<br>
						<br>
						<br>Nurse Coordinator
						<br>UWMC Transplant Services
						<%End If%>
				<%

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
				End If

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
