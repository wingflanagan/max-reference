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

					Set objRS = objCmd3.Execute%>



						</p>
						<br>
						<br>
						<br>
						<%=Date%>
						<br>
						<br>
						<table><tr><td width="70%"><%=objRS("FirstName")&" "& objRS("LastName")%></td>
						<td width="30%"><font size=-2><i>Patient Care Coordinator/Referral Specialist:<br>Eloise Mudaliar 206-598-0667</i></font></td></tr>
						<tr><td><%=objRS("Address")&" "&objRS("Address2")%></td>
						<td><font size=-2><i>Fax: 206-598-2208<br>Division of Nephrology</i></font></td></tr>
						<tr><td><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%></td>
						<td><font size=-2><i>Kidney Care Service: 206-598-6700<br>Connie Davis, MD</i></font></td>
						</tr>
						<tr><td></td>
						<td><font size=-2><i>Eric Anderson, MD<br>Raghu Durvasula, MD</i></font></td>
						</tr>
						<tr><td></td>
						<td><font size=-2><i>J. Ashley Jefferson, MD<br>Caroline Marshall, MD<br>Raimund Pichler, MD<br>Michael Vaughan, MD</i></font></td>
						</tr>
						</table>
				
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
						<br>Welcome to your visit with . This letter is to confirm your appointment(s):
						
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><b>Appointment Name:</td>
							<td><b>Place:</td>
							<td><b>Date:</td>
							<td><b>Time:</td>
						</tr>
						
						<tr><td>Dr. <%=objRS("Name")%></td>
							<td>Kidney Care Center</td>
							<td><%=FormatDateTime(objRS("ClinicAppointDate"),1)%></td>
							<td><%=FormatDateTime(objRS("ClinicAppointStart"),3)%></td>
						</tr>
						</table>
						
						<br>Enclosed are important documents for your review. The <i>Guide to Services and Patient Rights and Responsibilities</i> give you information on the University of Washington Medical Center and a map directing you 
						to the underground Parking Garages. Please complete the Health History Questionnaire and bring it with you to your appointment.
						If you are carrying past records which are important to your visit, please give them to the receptionist. <i><b>If you had a liver biopsy and/or studies (abdominal CT, US, MRI or ERCP), please bring the slides and all films to clinic with you.</b></i>
						They will be reviewed at that time so you can return them to your care providers after the visit. It will also be helpful if you bring a list of your current medications
						(including strength and dosage) to your appointment.
						<br>
						<br>Since I have already registered you, <underline>please go directly to the <b>Kidney Care Center</b></underline> (I have enclosed directions leading you to this area).
						Your medical chart and patient card will be waiting for you at the Liver Care Center reception desk. When you arrive at the reception desk, please present this appointment confirmation letter.
						You will be asked to sign a consent giving us permission to care for you.
						<br>The receptionist will collect the deposit payment for this visit. As we discussed, please be prepared for the following:
						<br> - Submit a deposit of $50.00 to the UWP counselor to cover the physician charge for the clinic visit.
						<br> - Submit a deposit of $100.00 to the UWMC cashier to cover the UWMC charge for the clinic visit.
						<br>
						<br>The payment amount being requested is based on estimated charges. Any additional services provided during your visit including but not limited to labs, radiology and pathology exam will be billed to you.
						<br>If you are unable to attend your appointment or if your medical insurance has recently changed, please call me at 206-598-0667.
						<br>
						<br>We hope your consultation with our physicians provides help in caring for your medical concerns.
						<br>Please feel free to call me if you have any questions.
						<br>We look forward to meeting you.
						<br>
						<br>
						<br>Eloise Mudaliar
						<br>Patient Care Coordinator



				<%

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
				
					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
