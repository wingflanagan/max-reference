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
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
					<%If objRS("Organ")="Liver" then%>
					<p>
						<br>This letter is to confirm your appointment in the liver transplant clinic and your pre-clinic blood draw at the University of Washington Medical Center. This letter contains important information. Please read
						it carefully and contact me if you have any questions or concerns.
						<br>
						<br>Please <b>call patient registration</b> at 206-598-4388 or toll-free at 1-800-283-6185, unless you already pre-registered at the time of scheduling.
						In addition, you must <b>bring your primary support person(s)</b> to this appointment, such as a spouse, partner, relative, friend, etc. You are required
						to <b>show photo identification and proof of insurance</b> at the front desk. In order to insure proper billing, you need to notify us of any changes in
						your insurance benefits. It's your responsibility to provide us with updated information as soon as your insurance benefits change. For general insurance
						questions, you can contact patient financial services at 206-598-4320. Furthermore, they are located on the third floor of the Medical Center in EA-310
						and are open Monday through Friday from 8:00am to 4:30pm. Enclosed are directions to the hospital and parking areas. There are two patient/visitor garages:
						the triangle parking garage and the surgery pavilion garage. Also, valet parking is available near the main hospital entrance. Partial validation, or 
						reduced-rate parking, is available for all three methods. Remember to <b>have your parking validated</b> when you check in at the clinic reception desk.
						<br>
						<br><b>Patient Information/Medication History Forms:</b> Please fill out both of these forms and bring them with you to your appointment. Make sure to include
						strength and dosage for both prescription and over-the-counter medications. Please include current pharmacy information as well. 
						<br /><br><b>3-day Food Record for Patients with Liver Disease Form:</b> Please complete the 3-day dietary record included in this package. 
						<br>
						<p style="page-break-before: always">
						<br>
						<br>
						<br>
						<br>
						<br><br><br><u><font size=+2><%=FormatDateTime(objRS("LiverClinicDate"),1)%></font></u>
						<br>
						<br>
						<br><u><b><%=FormatDateTime(objRS("BDTime"),4)%>AM - Outpatient Blood Draw	</b></u>
						<br>
						<br>
						<ul>
						<li>Check-in at the outpatient blood draw. It's located on the third floor of the main hospital near the gift shop, which is around the corner from the cascade elevators.</li>
						<li>The orders will already be at the lab. No fasting is required prior to this blood draw.</li>
						<li>Please contact us in advance if you have a central line that needs to be used.</li>
						</ul>
						<p>
						<br><u><b><%=FormatDateTime(objRS("ClinicTime"),4)%>AM - Liver Transplant Clinic </b></u>	
						<br>
						<br>
						<ul>
						<li>Check-in at the liver care clinic. It is located on the third floor of the main hospital. As you exit blood draw, turn right and proceed down the hall to the Medical Specialties Clinic entrance.</li>
						<li>Please check-in fifteen minutes prior to your clinic appointment time in order to expedite registration. This means you may  have to go straight to clinic from the lab.</li>
						<li>During this segment of the visit you'll meet with various members of the transplant team.</li>
						</ul>
						<p>
						Please be advised you may be scheduled for additional testing later this day based upon our physician's evaluation.
						
						<br>					
						<br>Thank you in advance for your cooperation. The transplant team looks forward to your visit. If you have questions or need to reschedule, please do not hesitate to contact me directly at 206-598-8288.
						<br>
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>Terry Way
						<br>Program Coordinator
						<br>Liver Care Line
						
						
					<%ElseIf objRS("Organ")="Intestine" then%>
					<p>
						<br>This letter is to confirm your appointment and your pre-clinic blood draw in the intestine transplant clinic at the University of Washington Medical Center. This letter contains important information. Please read
						it carefully and contact me if you have any questions or concerns.
						<br>
						<br>Please <b>call patient registration</b> at 206-598-4388 or toll-free at 1-800-283-6185, unless you already pre-registered at the time of scheduling.
						In addition, you must <b>bring your primary support person(s)</b> to this appointment, such as a spouse, partner, relative, friend, etc. You are required
						to <b>show photo identification and proof of insurance</b> at the front desk. In order to insure proper billing, you need to notify us of any changes in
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
						<br>
						<br><br><br><u><font size=+2><%=FormatDateTime(objRS("IntestineClinicDate"),1)%></font></u>
						<br>
						<br>
						<br><u><%=FormatDateTime(objRS("IntestineBDTime"),4)%>AM - Outpatient Blood Draw	</u>
						<br>
						<br>
						<ul>
						<li>Check-in at the outpatient blood draw. it's located on the third floor of the main hospital near the gift shop, which is around the corner from the cascade elevators.</li>
						<li>The orders will already be at the lab. No fasting is required prior to this blood draw.</li>
						<li>Please contact us in advance if you have a central line that needs to be used.</li>
						</ul>
						<p>
						<br><u><%=FormatDateTime(objRS("IntestineClinicTime"),4)%>AM - Intestine Transplant Clinic </u>	
						<br>
						<br>
						<ul>
						<li>Check-in at the intestine care clinic. It is located on the third floor of the main hospital. As you exit blood draw, turn right and proceed down the hall to the Medical Specialties Clinic entrance.</li>
						<li>Please check-in fifteen minutes prior to your clinic appointment time in order to expedite registration. This means you may  have to go straight to clinic from the lab.</li>
						<li>During this segment of the visit you'll meet with various members of the transplant team.</li>
						</ul>
						<p>
						Please be advised you may be scheduled for additional testing later this day based upon our physician's evaluation.
						
						<br>					
						<br>Thank you in advance for your cooperation. The transplant team looks forward to your visit. If you have questions or need to reschedule, please do not hesitate to contact me directly at 206-598-8288.
						<br>
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>Terry Way
						<br>Program Coordinator
						<br>Intestine Care Line	
						
					<%Else%>
						<br>This is your confirmation letter for your appointment for transplant class. Before your appointment,
						please complete the enclosed patient demographic form and return it to me as soon as possible in the stamped
						addressed envelope provided or bring with you to class.
						<br>
						<br>The transplant class will be held <%=objRS("ClassAppointDate")%> on 4 East at 9:30 a.m. until approximately noon.
						<br>
						<br>Enclosed you will find directions to the hospital. Enclosed are instructions on where to park and a parking permit good for
						the above scheduled appointment. If you have questions, please call me. I look forward to meeting you.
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
