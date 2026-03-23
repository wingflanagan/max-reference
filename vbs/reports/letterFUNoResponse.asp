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
					dim month_name(12)
					month_name(1)="January "
					month_name(2)="February "
					month_name(3)="March "
					month_name(4)="April "
					month_name(5)="May "
					month_name(6)="June "
					month_name(7)="July "
					month_name(8)="August "
					month_name(9)="September "
					month_name(10)="October "
					month_name(11)="November "
					month_name(12)="December "
					Dim objRS1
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
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
						<br>
						<%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
					<%If objRS("Organ")="Liver" then
					
							Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from FUVisits Where PatientID="&objRS("PatientID")&" Order by VisitDate desc", Oconn, 1, 3%>
							
						<br>In reviewing your Transplant Medical Record, we noted that you have failed again to follow through with scheduling your long-term follow-up appointments. Your last visit in Transplant Clinic
						occured in <%if not objRS1.EOF then response.Write Month_name(Month(objRS1("VisitDate")))&Year(objRS1("VisitDate"))%>.  
						We recognize that personal concerns often develop making follow-up difficult. However, maximizing your medical health is essential to your long term longevity.
						<br>
						<br>As you are aware, your transplant evaluation and subsequent acceptance for liver transplant surgery was dependent on your word that you would follow through with all medical recommendations
						set forth by this program. The Transplant Committee agreed to your candidacy based on this fact and you agreed to understanding that transplant medical follow-up is a lifelong process.
						<br>
						<br>In this program, follow through with medical recommendations is critical for patient and graft survival. It was our understanding that as a transplant candidate you were going to be
						dedicated and committed to your health. This is an expectation that our program and the entire transplant community espouse. We are confused about your change in attitude and lack of desire to
						care for your precious donated organ.
						<br>
						<br>Should you desire to continue care and follow-up with this program's expectations, we request that you contact Karisa Johnson immediately to reschedule your appointments. Ms. Johnson may be contacted at (206)598-4920.
						In the event you do not wish to return to our program, we would be happy to transfer your records to another program of your choice.
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>Liver Transplnat Selection Committee
						<br>University of Washington Medical Center
						<br>Liver Care and Transplantation
						<br>
						<br>Cc: UMWC Medical Records (U<%=objRS("HospitalNum")%>)
						<br>
						<br><%=objRS("ReferrerFName")&" "& objRS("ReferrerLName")%>, MD
						<br><%=objRS("ReferrerAgency")&" "&objRS("ReferrerAddress")%>
						<br><%=objRS("ReferrerCity")&", "&objRS("ReferrerState")&"  "&objRS("ReferrerZip")%>
						<%objRS1.Close
							Set objRS1 = Nothing
					Else%>
						<br>We, at the University of Washington kidney/pancreas transplant program, are very interested in your long-term
						health and transplant outcome.  Unfortunately we have been unable to make contact with you, but are still interested
						in your well-being.  We would appreciate it if you would fill out the enclosed questionnaire and return it in the envelope provided.
						<br>
						<br>Please let us know what type of activities you are participating in, and how the transplant has affected your life.
						We are interested in your other medical problems or hospitalizations, but rely on you and your doctor  to handle those
						issues such as hypertension, heart problems, etc.  If you are diabetic remember to have an eye exam with your regular eye doctor and request that a report be sent to us.
						<br>
						<br>We will be contacting your primary physician to request your most current lab results and clinic notes.
						<br>
						<br>If you have any concerns or grievances with your transplant program you are always welcome to call the Transplant Team at the UWMC <%=objRS("Phone")%>.
						The United Network for Organ Sharing provides a toll-free patient services line to help transplant candidates, recipients, and family members understand organ allocation practices and transplantation data. 
						You may also call this number to discuss a problem you may be experiencing with your transplant center or the transplantation system in general. The toll-free patient services line number is 1-888-894-6361.

						<br>
						<br>We appreciate the time it takes to participate in the program.  Thank you.
						<br>
					
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						<td width="50%"><%=objRS("EmployFName")&" "& objRS("EmployLName")%>, <%=objRS("Prefixe")%></td>
						<td width="50%">cc: Dr. <%=objRS("ReferrerFName")&" "& objRS("ReferrerLName")%></td>
						</tr>
						<tr>
						<td><%=objRS("Title")%></td>
						<td><%=objRS("ReferrerAgency")&" "&objRS("ReferrerAddress")%></td>
						</tr>
						<tr>
						<td>UWMC Transplant Services</td>
						<td><%=objRS("ReferrerCity")&", "&objRS("ReferrerState")&"  "&objRS("ReferrerZip")%></td>
						</tr>
						<tr>
						<tr></tr>
						<tr></tr>
						<td></td>
						<td><%=objRS("Center")%></td>
						</tr>
						<tr>
						<td></td>
						<td><%=objRS("DialysisAddress")%></td>
						</tr>
						<tr>
						<td></td>
						<td><%=objRS("DialysisCity")&", "&objRS("DialysisState")&"  "&objRS("DialysisZip")%></td>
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
						<br>Our records indicate that you are due for post-liver transplant follow-up tests at the University
						of Washington Medical Center.
						<br>
						<br>After several tries, I have been unable to contact you at your home phone number. It is important that you complete these tests at your
						earliest convenience. To schedule these appointments, please call me or toll free at 206-598-8882.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>Patient Care Coordinator
						<br>UWMC Transplant Services
					<%Else%>
						<br>We, at the University of Washington kidney/pancreas transplant program, are very interested in your long-term
						health and transplant outcome.  Unfortunately we have been unable to make contact with you, but are still interested
						in your well-being.  We would appreciate it if you would fill out the enclosed questionnaire and return it in the envelope provided.
						<br>
						<br>Please let us know what type of activities you are participating in, and how the transplant has affected your life.
						We are interested in your other medical problems or hospitalizations, but rely on you and your doctor  to handle those
						issues such as hypertension, heart problems, etc.  If you are diabetic remember to have an eye exam with your regular eye doctor and request that a report be sent to us.
						<br>
						<br>We will be contacting your primary physician to request your most current lab results and clinic notes.
						<br>
						<br>We appreciate the time it takes to participate in the program.  Thank you.
						<br>

						<br>Sincerely,
						<br>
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
