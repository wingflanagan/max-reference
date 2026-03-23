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
					If Len(Request.QueryString("Referral"))>0 then
					objParm.Value = Request.QueryString("Referral")
					Else
					objParm.Value = Request.Form("txtRefID")
					End IF


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>

                        <table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="70%" ><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
							<td width="30%" ></td>
							
						</tr>
						</table>
						<br><hr>
						<p>
						<%=Date%>
						<br>
						<br>
						<table><tr><td width="70%"><%=objRS("FirstName")&" "& objRS("LastName")%></td>
						<td width="30%"><font size=-2><i>Patient Care Coordinator/Referral Specialist:<br>Charles Calhoun 206-598-2217</i></font></td></tr>
						<tr><td><%=objRS("Address")&" "&objRS("Address2")%></td>
						<td><font size=-2><i>Fax: 206-598-3551<br>Division of Gastroenterology</i></font></td></tr>
						<tr><td><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%></td>
						<td><font size=-2><i>Hepatology Service: 206-598-2217<br>Robert L. Carithers, MD</i></font></td>
						</tr>
						<tr><td></td>
						<td><font size=-2><i>Renuka Bhattacharya, MD<br>Iris Liou, MD</i></font></td>
						</tr>
						<tr><td></td>
						<td><font size=-2><i>Lei Yu, MD<br></i></font></td>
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
						
						<tr><td>Hepatology Service</td>
							<td>Liver Care Center</td>
							<td><%=FormatDateTime(objRS("LiverClinicAppointDate"),1)%></td>
							<td><%=FormatDateTime(objRS("ClinicTime"),3)%></td>
						</tr>
						</table>
						
						<br>Enclosed are important documents for your review. The <i>Guide to Services and Patient Rights and Responsibilities</i> give you information on the University of Washington Medical Center and a map directing you 
						to the underground Parking Garages. Please complete the Health History Questionnaire and bring it with you to your appointment.
						<br>
						<br>If you are carrying past records which are important to your visit, please give them to the receptionist. <i><b>If you had a liver biopsy and/or studies (abdominal CT, US, MRI or ERCP), please bring the slides and all films to clinic with you.</b></i>
						They will be reviewed at that time so you can return them to your care providers after the visit. If you need help obtaining this information, please ask your community physician and hospital radiology or pathology department. It will also be helpful if you bring a list of your current medications
						(including strength and dosage) to your appointment.
						<br>
						<br>Since I have already registered you, <underline>please go directly to the <b>Liver Care Center</b></underline> (I have enclosed directions leading you to this area).
						Your medical chart and patient card will be waiting for you at the Liver Care Center reception desk. When you arrive at the reception desk, please present this appointment confirmation letter.
						You will be asked to sign a consent giving us permission to care for you.
						<br>Since we are a teaching hospital, you should expect to be seen by a resident or fellow prior to meeting with the Attending Physician.
						These physicians will take your history, do an exam, and then present all of the findings to the Attending Physician. The Attending Physician will make all decisions regarding your care. Please allow two hours for this appointment.
						<br>
						<br>If you are unable to attend your appointment or if your medical insurance has recently changed, please call me at 206-598-2217.
						<br>
						<br>We hope your consultation with our physicians provides help in caring for your medical concerns.
						<br>Please feel free to call me if you have any questions.
						<br>We look forward to meeting you.
						<br>
						<br>
						<br>Charles Calhoun
						<br>Program Coordinator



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
