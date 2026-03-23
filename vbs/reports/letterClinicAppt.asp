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
					Dim objRS2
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
					
					Set objRS2 =  Server.CreateObject("ADODB.Recordset")
	                objRS2.Open "Select * from Employees Where EmployeeLogin='"&Session("user_id")&"' ", Oconn, 1, 3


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
					If Len(Request.QueryString("Referral"))>0 then
					objParm.Value = Request.QueryString("Referral")
					Else
					objParm.Value = Request.Form("txtRefID")
					End IF

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="70%" ><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
							<td width="30%" ></td>
							
						</tr>
						</table>
						<br><hr>
						<p><%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
					<%If objRS("Organ")="Liver" then%>
						<br>This letter is to confirm your appointment in the liver transplant clinic at the University of Washington Medical Center. This letter contains important information. Please read
						it carefully and contact me if you have any questions or concerns.
						<br>
						<br>Please <b>call patient registration</b> at 206-598-4388 or toll-free at 1-800-283-6185, unless you already pre-registered at the time of scheduling.
						You are required to <b>show photo identification and proof of insurance</b> at the front desk. In order to insure proper billing, you need to notify us of any changes in
						your insurance benefits. It's your responsibility to provide us with updated information as soon as your insurance benefits change. For general insurance
						questions, you can contact patient financial services at 206-598-4320. Furthermore, they are located on the third floor of the Medical Center in EA-310
						and are open Monday through Friday from 8:00am to 4:30pm. Enclosed are directions to the hospital and parking areas. There are two patient/visitor garages:
						the triangle parking garage and the surgery pavilion garage. Also, valet parking is available near the main hospital entrance. Partial validation, or 
						reduced-rate parking, is available for all three methods. Remember to <b>have your parking validated</b> when you check in at the clinic reception desk.
						<br>
						<br><b>Patient Information/Medication History Forms:</b> Please fill out both of these forms and bring them with you to your appointment. Make sure to include
						strength and dosage for both prescription and over-the-counter medications. Please include current pharmacy information as well. 
						<br>
						<p style="page-break-before: always">
						<br>
						<br>
						<br>
						<br><br><br><br><u><font size=+1><%=FormatDateTime(objRS("BloodDrawDate"),1)%>, <%=FormatDateTime(objRS("BloodDrawTime"),4)%> - Outpatient Blood Draw	</font></u>
						<br>
						<br>
						<ul>
						<li>Check-in at the outpatient blood draw. it's located on the third floor of the main hospital near the gift shop, which is around the corner from the cascade elevators.</li>
						<li>The orders will already be at the lab. Postpone your medications until right after the draw.</li>
						<li>Please contact us in advance if you have a central line that needs to be used.</li>
						</ul>
						<p>
						<br><u><font size=+1><%=FormatDateTime(objRS("LiverClinicDate"),1)%>, <%=FormatDateTime(objRS("ClinicTime"),4)%> - Liver Transplant Clinic </font></u>	
						<br>
						<br>
						<ul>
						<li>Check-in at the liver care clinic. It is located on the third floor of the main hospital. As you exit blood draw, turn right and proceed down the hall to the Medical Specialties Clinic entrance.</li>
						<li>Please check-in fifteen minutes prior to your clinic appointment time in order to expedite registration. This means you may  have to go straight up to clinic from lab.</li>
						</ul>
						<p>
						
						<br>Thank you in advance for your cooperation. The transplant team looks forward to your visit. If you have questions or need to reschedule, please do not hesitate to contact me directly at <%=objRS2("Phone")%>.
						<br>
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br><%=objRS2("EmployFName")&" "&objRS2("EmployLName")%>
						<br>Program Coordinator
						<br>Liver Care Line
						
							
					<%Else%>
						<br>This is your confirmation letter for your appointment for transplant evaluation. Your appointment is set
						for <%=objRS("ClinicAppointDate")%> at 8:00 a.m. in the Transplant Services Clinic. Please plan to stay until 12:30 p.m.
						<br>
						<br>When you come for your clinic appointment, please stop at the New Patient Registration Desk at the main lobby one half hour before your appointment.
						There you will complete the registration process and be issued a plastic identification card which you should keep with you at all times. Please bring
						a list of your current medications to clinic.
						<br>
						<br>Please have your medical records from your primary physician mailed to me before you visit.
						<br>
						<br>Enclosed are instructions on where to park and a parking permit good for the above scheduled appointment.
						Please call if you have any questions.
						<br>
					
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br><%=objRS("EmployFName")&" "& objRS("EmployLName")%>, <%=objRS("Prefixe")%>
						<br><%=objRS("Title")%>
						<br>UWMC Transplant Services
						<br>Phone: <%=objRS("Phone")%> Fax: <%=objRS("Fax")%>
						<%End If%>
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
