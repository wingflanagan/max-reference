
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
					Dim strSQL3
					Dim objRS
					Dim objCmd3
					Dim oConn
					Dim objCmd1
					Dim objParm1
					Dim objRSSW
					Dim strValues
					Dim strSQL
					Dim objRSNC
					Dim strSQL1
					Dim PreviousTime
					Dim objRSUS
					Dim objREmploy
					Dim objRS4
					Dim objRS3
					Dim objRS2
					Dim objRS1
					Dim adDate
					Dim varchar
					Dim adVarChar
					Dim Schedulor
					Dim IDOfPatient
					Dim objParm
					Dim icounter
					dim note
					Dim PreviousDate
					Dim objRSPCC
					Dim objCmd2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim TcellInhibitor
					TcellInhibitor=""
					Dim Antimetabolite
					Antimetabolite=""

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set objRSPCC =  Server.CreateObject("ADODB.Recordset")
					objRSPCC.Open "Select * from HeartEmployees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



				'Set required variables
				adCmdText = 1


		If Request.Form("btnSubmit")="Save Take Off List"   then

		Response.Write "<font color=red><br><br>ALL NEWLY CHECKED TESTS HAVE BEEN TAKEN OFF THE LIST<br></font>"

		        Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
							if Request.Form("txtSchedulorID")="1" then
							objRS1.Open "Select* from max_adm.qHeartTestToSchedule where ( LetterSent=0 ) and  LetterNotNeeded=0 and DateCancelled IS NULL  and ScheduledBy="&Request.Form("txtSchedulorID")&" ", oConn, 1, 3
							Else
							objRS1.Open "Select* from max_adm.qHeartTestToSchedule where ( LetterSent=0 ) and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled IS NOT NULL and ScheduledBy="&Request.Form("txtSchedulorID")&" ", oConn, 1, 3
							End IF
					Else
				objRS1.Open "Select* from max_adm.qHeartTestToSchedule where DateScheduled Is NOT Null and ( LetterSent=0)  and LetterNotNeeded=0 and DateCancelled IS NULL and  (ScheduledBy<>1 or ScheduledBy Is Null)", oConn, 1, 3
						End If

				Do While not objRS1.EOF
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TestScheduling SET "

					'Add the value to the SQL string
					strSQL = strSQL & "PatientID = "& CStr(objRS1("PatientID"))

					If Request.Form("txtLetterNotNeeded"&objRS1("ScheduleID"))=1 Then
					strSQL = strSQL & ", LetterNotNeeded = 1 "
					End If


					'Set the Where clause
					strSQL = strSQL & " Where (ScheduleID =" & objRS1("ScheduleID")&") "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing


					objRS1.MoveNext
					Loop

				objRS1.Close
				Set objRS1 = Nothing
		End If



		If Request.Form("btnSubmit")="Create Pre-L Letter" or Request.Form("btnSubmit")="Create Surgery Letter"  then
' *******************************************************************************************************
' * Step2: Display the letter for list of Tests
' *******************************************************************************************************



						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000
						objRS1.Fields.Append "AppointmentOther", adVarChar, 2000

        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50

        				objRS1.Fields.Append "PatientID", adInteger, 20


						'Open the recordset
						objRS1.Open


				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and  DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF


					If Request.Form("txtLetterSent"&objRS("ScheduleID"))=1 Then

						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))

								objRS1("Appointment") = objRS("TestName")
								objRS1("AppointmentOther") = objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If


				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing

				objRS1.Sort = "AppointDate , AppointTime "

				Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * from PatientDemographic where PatientID ="&objRS1("PatientID")&" ", Oconn, 1, 3

				Set objRSSW =  Server.CreateObject("ADODB.Recordset")
				objRSSW.Open "Select * from qNurseEmail where PatientID ="&objRS1("PatientID")&" and Organ='Liver' order by ReferralDate desc ", Oconn, 1, 3
								%>

					<%If Request.Form("btnSubmit")="Create Surgery Letter"  then%>


						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table13">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<%=FormatDateTime(Date,1)%>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,

					<p>
						<br>Please take time to review your plans for surgery at the University of Washington Medical Center.
						<br>
						<br><b>What is my surgery plan?</b>
						<br>
						<table ID="Table14">

						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table15">
						<tr><td width="30%"><b>Appointment</b></td>
							<td width="15%" ><b>Date</b></td>
							<td width="15%" ><b>Time</b></td>
							<td width="40%" ><b>Place</b></td>
						</tr>
						<%Do While Not objRS1.EOF %>
						<%if objRS1("Appointment") = "Tx Surgeon Eval" then%>
						<tr><td >Visit with the surgeon</td>
							<td ><%=FormatDateTime(objRS1("AppointDate"),2)%></td>
							<td ><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
							<td >Transplant Services Clinic - 3rd floor</td>
						</tr>
						<%End if%>
						<%if objRS1("Appointment") = "Pre-Anesthesia" then%>
						<tr><td >Visit to prepare for anesthesia</td>
							<td ><%=FormatDateTime(objRS1("AppointDate"),2)%></td>
							<td ><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
							<td >Pre-Anesthesia Clinic - Surgery Pavilion</td>
						</tr>
						<%End if%>
						<%if objRS1("Appointment") = "Admitting Office" then%>
						<tr><td >Check into the hospital</td>
							<td ><%=FormatDateTime(objRS1("AppointDate"),2)%></td>
							<td ><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
							<td >Admitting Office - 3rd floor Main Lobby</td>
						</tr>
						<%End if%>
						<%if objRS1("Appointment") = "OR Procedure" then%>
						<tr><td >Surgery: <%=objRS1("AppointmentOther")%></td>
							<td ><%=FormatDateTime(objRS1("AppointDate"),2)%></td>
							<td>TBA</td>
							<td >UWMC Operating Room</td>
						</tr>
						<%End if%>
						<%if objRS1("Appointment") = "Post Surgery Visit" then%>
						<tr><td >Visit after surgery</td>
							<td ><%=FormatDateTime(objRS1("AppointDate"),2)%></td>
							<td ><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
							<td >Transplant Services Clinic - 3rd floor</td>
						</tr>
						<%End if
						objRS1.MoveNext
						Loop%>
						</table>
						<br><b>How long will I be in the hospital?</b>
						<%If Request.Form("Action") = "UpdateSurgery" Then%>
							<%If Len(Request.Form("txtSurgery"))>0 then response.Write"<br>"&Replace(Request.Form("txtSurgery"),vbCrLf,"<BR>")%>
						<%else%>
							<form action="LetterTestSchedulor.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form6">
							<input type="hidden" name="Action" value="UpdateSurgery" ID="Hidden20">
							<textarea rows=3 cols=100 name="txtSurgery" ID="Textarea8"></textarea>
							<br><input type=submit value="Print Preview" ID="Submit6" NAME="Submit5">
							<input type="hidden" name="btnSubmit" value="<%=Request.Form("btnSubmit")%>" ID="Hidden21">
							<%Set objRS3 = Server.CreateObject("ADODB.Recordset")	%>
							<%if Len(Request.Form("txtSchedulorID"))>0 then%>
								<input type="hidden" name="txtSchedulorID" value="<%=Request.Form("txtSchedulorID")%>" ID="Hidden22">
								<%
								strSQL3 = "Select * from max_adm.qHeartTestToSchedule where   LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled IS NOT NULL and ScheduledBy="&Request.Form("txtSchedulorID")&" "
								Else
								strSQL3 = "Select * from max_adm.qHeartTestToSchedule where  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled IS NOT NULL and  (ScheduledBy<>1 or ScheduledBy Is Null) "
							End If
							'Open the recordset getting the patient details
							objRS3.Open strSQL3, Oconn, 1, 3
							Do While not objRS3.EOF
								If Request.Form("txtLetterSent"&objRS3("ScheduleID"))=1 Then %>
								<input type="hidden" name="txtLetterSent<%=objRS3("ScheduleID")%>" value=1 ID="Hidden23">
								<%End If%>
							<%objRS3.MoveNext
								Loop
							objRS3.Close
							Set objRS3 = Nothing	%>
							</form>

						<%end If%>
						<br>
						<br><b>Can I eat and drink?</b>
						<br>Unless you are told otherwise, <u>have nothing to eat or drink</u> after midnight before your surgery.

						<%If Request.Form("btnSubmit")="Surgery Letter" then%>
						<br>
						<br><b>When do I come in for surgery</b>
						<br>The Pre-Anesthesia Clinic staff will call you the day before your surgery to tell you when to come to the hospital and where to report. If you do not have a way to receive this information, please call the Pre-Anesthesia Clinic at 206-598-5160 <u>no earlier than 4:00PM the day before your surgery</u>.
						<%end if%>
						<br>
						<br><b>What do I need to arrange for after my hospitalization?</b>
						<br> - Cash, check, or charge card to pay for discharge medications.
						<br> - A ride home from the hospital
						<br> - Someone to help care for you at home
						<br> - Someone to help you with chores - grocery shopping, meals, pet care, and errands.
						<br> - Someone to help care for children or any other person you provide care for.
						<br>
						<br><b>Insurance questions?</b>
						<br>If you have questions about authorization, or if your medical insurance has recently changed, please contact the liver transplant patient care coordinator at 206-598-0017
						<br>
						<br><b>Any further questions or concerns?</b>
						<br>Please contact the patient care coordinator at 206-598-0017.
						<br><br>
							<br>Sincerely,

						<br>
						<br>
						<br>

						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Liver Transplant Program Coordinator
						<br>University of Washington Medical Center
						<br>Phone: <%=objRSPCC("Phone")%>
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)

				<%ElseIf Request.Form("btnSubmit")="Create Pre-L Letter" then%>

						<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<br><br><%=FormatDateTime(Date,1)%>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,


					<p>
						<br>This letter is to confirm your appointments at the University of Washington Medical Center for pre-liver transplant follow-up <b>and we require that you bring this letter each day of your appointments.</b>
						 All UW Medicine clinics and hospitals will be asking patients
						to provide <b>photo identification and insurance information</b> at <i>each clinic visit</i> for identity.

						<br>
						<br><b><i>Important financial information:</i> In order to insure proper billing, you will need to notify us if there has been any change in your insurance benefits. If your insurance benefits have changed <u>or</u> if you need
						a referral from your primary physician to see a specialist, it is your responsibility to request the referral and provide us with any/all the updated information. **Remember <u>if</u> your insurance requires a referral they <u>do</u> have expiration dates and will need to be renewed.
						For insurance questions please contact Pia Dizon, Patient Financial Revenue Manager at 206-598-3681.</b>
						<br>
						<br>


						<%PreviousDate=objRS1("AppointDate")%>

						<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
						<br>
						<br>
						<%Do While Not objRS1.EOF %>
						<p>

						<%if objRS1("Appointment") = "LVWBP,LVWSR 1st ABO/RH" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Function Tests & 1st Blood Typing (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Function Tests & 1st Blood Typing (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "2nd ABO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 2nd Blood Typing (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 2nd Blood Typing (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Quantiferon Blood Test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Quantiferon Blood Test (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Quantiferon Blood Test (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "LVOPP" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (LVOPP) (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (LVOPP) (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hemochromatosis" or objRS1("Appointment") = "HLA tissue typing for listing for kidney" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Urine Toxicology" or objRS1("Appointment") = "Urine Cotinine" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Blood draw" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "24CrCL/Total Protein" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Drop Off 24-hour Urine Collection</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Drop Off 24-hour Urine Collection</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Laboratory to drop off your urine collection. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators.</li>
						<li>Do not take your cyclosporine or FK 506 (tacrolimus) dose until after the blood draw.</li>
						<li>Instructions are enclosed for 24-hour urine collection that you will need to complete at home. Please bring the finished collection with you to the UWMC lab. <b><i>You must bring your collection on the day you will have your blood drawn. The collection
						will not be accepted without a blood draw. Please do not use any lab orders you may have. Orders are sent from the Transplant Department for this visit.</i></b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hematology Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)288-1260</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)288-1260</b>
							<%end If%>

						<ul>
						<li>Go to Seattle Cancer Care Alliance (SCCA) located on 825 Eastlake Avenue E. for this appointment.
						</li> </ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "LVOPP/AFP" or objRS1("Appointment") = "LVOPP/FK" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (<%=objRS1("Appointment")%>) (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (<%=objRS1("Appointment")%>) (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Chest CT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6214</b>
							<%end If%>

						<ul>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>

						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PFTs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206)598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206)598-4265</b>
							<%end If%>

						<ul>
						<li>This test is performed in the Pulmonary Diagnostic Services lab. The lab is room EC 236, located on the 2nd floor of the Medical Center near the Emergency Room.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Picc Port" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Port Test</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Port Test</b>
							<%end If%>

						<ul>
						<li>This test is done at UWMC Pulmonary Medicine. Check into the Medical Specialties Center located on the 3rd floor near the Cascade elevators. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Picc Placement" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Placement</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Placement</b>
							<%end If%>

						<ul>
						<li>Please check-in at the special procedure dept, located on the 4th floor of the medical center. Take the pacific elevators to the 4th floor. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Liver Tumor Clinic" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Tumor Clinic Appointment</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Tumor Clinic Appointment</b>
							<%end If%>

						<ul>
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Cascade elevators. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Financial Counseling Meeting" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Financial Counseling Meeting</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Financial Counseling Meeting</b>
							<%end If%>

						<ul>
						<li>Meet with financial counselor Patricia Williams. Check into the Medical Center in Financial Counseling Office located on the 3rd floor next to the information desk. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Infusion" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infusion (206)598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infusion (206)598-4670</b>
							<%end If%>

						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then check-in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ABGs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206)598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206)598-4265</b>
							<%end If%>

						<ul>
						<li>This blood is drawn in the Pulmonary Diagnostic Services lab. The lab is room EC 236, located on the 2nd floor of the Medical Center near the Emergency Room.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Urology Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4294</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4294</b>
							<%end If%>

						<ul>
						<li>Check into the Urology Clinic on the first floor of the Surgery Pavilion.</li>
						<li>Patient must bring medical records and X-rays with them to this visit.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "OB-GYN Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - OB-GYN Consult 206-598-5500</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - OB-GYN Consult 206-598-5500</b>
							<%end If%>

						<ul>
						<li>Check in at the Women's Clinic in the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
							<p>
						<%if objRS1("Appointment") = "ID Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infectious Disease Consult</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infectious Disease Consult</b>
							<%end If%>

						<ul>
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Cascade elevators.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Tx Education" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Class (206)598-6658</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Class (206)598-6658</b>
							<%end If%>

						<ul>
						<li>Our transplant nurse coordinator and pharmacist conduct this class. The class will end at 12:00PM. The class is held in the back of the Plaza Cafe (located on the 1st floor of the Medical Center)
						in the conference rooms B and C. <br><b>You must bring all identified caregivers (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process. No children under 12 years are allowed.</b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Tx Surgeon Talk" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Surgeon's Talk <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Surgeon's Talk <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>Check into the Liver Care Transplant Clinic which is located on the 3rd floor of the Medical Center near the Cascade elevators. You will be meeting with one of our transplant surgeons to discuss your future surgical needs.
						<br><b>You must bring your primary support person (spouse/partner/friend and/or other family members) to this appointment.</b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Tx Surgeon Eval" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Surgeon Evaluation <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Surgeon Evaluation <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>Check into the Liver Care Transplant Clinic which is located in Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators. You will be meeting with one of our transplant surgeons to discuss your medical condition.
						<br><b>We encourage you to bring your primary support person (spouse/partner/friend and/or other family members) to this appointment.</b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Pre-OLT Clinic" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre Liver Transplant Clinic <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre Liver Transplant Clinic <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>Take the Cascade elevators to the 8th floor, as you exit the elevator turn right and follow the signs to the Liver Transplant Clinic check-in desk.
						We request that you check-in 15 minutes prior to your scheduled appointment time to help expedite the check-in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						<%if objRSPCC("EmployLName")="Way" then%>
						<li>Enclosed is a Pharmacy & Medical update form we request you bring with you to your clinic appointment. Please do not mail it back to us.</li>
						<%end If%>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "General Hepatology Visit" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>The Hepatology Clinic is located in Medical Specialties Clinic on the 3rd floor of the Medical Center near the Cascade elevators.
						We request that you check-in 15 minutes prior to your scheduled appointment time to help expedite the check-in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Low MELD Clinic Visit" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Low MELD Transplant Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Low MELD Transplant Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>The Low MELD Transplant Clinic is located in Medical Specialties Clinic on the 3rd floor of the Medical Center near the Cascade elevators.
						We request that you check-in 15 minutes prior to your scheduled appointment time to help expedite the check-in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Social Work Evaluation" or  objRS1("Appointment") = "Social Work Follow-up" then
						If objRSSW("SocialWorker")="Stacey McCandlish" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-4599</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-4599</b>
							<%end If%>
							<ul>
						<li>Meet with liver transplant social worker, <b>Stacey McCandlish</b>. Stacey's office is room SE 4103, across from the Cascade Elevators on the 4th floor of the Medical Center.
						<br><b>You must bring all identified caregivers (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process therefore the appointment will be cancelled if your support person is not able to attend.</b></li>
						</ul>
						<%Elseif  objRSSW("SocialWorker")="Sara Houck" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-3870</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-3870</b>
							<%end If%>
							<ul>
						<li>Meet with liver transplant social worker, <b>Sara Houck</b>. Sara's office is room SE 4103, across from the Cascade Elevators on the 4th floor of the Medical Center.
						<br><b>You must bring all identified caregivers (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process therefore the appointment will be cancelled if your support person is not able to attend.</b></li>
						</ul>
						<%else%>
						<br><font color=red>ENTER SOCIAL WORKER IN WORKUP SCREEN</font>
						<%End If	%>


						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Nutritional Follow-up" or objRS1("Appointment") = "Nutritional Evaluation" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%end If%>

						<ul>
						<li>Meet with liver transplant dietician, Cathy Seifert. You will need to take the Pacific Elevators to the 7th floor of the Medical Center. You will then need to follow the signs to Nutrition Clinic, which is not far from the Pacific elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CXR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206)598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206)598-6200</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>


						<p>
						<%if objRS1("Appointment") = "CT of Head"  then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>


						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>

						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>


						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Abdominal CT" or objRS1("Appointment") = "Pelvis CT" or objRS1("Appointment") = "Abdomen/Chest/Pelvis CT" or objRS1("Appointment") = "CTA of Abdomen-4 phase" then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>

						<%if objRS("CrOver") then%>
						<li><b><u>Protocol for patients with Creatinine levels greater than 1.2</u></b>
						<br>1. <b>Hydration:</b> Active hydration is most helpful in mitigating contrast-induced nephrotoxicity. On the day of your exam appointment, please bring with you <b>two</b> 16oz. bottles of water. You will need to drink
						all of it 1-2 hours before the exam. This is in addition to your usual fluid intake.
						<br><br>2. <b>Medication:</b> Start taking the Mucomyst 600mg once orally <b><u>24 hours</u></b> prior to the exam appointment and again <b><u>12 hours</u></b> prior to your appointment. Following your exam you will need to take the third dose
						<b><u>12 hours</u></b> after your exam and the last dose <b><u>24 hours</u></b> after your exam, make sure you drink plenty of water.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>


						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI" or objRS1("Appointment") = "Cardiac MRI" or objRS1("Appointment") = "Pelvis MRI" then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>

						<%if objRS("CrOver") then%>
						<li><b><u>Protocol for patients with Creatinine levels greater than 1.2</u></b>
						<br>1. <b>Hydration:</b> Active hydration is most helpful in mitigating contrast-induced nephrotoxicity. On the day of your exam appointment, please bring with you <b>two</b> 16oz. bottles of water. You will need to drink
						all of it 1-2 hours before the exam. This is in addition to your usual fluid intake.
						<br><br>2. <b>Medication:</b> Start taking the Mucomyst 600mg once orally <b><u>24 hours</u></b> prior to the exam appointment and again <b><u>12 hours</u></b> prior to your appointment. Following your exam you will need to take the third dose
						<b><u>12 hours</u></b> after your exam and the last dose <b><u>24 hours</u></b> after your exam, make sure you drink plenty of water.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>


						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Chest CT (Roosevelt)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6868</b>
							<%end If%>

						<ul>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>

						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI (Roosevelt)" then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6868</b>
							<%end If%>

						<ul>

						<%if objRS("CrOver") then%>
						<li><b><u>Protocol for patients with Creatinine levels greater than 1.2</u></b>
						<br>1. <b>Hydration:</b> Active hydration is most helpful in mitigating contrast-induced nephrotoxicity. On the day of your exam appointment, please bring with you <b>two</b> 16oz. bottles of water. You will need to drink
						all of it 1-2 hours before the exam. This is in addition to your usual fluid intake.
						<br><br>2. <b>Medication:</b> Start taking the Mucomyst 600mg once orally <b><u>24 hours</u></b> prior to the exam appointment and again <b><u>12 hours</u></b> prior to your appointment. Following your exam you will need to take the third dose
						<b><u>12 hours</u></b> after your exam and the last dose <b><u>24 hours</u></b> after your exam, make sure you drink plenty of water.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>


						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal CT (Roosevelt)"  then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6868</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>

						<%if objRS("CrOver") then%>
						<li><b><u>Protocol for patients with Creatinine levels greater than 1.2</u></b>
						<br>1. <b>Hydration:</b> Active hydration is most helpful in mitigating contrast-induced nephrotoxicity. On the day of your exam appointment, please bring with you <b>two</b> 16oz. bottles of water. You will need to drink
						all of it 1-2 hours before the exam. This is in addition to your usual fluid intake.
						<br><br>2. <b>Medication:</b> Start taking the Mucomyst 600mg once orally <b><u>24 hours</u></b> prior to the exam appointment and again <b><u>12 hours</u></b> prior to your appointment. Following your exam you will need to take the third dose
						<b><u>12 hours</u></b> after your exam and the last dose <b><u>24 hours</u></b> after your exam, make sure you drink plenty of water.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>


						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Brain MRI" then


							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>

						<%if objRS("CrOver") then%>
						<li><b><u>Protocol for patients with Creatinine levels greater than 1.2</u></b>
						<br>1. <b>Hydration:</b> Active hydration is most helpful in mitigating contrast-induced nephrotoxicity. On the day of your exam appointment, please bring with you <b>two</b> 16oz. bottles of water. You will need to drink
						all of it 1-2 hours before the exam. This is in addition to your usual fluid intake.
						<br><br>2. <b>Medication:</b> Start taking the Mucomyst 600mg once orally <b><u>24 hours</u></b> prior to the exam appointment and again <b><u>12 hours</u></b> prior to your appointment. Following your exam you will need to take the third dose
						<b><u>12 hours</u></b> after your exam and the last dose <b><u>24 hours</u></b> after your exam, make sure you drink plenty of water.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>


						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206)598-6211</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Transvaginal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transvaginal Ultrasound (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transvaginal Ultrasound (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Please drink 32oz. of water one hour prior to your ultrasound.</li>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Cardiac Stress Test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206)598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206)598-4240</b>
							<%end If%>

						<ul>
						<li><b>Do not eat for 6 hours prior</b> to your cardiac stress study, water is OK.
						<br><b>Do not eat or drink any caffeine or "decaffeinated products 24 hours before</b> the stress study. This includes, coffee, "decaffeinated" coffee, tea (even herbal), hot chocolate, colas, or other soft drinks (i.e. Mountain Dew), chocolate, or cocoa.
						<br>Do <b>not smoke</b> cigarettes or cigars for <b>at least 4 hours</b> before the study.
						<br>If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study. <b>A full instruction sheet is enclosed for the cardiac stress study. Please read these instructions carefully, and follow the dietary restrictions.</b></li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "ECHO (Bellevue)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Bellevue) (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Bellevue) (425)646-7777</b>
							<%end If%>

						<ul>
						<li>Check-in at the Bellevue Regional Heart Center, 1700 116th Ave. NE, Bellevue, WA 98004.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO (Alderwood)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Alderwood) (425)774-8251</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Alderwood) (425)774-8251</b>
							<%end If%>

						<ul>
						<li>Check-in at the Alderwood Regional Heart Center, 18631 Alderwood Mall Parkway, Suite 310, Lynnwood, WA 98037.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206)598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206)598-7000</b>
							<%end If%>

						<ul>
						<li>Check-in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "EKG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206)598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206)598-7000</b>
							<%end If%>

						<ul>
						<li>Check-in at the Regional Heart Center located on the 3rd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "EKG (Bellevue)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (Bellevue) (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (Bellevue) (425)646-7777</b>
							<%end If%>

						<ul>
						<li>Check-in at the Bellevue Regional Heart Center, 1700 116th Ave. NE, Bellevue, WA 98004.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "OR Procedure" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - OR Procedure</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - OR Procedure</b>
							<%end If%>

						<ul>
						<li>Check-in at UWMC Operating Room, on 3rd floor of the Medical Center across from the main entrance.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Iothalamate Clearance" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206)598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206)598-4240</b>
							<%end If%>

						<ul>
						<li>Please drink <b>20 ml of water per kilogram of body weight, or about 1-2 liters 90 minutes</b> before the scan.</li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about 4 hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Pre-Anesthesia" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre-Anesthesia Clinic Consult (206)598-5160</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre-Anesthesia Clinic Consult (206)598-5160</b>
							<%end If%>

						<ul>
						<li>Check in to the Pre-Anesthesia Clinic on the 3rd floor of the Surgery Pavilion. You will be meeting with one of the anesthesiologist to discuss important issues surrounding anesthesia use during your surgery.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal Vascular Study" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Vascular Study (206)598-4449</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Vascular Study (206)598-4449</b>
							<%end If%>

						<ul>
						<li>Please eat a light breakfast and skip lunch.</li>
						<li>Check in to the Dr. Stradness Jr. Vascular Laboratory on the 1st floor of the Surgery Pavilion. Please arrive 5 minutes before your scheduled appointment.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "AFP"  or objRS1("Appointment") = "EBV PCR" or objRS1("Appointment") = "HCV RNA" or objRS1("Appointment") = "HCV Geno Type" or objRS1("Appointment") = "Hemochromatosis" or objRS1("Appointment") = "HLA tissue typing for listing for kidney" or objRS1("Appointment") = "HIV 1&2"    then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Bone and Joint Consultation"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> 206-598-4288</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> 206-598-4288</b>
							<%end If%>

						<ul>
						<li>Check in at the Bone and Joint Surgery Center, on the 2nd floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>

						<p>
						<%if  objRS1("Appointment") = "Cardiac Consult" or objRS1("Appointment") = "Left Heart Cath" or objRS1("Appointment") = "Right Heart Cath" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check-in at the Cardiology Diagnostic Center, on 3rd floor of the Medical Center across from the main entrance.</li>
						</ul>
						<%end If%>
						<p>
						<%if   objRS1("Appointment") = "Colonoscopy" or objRS1("Appointment") = "EGD" or objRS1("Appointment") = "EUS" or objRS1("Appointment") = "ERCP"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check-in at the Digestive Disease Center, on 3rd floor of the University Medical Center in the Surgery Pavilion.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Neurology Consult"   then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> 206-598-7688</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> 206-598-7688</b>
							<%end If%>

						<ul>
						<li>Check-in at Neurology Clinic located on the 8th floor of the University of Washington Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Pain Consult"   then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> 206-598-4282</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> 206-598-4282</b>
							<%end If%>

						<ul>
						<li>Check in at the Center for Pain Relief in the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Psych Evaluation"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-7792</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-7792</b>
							<%end If%>

						<ul>
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators. Your will meet with Dr. Wayne Bentham.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "IDA Appoint"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Independent Living Donor Advocate Appointment (206)598-3873</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Independent Living Donor Advocate Appointment (206)598-3873</b>
							<%end If%>

						<ul>
						<li>Check into the Transplant Clinic which is located on the 3rd floor of the Medical Center. You will meet with our Independent Living Donor Advocate, Paige Kayihan. If possible, please bring the person who will be providing  care for you after surgery to this meeting.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "MRCP" or objRS1("Appointment") = "TIPPS" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Bone Scan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4240</b>
							<%end If%>

						<ul>
						<li>Check-in at Nuclear Medicine, located near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Nephrology Consult"  or objRS1("Appointment") = "MR Vaccine"  or  objRS1("Appointment") = "Pneumovax" or objRS1("Appointment") = "Tetanus Vaccine"  or objRS1("Appointment") = "Pulmonary Consult" or objRS1("Appointment") = "PPD" or objRS1("Appointment") = "Flu Vaccine" or objRS1("Appointment") = "Hep A Vaccine" or objRS1("Appointment") = "Hep B Vaccine"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Dexascan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dexa Scan (Bone Density Screening)</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dexa Scan (Bone Density Screening)</b>
							<%end If%>

						<ul>
						<li>Check in to Roosevelt Radiology, on the 2nd floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.
						<br><b><u>Note:</u><i> do not take any Calcium supplements 24 hours prior to the Dexa Scan.</i></b></li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Dobutamine Stress Test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dobutamine Stress Test (206)598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dobutamine Stress Test (206)598-7000</b>
							<%end If%>

						<ul>
						<li>Check-in at the Regional Heart Center located on the 3rd floor of the Medical Center, right off the main entrance by the information desk.</li>
						<li>You should refrain from eating and drinking 2 hours prior (no large meals for 4 hours prior to the study). Hold beta-blocker medications such as atenolol (Tenormin), metroprolol (Lopressor, Toprol), or carvedilol (Coreg)and calcium channel blockers such as verapamil (Calan, Isoptin, Covera, Verelan)
						or diltiazem (Cardizem, Cardia, Dilacor, Diltiazem, Taztia, Tiazec) for 24 hours prior to the procedure. Hold long acting nitroglycerin medications for 24 hours (Imdur or Isordil) prior unless otherwise instructed. Bring in any inhalers prescribed and medications that are held. If insulin requiring diabetic,
						take 1/2 morning insulin dose before coming in. No caffeine for 2 hours prior to the procedure.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Other"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("AppointmentOther")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("AppointmentOther")%></b>
							<%end If%>


						<%end If%>

						<%PreviousDate=objRS1("AppointDate")
						objRS1.MoveNext
						Loop%>


						<p>
						<br>If you have any questions or if you need to reschedule any of the above appointments, please do not hesitate to contact me, my direct number is <%=objRSPCC("Phone")%>.
						<br>
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>

						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Liver Transplant Program Coordinator
						<br>University of Washington Medical Center
						<br>Phone: <%=objRSPCC("Phone")%>
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)

					<%End If

					'Close and dereference database objects


						objRS1.Close
						Set objRS1 = Nothing

						objRSSW.Close
						Set objRSSW = Nothing

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing

			End If

	If Request.Form("btnSubmit")="Liver Donor Letter"  then
' *******************************************************************************************************
' * Step2: Display the letter for list of Tests
' *******************************************************************************************************



						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000
						objRS1.Fields.Append "AppointmentOther", adVarChar, 2000

        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50

        				objRS1.Fields.Append "PatientID", adInteger, 20


						'Open the recordset
						objRS1.Open


				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and  DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF


					If Request.Form("txtLetterSent"&objRS("ScheduleID"))=1 Then

						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))

								objRS1("Appointment") = objRS("TestName")
								objRS1("AppointmentOther") = objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If


				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing

				objRS1.Sort = "AppointDate , AppointTime "

				Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * from PatientDemographic where PatientID ="&objRS1("PatientID")&" ", Oconn, 1, 3

				Set objRSSW =  Server.CreateObject("ADODB.Recordset")
				objRSSW.Open "Select * from qNurseEmail where PatientID ="&objRS1("PatientID")&" and Organ='Liver' order by ReferralDate desc ", Oconn, 1, 3
								%>



				<%If Request.Form("btnSubmit")="Liver Donor Letter" then%>

						<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table33">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<br><br><%=FormatDateTime(Date,1)%>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,


					<p>
						<br>This letter is to confirm your appointments at the University of Washington Medical Center for living donor workup <b>and we require that you bring this letter each day of your appointments.</b>
						 All UW Medicine clinics and hospitals will be asking patients
						to provide <b>photo identification</b> at <i>each clinic visit</i> for identity.

						<br>

						<br>


						<%PreviousDate=objRS1("AppointDate")%>

						<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
						<br>
						<br>
						<%Do While Not objRS1.EOF %>
						<p>

						<%if objRS1("Appointment") = "LVWBP,LVWSR 1st ABO/RH" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Function Tests & 1st Blood Typing (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Function Tests & 1st Blood Typing (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "2nd ABO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 2nd Blood Typing (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 2nd Blood Typing (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Quantiferon Blood Test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Quantiferon Blood Test (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Quantiferon Blood Test (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "LVOPP" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (LVOPP) (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (LVOPP) (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hyper coag panel" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hypercoagulable Lab (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hypercoagulable Lab (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PSA" or objRS1("Appointment") = "b-HCG" or objRS1("Appointment") = "Alpha 1 Antitrypsin Quant Phenotype" or objRS1("Appointment") = "Hemochromatosis" or objRS1("Appointment") = "HLA tissue typing for listing for kidney" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Urine Toxicology" or objRS1("Appointment") = "Urine Cotinine" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Blood draw" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "24CrCL/Total Protein" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Drop Off 24-hour Urine Collection</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Drop Off 24-hour Urine Collection</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Laboratory to drop off your urine collection. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators.</li>
						<li>Do not take your cyclosporine or FK 506 (tacrolimus) dose until after the blood draw.</li>
						<li>Instructions are enclosed for 24-hour urine collection that you will need to complete at home. Please bring the finished collection with you to the UWMC lab. <b><i>You must bring your collection on the day you will have your blood drawn. The collection
						will not be accepted without a blood draw. Please do not use any lab orders you may have. Orders are sent from the Transplant Department for this visit.</i></b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hematology Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)288-1260</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)288-1260</b>
							<%end If%>

						<ul>
						<li>Go to Seattle Cancer Care Alliance (SCCA) located on 825 Eastlake Avenue E. for this appointment.
						</li> </ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "LVOPP/AFP" or objRS1("Appointment") = "LVOPP/FK" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (<%=objRS1("Appointment")%>) (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (<%=objRS1("Appointment")%>) (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Chest CT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6214</b>
							<%end If%>

						<ul>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>

						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PFTs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206)598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206)598-4265</b>
							<%end If%>

						<ul>
						<li>This test is performed in the Pulmonary Diagnostic Services lab. The lab is room EC 236, located on the 2nd floor of the Medical Center near the Emergency Room.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Picc Port" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Port Test</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Port Test</b>
							<%end If%>

						<ul>
						<li>This test is done at UWMC Pulmonary Medicine. Check into the Medical Specialties Center located on the 3rd floor near the Cascade elevators. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Picc Placement" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Placement</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Placement</b>
							<%end If%>

						<ul>
						<li>Please check-in at the special procedure dept, located on the 4th floor of the medical center. Take the pacific elevators to the 4th floor. </li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Infusion" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infusion (206)598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infusion (206)598-4670</b>
							<%end If%>

						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then check-in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ABGs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206)598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206)598-4265</b>
							<%end If%>

						<ul>
						<li>This blood is drawn in the Pulmonary Diagnostic Services lab. The lab is room EC 236, located on the 2nd floor of the Medical Center near the Emergency Room.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Urology Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4294</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4294</b>
							<%end If%>

						<ul>
						<li>Check into the Urology Clinic on the first floor of the Surgery Pavilion.</li>
						<li>Patient must bring medical records and X-rays with them to this visit.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "OB-GYN Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - OB-GYN Consult 206-598-5500</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - OB-GYN Consult 206-598-5500</b>
							<%end If%>

						<ul>
						<li>Check in at the Women's Clinic in the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
							<p>
						<%if objRS1("Appointment") = "ID Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infectious Disease Consult</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infectious Disease Consult</b>
							<%end If%>

						<ul>
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Cascade elevators.
						</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Tx Surgeon Talk" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Surgeon's Talk <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Surgeon's Talk <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>Check into the Liver Care Transplant Clinic which is located on the 3rd floor of the Medical Center near the Cascade elevators. You will be meeting with one of our transplant surgeons to discuss your future surgical needs.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Tx Surgeon Eval" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Surgeon Evaluation <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Surgeon Evaluation <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>Check into the Liver Care Transplant Clinic which is located in Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators. You will be meeting with one of our transplant surgeons to discuss your medical condition.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Pre-OLT Clinic" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre Liver Transplant Clinic <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre Liver Transplant Clinic <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>Take the Cascade elevators to the 8th floor, as you exit the elevator turn right and follow the signs to the Liver Transplant Clinic check-in desk.
						We request that you check-in 15 minutes prior to your scheduled appointment time to help expedite the check-in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						<%if objRSPCC("EmployLName")="Way" then%>
						<li>Enclosed is a Pharmacy & Medical update form we request you bring with you to your clinic appointment. Please do not mail it back to us.</li>
						<%end If%>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "General Hepatology Visit" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>The Hepatology Clinic is located in Medical Specialties Clinic on the 3rd floor of the Medical Center near the Cascade elevators.
						We request that you check-in 15 minutes prior to your scheduled appointment time to help expedite the check-in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Social Work Evaluation" or  objRS1("Appointment") = "Social Work Follow-up" then
						If objRSSW("SocialWorker")="Stacey McCandlish" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-4599</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-4599</b>
							<%end If%>
							<ul>
						<li>Meet with liver transplant social worker, <b>Stacey McCandlish</b>. Stacey's office is room SE 4103, across from the Cascade Elevators on the 4th floor of the Medical Center.
						<br><b>You must bring all identified caregivers (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process therefore the appointment will be cancelled if your support person is not able to attend.</b></li>
						</ul>
						<%Elseif  objRSSW("SocialWorker")="Sara Houck" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-3870</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-3870</b>
							<%end If%>
							<ul>
						<li>Meet with liver transplant social worker, <b>Sara Houck</b>. Sara's office is room SE 4103, across from the Cascade Elevators on the 4th floor of the Medical Center.
						<br><b>You must bring all identified caregivers (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process therefore the appointment will be cancelled if your support person is not able to attend.</b></li>
						</ul>
						<%else%>
						<br><font color=red>ENTER SOCIAL WORKER IN WORKUP SCREEN</font>
						<%End If	%>


						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Nutritional Follow-up" or objRS1("Appointment") = "Nutritional Evaluation" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%end If%>

						<ul>
						<li>Meet with liver transplant dietician, Cathy Seifert. You will need to take the Pacific Elevators to the 7th floor of the Medical Center. You will then need to follow the signs to Nutrition Clinic, which is not far from the Pacific elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CXR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206)598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206)598-6200</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>


						<p>
						<%if objRS1("Appointment") = "CT of Head"  then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>


						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>

						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>


						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Abdominal CT" or objRS1("Appointment") = "Pelvis CT" or objRS1("Appointment") = "Abdomen/Chest/Pelvis CT" or objRS1("Appointment") = "CTA of Abdomen-4 phase" then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>

						<%if objRS("CrOver") then%>
						<li><b><u>Protocol for patients with Creatinine levels greater than 1.2</u></b>
						<br>1. <b>Hydration:</b> Active hydration is most helpful in mitigating contrast-induced nephrotoxicity. On the day of your exam appointment, please bring with you <b>two</b> 16oz. bottles of water. You will need to drink
						all of it 1-2 hours before the exam. This is in addition to your usual fluid intake.
						<br><br>2. <b>Medication:</b> Start taking the Mucomyst 600mg once orally <b><u>24 hours</u></b> prior to the exam appointment and again <b><u>12 hours</u></b> prior to your appointment. Following your exam you will need to take the third dose
						<b><u>12 hours</u></b> after your exam and the last dose <b><u>24 hours</u></b> after your exam, make sure you drink plenty of water.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>


						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI" or objRS1("Appointment") = "Abdominal MRI with MR-CP" or objRS1("Appointment") = "Pelvis MRI" then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>

						<%if objRS("CrOver") then%>
						<li><b><u>Protocol for patients with Creatinine levels greater than 1.2</u></b>
						<br>1. <b>Hydration:</b> Active hydration is most helpful in mitigating contrast-induced nephrotoxicity. On the day of your exam appointment, please bring with you <b>two</b> 16oz. bottles of water. You will need to drink
						all of it 1-2 hours before the exam. This is in addition to your usual fluid intake.
						<br><br>2. <b>Medication:</b> Start taking the Mucomyst 600mg once orally <b><u>24 hours</u></b> prior to the exam appointment and again <b><u>12 hours</u></b> prior to your appointment. Following your exam you will need to take the third dose
						<b><u>12 hours</u></b> after your exam and the last dose <b><u>24 hours</u></b> after your exam, make sure you drink plenty of water.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>


						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Chest CT (Roosevelt)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6868</b>
							<%end If%>

						<ul>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>

						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI (Roosevelt)" then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6868</b>
							<%end If%>

						<ul>

						<%if objRS("CrOver") then%>
						<li><b><u>Protocol for patients with Creatinine levels greater than 1.2</u></b>
						<br>1. <b>Hydration:</b> Active hydration is most helpful in mitigating contrast-induced nephrotoxicity. On the day of your exam appointment, please bring with you <b>two</b> 16oz. bottles of water. You will need to drink
						all of it 1-2 hours before the exam. This is in addition to your usual fluid intake.
						<br><br>2. <b>Medication:</b> Start taking the Mucomyst 600mg once orally <b><u>24 hours</u></b> prior to the exam appointment and again <b><u>12 hours</u></b> prior to your appointment. Following your exam you will need to take the third dose
						<b><u>12 hours</u></b> after your exam and the last dose <b><u>24 hours</u></b> after your exam, make sure you drink plenty of water.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>


						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal CT (Roosevelt)"  then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6868</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>

						<%if objRS("CrOver") then%>
						<li><b><u>Protocol for patients with Creatinine levels greater than 1.2</u></b>
						<br>1. <b>Hydration:</b> Active hydration is most helpful in mitigating contrast-induced nephrotoxicity. On the day of your exam appointment, please bring with you <b>two</b> 16oz. bottles of water. You will need to drink
						all of it 1-2 hours before the exam. This is in addition to your usual fluid intake.
						<br><br>2. <b>Medication:</b> Start taking the Mucomyst 600mg once orally <b><u>24 hours</u></b> prior to the exam appointment and again <b><u>12 hours</u></b> prior to your appointment. Following your exam you will need to take the third dose
						<b><u>12 hours</u></b> after your exam and the last dose <b><u>24 hours</u></b> after your exam, make sure you drink plenty of water.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>


						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Brain MRI" then


							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>

						<%if objRS("CrOver") then%>
						<li><b><u>Protocol for patients with Creatinine levels greater than 1.2</u></b>
						<br>1. <b>Hydration:</b> Active hydration is most helpful in mitigating contrast-induced nephrotoxicity. On the day of your exam appointment, please bring with you <b>two</b> 16oz. bottles of water. You will need to drink
						all of it 1-2 hours before the exam. This is in addition to your usual fluid intake.
						<br><br>2. <b>Medication:</b> Start taking the Mucomyst 600mg once orally <b><u>24 hours</u></b> prior to the exam appointment and again <b><u>12 hours</u></b> prior to your appointment. Following your exam you will need to take the third dose
						<b><u>12 hours</u></b> after your exam and the last dose <b><u>24 hours</u></b> after your exam, make sure you drink plenty of water.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>


						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US" or objRS1("Appointment") = "Abdominal US with Flows"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206)598-6211</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Transvaginal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transvaginal Ultrasound (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transvaginal Ultrasound (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Please drink 32oz. of water one hour prior to your ultrasound.</li>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Cardiac Stress Test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206)598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206)598-4240</b>
							<%end If%>

						<ul>
						<li><b>Do not eat for 6 hours prior</b> to your cardiac stress study, water is OK.
						<br><b>Do not eat or drink any caffeine or "decaffeinated products 24 hours before</b> the stress study. This includes, coffee, "decaffeinated" coffee, tea (even herbal), hot chocolate, colas, or other soft drinks (i.e. Mountain Dew), chocolate, or cocoa.
						<br>Do <b>not smoke</b> cigarettes or cigars for <b>at least 4 hours</b> before the study.
						<br>If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study. <b>A full instruction sheet is enclosed for the cardiac stress study. Please read these instructions carefully, and follow the dietary restrictions.</b></li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "ECHO (Bellevue)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Bellevue) (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Bellevue) (425)646-7777</b>
							<%end If%>

						<ul>
						<li>Check-in at the Bellevue Regional Heart Center, 1700 116th Ave. NE, Bellevue, WA 98004.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO (Alderwood)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Alderwood) (425)774-8251</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Alderwood) (425)774-8251</b>
							<%end If%>

						<ul>
						<li>Check-in at the Alderwood Regional Heart Center, 18631 Alderwood Mall Parkway, Suite 310, Lynnwood, WA 98037.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206)598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206)598-7000</b>
							<%end If%>

						<ul>
						<li>Check-in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "EKG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206)598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206)598-7000</b>
							<%end If%>

						<ul>
						<li>Check-in at the Regional Heart Center located on the 3rd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "EKG (Bellevue)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (Bellevue) (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (Bellevue) (425)646-7777</b>
							<%end If%>

						<ul>
						<li>Check-in at the Bellevue Regional Heart Center, 1700 116th Ave. NE, Bellevue, WA 98004.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "OR Procedure" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - OR Procedure</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - OR Procedure</b>
							<%end If%>

						<ul>
						<li>Check-in at UWMC Operating Room, on 3rd floor of the Medical Center across from the main entrance.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Iothalamate Clearance" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206)598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206)598-4240</b>
							<%end If%>

						<ul>
						<li>Please drink <b>20 ml of water per kilogram of body weight, or about 1-2 liters 90 minutes</b> before the scan.</li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about 4 hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Pre-Anesthesia" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre-Anesthesia Clinic Consult (206)598-5160</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre-Anesthesia Clinic Consult (206)598-5160</b>
							<%end If%>

						<ul>
						<li>Check in to the Pre-Anesthesia Clinic on the 3rd floor of the Surgery Pavilion. You will be meeting with one of the anesthesiologist to discuss important issues surrounding anesthesia use during your surgery.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal Vascular Study" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Vascular Study (206)598-4449</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Vascular Study (206)598-4449</b>
							<%end If%>

						<ul>
						<li>Please eat a light breakfast and skip lunch.</li>
						<li>Check in to the Dr. Stradness Jr. Vascular Laboratory on the 1st floor of the Surgery Pavilion. Please arrive 5 minutes before your scheduled appointment.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "AFP"  or objRS1("Appointment") = "EBV PCR" or objRS1("Appointment") = "HCV RNA" or objRS1("Appointment") = "HCV Geno Type" or objRS1("Appointment") = "Hemochromatosis" or objRS1("Appointment") = "HLA tissue typing for listing for kidney" or objRS1("Appointment") = "HIV 1&2"    then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Bone and Joint Consultation"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> 206-598-4288</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> 206-598-4288</b>
							<%end If%>

						<ul>
						<li>Check in at the Bone and Joint Surgery Center, on the 2nd floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>

						<p>
						<%if  objRS1("Appointment") = "Cardiac Consult" or objRS1("Appointment") = "Left Heart Cath" or objRS1("Appointment") = "Right Heart Cath" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check-in at the Cardiology Diagnostic Center, on 3rd floor of the Medical Center across from the main entrance.</li>
						</ul>
						<%end If%>
						<p>
						<%if   objRS1("Appointment") = "Colonoscopy" or objRS1("Appointment") = "EGD" or objRS1("Appointment") = "EUS" or objRS1("Appointment") = "ERCP"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check-in at the Digestive Disease Center, on 3rd floor of the University Medical Center in the Surgery Pavilion.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Neurology Consult"   then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> 206-598-7688</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> 206-598-7688</b>
							<%end If%>

						<ul>
						<li>Check-in at Neurology Clinic located on the 8th floor of the University of Washington Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Pain Consult"   then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> 206-598-4282</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> 206-598-4282</b>
							<%end If%>

						<ul>
						<li>Check in at the Center for Pain Relief in the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Psych Evaluation"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-7792</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-7792</b>
							<%end If%>

						<ul>
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators. Your will meet with Dr. Wayne Bentham.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "IDA Appoint"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Independent Living Donor Advocate Appointment (206)598-3873</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Independent Living Donor Advocate Appointment (206)598-3873</b>
							<%end If%>

						<ul>
						<li>Check into the Transplant Clinic which is located on the 3rd floor of the Medical Center. You will meet with our Independent Living Donor Advocate, Paige Kayihan. If possible, please bring the person who will be providing  care for you after surgery to this meeting.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "MRCP" or objRS1("Appointment") = "TIPPS" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Bone Scan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4240</b>
							<%end If%>

						<ul>
						<li>Check-in at Nuclear Medicine, located near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Nephrology Consult"  or objRS1("Appointment") = "MR Vaccine"  or  objRS1("Appointment") = "Pneumovax" or objRS1("Appointment") = "Tetanus Vaccine"  or objRS1("Appointment") = "Pulmonary Consult" or objRS1("Appointment") = "PPD" or objRS1("Appointment") = "Flu Vaccine" or objRS1("Appointment") = "Hep A Vaccine" or objRS1("Appointment") = "Hep B Vaccine"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Dexascan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dexa Scan (Bone Density Screening)</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dexa Scan (Bone Density Screening)</b>
							<%end If%>

						<ul>
						<li>Check in to Roosevelt Radiology, on the 2nd floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.
						<br><b><u>Note:</u><i> do not take any Calcium supplements 24 hours prior to the Dexa Scan.</i></b></li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Dobutamine Stress Test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dobutamine Stress Test (206)598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dobutamine Stress Test (206)598-7000</b>
							<%end If%>

						<ul>
						<li>Check-in at the Regional Heart Center located on the 3rd floor of the Medical Center, right off the main entrance by the information desk.</li>
						<li>You should refrain from eating and drinking 2 hours prior (no large meals for 4 hours prior to the study). Hold beta-blocker medications such as atenolol (Tenormin), metroprolol (Lopressor, Toprol), or carvedilol (Coreg)and calcium channel blockers such as verapamil (Calan, Isoptin, Covera, Verelan)
						or diltiazem (Cardizem, Cardia, Dilacor, Diltiazem, Taztia, Tiazec) for 24 hours prior to the procedure. Hold long acting nitroglycerin medications for 24 hours (Imdur or Isordil) prior unless otherwise instructed. Bring in any inhalers prescribed and medications that are held. If insulin requiring diabetic,
						take 1/2 morning insulin dose before coming in. No caffeine for 2 hours prior to the procedure.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Other"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("AppointmentOther")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("AppointmentOther")%></b>
							<%end If%>


						<%end If%>

						<%PreviousDate=objRS1("AppointDate")
						objRS1.MoveNext
						Loop%>


						<p>
						<br>If you have any questions or if you need to reschedule any of the above appointments, please do not hesitate to contact me, my direct number is <%=objRSPCC("Phone")%>.
						<br>
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>

						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Liver Donor Program Coordinator
						<br>University of Washington Medical Center
						<br>Phone: <%=objRSPCC("Phone")%>
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)

					<%End If

					'Close and dereference database objects


						objRS1.Close
						Set objRS1 = Nothing

						objRSSW.Close
						Set objRSSW = Nothing

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing

			End If



	If Request.Form("btnSubmit")="Create Pre-Tx Letter"  then
' *******************************************************************************************************
' * Step2: Display the letter for list of Tests
' *******************************************************************************************************



						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000
						objRS1.Fields.Append "AppointmentOther", adVarChar, 2000

        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50

        				objRS1.Fields.Append "PatientID", adInteger, 20


						'Open the recordset
						objRS1.Open


				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF


					If Request.Form("txtLetterSent"&objRS("ScheduleID"))=1 Then

						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))

								objRS1("Appointment") = objRS("TestName")
								objRS1("AppointmentOther") = objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If


				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing

				objRS1.Sort = "AppointDate , AppointTime "

				Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * from PatientDemographic where PatientID ="&objRS1("PatientID")&" ", Oconn, 1, 3

				Set objRSSW =  Server.CreateObject("ADODB.Recordset")
				objRSSW.Open "Select * from qNurseEmail where PatientID ="&objRS1("PatientID")&" and Organ<>'Liver' and Organ<>'Intestine' order by ReferralDate desc ", Oconn, 1, 3
								%>


						<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table12">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<br><br><%=FormatDateTime(Date,1)%>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,


					<p>
						<br>This letter is to confirm your appointments at the University of Washington Medical Center for pre-transplant follow-up. <b>Please note the important dietary instructions</b>.
						 All UW Medicine clinics and hospitals will be asking patients
						to provide <b>photo identification and insurance information</b> at <i>each clinic visit</i> for identity.

						<br>
						<br><b><i>Important financial information:</i> In order to insure proper billing, you will need to notify us if there has been any change in your insurance benefits. If your insurance benefits have changed <u>or</u> if you need
						a referral from your primary physician to see a specialist, it is your responsibility to request the referral and provide us with any/all the updated information. **Remember <u>if</u> your insurance requires a referral they <u>do</u> have expiration dates and will need to be renewed.
						For insurance questions please contact Pia Dizon, Patient Financial Revenue Manager at 206-598-3681.</b>
						<br>
						<br>


						<%PreviousDate=objRS1("AppointDate")%>

						<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
						<br>
						<br>
						<%Do While Not objRS1.EOF %>
						<p>



						<%if objRS1("Appointment") = "3hr glucose tolerance testBeta HCG" or objRS1("Appointment") = "PSA (Total and Free)" or objRS1("Appointment") = "Initial Crossmatch and HLA Testing" or objRS1("Appointment") = "HLA Testing" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PreK Labs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre Kidney Transplant Labs (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre Kidney Transplant Labs (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hyper Coag work-up" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hypercoag Lab (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hypercoag Lab (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "GFR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - GFR - labs Mag 3 (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - GFR - labs Mag 3 (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PreKP Labs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre Kidney/Pancreas Transplant Labs (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre Kidney/Pancreas Transplant Labs (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>

						<p>
						<%if  objRS1("Appointment") = "Cardiac Consult" or objRS1("Appointment") = "Cardiac Cath" or objRS1("Appointment") = "Coronary Angio" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check-in at the Cardiology Diagnostic Center, on 3rd floor of the Medical Center across from the main entrance.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "ECHO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206)598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206)598-7000</b>
							<%end If%>

						<ul>
						<li>Check-in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk. It should take about 80 minutes to run the test.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Duplex Carotid Arterial" or  objRS1("Appointment") = "Duplex Iliac, Low Ext Artery" or  objRS1("Appointment") = "Duplex Carotid Iliac, Low Ext Artery" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4449</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4449</b>
							<%end If%>

						<ul>
						<li>Please eat a light breakfast and skip lunch.</li>
						<li>Check in to the Dr. Stradness Jr. Vascular Laboratory on the 1st floor of the Surgery Pavilion. Please arrive 5 minutes before your scheduled appointment.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CTA" or objRS1("Appointment") = "CT" or objRS1("Appointment") = "MRI"  or objRS1("Appointment") = "CTAbdomen" then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>

						<%if objRS("CrOver") then%>
						<li><b><u>Protocol for patients with Creatinine levels greater than 1.2</u></b>
						<br>1. <b>Hydration:</b> Active hydration is most helpful in mitigating contrast-induced nephrotoxicity. On the day of your exam appointment, please bring with you <b>two</b> 16oz. bottles of water. You will need to drink
						all of it 1-2 hours before the exam. This is in addition to your usual fluid intake.
						<br><br>2. <b>Medication:</b> Start taking the Mucomyst 600mg once orally <b><u>24 hours</u></b> prior to the exam appointment and again <b><u>12 hours</u></b> prior to your appointment. Following your exam you will need to take the third dose
						<b><u>12 hours</u></b> after your exam and the last dose <b><u>24 hours</u></b> after your exam, make sure you drink plenty of water.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>


						<%end If%>


						<p>
						<%if objRS1("Appointment") = "PFT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206)598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206)598-4265</b>
							<%end If%>

						<ul>
						<li>This test is performed in the Pulmonary Diagnostic Services lab. The lab is room EC 236, located on the 2nd floor of the Medical Center near the Emergency Room.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ABGs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206)598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206)598-4265</b>
							<%end If%>

						<ul>
						<li>This blood is drawn in the Pulmonary Diagnostic Services lab. The lab is room EC 236, located on the 2nd floor of the Medical Center near the Emergency Room.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "ABO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Typing (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Typing (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Tx Surgeon Talk" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Surgeon's Talk <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Surgeon's Talk <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>Check into the Kidney Care Transplant Clinic which is located on the 3rd floor of the Medical Center near the Cascade elevators. You will be meeting with one of our transplant surgeons to discuss your future surgical needs.
						<br><b>You must bring your primary support person (spouse/partner/friend and/or other family members) to this appointment.</b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "24CrCL/Total Protein" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Drop Off 24-hour Urine Collection</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Drop Off 24-hour Urine Collection</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Laboratory to drop off your urine collection. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators.</li>
						<li>Do not take your cyclosporine or FK 506 (tacrolimus) dose until after the blood draw.</li>
						<li>Instructions are enclosed for 24-hour urine collection that you will need to complete at home. Please bring the finished collection with you to the UWMC lab. <b><i>You must bring your collection on the day you will have your blood drawn. The collection
						will not be accepted without a blood drawn. Please do not use any lab orders you may have. Orders are sent from the Transplant Department for this visit.</i></b></li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Vaccinations"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Vaccinations: <%=objRS1("AppointmentOther")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Vaccinations: <%=objRS1("AppointmentOther")%></b>
							<%end If%>

						<ul>
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators. Please bring a record of your previous vaccinations with you.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "PPD skin test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators. Please have the results of this test checked 48 hours later.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Heptovax" or objRS1("Appointment") = "Tetanus" or objRS1("Appointment") = "Pneumovax" or objRS1("Appointment") = "Influenza" or objRS1("Appointment") = "HPV" or objRS1("Appointment") = "Hep A" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators. Please bring a record of your previous vaccinations with you.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Tx Surgeon Eval" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Surgeon Evaluation <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Surgeon Evaluation <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>Check into the Kidney Care Transplant Clinic which is located in Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators. You will be meeting with one of our transplant surgeons to discuss your medical condition.
						<br><b>We encourage you to bring your primary support person (spouse/partner/friend and/or other family members) to this appointment.</b></li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Nephrology Visit" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Care Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Care Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>The Kidney Care Clinic is located in Medical Specialties Clinic on the 3rd floor of the Medical Center near the Cascade elevators.
						We request that you check-in 15 minutes prior to your scheduled appointment time to help expedite the check-in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "EKG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206)598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206)598-7000</b>
							<%end If%>

						<ul>
						<li>Check-in at the Regional Heart Center, on 3rd floor of the Medical Center across from the main entrance.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Social Work" then

							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-4676</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-4676</b>
							<%end If%>
							<ul>
						<li>Meet with kidney transplant social worker, <b>Jeff Harder</b>.
							<br><b>You must bring all identified caregivers (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process therefore the appointment will be cancelled if your support person is not able to attend.</b></li>
						</ul>

						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Dexascan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dexa Scan (Bone Density Screening)</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dexa Scan (Bone Density Screening)</b>
							<%end If%>

						<ul>
						<li>Check in to Roosevelt Radiology, on the 2nd floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.
						<br><b><u>Note:</u><i> do not take any Calcium supplements 24 hours prior to the Dexa Scan.</i></b></li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Diabetic Care Center Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Diabetic Care Center Consult</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Diabetic Care Center Consult</b>
							<%end If%>

						<ul>
						<li>Check in at the Diabetes Center, on the 2nd floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Dietary"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%end If%>

						<ul>
						<li>Meet with kidney transplant dietician, Cathy Seifert. You will need to take the Pacific Elevators to the 7th floor of the Medical Center. You will then need to follow the signs to Nutrition Clinic, which is not far from the Pacific elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ID Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infectious Disease Consult</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infectious Disease Consult</b>
							<%end If%>

						<ul>
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Cascade elevators.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CXR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206)598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206)598-6200</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CTChest" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6214</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>

						<p>


						<%if objRS1("Appointment") = "US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center. It should take about 45 minutes to run the test. Please do not eat or drink prior to this test. You are free to eat after the test.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Mammogram" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Mammogram (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Mammogram (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Oncology Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)288-1260</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)288-1260</b>
							<%end If%>

						<ul>
						<li>Go to Seattle Cancer Care Alliance (SCCA) located on 825 Eastlake Avenue E. for this appointment.
						</li> </ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Cardiac Stress" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206)598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206)598-4240</b>
							<%end If%>

						<ul>
						<li>Have <b><u>water only</u></b> for 6 hours before the cardiac stress study. Have <b><u>no caffeine</u></b> for 24 hours before the stress study.
						If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study. <b>A full instruction sheet is enclosed for the cardiac stress study. Please read these instructions carefully, and follow the dietary restrictions.</b></li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about three and a half hours.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Iothalamate" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206)598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206)598-4240</b>
							<%end If%>

						<ul>
						<li>Please drink <b>20 ml of water per kilogram of body weight, or about 1-2 liters 90 minutes</b> before the scan.</li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about 4 hours.</li>
						</ul>
						<%end If%>
						<p>


						<%if objRS1("Appointment") = "CMV Immune Status"  or objRS1("Appointment") = "HSV 1&2" or objRS1("Appointment") = "EBV Immune Status" or objRS1("Appointment") = "HIV 1&2 EIA" or objRS1("Appointment") = "HIC PCR" or objRS1("Appointment") = "VZV Immune Status"  or objRS1("Appointment") = "Hepatitis A,B,C Panel" or objRS1("Appointment") = "HBV PCR (if core or antigen +)" or objRS1("Appointment") = "HCV RNA (if HCV+)" or objRS1("Appointment") = "" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>

						<p>
						<%if   objRS1("Appointment") = "Colon" or objRS1("Appointment") = "EGD" or objRS1("Appointment") = "EUS"  or objRS1("Appointment") = "GI" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check-in at the Digestive Disease Center, on 3rd floor of the University Medical Center in the Surgery Pavilion.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Neurology Consult"   then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> 206-598-7688</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> 206-598-7688</b>
							<%end If%>

						<ul>
						<li>Check-in at Neurology Clinic located on the 8th floor of the University of Washington Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Ophthalmology"   then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Ophthalmology 206-744-2020</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Ophthalmology 206-744-2020</b>
							<%end If%>

						<ul>
						<li>Check-in at Eye Center located left of the main entrance on the 3rd floor of the University of Washington Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Pap smear"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pap smear 206-598-5500</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pap smear 206-598-5500</b>
							<%end If%>

						<ul>
						<li>Check in at the Women's Clinic in the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Psych"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-7792</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-7792</b>
							<%end If%>

						<ul>
						<li>Check in at the Outpatient Psychiatry Clinic in the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Stool Guiac x3"  or objRS1("Appointment") = "Cystoscopy with bilateral retrograde"  or objRS1("Appointment") = "Urodynamics"  or objRS1("Appointment") = "BVI&Uroflow"  or objRS1("Appointment") = "VCUG" or objRS1("Appointment") = "Urology Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4294</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4294</b>
							<%end If%>

						<ul>
						<li>Check into the Urology Clinic on the first floor of the Surgery Pavilion.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Renal Consult"    or objRS1("Appointment") = "Hepatology Consult" or objRS1("Appointment") = "Pulm Consult"   then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators.</li>
						</ul>
						<%end If%>

						<p>
						<%if  objRS1("Appointment") = "Other"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("AppointmentOther")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("AppointmentOther")%></b>
							<%end If%>


						<%end If%>

						<%PreviousDate=objRS1("AppointDate")
						objRS1.MoveNext
						Loop%>


						<p>
						<br>If you have any questions or if you need to reschedule any of the above appointments, please do not hesitate to contact me, my direct number is <%=objRSPCC("Phone")%>.
						<br>
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>

						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Kidney Transplant Program Coordinator
						<br>University of Washington Medical Center
						<br>Phone: <%=objRSPCC("Phone")%>
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)

					<%'Close and dereference database objects


						objRS1.Close
						Set objRS1 = Nothing

						objRSSW.Close
						Set objRSSW = Nothing

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing

			End If



			If Request.Form("btnSubmit")="Create Biopsy Letter"  then
' *******************************************************************************************************
' * Step2: Display the letter for list of Tests
' *******************************************************************************************************



						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000
						objRS1.Fields.Append "AppointmentOther", adVarChar, 2000

        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50

        				objRS1.Fields.Append "PatientID", adInteger, 20


						'Open the recordset
						objRS1.Open


				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF


					If Request.Form("txtLetterSent"&objRS("ScheduleID"))=1 Then

						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))

								objRS1("Appointment") = objRS("TestName")
								objRS1("AppointmentOther") = objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If


				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing

				objRS1.Sort = "AppointDate , AppointTime "

				Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * from PatientDemographic where PatientID ="&objRS1("PatientID")&" ", Oconn, 1, 3

				Set objRSSW =  Server.CreateObject("ADODB.Recordset")
				objRSSW.Open "Select * from qNurseEmail where PatientID ="&objRS1("PatientID")&" and Organ<>'Liver' and Organ<>'Intestine' order by ReferralDate desc ", Oconn, 1, 3
								%>


						<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table29">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<br><br><%=FormatDateTime(Date,1)%>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,


					<p>
						<br>This letter is to confirm your appointments at the University of Washington Medical Center for post-transplant follow-up. <b>Please note the important dietary instructions</b>.
						 All UW Medicine clinics and hospitals will be asking patients
						to provide <b>photo identification and insurance information</b> at <i>each clinic visit</i> for identity.


						<br>


						<%PreviousDate=objRS1("AppointDate")%>

						<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
						<br>
						<br>
						<%Do While Not objRS1.EOF %>
						<p>



						<%if objRS1("Appointment") = "3hr glucose tolerance testBeta HCG" or objRS1("Appointment") = "PSA (Total and Free)" or objRS1("Appointment") = "Initial Crossmatch and HLA Testing" or objRS1("Appointment") = "HLA Testing" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PreK Labs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre Kidney Transplant Labs (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre Kidney Transplant Labs (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Surgeon Eval" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Surgeon Evaluation <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Surgeon Evaluation <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>Check into the Kidney Care Transplant Clinic which is located in Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators. You will be meeting with one of our transplant surgeons to discuss your medical condition.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Admitting" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Admitting (206)598-4310</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Admitting (206)598-4310</b>
							<%end If%>

						<ul>

						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk, you will be given an identification wrist band. After checking in please go to your appointments.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hyper Coag work-up" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hypercoag Lab (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hypercoag Lab (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Nutritional consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%end If%>

						<ul>
						<li>Meet with kidney transplant dietician. You will need to take the Pacific Elevators to the 7th floor of the Medical Center. You will then need to follow the signs to Nutrition Clinic, which is not far from the Pacific elevators.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "GFR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - GFR - labs Mag 3 (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - GFR - labs Mag 3 (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Blood draw" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PFTs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206)598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206)598-4265</b>
							<%end If%>

						<ul>
						<li>This test is performed in the Pulmonary Diagnostic Services lab. The lab is room EC 236, located on the 2nd floor of the Medical Center near the Emergency Room.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Picc Port" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Port Test</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Port Test</b>
							<%end If%>

						<ul>
						<li>This test is done at UWMC Pulmonary Medicine. Check into the Medical Specialties Center located on the 3rd floor near the Cascade elevators. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "EKG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206)598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206)598-7000</b>
							<%end If%>

						<ul>
						<li>Check-in at the Regional Heart Center located on the 3rd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Picc Placement" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Placement</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Placement</b>
							<%end If%>

						<ul>
						<li>Please check-in at the special procedure dept, located on the 4th floor of the medical center. Take the pacific elevators to the 4th floor. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hydration" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hydration (206)598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hydration (206)598-4670</b>
							<%end If%>

						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then check-in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators to begin hydration. You will be transported to Radiology for your procedure and then back to Special Procedures Unit for completion of your hydration.</li>
						<li>Anticipate to be at the hospital for <%=objRS1("AppointmentOther") %>.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PreKP Labs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre Kidney/Pancreas Transplant Labs (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre Kidney/Pancreas Transplant Labs (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Renal Tx biopsy"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Transplant Biopsy (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Transplant Biopsy (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Please check into Radiology on the 2nd floor for the biopsy. Following the biopsy, you will be taken to 4 South (Special Procedures Unit) for 2-4 hours of observation and recovery. </li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Cardiac Consult" or objRS1("Appointment") = "Cardiac Cath" or objRS1("Appointment") = "Coronary Angio" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check-in at the Cardiology Diagnostic Center, on 3rd floor of the Medical Center across from the main entrance.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "ECHO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206)598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206)598-7000</b>
							<%end If%>

						<ul>
						<li>Check-in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk. It should take about 80 minutes to run the test.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Duplex Carotid Arterial" or  objRS1("Appointment") = "Duplex Iliac, Low Ext Artery" or  objRS1("Appointment") = "Duplex Carotid Iliac, Low Ext Artery" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4449</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4449</b>
							<%end If%>

						<ul>
						<li>Please eat a light breakfast and skip lunch.</li>
						<li>Check in to the Dr. Stradness Jr. Vascular Laboratory on the 1st floor of the Surgery Pavilion. Please arrive 5 minutes before your scheduled appointment.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal CT" then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>


						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>


						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI" then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>


						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>


						<%end If%>


						<p>
						<%if objRS1("Appointment") = "CTA" or objRS1("Appointment") = "CT" or objRS1("Appointment") = "MRI"  or objRS1("Appointment") = "CTAbdomen" then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>


						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>


						<%end If%>


						<p>
						<%if objRS1("Appointment") = "PFT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206)598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206)598-4265</b>
							<%end If%>

						<ul>
						<li>This test is performed in the Pulmonary Diagnostic Services lab. The lab is room EC 236, located on the 2nd floor of the Medical Center near the Emergency Room.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ABGs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206)598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206)598-4265</b>
							<%end If%>

						<ul>
						<li>This blood is drawn in the Pulmonary Diagnostic Services lab. The lab is room EC 236, located on the 2nd floor of the Medical Center near the Emergency Room.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Bx Labs"  or objRS1("Appointment") = "Bx Labs/CSA" or objRS1("Appointment") = "Bx Labs/FK" or objRS1("Appointment") = "Bx Labs/RAPA" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Tx Surgeon Talk" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Surgeon's Talk <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Surgeon's Talk <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>Check into the Kidney Care Transplant Clinic which is located on the 3rd floor of the Medical Center near the Cascade elevators. You will be meeting with one of our transplant surgeons to discuss your future surgical needs.
						 <br><b>You must bring your primary support person (spouse/partner/friend and/or other family members) to this appointment.</b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "24CrCL/Total Protein" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Drop Off 24-hour Urine Collection</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Drop Off 24-hour Urine Collection</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Laboratory to drop off your urine collection. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators.</li>
						<li>Do not take your cyclosporine or FK 506 (tacrolimus) dose until after the blood draw.</li>
						<li>Instructions are enclosed for 24-hour urine collection that you will need to complete at home. Please bring the finished collection with you to the UWMC lab. <b><i>You must bring your collection on the day you will have your blood drawn. The collection
						will not be accepted without a blood draw. Please do not use any lab orders you may have. Orders are sent from the Transplant Department for this visit.</i></b></li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Vaccinations"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Vaccinations: <%=objRS1("AppointmentOther")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Vaccinations: <%=objRS1("AppointmentOther")%></b>
							<%end If%>

						<ul>
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators. Please bring a record of your previous vaccinations with you.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "PPD skin test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators. Please have the results of this test checked 48 hours later.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Heptovax" or objRS1("Appointment") = "Tetanus" or objRS1("Appointment") = "Pneumovax" or objRS1("Appointment") = "Influenza" or objRS1("Appointment") = "HPV" or objRS1("Appointment") = "Hep A" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators. Please bring a record of your previous vaccinations with you.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Tx Surgeon Eval" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Surgeon Evaluation <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Surgeon Evaluation <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>Check into the Kidney Care Transplant Clinic which is located in Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators. You will be meeting with one of our transplant surgeons to discuss your medical condition.
						<br><b>We encourage you to bring your primary support person (spouse/partner/friend and/or other family members) to this appointment.</b></li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Nephrology Appoint" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Care Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Care Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>The Kidney Care Clinic is located in Medical Specialties Clinic on the 3rd floor of the Medical Center near the Cascade elevators.
						We request that you check-in 15 minutes prior to your scheduled appointment time to help expedite the check-in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "EKG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206)598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206)598-7000</b>
							<%end If%>

						<ul>
						<li>Check-in at the Regional Heart Center, on 3rd floor of the Medical Center across from the main entrance.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Social Work" then

							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-4676</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-4676</b>
							<%end If%>
							<ul>
						<li>Meet with kidney transplant social worker, <b>Jeff Harder</b>.
							<br><b>You must bring all identified caregivers (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process therefore the appointment will be cancelled if your support person is not able to attend.</b></li>
						</ul>

						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Dexascan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dexa Scan (Bone Density Screening)</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dexa Scan (Bone Density Screening)</b>
							<%end If%>

						<ul>
						<li>Check in to Roosevelt Radiology, on the 2nd floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.
						<br><b><u>Note:</u><i> do not take any Calcium supplements 24 hours prior to the Dexa Scan.</i></b></li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Diabetic Care Center Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Diabetic Care Center Consult</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Diabetic Care Center Consult</b>
							<%end If%>

						<ul>
						<li>Check in at the Diabetes Center, on the 2nd floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Dietary"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%end If%>

						<ul>
						<li>Meet with kidney transplant dietician, Cathy Seifert. You will need to take the Pacific Elevators to the 7th floor of the Medical Center. You will then need to follow the signs to Nutrition Clinic, which is not far from the Pacific elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ID Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infectious Disease Consult</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infectious Disease Consult</b>
							<%end If%>

						<ul>
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Cascade elevators.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CXR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206)598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206)598-6200</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CTChest" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6214</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>

						<p>


						<%if objRS1("Appointment") = "US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center. It should take about 45 minutes to run the test. Please do not eat or drink prior to this test. You are free to eat after the test.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Mammogram" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Mammogram (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Mammogram (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Oncology Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)288-1260</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)288-1260</b>
							<%end If%>

						<ul>
						<li>Go to Seattle Cancer Care Alliance (SCCA) located on 825 Eastlake Avenue E. for this appointment.
						</li> </ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Cardiac Stress" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206)598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206)598-4240</b>
							<%end If%>

						<ul>
						<li>Have <b><u>water only</u></b> for 6 hours before the cardiac stress study. Have <b><u>no caffeine</u></b> for 24 hours before the stress study.
						If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study. <b>A full instruction sheet is enclosed for the cardiac stress study. Please read these instructions carefully, and follow the dietary restrictions.</b></li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about three and a half hours.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Iothalamate" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206)598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206)598-4240</b>
							<%end If%>

						<ul>
						<li>Please drink <b>20 ml of water per kilogram of body weight, or about 1-2 liters 90 minutes</b> before the scan.</li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about 4 hours.</li>
						</ul>
						<%end If%>
						<p>


						<%if objRS1("Appointment") = "CMV Immune Status"  or objRS1("Appointment") = "HSV 1&2" or objRS1("Appointment") = "EBV Immune Status" or objRS1("Appointment") = "HIV 1&2 EIA" or objRS1("Appointment") = "HIC PCR" or objRS1("Appointment") = "VZV Immune Status"  or objRS1("Appointment") = "Hepatitis A,B,C Panel" or objRS1("Appointment") = "HBV PCR (if core or antigen +)" or objRS1("Appointment") = "HCV RNA (if HCV+)" or objRS1("Appointment") = "" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>

						<p>
						<%if   objRS1("Appointment") = "Colon" or objRS1("Appointment") = "EGD" or objRS1("Appointment") = "EUS"  or objRS1("Appointment") = "GI" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check-in at the Digestive Disease Center, on 3rd floor of the University Medical Center in the Surgery Pavilion.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Neurology Consult"   then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> 206-598-7688</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> 206-598-7688</b>
							<%end If%>

						<ul>
						<li>Check-in at Neurology Clinic located on the 8th floor of the University of Washington Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Ophthalmology"   then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Ophthalmology 206-744-2020</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Ophthalmology 206-744-2020</b>
							<%end If%>

						<ul>
						<li>Check-in at Eye Center located left of the main entrance on the 3rd floor of the University of Washington Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Pap smear"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pap smear 206-598-5500</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pap smear 206-598-5500</b>
							<%end If%>

						<ul>
						<li>Check in at the Women's Clinic in the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Psych"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-7792</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-7792</b>
							<%end If%>

						<ul>
						<li>Check in at the Outpatient Psychiatry Clinic in the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Stool Guiac x3"  or objRS1("Appointment") = "Cystoscopy with bilateral retrograde"  or objRS1("Appointment") = "Urodynamics"  or objRS1("Appointment") = "BVI&Uroflow"  or objRS1("Appointment") = "VCUG" or objRS1("Appointment") = "Urology Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4294</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4294</b>
							<%end If%>

						<ul>
						<li>Check into the Urology Clinic on the first floor of the Surgery Pavilion.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Renal Consult"    or objRS1("Appointment") = "Hepatology Consult" or objRS1("Appointment") = "Pulm Consult"   then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators.</li>
						</ul>
						<%end If%>

						<p>
						<%if  objRS1("Appointment") = "Other"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("AppointmentOther")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("AppointmentOther")%></b>
							<%end If%>


						<%end If%>

						<%PreviousDate=objRS1("AppointDate")
						objRS1.MoveNext
						Loop%>


						<p>
						<br>If you have any questions or if you need to reschedule any of the above appointments, please do not hesitate to contact me, my direct number is <%=objRSPCC("Phone")%>.
						<br>
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>

						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Kidney Transplant Program Coordinator
						<br>University of Washington Medical Center
						<br>Phone: <%=objRSPCC("Phone")%>
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)

					<%'Close and dereference database objects


						objRS1.Close
						Set objRS1 = Nothing

						objRSSW.Close
						Set objRSSW = Nothing

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing

			End If


			If Request.Form("btnSubmit")="UW Letter"  or Request.Form("btnSubmit")="Local Dexa"   or Request.Form("btnSubmit")="Local Dexa/CXR/24hrCr" or Request.Form("btnSubmit")="Local CXR/24hrCr" or Request.Form("btnSubmit")="Local CXR"  or Request.Form("btnSubmit")="Local 24hrCr" or Request.Form("btnSubmit")="Surgery Letter" or Request.Form("btnSubmit")="Inpatient Letter" then
' *******************************************************************************************************
' * Step2: Display the letter for list of Tests for Post Liver Tx
' *******************************************************************************************************

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000
						objRS1.Fields.Append "AppointmentOther", adVarChar, 2000

        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50

        				objRS1.Fields.Append "PatientID", adInteger, 20


						'Open the recordset
						objRS1.Open


				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF


					If Request.Form("txtLetterSent"&objRS("ScheduleID"))=1 Then

						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))
								objRS1("Appointment") = objRS("TestName")
        			      	 	objRS1("AppointmentOther") = objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
        			      	 	If Len(objRS("TimeScheduled"))>0 then
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
								Else
								objRS1("AppointTime") = "1900-01-01 00:00:00.000"
								end if
        						objRS1.Update
					End If


				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing

				objRS1.Sort = "AppointDate , AppointTime "

				Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * from PatientDemographic where PatientID ="&objRS1("PatientID")&" ", Oconn, 1, 3

				Set objRSSW =  Server.CreateObject("ADODB.Recordset")
				objRSSW.Open "Select * from qNurseEmail where PatientID ="&objRS1("PatientID")&" and Organ='Liver' order by ReferralDate desc ", Oconn, 1, 3

				Set objRS2 = Server.CreateObject("ADODB.Recordset")
				objRS2.Open "Select * from TestScheduling Where PatientID="&objRS1("PatientID")&" and (TestName='Tx Clinic Visit' or TestName='Tx Surgery Visit') Order by DateScheduled desc", Oconn, 1, 3
				%>
				<%If Request.Form("btnSubmit")="Surgery Letter" or Request.Form("btnSubmit")="Inpatient Letter" then%>


						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table10">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<%=FormatDateTime(Date,1)%>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,

					<p>
						<br>Please take time to review your plans for surgery at the University of Washington Medical Center.
						<br>
						<br><b>What is my surgery plan?</b>
						<br>
						<table>

						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table11">
						<tr><td width="30%"><b>Appointment</b></td>
							<td width="15%" ><b>Date</b></td>
							<td width="15%" ><b>Time</b></td>
							<td width="40%" ><b>Place</b></td>
						</tr>
						<%Do While Not objRS1.EOF %>
						<%if objRS1("Appointment") = "Tx Surgery Visit" then%>
						<tr><td >Visit with the surgeon</td>
							<td ><%=FormatDateTime(objRS1("AppointDate"),2)%></td>
							<td ><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
							<td >Transplant Services Clinic - 3rd floor</td>
						</tr>
						<%End if%>
						<%if objRS1("Appointment") = "Pre-Anesthesia" then%>
						<tr><td >Visit to prepare for anesthesia</td>
							<td ><%=FormatDateTime(objRS1("AppointDate"),2)%></td>
							<td ><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
							<td >Pre-Anesthesia Clinic - Surgery Pavilion</td>
						</tr>
						<%End if%>
						<%if objRS1("Appointment") = "Admitting Office" then%>
						<tr><td >Check into the hospital</td>
							<td ><%=FormatDateTime(objRS1("AppointDate"),2)%></td>
							<td ><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
							<td >Admitting Office - 3rd floor Main Lobby</td>
						</tr>
						<%End if%>
						<%if objRS1("Appointment") = "OR Procedure" then%>
						<tr><td >Surgery: <%=objRS1("AppointmentOther")%></td>
							<td ><%=FormatDateTime(objRS1("AppointDate"),2)%></td>
							<td>TBA</td>
							<td >UWMC Operating Room</td>
						</tr>
						<%End if%>
						<%if objRS1("Appointment") = "Post Surgery Visit" then%>
						<tr><td >Visit after surgery</td>
							<td ><%=FormatDateTime(objRS1("AppointDate"),2)%></td>
							<td ><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
							<td >Transplant Services Clinic - 3rd floor</td>
						</tr>
						<%End if
						objRS1.MoveNext
						Loop%>
						</table>
						<br><b>How long will I be in the hospital?</b>
						<%If Request.Form("Action") = "UpdateSurgery" Then%>
							<%If Len(Request.Form("txtSurgery"))>0 then response.Write"<br>"&Replace(Request.Form("txtSurgery"),vbCrLf,"<BR>")%>
						<%else%>
							<form action="LetterTestSchedulor.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form5">
							<input type="hidden" name="Action" value="UpdateSurgery" ID="Hidden16">
							<textarea rows=3 cols=100 name="txtSurgery" ID="Textarea7"></textarea>
							<br><input type=submit value="Print Preview" ID="Submit5" NAME="Submit5">
							<input type="hidden" name="btnSubmit" value="<%=Request.Form("btnSubmit")%>" ID="Hidden17">
							<%Set objRS3 = Server.CreateObject("ADODB.Recordset")	%>
							<%if Len(Request.Form("txtSchedulorID"))>0 then%>
								<input type="hidden" name="txtSchedulorID" value="<%=Request.Form("txtSchedulorID")%>" ID="Hidden18">
								<%
								strSQL3 = "Select * from max_adm.qHeartTestToSchedule where  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled IS NOT NULL and ScheduledBy="&Request.Form("txtSchedulorID")&" "
								Else
								strSQL3 = "Select * from max_adm.qHeartTestToSchedule where  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled IS NOT NULL and  (ScheduledBy<>1 or ScheduledBy Is Null) "
							End If
							'Open the recordset getting the patient details
							objRS3.Open strSQL3, Oconn, 1, 3
							Do While not objRS3.EOF
								If Request.Form("txtLetterSent"&objRS3("ScheduleID"))=1 Then %>
								<input type="hidden" name="txtLetterSent<%=objRS3("ScheduleID")%>" value=1 ID="Hidden19">
								<%End If%>
							<%objRS3.MoveNext
								Loop
							objRS3.Close
							Set objRS3 = Nothing	%>
							</form>

						<%end If%>
						<br>
						<br><b>Can I eat and drink?</b>
						<br>Unless you are told otherwise, <u>have nothing to eat or drink</u> after midnight before your surgery.

						<%If Request.Form("btnSubmit")="Surgery Letter" then%>
						<br>
						<br><b>When do I come in for surgery</b>
						<br>The Pre-Anesthesia Clinic staff will call you the day before your surgery to tell you when to come to the hospital and where to report. If you do not have a way to receive this information, please call the Pre-Anesthesia Clinic at 206-598-5160 <u>no earlier than 4:00PM the day before your surgery</u>.
						<%end if%>
						<br>
						<br><b>What do I need to arrange for after my hospitalization?</b>
						<br> - Cash, check, or charge card to pay for discharge medications.
						<br> - A ride home from the hospital
						<br> - Someone to help care for you at home
						<br> - Someone to help you with chores - grocery shopping, meals, pet care, and errands.
						<br> - Someone to help care for children or any other person you provide care for.
						<br>
						<br><b>Insurance questions?</b>
						<br>If you have questions about authorization, or if your medical insurance has recently changed, please contact the liver transplant patient care coordinator at 206-598-0017
						<br>
						<br><b>Any further questions or concerns?</b>
						<br>Please contact the patient care coordinator at 206-598-0017.
						<br><br>
							<br>Sincerely,

						<br>
						<br>
						<br>

						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Liver Transplant Patient Care Coordinator
						<br>University of Washington Medical Center
						<br>Phone: <%=objRSPCC("Phone")%>
						<br><u>jowill@u.washington.edu</u>

				<%Else%>

					<%If Request.Form("btnSubmit")="Local Dexa"   then%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<br>
						<br><b><u>TO BE GIVEN TO YOUR LOCAL PHYSICIAN:</u></b>
						<br>
						<br><%=FormatDateTime(Date,1)%>
						<br>
						<br>To Whom It May Concern:
						<br>
						<br>Your patient, <b><%=objRS("FirstName")&" "&objRS("MiddleName")&" "& objRS("LastName")%> D-O-B: <%=objRS("DOB")%> </b>is scheduled for an appointment in the
						Liver Transplant Clinic at the University of Washington Medical Center on <b><%if not objRS2.EOF then response.Write objRS2("DateScheduled")%></b>. To make this appointment as productive as possible, we would appreciate your assistance in obtaining the following
						test within one-two weeks of the patient's appointment.
						<br>- DEXASCAN (Bone Density Test), to rule out Osteopenia
                        <br />- Chest X-Ray (PA/LAT)

						<br>
						<br>Diagnosis Code: <%if len(objRSSW("PrimDx"))>0 then response.Write Right(objRSSW("PrimDx"), Len(objRSSW("PrimDx"))-6)%> <%if len(objRSSW("PrimDxSpecify"))>0 then response.Write " ("&objRSSW("PrimDxSpecify")&")"%>
						<br>Ordering Physician: Robert Carithers, MD, NPI: 1699850495
						<br>
						<br>Please fax the results to the Liver Transplant Clinic Coordinator:
						<br>
						<br><%=objRSSW("EmployFName")&" "& objRSSW("EmployLName")&", "&objRSSW("Prefixe")%>
						<br>Fax: <%=objRSSW("Fax")%>
						<br>Phone: <%=objRSSW("Phone")%>
						<br>
						<br>If you have any questions or concerns, please do not hesitate to contact me at 206-598-0017. thank you very much for your assistance.
						<br>
						<br>Sincerely,
						<br>
						<br>
						Joann Williams
						<br>Patient Care Coordinator
						<br>Liver Transplant Team
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)
						<p style="page-break-before: always">
					<%end If%>

					<%If Request.Form("btnSubmit")="Local CXR"  then%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table18">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<br>
						<br><b><u>TO BE GIVEN TO YOUR LOCAL PHYSICIAN:</u></b>
						<br>
						<br><%=FormatDateTime(Date,1)%>
						<br>
						<br>To Whom It May Concern:
						<br>
						<br>Your patient, <b><%=objRS("FirstName")&" "&objRS("MiddleName")&" "& objRS("LastName")%> D-O-B: <%=objRS("DOB")%> </b>is scheduled for an appointment in the
						Liver Transplant Clinic at the University of Washington Medical Center on <b><%if not objRS2.EOF then response.Write objRS2("DateScheduled")%></b>. To make this appointment as productive as possible, we would appreciate your assistance in obtaining the following
						test within one-two weeks of the patient's appointment.
						<br>- Chest X-Ray (PA/LAT)

						<br>
						<br>Diagnosis Code: <%if len(objRSSW("PrimDx"))>0 then response.Write Right(objRSSW("PrimDx"), Len(objRSSW("PrimDx"))-6)%> <%if len(objRSSW("PrimDxSpecify"))>0 then response.Write " ("&objRSSW("PrimDxSpecify")&")"%>
						<br>Ordering Physician: Robert Carithers, MD, NPI: 1699850495
						<br>
						<br>Please fax the results to the Liver Transplant Clinic Coordinator:
						<br>
						<br><%=objRSSW("EmployFName")&" "& objRSSW("EmployLName")&", "&objRSSW("Prefixe")%>
						<br>Fax: <%=objRSSW("Fax")%>
						<br>Phone: <%=objRSSW("Phone")%>
						<br>
						<br>If you have any questions or concerns, please do not hesitate to contact me at 206-598-0017. thank you very much for your assistance.
						<br>
						<br>Sincerely,
						<br>
						<br>
						Joann Williams
						<br>Patient Care Coordinator
						<br>Liver Transplant Team
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)
						<p style="page-break-before: always">
					<%end If%>


					<%If Request.Form("btnSubmit")="Local 24hrCr" then%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<br>
						<br><b><u>TO BE GIVEN TO YOUR LOCAL PHYSICIAN OR LABORATORY FOR LAB TESTS:</u></b>
						<br>
						<br><%=FormatDateTime(Date,1)%>
						<br>
						<br>To Whom It May Concern:
						<br>
						<br>Your patient, <b><%=objRS("FirstName")&" "&objRS("MiddleName")&" "& objRS("LastName")%> D-O-B: <%=objRS("DOB")%> </b>is scheduled for an appointment in the
						Liver Transplant Clinic at the University of Washington Medical Center on <b><%if not objRS2.EOF then response.Write objRS2("DateScheduled")%></b>. To make this appointment as productive as possible, we would appreciate your assistance in obtaining
						lab tests prior to this appointment. Please order the following lab tests within one-two weeks of the patient's appointment.
						<br>- Serum Creatinine
						<br />- Calcium
						<br />- 24-hour urine collection for creatinine clearance & total protein (instructions enclosed)

						<br>
						<br>Diagnosis Code: : <%if len(objRSSW("PrimDx"))>0 then response.Write Right(objRSSW("PrimDx"), Len(objRSSW("PrimDx"))-6)%> <%if len(objRSSW("PrimDxSpecify"))>0 then response.Write " ("&objRSSW("PrimDxSpecify")&")"%>
						<br>Ordering Physician: Robert Carithers, MD, NPI: 1699850495
						<br>
						<br>Please fax the results to the Liver Transplant Clinic Coordinator:
						<br>
						<br><%=objRSSW("EmployFName")&" "& objRSSW("EmployLName")&", "&objRSSW("Prefixe")%>
						<br>Fax: <%=objRSSW("Fax")%>
						<br>Phone: <%=objRSSW("Phone")%>
						<br>
						<br>If you have any questions or concerns, please do not hesitate to contact me at 206-598-0017. thank you very much for your assistance.
						<br>
						<br>Sincerely,
						<br>
						<br>
						Joann Williams
						<br>Patient Care Coordinator
						<br>Liver Transplant Team
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)
						<p style="page-break-before: always">

					<%end If%>

					<%If  Request.Form("btnSubmit")="Local Dexa/CXR/24hrCr" then%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table30">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<br>
						<br><b><u>TO BE GIVEN TO YOUR LOCAL PHYSICIAN:</u></b>
						<br>
						<br><%=FormatDateTime(Date,1)%>
						<br>
						<br>To Whom It May Concern:
						<br>
						<br>Your patient, <b><%=objRS("FirstName")&" "&objRS("MiddleName")&" "& objRS("LastName")%> D-O-B: <%=objRS("DOB")%> </b>is scheduled for an appointment in the
						Liver Transplant Clinic at the University of Washington Medical Center on <b><%if not objRS2.EOF then response.Write objRS2("DateScheduled")%></b>. To make this appointment as productive as possible, we would appreciate your assistance in obtaining the following
						test within one-two weeks of the patient's appointment.
						<br>- DEXASCAN (Bone Density Test), to rule out Osteopenia
						<br />- Chest X-Ray (PA/LAT)

						<br>
						<br>Diagnosis Code: <%if len(objRSSW("PrimDx"))>0 then response.Write Right(objRSSW("PrimDx"), Len(objRSSW("PrimDx"))-6)%> <%if len(objRSSW("PrimDxSpecify"))>0 then response.Write " ("&objRSSW("PrimDxSpecify")&")"%>
						<br>Ordering Physician: Robert Carithers, MD, NPI: 1699850495
						<br>
						<br>Please fax the results to the Liver Transplant Clinic Coordinator:
						<br>
						<br><%=objRSSW("EmployFName")&" "& objRSSW("EmployLName")&", "&objRSSW("Prefixe")%>
						<br>Fax: <%=objRSSW("Fax")%>
						<br>Phone: <%=objRSSW("Phone")%>
						<br>
						<br>If you have any questions or concerns, please do not hesitate to contact me at 206-598-0017. thank you very much for your assistance.
						<br>
						<br>Sincerely,
						<br>
						<br>
						Joann Williams
						<br>Patient Care Coordinator
						<br>Liver Transplant Team
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)
						<p style="page-break-before: always">
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table31">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<br>
						<br><b><u>TO BE GIVEN TO YOUR LOCAL PHYSICIAN OR LABORATORY FOR LAB TESTS:</u></b>
						<br>
						<br><%=FormatDateTime(Date,1)%>
						<br>
						<br>To Whom It May Concern:
						<br>
						<br>Your patient, <b><%=objRS("FirstName")&" "&objRS("MiddleName")&" "& objRS("LastName")%> D-O-B: <%=objRS("DOB")%> </b>is scheduled for an appointment in the
						Liver Transplant Clinic at the University of Washington Medical Center on <b><%if not objRS2.EOF then response.Write objRS2("DateScheduled")%></b>. To make this appointment as productive as possible, we would appreciate your assistance in obtaining
						lab tests prior to this appointment. Please order the following lab tests within one-two weeks of the patient's appointment.
						<br>- Serum Creatinine
						<br />- Calcium
						<br />- 24-hour urine collection for creatinine clearance & total protein (instructions enclosed)

						<br>
						<br>Diagnosis Code: : <%if len(objRSSW("PrimDx"))>0 then response.Write Right(objRSSW("PrimDx"), Len(objRSSW("PrimDx"))-6)%> <%if len(objRSSW("PrimDxSpecify"))>0 then response.Write " ("&objRSSW("PrimDxSpecify")&")"%>
						<br>Ordering Physician: Robert Carithers, MD, NPI: 1699850495
						<br>
						<br>Please fax the results to the Liver Transplant Clinic Coordinator:
						<br>
						<br><%=objRSSW("EmployFName")&" "& objRSSW("EmployLName")&", "&objRSSW("Prefixe")%>
						<br>Fax: <%=objRSSW("Fax")%>
						<br>Phone: <%=objRSSW("Phone")%>
						<br>
						<br>If you have any questions or concerns, please do not hesitate to contact me at 206-598-0017. thank you very much for your assistance.
						<br>
						<br>Sincerely,
						<br>
						<br>
						Joann Williams
						<br>Patient Care Coordinator
						<br>Liver Transplant Team
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)
						<p style="page-break-before: always">
					<%end If%>

					<%If Request.Form("btnSubmit")="Local CXR/24hrCr"  then%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<br>
						<br><b><u>TO BE GIVEN TO YOUR LOCAL PHYSICIAN:</u></b>
						<br>
						<br><%=FormatDateTime(Date,1)%>
						<br>
						<br>To Whom It May Concern:
						<br>
						<br>Your patient, <b><%=objRS("FirstName")&" "&objRS("MiddleName")&" "& objRS("LastName")%> D-O-B: <%=objRS("DOB")%> </b>is scheduled for an appointment in the
						Liver Transplant Clinic at the University of Washington Medical Center on <b><%if not objRS2.EOF then response.Write objRS2("DateScheduled")%></b>. To make this appointment as productive as possible, we would appreciate your assistance in obtaining the following
						test within one-two weeks of the patient's appointment.

						<br />- Chest X-Ray (PA/LAT)

						<br>
						<br>Diagnosis Code: <%if len(objRSSW("PrimDx"))>0 then response.Write Right(objRSSW("PrimDx"), Len(objRSSW("PrimDx"))-6)%> <%if len(objRSSW("PrimDxSpecify"))>0 then response.Write " ("&objRSSW("PrimDxSpecify")&")"%>
						<br>Ordering Physician: Robert Carithers, MD, NPI: 1699850495
						<br>
						<br>Please fax the results to the Liver Transplant Clinic Coordinator:
						<br>
						<br><%=objRSSW("EmployFName")&" "& objRSSW("EmployLName")&", "&objRSSW("Prefixe")%>
						<br>Fax: <%=objRSSW("Fax")%>
						<br>Phone: <%=objRSSW("Phone")%>
						<br>
						<br>If you have any questions or concerns, please do not hesitate to contact me at 206-598-0017. thank you very much for your assistance.
						<br>
						<br>Sincerely,
						<br>
						<br>
						Joann Williams
						<br>Patient Care Coordinator
						<br>Liver Transplant Team
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)
						<p style="page-break-before: always">
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table8">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<br>
						<br><b><u>TO BE GIVEN TO YOUR LOCAL PHYSICIAN OR LABORATORY FOR LAB TESTS:</u></b>
						<br>
						<br><%=FormatDateTime(Date,1)%>
						<br>
						<br>To Whom It May Concern:
						<br>
						<br>Your patient, <b><%=objRS("FirstName")&" "&objRS("MiddleName")&" "& objRS("LastName")%> D-O-B: <%=objRS("DOB")%> </b>is scheduled for an appointment in the
						Liver Transplant Clinic at the University of Washington Medical Center on <b><%if not objRS2.EOF then response.Write objRS2("DateScheduled")%></b>. To make this appointment as productive as possible, we would appreciate your assistance in obtaining
						lab tests prior to this appointment. Please order the following lab tests within one-two weeks of the patient's appointment.
						<br>- Serum Creatinine
						<br />- Calcium
						<br />- 24-hour urine collection for creatinine clearance & total protein (instructions enclosed)

						<br>
						<br>Diagnosis Code: : <%if len(objRSSW("PrimDx"))>0 then response.Write Right(objRSSW("PrimDx"), Len(objRSSW("PrimDx"))-6)%> <%if len(objRSSW("PrimDxSpecify"))>0 then response.Write " ("&objRSSW("PrimDxSpecify")&")"%>
						<br>Ordering Physician: Robert Carithers, MD, NPI: 1699850495
						<br>
						<br>Please fax the results to the Liver Transplant Clinic Coordinator:
						<br>
						<br><%=objRSSW("EmployFName")&" "& objRSSW("EmployLName")&", "&objRSSW("Prefixe")%>
						<br>Fax: <%=objRSSW("Fax")%>
						<br>Phone: <%=objRSSW("Phone")%>
						<br>
						<br>If you have any questions or concerns, please do not hesitate to contact me at 206-598-0017. thank you very much for your assistance.
						<br>
						<br>Sincerely,
						<br>
						<br>
						Joann Williams
						<br>Patient Care Coordinator
						<br>Liver Transplant Team
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)
						<p style="page-break-before: always">
					<%end If%>

					<%objRS2.Close
					Set objRS2 = Nothing	%>


						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<%=FormatDateTime(Date,1)%>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,

					<p>
						<br>This letter is to confirm your appointments at the University of Washington Medical Center for post-liver transplant follow-up. <b>Some dietary restrictions may be required and will be noted with the tests listed below</b>.
						<br>Note: All UW Medicine clinics and hospitals will be asking patients
						to provide <b>photo identification and insurance information</b> at <i>each clinic visit</i> for identity verification purposes.


						<%If Request.Form("btnSubmit")="Local Dexa"  then%>
						<br>
						<br>You will need to have a <b>Dexa Scan</b> (bone density screening) prior to your Transplant Clinic appointment. Please contact your primary care physician to schedule this test, and bring a copy
						of the result to your Transplant Clinic appointment <b>or have results faxed to us at (206) 598-5976</b>. An order for your physician is enclosed.
						<%end If%>

						<%If Request.Form("btnSubmit")="Local Dexa/CXR/24hrCr" then%>
						<br>
						<br>You will need to have a <b>Dexa Scan</b> (bone density screening) and <b>Chest X-Ray</b> prior to your Transplant Clinic appointment. Please contact your primary care physician to schedule this test, and bring a copy
						of the result to your Transplant Clinic appointment <b>or have results faxed to us at (206) 598-5976</b>. An order for your physician is enclosed.
						<%end If%>


						<%If Request.Form("btnSubmit")="Local CXR" or Request.Form("btnSubmit")="Local CXR/24hrCr" then%>
						<br>
						<br>You will need to have a <b>Chest X-Ray</b> prior to your Transplant Clinic appointment. Please contact your primary care physician to schedule this test, and bring a copy
						of the result to your Transplant Clinic appointment <b>or have results faxed to us at (206) 598-5976</b>. An order for your physician is enclosed.
						<%end If%>


						<%If Request.Form("btnSubmit")="Local 24hrCr" or Request.Form("btnSubmit")="Local Dexa/CXR/24hrCr" or Request.Form("btnSubmit")="Local CXR/24hrCr" then%>
						<br>
						<br>Instructions are enclosed for a 24-hour urine collection that you will need to complete at home. Please bring the finished collection to your local laboratory and have results faxed to us at (206) 598-5976. An order for your lab is enclosed.
						<%end If%>

						<br>

						<%Set objRS3 = Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select* from max_adm.qHeartTestToSchedule where (TestName ='Liver Bx-Perc' or TestName ='Liver Bx-Transjugular')     ", oConn, 1, 3
						Do While not objRS3.EOF

						if Request.Form("txtLetterSent"&objRS3("ScheduleID"))=1 then%>
						<br /><b><u>IMPORTANT:</u> Before going to your appointments here listed below, check-in at Admitting Department located on the 3rd floor (main floor) in the Medical Center to the right of the Information Desk.</b>
						<br />
						<%end If

						objRS3.MoveNext
				        Loop

				        objRS3.Close
				    	Set objRS3 = Nothing%>

				    	<br>

						<%Set objRS3 = Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select* from max_adm.qHeartTestToSchedule where (TestName ='Liver Bx-Transjugular')     ", oConn, 1, 3
						Do While not objRS3.EOF

						if Request.Form("txtLetterSent"&objRS3("ScheduleID"))=1 then%>
						<br /><b><u>IMPORTANT:</u> Please return to the front desk for your Transjugular Liver Biopsy Appointment after your Ultrasound and/or Chest X-ray.</b>
						<br />
						<%end If

						objRS3.MoveNext
				        Loop

				        objRS3.Close
				    	Set objRS3 = Nothing%>


						<%objRS1.MoveFirst
						PreviousDate=objRS1("AppointDate")%>

						<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
						<br>
						<br>
						<%Do While Not objRS1.EOF %>
						<p>

						<%if objRS1("Appointment") = "24CrCL/Total Protein" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Drop Off 24-hour Urine Collection</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Drop Off 24-hour Urine Collection</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Laboratory to drop off your urine collection. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators.</li>
						<li>Do not take your cyclosporine or FK 506 (tacrolimus) dose until after the blood draw.</li>
						<li>Instructions are enclosed for 24-hour urine collection that you will need to complete at home. Please bring the finished collection with you to the UWMC lab. <b><i>You must bring your collection on the day you will have your blood drawn. The collection
						will not be accepted without a blood draw. Please do not use any lab orders you may have. Orders are sent from the Transplant Department for this visit.</i></b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CMV by PCR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - CMV by PCR (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - CMV by PCR (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Quantiferon Blood Test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Quantiferon Blood Test (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Quantiferon Blood Test (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CMV Buffy coat" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - CMV Buffy coat (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - CMV Buffy coat (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Vascular Diagnostics" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Vascular Diagnostics (206)598-4449</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Vascular Diagnostics (206)598-4449</b>
							<%end If%>

						<ul>
						<li>Check in to the Dr. Stradness Jr. Vascular Laboratory on the 1st floor of the Surgery Pavilion. Please arrive 5 minutes before your scheduled appointment.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Urine Toxicology" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Tx Surgery Visit" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Services Clinic Appointment</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Services Clinic Appointment</b>
							<%end If%>

						<ul>
						<li>Check into the Liver Care Transplant Clinic which is located on the 3rd floor of the Medical Center near the Cascade elevators. You will be meeting with one of our transplant surgeons.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hepatology" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Clinic Appointment</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Clinic Appointment</b>
							<%end If%>

						<ul>
						<li>Check into the Hepatology Clinic which is located on the 3rd floor of the Medical Center near the Cascade elevators.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hepatology Visit/Med Spec" or objRS1("Appointment") = "Hepatology Visit/HepC" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>The Hepatology Clinic is located in Medical Specialties Clinic on the 3rd floor of the Medical Center near the Cascade elevators.
						We request that you check-in 15 minutes prior to your scheduled appointment time to help expedite the check-in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hepatology Visit/8SE" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li><b>Please note we have moved to 8SE; </b>take the Cascade elevators to the 8th floor, as you exit the elevator turn right and follow the signs to the Hepatology Clinic check-in desk.
						We request that you check-in 15 minutes prior to your scheduled appointment time to help expedite the check-in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Transplant Nephrology" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Nephrology Clinic Appointment</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Nephrology Clinic Appointment</b>
							<%end If%>

						<ul>
						<li>Check into the Nephrology Clinic which is located on the 3rd floor of the Medical Center near the Cascade elevators.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Post Surgery Visit" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Services Clinic Appointment</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Services Clinic Appointment</b>
							<%end If%>

						<ul>
						<li>Check into the Liver Care Transplant Clinic which is located on the 3rd floor of the Medical Center near the Cascade elevators. You will be meeting with one of our transplant surgeons.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Pre-Anesthesia" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre-Anesthesia Clinic Consult (206)598-5160</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre-Anesthesia Clinic Consult (206)598-5160</b>
							<%end If%>

						<ul>
						<li>Check in to the Pre-Anesthesia Clinic on the 3rd floor of the Surgery Pavilion. You will be meeting with one of the anesthesiologist to discuss important issues surrounding anesthesia use during your surgery.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Transvaginal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transvaginal Ultrasound (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transvaginal Ultrasound (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Please drink 32oz. of water one hour prior to your ultrasound.</li>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Consult</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Consult</b>
							<%end If%>

						<ul>
						<li>Check into the Renal Care Clinic which is located on the 3rd floor of the Medical Center near the Cascade elevators.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Nuclear Med Renal Scan" or objRS1("Appointment") = "MAG3 Renal Study" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - MAG3 Renal Study (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - MAG3 Renal Study (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "DMSA Renal Study" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - DMSA Renal Study (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - DMSA Renal Study (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "T-Tube Study in Flouro" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - T-Tube Study (in Flouroscopy) (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - T-Tube Study (in Flouroscopy) (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "T-Tube Study in IR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - T-Tube Study (in Interventional Radiology) (206)598-6209</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - T-Tube Study (in Interventional Radiology) (206)598-6209</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "IVC Venogram with pressure +/- Venoplasty" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - IVC Venogram with pressure measurement +/- Venoplasty (in Interventional Radiology) (206)598-6209</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - IVC Venogram with pressure measurement +/- Venoplasty (in Interventional Radiology) (206)598-6209</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "24Urea Nitrogen" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 24-hour Urea Nitrogen</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 24-hour Urea Nitrogen</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ID Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infectious Disease Consult</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infectious Disease Consult</b>
							<%end If%>

						<ul>
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Cascade elevators.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Rheumatology Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Rheumatology Consult</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Rheumatology Consult</b>
							<%end If%>

						<ul>
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Cascade elevators.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Derm Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dermatology Consult (206)598-4067</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dermatology Consult (206)598-4067</b>
							<%end If%>

						<ul>
						<li>Check in to Dermatology Clinic at UWMC-Roosevelt, on the 4th floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal CT/Hydration w/Mucomyst" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT/Hydration Protocol w/Mucomyst (206)598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT/Hydration Protocol w/Mucomyst (206)598-6200</b>
							<%end If%>

						<ul>
						<li>Hydration: on the day of your CT scan appointment, please bring with you two 16oz bottles of water. You will need to drink all of it 1-2 hours before the CT scan. This is in addition to your usual fluid intake.</li>
						<li>Medication: Mucomyst 600mg capsules take orally once 24 hours prior to CT scan appointment (2 capsules, one in the morning, one in the evening) and once again on the day of the appointment, approximately 1-2 hours prior to the appointment (2 capsules, one before the scan, one after the scan). Your nurse coordinator will call the medication in to the UW pharmacy. You should have a total of 4 capsules.</li>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Chest CT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6214</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Neurology Consult" or objRS1("Appointment") = "Neurology/Headache Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check-in at Neurology Clinic located on the 8th floor of the University of Washington Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PFTs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206)598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206)598-4265</b>
							<%end If%>

						<ul>
						<li>This test is performed in the Pulmonary Diagnostic Services lab. The lab is room EC 236, located on the 2nd floor of the Medical Center near the Emergency Room.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hematology Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)288-1260</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)288-1260</b>
							<%end If%>

						<ul>
						<li>Go to Seattle Cancer Care Alliance (SCCA) located on 825 Eastlake Avenue E. for this appointment.
						</li> </ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "SCCA Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - SCCA Consult</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - SCCA Consult</b>
							<%end If%>

						<ul>
						<li>Go to Seattle Cancer Care Alliance (SCCA) located on 825 Eastlake Avenue E. for this appointment.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Digestive Disease Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Digestive Disease Consult</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Digestive Disease Consult</b>
							<%end If%>

						<ul>
						<li>Check-in at the Digestive Disease Center, on 3rd floor of the University Medical Center in the Surgery Pavilion.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Tx LTFU Visit" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Services Clinic Appointment</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Services Clinic Appointment</b>
							<%end If%>

						<ul>
						<li>Check into the Liver Care Transplant Clinic which is located on the 3rd floor of the Medical Center near the Cascade elevators. You will be meeting with one of our hepatologist.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hernia Repair Evaluation" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hernia Repair Evaluation</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hernia Repair Evaluation</b>
							<%end If%>

						<ul>
						<li>Check into the Medical Specialties Clinic which is located on the 3rd floor of the Medical Center near the Cascade elevators. You will be meeting with one of our surgeon.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Tx Clinic Visit" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Services Clinic Appointment</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Services Clinic Appointment</b>
							<%end If%>

						<ul>
						<li>You will meet with the hepatologist and your transplant coordinator. The Transplant Clinic is located on the 3rd floor of the Medical Center. <b>Please bring current medication list to your clinic appointment.</b></li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Social Work Follow-up" then
						If objRSSW("SocialWorker")="Stacey McCandlish" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-4599</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-4599</b>
							<%end If%>
							<ul>
						<li>Meet with liver transplant social worker, <b>Stacey McCandlish</b>. Stacey's office is room SE 4103, across from the Cascade Elevators on the 4th floor of the Medical Center.
						<br><b>You must bring all identified caregivers (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process therefore the appointment will be cancelled if your support person is not able to attend.</b></li>
						</ul>
						<%Elseif  objRSSW("SocialWorker")="Sara Houck" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-3870</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-3870</b>
							<%end If%>
							<ul>
						<li>Meet with liver transplant social worker, <b>Sara Houck</b>. Sara's office is room SE 4103, across from the Cascade Elevators on the 4th floor of the Medical Center.
						<br><b>You must bring all identified caregivers (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process therefore the appointment will be cancelled if your support person is not able to attend.</b></li>
						</ul>
						<%else%>
						<br><font color=red>ENTER SOCIAL WORKER IN WORKUP SCREEN</font>
						<%End If	%>


						<%end If%>

						<p>
						<%if objRS1("Appointment") = "CXR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206)598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206)598-6200</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Pulmonary Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Chest CT Non-Contrast" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT Non-Contrast scan (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT Non-Contrast scan (206)598-6214</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI"  then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>

						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>

						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>


						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CT with Cavagram" or objRS1("Appointment") = "Abdominal CT"  then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>

						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>

						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>


						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Abdominal CT/Roosevelt"  then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT (206)598-6214</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>

						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>

						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in to Roosevelt Radiology, on the 2nd floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.
						</li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>


						<%end If%>

						<p>
						<%if objRS1("Appointment") = "MRCP" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206)598-6211</b>
							<%end If%>

						<ul>
						<%Set objRSUS =  Server.CreateObject("ADODB.Recordset")
						objRSUS.Open "Select* from max_adm.qHeartTestToSchedule where PatientID ="&objRS1("PatientID")&" and DateScheduled='"&objRS1("AppointDate")&"'  and  (TestName= 'Transjugular Bx with pressure gradients' or TestName= 'Liver Bx-Transjugular')  ", oConn, 1, 3

						If objRSUS.EOF then%>
						<li><b>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. </b>Clear liquids include water, tea, black coffee, juices, clear broth, and Jell-O.
						Continue taking any prescribed medications.</li>
						<%End If
							objRSUS.Close
							Set objRSUS = Nothing
						%>
						<li>Check-in or return to the front desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US guided Liver Bx" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound/US Guided Liver Biopsy (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound/US Guided Liver Biopsy (206)598-6211</b>
							<%end If%>

						<ul>
						<%Set objRSUS =  Server.CreateObject("ADODB.Recordset")
						objRSUS.Open "Select* from max_adm.qHeartTestToSchedule where PatientID ="&objRS1("PatientID")&" and DateScheduled='"&objRS1("AppointDate")&"'  and  (TestName= 'Transjugular Bx with pressure gradients' or TestName= 'Liver Bx-Transjugular')  ", oConn, 1, 3

						If objRSUS.EOF then%>
						<li><b>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. </b>Clear liquids include water, tea, black coffee, juices, clear broth, and Jell-O.
						Continue taking any prescribed medications.</li>
						<%End If
							objRSUS.Close
							Set objRSUS = Nothing
						%>
						<li>Check-in or return to the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US mark for paracentesis" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound/Mark for Paracentesis (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound/Mark for Paracentesis (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US guided paracentesis" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound/Guided Paracentesis <%=objRS1("AppointmentOther")%> (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound/Guided Paracentesis <%=objRS1("AppointmentOther")%> (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US mark for biopsy" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound mark for biopsy (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound mark for biopsy (206)598-6211</b>
							<%end If%>

						<ul>
						<%Set objRSUS =  Server.CreateObject("ADODB.Recordset")
						objRSUS.Open "Select* from max_adm.qHeartTestToSchedule where PatientID ="&objRS1("PatientID")&" and DateScheduled='"&objRS1("AppointDate")&"'  and  (TestName= 'Transjugular Bx with pressure gradients' or TestName= 'Liver Bx-Transjugular')  ", oConn, 1, 3

						If objRSUS.EOF then%>
						<li><b>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. </b>Clear liquids include water, tea, black coffee, juices, clear broth, and Jell-O.
						Continue taking any prescribed medications.</li>
						<%End If
							objRSUS.Close
							Set objRSUS = Nothing
						%>
						<li>Check-in or return to the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>

						<p>

						<%if objRS1("Appointment") = "Liver/Kidney US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver/Kidney Abdominal Ultrasound (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver/Kidney Abdominal Ultrasound (206)598-6211</b>
							<%end If%>

						<ul>
						<%Set objRSUS =  Server.CreateObject("ADODB.Recordset")
						objRSUS.Open "Select* from max_adm.qHeartTestToSchedule where PatientID ="&objRS1("PatientID")&" and DateScheduled='"&objRS1("AppointDate")&"'  and  (TestName= 'Transjugular Bx with pressure gradients' or TestName= 'Liver Bx-Transjugular')  ", oConn, 1, 3

						If objRSUS.EOF then%>
						<li><b>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. </b>Clear liquids include water, tea, black coffee, juices, clear broth, and Jell-O.
						Continue taking any prescribed medications.</li>
						<%End If
							objRSUS.Close
							Set objRSUS = Nothing
						%>
						<li>Check-in or return to the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Liver US with dopplers" or  objRS1("Appointment") = "Abdominal US with dopplers" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal US with dopplers (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal US with dopplers (206)598-6211</b>
							<%end If%>

						<ul>
						<%Set objRSUS =  Server.CreateObject("ADODB.Recordset")
						objRSUS.Open "Select* from max_adm.qHeartTestToSchedule where PatientID ="&objRS1("PatientID")&" and DateScheduled='"&objRS1("AppointDate")&"'  and  (TestName= 'Transjugular Bx with pressure gradients' or TestName= 'Liver Bx-Transjugular')  ", oConn, 1, 3

						If objRSUS.EOF then%>
						<li><b>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. </b>Clear liquids include water, tea, black coffee, juices, clear broth, and Jell-O.
						Continue taking any prescribed medications.</li>
						<%End If
							objRSUS.Close
							Set objRSUS = Nothing
						%>
						<li>Check-in or return to the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Inhaled Pentamidine" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Inhaled Pentamidine Treatment (206)598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Inhaled Pentamidine Treatment (206)598-4670</b>
							<%end If%>

						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then check-in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "HBIG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatitis B Immunoglobulin Infusion 206-598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatitis B Immunoglobulin Infusion 206-598-4670</b>
							<%end If%>

						<ul>
						<li>Call ahead the Special Procedures Unit on 4 South to let the unit know you are coming in, in order to get the medication from pharmacy.</li>
						<li>Check-in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Psych Evaluation"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-7792</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-7792</b>
							<%end If%>

						<ul>
						<li>Check in at the Outpatient Psychiatry Clinic in the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Transjugular Bx with pressure gradients" or objRS1("Appointment") = "Liver Bx-Transjugular" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transjugular Liver Biopsy (206)598-6209</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transjugular Liver Biopsy (206)598-6209</b>
							<%end If%>

						<ul>
						<li><b>Have <u>nothing to eat or drink</u> after midnight.</b> Take any prescribed medications with a little bit of water.</li>
						<li>If you are diabetic, take half of your normal AM dose of insulin. The nurse will monitor your blood sugar on 4 South.</li>
						<li>You will need someone to drive you home after your liver biopsy.</li>
						<li>Check into or return to the front desk at Radiology for the Transjugular liver biopsy. Following the biopsy, you will be taken to 4 South (Special Procedures Unit) for 4 hours of observation and recovery. <b><u>Note:</u> <i>the person responsible for your transportation may call 4 South
						directly for an approximate time that you will be discharged from the unit. The telephone number is: (206)598-4670.</i></b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Liver Bx-Perc"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Biopsy (206)598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Biopsy (206)598-4670</b>
							<%end If%>

						<ul>
						<li><b>DO NOT TAKE ANY ASPIRIN OR IBUPROFEN FOR TEN DAYS PRIOR TO THE BIOPSY.</b></li>
						<li>You can have <u>clear liquids only</u> after midnight. Clear liquids include water, tea, black coffee, juices, and Jell-O. Continue taking any prescribed medications.</li>
						<li>If you are diabetic, take half of your normal AM dose of insulin. Inform your nurse that your blood sugar needs to be monitored while on 4 South.</li>
						<li><b>You will need someone to drive you home after your liver biopsy.</b></li>
						<li>Check into the Special Procedures Unit on 4 South for the liver biopsy. You will remain on 4 South for 4 hours <b>after</b> the biopsy for observation and recovery.
						After 4 hours of recovery, a meal will be provided and you may be discharged from 4 South with someone to drive you home. Your driver may contact the 4 South unit
						for an estimated time of discharge (206)598-4670.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Dexascan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dexa Scan (Bone Density Screening)</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dexa Scan (Bone Density Screening)</b>
							<%end If%>

						<ul>
						<li>Check in to Roosevelt Radiology, on the 2nd floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.
						<br><b><u>Note:</u><i> do not take any Calcium supplements 24 hours prior to the Dexa Scan.</i></b></li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>

						<%if objRS1("Appointment") = "LVLTF" or objRS1("Appointment") = "LVLTF/FK" or objRS1("Appointment") = "LVLTF/CSA" or objRS1("Appointment") = "LVLTF/FK/RAPA"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw Laboratory on the 3rd floor of the Medical Center to have blood drawn for lab tests.</li>
						<li>Do not take your cyclosporine or FK 506 (tacrolimus) dose until after the blood draw.</li>
						<li><b>Please do not use any lab orders you may have. Orders are sent from the Transplant Department for the visit.</b></li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "LVOPP" or objRS1("Appointment") = "LVOPP/FK" or objRS1("Appointment") = "LVOPP/CSA" or objRS1("Appointment") = "LVOPP/FK/RAPA" or objRS1("Appointment") = "FE, Ferritin" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (<%=objRS1("Appointment")%>) (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (<%=objRS1("Appointment")%>) (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators.</li>
						<li><b>Please do not use any lab orders you may have. Orders are sent from the Transplant Department for the visit.</b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206)598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206)598-7000</b>
							<%end If%>

						<ul>
						<li>Check-in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") ="Tsh"  or  objRS1("Appointment") ="Genotype"  or objRS1("Appointment") ="Iron Studies"  or objRS1("Appointment") ="Testosterone"  or objRS1("Appointment") = "Bone specific Alk" or objRS1("Appointment") ="MPA level" or objRS1("Appointment") ="TIBC"  or objRS1("Appointment") ="PTT" or objRS1("Appointment") ="Parathyroid Hormone" or objRS1("Appointment") ="Vit D" or objRS1("Appointment") = "Cylex" or objRS1("Appointment") = "AFP"  or objRS1("Appointment") = "24Ca" or objRS1("Appointment") = "%Sat" or objRS1("Appointment") = "HBVsag" or objRS1("Appointment") = "HBVsAB Titer" or objRS1("Appointment") = "HBV PCR" or objRS1("Appointment") = "HCV RNA Quant" or objRS1("Appointment") = "HCV RNA Genotype" or objRS1("Appointment") = "Hep Angiogram with possible Angioplasty" or objRS1("Appointment") ="HIV" or objRS1("Appointment") ="EBV PCR"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Nutritional Evaluation" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%end If%>

						<ul>
						<li>Meet with liver transplant dietician in Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Nutritional Follow-up" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%end If%>

						<ul>
						<li>Meet with liver transplant dietician, Cathy Seifert. You will need to take the Pacific Elevators to the 7th floor of the Medical Center. You will then need to follow the signs to Nutrition Clinic, which is not far from the Pacific elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Angiogram" or objRS1("Appointment") = "Roux Tube Study" or objRS1("Appointment") = "Biliary Drain Tube Check" or objRS1("Appointment") = "Angiogram with tube check" or objRS1("Appointment") = "Angiogram with possible IVC stent" or objRS1("Appointment") = "Angiogram with possible balloon angioplasty" or objRS1("Appointment") = "Cholangiogram"  or objRS1("Appointment") = "IR Clinic for possible TIPPS" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PTC" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Percutaneous Transhepatic Cholangiogram (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Percutaneous Transhepatic Cholangiogram (206)598-6214</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ERCP-stent change" or objRS1("Appointment") = "ERCP-r/o Bil Dil" or objRS1("Appointment") = "EUS"   then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check-in at the Digestive Disease Center, on 3rd floor of the University Medical Center in the Surgery Pavilion.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Admit to 4S for hydration with mucomyst"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then check-in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Kidney Bx with dopplers" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then check-in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>

						<%if  objRS1("Appointment") ="T-Tube removal"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then check-in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") ="Urine N-Telopeptide"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw Laboratory on the 3rd floor of the Medical Center to have blood drawn for lab tests.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") ="Paracentesis"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then check-in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") ="IR Removal of Tunnel Line" or objRS1("Appointment") ="Interventional Radiology" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Other"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("AppointmentOther")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("AppointmentOther")%></b>
							<%end If%>


						<%end If%>

						<%PreviousDate=objRS1("AppointDate")
						objRS1.MoveNext
						Loop%>


						<p>
						<br>If you have any questions or if you need to reschedule any of the above appointments, please do not hesitate to contact me, my direct number is <%=objRSPCC("Phone")%>.
						<br>
						<br>
						<br>
						<br>Sincerely,

						<br>
						<br>
						<br>

						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Liver Transplant Patient Care Coordinator
						<br>University of Washington Medical Center
						<br>Phone: <%=objRSPCC("Phone")%>
						<br><u>jowill@u.washington.edu</u>
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)

					<%'Close and dereference database objects

				End IF
						objRS1.Close
						Set objRS1 = Nothing

						objRSSW.Close
						Set objRSSW = Nothing

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing

			End If


			If Request.Form("btnSubmit")="Create Hep Letter"  then
' *******************************************************************************************************
' * Step2: Display the letter for list of Tests for hepatology
' *******************************************************************************************************

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000
						objRS1.Fields.Append "AppointmentOther", adVarChar, 2000

        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50

        				objRS1.Fields.Append "PatientID", adInteger, 20


						'Open the recordset
						objRS1.Open


				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null)  ", oConn, 1, 3
				End If

				Do While not objRS.EOF


					If Request.Form("txtLetterSent"&objRS("ScheduleID"))=1 Then

						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))
								objRS1("Appointment") = objRS("TestName")
        			      	 	objRS1("AppointmentOther") = objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If


				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing

				objRS1.Sort = "AppointDate , AppointTime "

				Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * from PatientDemographic where PatientID ="&objRS1("PatientID")&" ", Oconn, 1, 3

				Set objRSSW =  Server.CreateObject("ADODB.Recordset")
				objRSSW.Open "Select * from qNurseEmail where PatientID ="&objRS1("PatientID")&" and Organ='Liver' order by ReferralDate desc ", Oconn, 1, 3
								%>


						<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<br><br><%=FormatDateTime(Date,1)%>
						<br>

						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>

						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,


					<p>
						<br>This letter is to confirm your appointments at the University of Washington Medical Center for Hepatology follow-up. <b>Some dietary restrictions may be required and will be noted with the tests listed below.</b>
						<br>Note: All UW Medicine clinics and hospitals will be asking patients
						to provide <b>photo identification and insurance information</b> at <i>each clinic visit</i> for identity verification purposes.



						<br>


						<%PreviousDate=objRS1("AppointDate")%>

						<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
						<br>
						<br>
						<%Do While Not objRS1.EOF %>
						<p>

						<%if objRS1("Appointment") = "Social Work Evaluation"  then
						If objRSSW("SocialWorker")="Stacey McCandlish" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-4599</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-4599</b>
							<%end If%>
							<ul>
						<li>Meet with liver transplant social worker, <b>Stacey McCandlish</b>. Stacey's office is room SE 4103, across from the Cascade Elevators on the 4th floor of the Medical Center.
						<br><b>You must bring all identified caregivers (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process therefore the appointment will be cancelled if your support person is not able to attend.</b></li>
						</ul>
						<%Elseif  objRSSW("SocialWorker")="Sara Houck" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-3870</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-3870</b>
							<%end If%>
							<ul>
						<li>Meet with liver transplant social worker, <b>Sara Houck</b>. Sara's office is room SE 4103, across from the Cascade Elevators on the 4th floor of the Medical Center.
						<br><b>You must bring all identified caregivers (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process therefore the appointment will be cancelled if your support person is not able to attend.</b></li>
						</ul>
						<%else%>
						<br><font color=red>ENTER SOCIAL WORKER IN WORKUP SCREEN</font>
						<%End If	%>


						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Blood Draw (PICC RN)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - PICC RN Blood Draw (206)598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - PICC RN Blood Draw (206)598-4615</b>
							<%end If%>

						<ul>
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Cascade elevators. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "LVOPP" or objRS1("Appointment") = "LVOPP/AFP" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (<%=objRS1("Appointment")%>) (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (<%=objRS1("Appointment")%>) (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Ultrasound Guided Paracentesis" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Ultrasound Guided Paracentesis (206)598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Ultrasound Guided Paracentesis (206)598-6200</b>
							<%end If%>

						<ul>
						<li>We have placed an order for you to have a paracentesis. Radiology will call you to schedule this procedure. Please call 206-598-6200 if you have not heard from them within two days.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Blood Draw" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Blood Draw (afterhours)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Afterhours Blood Draw (206)598-6224</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Afterhours Blood Draw (206)598-6224</b>
							<%end If%>

						<ul>
						<li>The afterhours blood draw is open from 6:00pm until 6:30am on weeknights and 24 hours on the weekends. Bring your blood draw slip to the laboratory located on the 2nd floor down the Pacific Elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Blood Draw (Roosevelt)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw at Roosevelt (206)598-5566</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw at Roosevelt (206)598-5566</b>
							<%end If%>

						<ul>
						<li>Check-in at the Blood Draw on the 1st floor of the Roosevelt Clinic located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>
						<%end If%>
						<p>

						<p>
						<%if objRS1("Appointment") = "Pre-OLT Clinic" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre Liver Transplant Clinic </b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre Liver Transplant Clinic </b>
							<%end If%>

						<ul>
						<li>Take the Cascade elevators to the 8th floor, as you exit the elevator turn right and follow the signs to the Liver Transplant Clinic check-in desk.
						We request that you check-in 15 minutes prior to your scheduled appointment time to help expedite the check-in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						<li>Enclosed is a Pharmacy & Medical update form we request you bring with you to your clinic appointment. Please do not mail it back to us.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hepatology Visit/Med Spec" or objRS1("Appointment") = "Hepatology Visit/HepC" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>The Hepatology Clinic is located in Medical Specialties Clinic on the 3rd floor of the Medical Center near the Cascade elevators.
						We request that you check-in 15 minutes prior to your scheduled appointment time to help expedite the check-in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Cardiology Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4300</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment") %> (206)598-4300</b>
							<%end If%>

						<ul>
						<li>We have placed a referral for you to see the Cardiology clinic at the University of Washington Medical Center. They will call you to schedule your appointment. Please call 206-598-4300 if you have not heard from them within two weeks.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Digestive Disease Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment") %> (206)598-4377</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4377</b>
							<%end If%>

						<ul>
						<li>We have placed a referral for you to see the Digestive Diseases department at the University of Washington Medical Center for a procedure or clinic visit. Please call 206-598-4377 if you have not heard from them within two weeks.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "General Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment") %> (206)598-3270</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-3270</b>
							<%end If%>

						<ul>
						<li>We have placed a referral for you to see another department at the University of Washington Medical Center for a procedure or clinic visit. They will call you to schedule your appointment. Please call us at 206-598-3270 if you have not heard from them within two weeks.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Hematology Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment") %> (206)288-1260</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)288-1260</b>
							<%end If%>

						<ul>
						<li>We have placed a referral for you to see Hematology clinic at the Seattle Cancer Care Alliance (SCCA). They will call you to schedule your appointment. Please call us at 206-598-3270 if you have not heard from them within two weeks.</li>
						<li>The Seattle Cancer Care Alliance (SCCA) is located on 825 Eastlake Avenue E., Seattle.</li>
						</ul>
						<%end If%>

						<p>
						<%if  objRS1("Appointment") = "IR Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Interventional Radiology Consult (206)598-6209</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Interventional Radiology Consult (206)598-6209</b>
							<%end If%>

						<ul>
						<li>We have placed a referral for you to see the Interventional Radiology department at the University of Washington Medical Center for a procedure or clinic visit. Please call 206-598-6209 if you have not heard from them within one week.</li>
						</ul>
						<%end If%>

						<p>
						<%if  objRS1("Appointment") = "Nephrology Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4615</b>
							<%end If%>

						<ul>
						<li>We have placed a referral for you to see the Nephrology clinic at the University of Washington Medical Center. They will call you to schedule your appointment. Please call 206-598-4615 if you have not heard from them within two weeks.</li>
						</ul>
						<%end If%>

						<p>
						<%if  objRS1("Appointment") = "Ophthalmology Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)744-2020</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)744-2020</b>
							<%end If%>

						<ul>
						<li>We have placed a referral for you to see the Ophthalmology clinic at the University of Washington Medical Center. They will call you to schedule your appointment. Please call 206-744-2020 if you have not heard from them within two weeks.</li>
						</ul>
						<%end If%>

						<p>
						<%if  objRS1("Appointment") = "Pain Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4282</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4282</b>
							<%end If%>

						<ul>
						<li>We have placed a referral for you to see the Pain clinic at the University of Washington Medical Center. They will call you to schedule your appointment. Please call 206-598-4282 if you have not heard from them within two weeks.</li>
						</ul>
						<%end If%>

						<p>
						<%if  objRS1("Appointment") = "Pulmonary Disease Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4615</b>
							<%end If%>

						<ul>
						<li>We have placed a referral for you to see the Pulmonary Disease clinic at the University of Washington Medical Center. They will call you to schedule your appointment. Please call 206-598-4615 if you have not heard from them within two weeks.</li>
						</ul>
						<%end If%>

						<p>
						<%if  objRS1("Appointment") = "GI Oncology Consult (SCCA)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - SCCA GI Oncology (206)288-7400</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - SCCA GI Oncology (206)288-7400</b>
							<%end If%>

						<ul>
						<li>We have placed a referral for you to see GI Oncology clinic at the Seattle Cancer Care Alliance (SCCA). They will call you to schedule your appointment. Please call us at 206-598-3270 if you have not heard from them within two weeks.</li>
						<li>The Seattle Cancer Care Alliance (SCCA) is located on 825 Eastlake Avenue E., Seattle.</li>
						</ul>
						<%end If%>
						<p>

						<%if objRS1("Appointment") = "Hepatology Wait List"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Wait List <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Wait List <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>You have been placed on the Hepatology wait list. Your appointment cannot be scheduled at this time. Please call 206-598-3270 in at least 3 months in advance of your appointment due date to schedule.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hepatology Visit/8SE" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li><b>Please note that on Mondays we are located on 8SE; </b>take the Cascade elevators to the 8th floor, as you exit the elevator turn right and follow the signs to the Hepatology Clinic check-in desk.
						We request that you check-in 15 minutes prior to your scheduled appointment time to help expedite the check-in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						</ul>
						<%end If%>
						<p>

						<%if objRS1("Appointment") = "Nutritional Evaluation" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%end If%>

						<ul>
						<li>Meet with liver transplant dietician, Cathy Seifert. You will need to take the Pacific Elevators to the 7th floor of the Medical Center. You will then need to follow the signs to Nutrition Clinic, which is not far from the Pacific elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal CT (Roosevelt)"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> at Roosevelt (206)598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> at Roosevelt (206)598-6868</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call the Hepatology nurse at 206-598-4615.</li>

						<%if objRS("CrOver") then%>
						<li><b><u>Protocol for patients with Creatinine levels greater than 1.2</u></b>
						<br>1. <b>Hydration:</b> Active hydration is most helpful in mitigating contrast-induced nephrotoxicity. On the day of your exam appointment, please bring with you <b>two</b> 16oz. bottles of water. You will need to drink
						all of it 1-2 hours before the exam. This is in addition to your usual fluid intake.
						<br><br>2. <b>Medication:</b> Start taking the Mucomyst 600mg once orally <b><u>24 hours</u></b> prior to the exam appointment and again <b><u>12 hours</u></b> prior to your appointment. Following your exam you will need to take the third dose
						<b><u>12 hours</u></b> after your exam and the last dose <b><u>24 hours</u></b> after your exam, make sure you drink plenty of water.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>


						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI (Roosevelt)"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> at Roosevelt (206)598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> at Roosevelt (206)598-6868</b>
							<%end If%>

						<ul>
						<li>Continue taking any prescribed medications. If you have any questions regarding your medications please call the hepatology nurse line at 206-598-4615.</li>

						<%if objRS("CrOver") then%>
						<li><b><u>Protocol for patients with Creatinine levels greater than 1.2</u></b>
						<br>1. <b>Hydration:</b> Active hydration is most helpful in mitigating contrast-induced nephrotoxicity. On the day of your exam appointment, please bring with you <b>two</b> 16oz. bottles of water. You will need to drink
						all of it 1-2 hours before the exam. This is in addition to your usual fluid intake.
						<br><br>2. <b>Medication:</b> Start taking the Mucomyst 600mg once orally <b><u>24 hours</u></b> prior to the exam appointment and again <b><u>12 hours</u></b> prior to your appointment. Following your exam you will need to take the third dose
						<b><u>12 hours</u></b> after your exam and the last dose <b><u>24 hours</u></b> after your exam, make sure you drink plenty of water.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>

						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Chest CT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6214</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call the hepatology nurse line at 206-598-4615.</li>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Abdominal CT"  then

							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call the hepatology nurse line at 206-598-4615.</li>

						<%if objRS("CrOver") then%>
						<li><b><u>Protocol for patients with Creatinine levels greater than 1.2</u></b>
						<br>1. <b>Hydration:</b> Active hydration is most helpful in mitigating contrast-induced nephrotoxicity. On the day of your exam appointment, please bring with you <b>two</b> 16oz. bottles of water. You will need to drink
						all of it 1-2 hours before the exam. This is in addition to your usual fluid intake.
						<br><br>2. <b>Medication:</b> Start taking the Mucomyst 600mg once orally <b><u>24 hours</u></b> prior to the exam appointment and again <b><u>12 hours</u></b> prior to your appointment. Following your exam you will need to take the third dose
						<b><u>12 hours</u></b> after your exam and the last dose <b><u>24 hours</u></b> after your exam, make sure you drink plenty of water.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>


						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI"  then

							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>
						<li>Continue taking any prescribed medications. If you have any questions regarding your medications please call the hepatology nurse line at 206-598-4615.</li>

						<%if objRS("CrOver") then%>
						<li><b><u>Protocol for patients with Creatinine levels greater than 1.2</u></b>
						<br>1. <b>Hydration:</b> Active hydration is most helpful in mitigating contrast-induced nephrotoxicity. On the day of your exam appointment, please bring with you <b>two</b> 16oz. bottles of water. You will need to drink
						all of it 1-2 hours before the exam. This is in addition to your usual fluid intake.
						<br><br>2. <b>Medication:</b> Start taking the Mucomyst 600mg once orally <b><u>24 hours</u></b> prior to the exam appointment and again <b><u>12 hours</u></b> prior to your appointment. Following your exam you will need to take the third dose
						<b><u>12 hours</u></b> after your exam and the last dose <b><u>24 hours</u></b> after your exam, make sure you drink plenty of water.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>


						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206)598-6211</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call the hepatology nurse line at 206-598-4615.</li>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
					    <p>
						<%if objRS1("Appointment") = "Abdominal US (Roosevelt)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound at Roosevelt (206)598-(206)598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound at Roosevelt (206)598-(206)598-6868</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call the hepatology nurse line at 206-598-4615.</li>
						<li>Check-in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO (Alderwood)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Alderwood) (425)-774-8251</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Alderwood) (425)-774-8251</b>
							<%end If%>

						<ul>
						<li>Go to the Cardiology Clinic at Alderwood and check-in at the Regional Heart Center Alderwood, 18631 Alderwood Mall Pkwy. Suite 310, Lynnwood, WA 98037.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "ECHO (Bellevue)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Bellevue) (425)-646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Bellevue) (425)-646-7777</b>
							<%end If%>

						<ul>
						<li>Go to the Cardiology Clinic at Bellevue and check-in at the UW Medicine Eastside Specialty Center, 1700 116th Ave. N.E., Bellevue, WA 98004.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "ECHO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206)598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206)598-7000</b>
							<%end If%>

						<ul>
						<li>Check-in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "EKG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206)598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206)598-7000</b>
							<%end If%>

						<ul>
						<li>Check-in at the Regional Heart Center, on 3rd floor of the Medical Center across from the main entrance.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "AFP" or objRS1("Appointment") = "HCV PCR" or objRS1("Appointment") = "HBVe ab/ag" or objRS1("Appointment") = "HBV PCR, HBVe ab/ag" or objRS1("Appointment") = "CMP" or objRS1("Appointment") = "AFP"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Liver Bx-Transjugular" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transjugular Liver Biopsy (206)598-6209</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transjugular Liver Biopsy (206)598-6209</b>
							<%end If%>

						<ul>
						<li><b>Have <u>nothing to eat or drink</u> after midnight.</b> Take any prescribed medications with a little bit of water.</li>
						<li>If you are diabetic, take half of your normal AM dose of insulin. The nurse will monitor your blood sugar on 4 South.</li>
						<li>You will need someone to drive you home after your liver biopsy.</li>

						<li>Checking in at the front desk of Radiology for the Transjugular liver biopsy. Following the biopsy, you will be taken to 4 South (Special Procedures Unit) for 4 hours of observation and recovery. <b><u>Note:</u> <i>the person responsible for your transportation may call 4 South
						directly for an approximate time that you will be discharged from the unit. The telephone number is: (206)598-4670.</i></b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Liver Bx-Perc"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Biopsy (206)598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Biopsy (206)598-4670</b>
							<%end If%>

						<ul>
						<li><b>DO NOT TAKE ANY ASPIRIN OR IBUPROFEN FOR TEN DAYS PRIOR TO THE BIOPSY.</b></li>
						<li>You can have <u>clear liquids only</u> after midnight. Clear liquids include water, tea, black coffee, juices, and Jell-O. Continue taking any prescribed medications.</li>
						<li>If you are diabetic, take half of your normal AM dose of insulin. Inform your nurse that your blood sugar needs to be monitored while on 4 South.</li>
						<li><b>You will need someone to drive you home after your liver biopsy.</b></li>
						<li>Checking in at Special Procedures Unit on 4 South for the liver biopsy. You will remain on 4 South for 4 hours <b>after</b> the biopsy for observation and recovery.
						After 4 hours of recovery, a meal will be provided and you may be discharged from 4 South with someone to drive you home. Your driver may contact the 4 South unit
						for an estimated time of discharge (206)598-4670.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Admitting" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Admitting <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Admitting <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>

						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk, you will be given an identification wrist band. After checking in please go to your appointments.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hep A Vaccine" or objRS1("Appointment") = "Hep B Vaccine"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>

						<ul>
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Dexascan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dexa Scan (Bone Density Screening)</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dexa Scan (Bone Density Screening)</b>
							<%end If%>

						<ul>
						<li>Check in to Roosevelt Radiology, on the 2nd floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.
						<br><b><u>Note:</u><i> do not take any Calcium supplements 24 hours prior to the Dexa Scan.</i></b></li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Other"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("AppointmentOther")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("AppointmentOther")%></b>
							<%end If%>


						<%end If%>

						<%PreviousDate=objRS1("AppointDate")
						objRS1.MoveNext
						Loop%>


						<p>
						<br>If you have any questions or if you need to reschedule any of the above appointments, please do not hesitate to contact me, my direct number is <%=objRSPCC("Phone")%>.
						<br>
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Hepatology Program Coordinator
						<br>University of Washington Medical Center
						<br>Phone: <%=objRSPCC("Phone")%>
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)

					<%'Close and dereference database objects

						objRS1.Close
						Set objRS1 = Nothing

						objRSSW.Close
						Set objRSSW = Nothing

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing

			End If


			If Request.Form("btnSubmit")="UW Donor Letter"  or Request.Form("btnSubmit")="UW Thursday Donor Letter"  or Request.Form("btnSubmit")="Childrens Donor Letter" then
' *******************************************************************************************************
' * Step2: Display the letter for list of Tests  for Donors
' *******************************************************************************************************



						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000
						objRS1.Fields.Append "AppointmentOther", adVarChar, 2000

        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50

        				objRS1.Fields.Append "PatientID", adInteger, 20


						'Open the recordset
						objRS1.Open




				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF


					If Request.Form("txtLetterSent"&objRS("ScheduleID"))=1 Then

						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))

								objRS1("Appointment") = objRS("TestName")
								objRS1("AppointmentOther") = objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If


				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing

				objRS1.Sort = "AppointDate , AppointTime "

				Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * from PatientDemographic where PatientID ="&objRS1("PatientID")&" ", Oconn, 1, 3

								%>


						<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<br><br><%=FormatDateTime(Date,1)%>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,


					<p>
						<br>This letter is to confirm your appointments at the University of Washington Medical Center (1959 NE Pacific Street, Seattle, WA 98195) for living donor evaluation.
						This schedule can be changed or cancelled at any time during your visit due to unforeseen circumstances that may arise. We apologize for any inconvenience this may cause.
						<br><br />All UW Medicine clinics and hospitals will be asking patients
						to provide <b>photo identification</b> at <i>each clinic visit</i> for identity.

						<br>
						<br>


						<%PreviousDate=objRS1("AppointDate")%>
						<%PreviousTime=objRS1("AppointTime")%>

						<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
						<br>
						<br>





						<%Do While Not objRS1.EOF %>





						<%if objRS1("Appointment") = "24h Ur" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b>No appointment time necessary - Blood Draw & Drop Off 24-hour Urine Collection</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b>No appointment time necessary - Blood Draw & Drop Off 24-hour Urine Collection</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Laboratory to drop off your urine collection and have blood draw for lab tests. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators.</li>
						<li>Please see the attached instructions. Note the lab will draw your blood for creatinine at the time of completing the 24hr urine.</li>
						</ul>
						<%end If%>



						<%if objRS1("Appointment") = "HLA Typing" then

						Set objRS3 = Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select* from max_adm.qHeartTestToSchedule where TestName ='Blood draw' and DateScheduled ='"&objRS1("AppointDate")&"'    ", oConn, 1, 3

						If 	objRS3.EOF then

							if objRS1("AppointDate")=Previousdate then%>
								<br><b>No appointment time necessary - HLA Typing (206)598-6153</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b>No appointment time necessary - HLA Typing (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday.</li>
						</ul>

						<%End If
						objRS3.Close
						Set objRS3 = Nothing%>

						<%end If%>


						<%if objRS1("Appointment") = "ABGs" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206)598-4265</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206)598-4265</b>
							<%end If%>

						<ul>
						<li>This blood is drawn in the Pulmonary Diagnostic Services lab. The lab is room EC 236, located on the 2nd floor of the Medical Center near the Emergency Room.</li>
						</ul>
						<%end If%>


						<%if objRS1("Appointment") = "Cardiac Stress" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206)598-4240</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206)598-4240</b>
							<%end If%>

						<ul>
						<li>Have <b><u>water only</u></b> for 6 hours before the cardiac stress study. Have <b><u>no caffeine</u></b> for 24 hours before the stress study.
						If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study. <b>A full instruction sheet is enclosed for the cardiac stress study. Please read these instructions carefully, and follow the dietary restrictions.</b></li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>

						<%if  objRS1("Appointment") = "CTChest"  then

							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT Scan (206)598-6214</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT Scan (206)598-6214</b>
							<%end If%>

						<ul>
						<li><b>You will need to be fasting for this test. You can have clear liquids only four hours prior to this test. Clear liquids include water, tea, black coffee, juices, clear broth, and Jell-O. Continue taking any prescribed medications.</b></li>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>

						</ul>


						<%end If%>

						<%if objRS1("Appointment") = "CTAbdomen" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT Scan (206)598-6214</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT Scan (206)598-6214</b>
							<%end If%>

						<ul>
						<li><b>You will need to be fasting for this test. You can have clear liquids only four hours prior to this test. Clear liquids include water, tea, black coffee, juices, clear broth, and Jell-O. Continue taking any prescribed medications.</b></li>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>

						</ul>

						<%end If%>

						<%if objRS1("Appointment") = "Hyper coag panel" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hypercoag Lab (206)598-6153</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hypercoag Lab (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>

						<%if objRS1("Appointment") = "Urine Toxicology" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206)598-6153</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>

						<%if objRS1("Appointment") = "Nutrition Eval" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-4621</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-4621</b>
							<%end If%>

						<ul>
						<li>Meet with transplant dietician, Susan Bussell. You will need to take the Pacific Elevators to the 7th floor of the Medical Center. You will then need to follow the signs to Nutrition Clinic, which is not far from the Pacific elevators.</li>
						</ul>
						<%end If%>

						<%if objRS1("Appointment") = "CXR" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b>No appointment time necessary - Chest X-Ray (206)598-6200</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b>No appointment time necessary - Chest X-Ray (206)598-6200</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>

						<%if objRS1("Appointment") = "EKG" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b>No appointment time necessary - EKG Electrocardiogram (206)598-7000</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b>No appointment time necessary - EKG Electrocardiogram (206)598-7000</b>
							<%end If%>

						<ul>
						<li>Check-in at the Regional Heart Center located on the 3rd floor of the Medical Center.</li>
						</ul>
						<%end If%>


						<%if objRS1("Appointment") = "ECHO" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206)598-7000</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206)598-7000</b>
							<%end If%>

						<ul>
						<li>Check-in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk.</li>
						</ul>
						<%end If%>

						<%if objRS1("Appointment") = "3hr Glucose Tol" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 3hr Glucose Tolerance Lab (206)598-6153</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 3hr Glucose Tolerance Lab (206)598-6153</b>
							<%end If%>

						<ul>
						<li><b>Please do not eat anything after midnight the night before your test. You may drink plain water, but no tea, coffee, or other beverages.</b></li>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across from the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>

						<%if objRS1("Appointment") = "2hr Glucose Tol" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 2hr Glucose Tolerance Lab (206)598-6153</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 2hr Glucose Tolerance Lab (206)598-6153</b>
							<%end If%>

						<ul>
						<li><b>Please do not eat anything after midnight the night before your test. You may drink plain water, but no tea, coffee, or other beverages.</b></li>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across from the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>

						<%if objRS1("Appointment") = "ID Consult" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infectious Disease Consult </b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infectious Disease Consult </b>
							<%end If%>

						<ul>
						<li>Check into the Medical Specialies Clinic which is located on the 3rd floor of the Medical Center. </li>
						</ul>
						<%end If%>

						<%if objRS1("Appointment") = "Diabetes Consult" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Diabetes Consult </b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Diabetes Consult </b>
							<%end If%>

						<ul>
						<li>Check in at the Diabetes Center, on the 2nd floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>

						<%if objRS1("Appointment") = "IDA Appoint" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Independent Living Donor Advocate Appointment (206)598-3873</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Independent Living Donor Advocate Appointment (206)598-3873</b>
							<%end If%>

						<ul>
						<li>Check into the Transplant Clinic which is located on the 3rd floor of the Medical Center. You will meet with our Independent Living Donor Advocate, Paige Kayihan. If possible, please bring the person who will be providing  care for you after surgery to this meeting.</li>
						</ul>
						<%end If%>


						<%if objRS1("Appointment") = "RN Appoint" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Nurse Coordinator Appointment</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Nurse Coordinator Appointment</b>
							<%end If%>

						<ul>
						<li>Check into the Transplant Clinic which is located on the third floor of the Medical Center. You will meet with our Transplant Nurse coordinator, Kami Sneddon. Please bring demographic forms to this appointment.</li>
						</ul>
						<%end If%>

						<%if objRS1("Appointment") = "Iothalamate" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206)598-4240</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206)598-4240</b>
							<%end If%>

						<ul>
						<li>Please drink <b>20 ml of water per kilogram of body weight, or about 1-2 liters 90 minutes</b> before the scan.</li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about five hours.</li>
						</ul>
						<%end If%>

						<%if objRS1("Appointment") = "MRI" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal MRI scan (206)598-6214</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal MRI scan (206)598-6214</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>


						<%if objRS1("Appointment") = "Nephrology Appoint" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Nephrology Clinic Appointment <%=objRSPCC("Phone")%></b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Nephrology Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>Check into the Transplant Clinic which is located in Medical Specialties on the 3rd floor of the Medical Center. You will meet with one of our nephrologists.</li>
						</ul>
						<%end If%>

						<%if objRS1("Appointment") = "PPD skin test" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - PPD Skin Test <%=objRSPCC("Phone")%></b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - PPD Skin Test <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>Check into the Transplant Clinic which is located in Medical Specialties on the 3rd floor of the Medical Center. </li>
						<li>this is a two-part test to screen for tuberculosis. Once the test has been placed in our clinic you must have it read 48-72 hours later. You can return to our clinic or have the test read at the location of your convenience.</li>
						</ul>
						<%end If%>





						<%if objRS1("Appointment") = "US" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206)598-6211</b>



							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206)598-6211</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>



						<%if objRS1("Appointment") = "Psych"  then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-7792</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-7792</b>
							<%end If%>

						<ul>
						<li>Check in at the Outpatient Psychiatry Clinic in the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>

						<%if objRS1("Appointment") = "Surgeon Eval" then
							if objRS1("AppointDate")=Previousdate then%>


								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Surgeon Clinic Appointment <%=objRSPCC("Phone")%></b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>

							<br>
							<br>

							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Surgeon Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%end If%>
						<%if Request.Form("btnSubmit")="UW Thursday Donor Letter" then%>
						<ul>
						<li>Check into the Transplant Clinic located on the 8th SE floor of the Medical Center near the Cascade elevators. You will meet with the transplant surgeon.</li>
						</ul>
						<%else%>
						<ul>
						<li>Check into the Transplant Clinic which is located on the 3rd floor of the Medical Center near the Cascade elevators. You will meet with the transplant surgeon.</li>
						</ul>
						<%end If%>
						<%end If%>

						<%if objRS1("Appointment") = "Split Renal Function" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Split Renal Function <%=objRSPCC("Phone")%></b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Split Renal Function <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li></li>
						</ul>
						<%end If%>

						<%if objRS1("Appointment") = "Alb/Cr Ratio" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Alb/Cr Ratio <%=objRSPCC("Phone")%></b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Alb/Cr Ratio <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Laboratory to give a urine sample and have blood draw for lab tests. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators.</li>
						</ul>
						<%end If%>

						<%if  objRS1("Appointment") = "Vaccinations" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Vaccinations</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Vaccinations</b>
							<%end If%>

						<ul>
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators.</li>
						</ul>
						<%end If%>

						<%if  objRS1("Appointment") = "Urinalysis" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Urinalysis</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Urinalysis</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to give a urine sample and have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						<li>Vitamin C supplement needs to be stopped 2 days prior to Urine testing. Please resume vitamin C after urine testing is completed.
						</li></ul>
						<%end If%>

						<%if  objRS1("Appointment") = "24h ABP monitor" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 24h ABP monitor</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 24h ABP monitor</b>
							<%end If%>

						<ul>
						<li>Check into the Medical Specialties Clinic which is located on the 3rd floor of the Medical Center near the Cascade elevators. </li>
						</ul>
						<%end If%>

						<%if  objRS1("Appointment") = "Pap Smear" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pap Smear</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pap Smear</b>
							<%end If%>

						<ul>
						<li></li>
						</ul>
						<%end If%>

						<%if  objRS1("Appointment") = "Pr/Cr Ratio" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pr/Cr Ratio</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pr/Cr Ratio</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Laboratory to drop off your urine collection and have blood drawn for lab tests. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators.</li>
						</ul>
						<%end If%>

						<%if  objRS1("Appointment") = "Other"  then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("AppointmentOther")%></b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("AppointmentOther")%></b>
							<%end If%>


						<%end If%>
						<%if  objRS1("Appointment") = "Fasting Lipid" then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b>No appointment time necessary - Fasting Lipid Testing (206)598-6153</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b>No appointment time necessary - Fasting Lipid Testing (206)598-6153</b>
							<%end If%>

						<ul>
						<li><b>You will need to be fasting for this test. Do not eat or drink anything 12 hours prior to this test.</b></li>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators.</li>
						</ul>
						<%end If%>

						<%if  objRS1("Appointment") = "Blood draw" then
						'objRS1.Movefirst
						Set objRS3 = Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select* from max_adm.qHeartTestToSchedule where TestName ='Blood draw' and DateScheduled ='"&objRS1("AppointDate")&"'    ", oConn, 1, 3

						If objRS3.recordCount>0  then
							if objRS1("AppointDate")=Previousdate then%>

								<br><b>No appointment time necessary - Laboratory Testing (206)598-6153</b>

							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b>No appointment time necessary - Laboratory Testing (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators.</li>
						</ul>

						<%End If
						objRS3.Close
						Set objRS3 = Nothing
						ENd If%>

						<p>
						<%PreviousDate=objRS1("AppointDate")
						PreviousTime=objRS1("AppointTime")
						objRS1.MoveNext
						Loop%>


						<%if Request.Form("btnSubmit")="Childrens Donor Letter" then%>
						<br><b>Medical Claims for these pre-approved services SHOULD NOT be submitted to your private health insurance carrier. Payment for these services is the responsibility of the Living Donor Program at the Seattle Children's Hospital.
						Please inform us as soon as possible if you experience otherwise.</b>
						<%Else%>
						<br><b>Medical Claims for these pre-approved services SHOULD NOT be submitted to your private health insurance carrier. Payment for these services is the responsibility of the Living Donor Program at the University of Washington Medical Center.
						Please inform us as soon as possible if you experience otherwise.</b>
						<%end If%>
						<br>
						<br /><b>Final Test results take 10-14 days for completion. If you have not been notified of your test results, please call Kami Sneddon, RN at 206-598-8134.</b>
						<br />
						<br>If you have any questions or need to reschedule any of the above appointments, please do not hesitate to contact me at <%=objRSPCC("Phone")%>, or Kami Sneddon, RN at (206)598-8134.
						<br>
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>

						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployMInitial")&". "& objRSPCC("EmployLName")%>
						<br><%=objRSPCC("Title")%>
						<br>UWMC Living Donor Program

						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)

					<%'Close and dereference database objects


						objRS1.Close
						Set objRS1 = Nothing


				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
			End If

			If  Request.Form("btnSubmit")="Local Donor Letter" then
' *******************************************************************************************************
' * Step2: Display the letter for list of Tests  for Donors
' *******************************************************************************************************



						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000
						objRS1.Fields.Append "AppointmentOther", adVarChar, 2000

        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50

        				objRS1.Fields.Append "PatientID", adInteger, 20


						'Open the recordset
						objRS1.Open


				Set objRS =  Server.CreateObject("ADODB.Recordset")

				If Request.Form("Action") = "UpdateDonor" Then

				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Else

				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				End If

				Do While not objRS.EOF


					If Request.Form("txtLetterSent"&objRS("ScheduleID"))=1 Then

						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))
     					  		objRS1("Appointment") = objRS("TestName")
								objRS1("AppointmentOther") = objRS("Other")
        			      	 	objRS1.Update
					End If


				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing

				objRS1.Sort = "Appointment "


				Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * from PatientDemographic where PatientID ="&objRS1("PatientID")&" ", Oconn, 1, 3

								%>


						<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<%=FormatDateTime(Date,1)%>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,


					<p>

					<%If Request.Form("Action") = "UpdateDonor" Then%>
							<%If Len(Request.Form("txtDonor"))>0 then response.Write"<br>"&Replace(Request.Form("txtDonor"),vbCrLf,"<BR>")%>
						<%else%>
							<form action="LetterTestSchedulor.asp?ID=<%=objRS("PatientID")%>" method=post name=frmDisplay ID="Form4">
							<textarea rows=5 cols=100 name="txtDonor" ID="Textarea5">This letter is to inform you of testing needed for donor evaluation. These labs/tests can be done at <%=objRS("Laboratory")%>. Please see the attached instructions. </textarea>

						    <input type="hidden" name="Action" value="UpdateDonor" ID="Hidden8">
							<br><input type=submit value="Print Preview" ID="Submit3" NAME="Submit2">
							<input type="hidden" name="btnSubmit" value="<%=Request.Form("btnSubmit")%>" ID="Hidden9">
							<%Set objRS3 = Server.CreateObject("ADODB.Recordset")	%>
							<%if Len(Request.Form("txtSchedulorID"))>0 then%>
								<input type="hidden" name="txtSchedulorID" value="<%=Request.Form("txtSchedulorID")%>" ID="Hidden10">
								<%
								strSQL3 = "Select * from max_adm.qHeartTestToSchedule where LetterSent=0  and LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled IS NOT NULL and ScheduledBy="&Request.Form("txtSchedulorID")&" "
								Else
								strSQL3 = "Select * from max_adm.qHeartTestToSchedule where LetterSent=0  and LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled IS NOT NULL and  (ScheduledBy<>1 or ScheduledBy Is Null) "
							End If
							'Open the recordset getting the patient details
							objRS3.Open strSQL3, Oconn, 1, 3
							Do While not objRS3.EOF
								If Request.Form("txtLetterSent"&objRS3("ScheduleID"))=1 Then %>
								<input type="hidden" name="txtLetterSent<%=objRS3("ScheduleID")%>" value=1 ID="Hidden11">
								<%End If%>
							<%objRS3.MoveNext
								Loop
							objRS3.Close
							Set objRS3 = Nothing	%>
							</form>
						<%end If%>
						<br>
						<br>Testing needed:


						<br>
						<ul>
							<%Do While Not objRS1.EOF %>

						<%if objRS1("Appointment") = "24h Ur" then%>
								<li><b>- 2 (two) 24hr urine collections for protein and creatinine, along with urinalysis-spot void. Please see the attached orders and instructions. Please note the lab will draw your blood for creatinine at the time of completing the 24hr urine.</b><br></li>
						        <br>


						<%elseif objRS1("Appointment") = "Pr/Cr Ratio" then%>
								<li><b>Spot urine for Albumin (protein/creatinine ratio). This can be one void or spot sample. No special dietary or testing restrictions needed.</b><br></li>
						         <br>

						<%elseif objRS1("Appointment") = "Blood draw" then%>
								<li><b>Comprehensive and serology blood draw test for HIV, Hepatitis and other viruses. This includes a cholesterol test. <i>You will need to be fasting for this test. Do not eat or drink anything 12 hours prior to this test. Plain water is ok. Please continue taking any medications.</i></b><br></li>
								 <br>
						<%elseif objRS1("Appointment") = "HLA Typing" then%>
								<li><b>Blood Draw for HLA tissue-typing and crossmatch.</b><br></li>
								 <br>
						<%elseif objRS1("Appointment") = "3hr Glucose Tol" then%>
							    <li><b>3-Hour Glucose Tolerance Test. <i>You will need to be fasting for this test. Do not eat or drink anything after midnight the night before this test. Plain water is ok.</i></b><br></li>
							     <br>
						<%elseif objRS1("Appointment") = "2hr Glucose Tol" then%>
							    <li><b>3-Hour Glucose Tolerance Test. <i>You will need to be fasting for this test. Do not eat or drink anything after midnight the night before this test. Plain water is ok.</i></b><br></li>
							     <br>
						<%else%>
						        <li><b><%=objRS1("Appointment")&" "&objRS1("AppointmentOther")%></b><br></li>
						         <br>
						<%end If%>

						<%
						objRS1.MoveNext
						Loop%>
						</ul>

						<b>Medical claims for these pre-approved services SHOULD NOT  be submitted to your private health insurance carrier. Payment for these services is the responsibility of the Living Donor Program at the University of Washington. Please inform us as soon as possible if you experience otherwise.</b>
						<br >
						<br>Any questions please call me at <%=objRSPCC("Phone")%>. Once we receive all results and have them reviewed by a Physician, we will be contacting you with the next step.
						<br>

						<br>Sincerely,
						<br>
						<br>
						<br>

						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Patient Care Coordinator
						<br>University of Washington Medical Center
						<br>Phone: <%=objRSPCC("Phone")%>
						<br>





					<%'Close and dereference database objects


						objRS1.Close
						Set objRS1 = Nothing


				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing

			End If

			If  Request.Form("btnSubmit")="Donor Tx Letter" then
' *******************************************************************************************************
' * Step2: Display the letter for list of Tests  for Donors
' *******************************************************************************************************

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000
						objRS1.Fields.Append "AppointmentOther", adVarChar, 2000

        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50

        				objRS1.Fields.Append "PatientID", adInteger, 20


						'Open the recordset
						objRS1.Open




				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF


					If Request.Form("txtLetterSent"&objRS("ScheduleID"))=1 Then

						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))

								objRS1("Appointment") = objRS("TestName")
								objRS1("AppointmentOther") = objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If


				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing

				objRS1.Sort = "AppointDate , AppointTime "

				Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * from PatientDemographic where PatientID ="&objRS1("PatientID")&" ", Oconn, 1, 3


				Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				objRS2.Open "Select* from max_adm.qHeartTestToSchedule where PatientID="&objRS1("PatientID")&" and DateScheduled Is NOT Null and  TestName='Admission' order by DateScheduled desc ", oConn, 1, 3
							%>

					<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table16">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<%=FormatDateTime(Date,1)%>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>U#: <%=objRS("HospitalNum")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
						<br>This letter contains information about the surgery you are scheduled for at the University of Washington Medical Center (UWMC). Please read this letter carefully so that you know what to expect and how to prepare.
						Your surgeon's name is: <b><%=objRS2("Orderor")%>, MD</b>.
						<br>
						<br>Your surgery plan is as follows:
						<br>




						<Table border=1 cellpadding="10" cellspacing="0" width="100%" ID="Table24">
						<th>Appointment Name</th>
						<th>DATE</th>
						<th>TIME</th>
						<th>Place</th>

							<%Do While Not objRS1.EOF %>
						<%if objRS1("Appointment") = "Blood draw" then%>
						<tr>
						<td align="center"><b>Blood Draw<br>No restrictions with diet or meds</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Blood Draw<br>(3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Pre-Op Surgeon" then%>
						<tr>
						<td align="center"><b>Pre-Op Surgeon<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Kidney Care<br>Transplantation Clinic<br>(3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Anesthesiology Appoint" then%>
						<tr>
						<td align="center"><b>Anesthesiology<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Pre-Anesthesiology Clinic<br>New Surgery Pavilion<br>(3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Admission" then%>
						<tr>
						<td align="center"><b>Admission for Surgery</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%>
						<br>The Preanesthesia Clinic nurse will call you with the time to check in.</td>
						<td align="center"><b>Surgery Center<br>New Surgery Pavilion<br>(2nd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Post-Op Surgeon" then%>
						<tr>
						<td align="center"><b>Post-Op Surgeon<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Kidney Care<br>Transplantation Clinic<br>(3rd floor)</td>
						</tr>
						<%end If%>
						<%
						objRS1.MoveNext
						Loop%>

						</table>
						<p>
						<b><u>What time should I arrive?</u></b>
						<br>A nurse from the Preanesthesia Clinic will call you by 5
p.m. the day before your surgery. The nurse will give you instructions and tell
you the exact time to arrive. Your arrival time depends on what other surgeries
are planned on the same day as your surgery. That is why we will not be able to
tell you your exact arrival time until the day before. If you are having
surgery on a Monday, the nurse will call you the Friday before. If you do not
hear from the Preanesthesia Clinic nurse by 5 p.m., please call 206-598-6334.
						<br>
						<br><b><u>How long will I be in the hospital?</u></b>
						<br>You are scheduled to stay in the hospital for 3 to 4 days.
						<br>
						<br><b><u>Going Home On The Same Day As Your Surgery:</u></b>
						<br>If you are going home on the same day as your surgery,
you must arrange for a responsible adult to drive you home and stay with you
for at least 24 hours after surgery. This person should be able to take you
home within 30 minutes of your discharge time. <b>Your surgery may be cancelled if you do not make these arrangements.</b>
We cannot discharge you to a taxi, bus, or other public transportation without
a responsible adult to ride with you.
						<br>
						<br><b><u>Should I stop taking my medications?</u></b>
						<br>Your surgeon or other health care provider will tell you
what medicines you should take or not take in the days and weeks before your
surgery. The Preanesthesia Clinic nurse, who calls you the day before your
surgery, will remind you which medicines to take or not take on the day of your
surgery. Please closely follow the instructions you receive.
						<br>
						<br><b><u>Where do I check in for surgery?</u></b>
						<br>
						<Table border=1 cellpadding="10" cellspacing="0" width="100%" ID="Table25">
						<tr>
							<td>Surgery Location</td>
							<td>Report to:</td>
							<td>Parking Notes</td>
						</tr>
						<tr>
							<td>UWMC Main Operating Room OR Surgery Pavilion Operating Room AND <b >you are checking in on the day of surgery</b></td>
							<td>Surgery Pavilion, Surgery Reception Center, 2<sup>nd</sup> floor, UWMC, 1959 NE Pacific; Seattle, Washington 98195</td>
							<td>If you park in the <b>Surgery Pavilion Garage</b>, take the
elevators from the garage to the 2nd floor (L2) of the Surgery Pavilion. Make a
right turn off the elevators. If you park in the <b >Triangle Garage</b>, you will enter UWMC lobby on the 3<sup>rd</sup>
floor. Turn left (east) and cross the Surgery Pavilion Sky Bridge. Take the
Surgery Pavilion elevators to the 2nd floor, and turn right off the elevators</td>
						</tr>
						<tr>
							<td>UWMC Main Operating Room OR Surgery Pavilion Operating Room AND <b >you are being admitted the day before surgery</b></td>
							<td>UWMC Admitting - 3<sup>rd</sup> floor; 1959 NE Pacific; Seattle, Washington 98195</td>
							<td>From the <b>Triangle Garage</b>, go to UWMC Admitting, inside the main entrance of UWMC. Admitting is at the back of the lobby</td>
						</tr>
						</table>
						<br><b><u>Should I follow any special instructions?</u></b>
						<br>Any special instructions will be included with this letter. All patients must:
						<ul>
						<li>Take a shower the night before and the morning of surgery. Use the special soap you received from your neck down. Use your own soap and shampoo on your face and hair.</li>
						<li><b>Do not eat or drink anything (not even water, candy or gum) after midnight the night before your surgery or in the morning before surgery (unless you are told otherwise).</b>
						Take any pills you have been told to take morning of surgery with small sips of water.</li>
						<li>Remove all jewelry. This includes body piercings.</li>
						<li>Please do not bring any valuables to UWMC.</li>
						</ul>
						<p>
						<br><b><u>What if I have insurance questions?</u></b>
						<br>If you have questions about who is covering your surgery, please call your Transplant Coordinator or your Patient Care Coordinator.

						<br>
						<br><b><u>How do I cancel my surgery?</u></b>
						<br>If you need to cancel or reschedule your surgery, please call your Transplant Coordinator or your Patient Care Coordinator.
						<br>
							<br><b><u>What will I need to arrange for after I leave the hospital?</u></b>
						<ul>
						<li>A ride home from the hospital.</li>
						<li>Someone to help care for you at home who can shop for food, prepare meals, take care of any pets, and do other household chores and run errands.</li>
						<li>Someone to help care for children or anyone else you normally care for.</li>
						<li>A ride to your follow-up appointment after surgery, if you will have a follow-up appointment.</li>
						</ul>
						<p>
						<br><b><u>Where can I get more information about?</u></b>
						<ul>
						<li>Scheduling appointments: Call your Patient Care Coordinator.</li>
						<li>Driving directions, hospital floor maps, parking, and shuttle/bus service: <u>http://uwmedicine.washington.edu/Patient-Care/Locations/UWMC/Campus/Getting-to-UW-Medical-Center/pages/default.aspx</u></li>
						<li>Hotels/Temporary Housing: <u>www.uwmcpatientfamilyhousing.org</u>.</li>
						</ul>
						<p>
						<br><b><u>Other helpful information:</u></b>
						<ul>
						<li>UWMC is a <b>fragrance-free facility</b>. Please do not use any scented products on the day of your appointments or surgery. This includes perfume, aftershave, and scented hair products, lotions, etc.</li>
						<li>Please <b>bring a photo ID, your insurance cards</b> with you to surgery and all of your appointments.</li>
						</ul>
						<p>
						Please call your Patient Care Coordinator if you have any questions this letter did not answer.
						<br>
						<br>Thank you for choosing the University of Washington Medical Center.
						<br>
						<br>
						<br>
						<br>
						<br>
						<br>
						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Patient Care Coordinator
						<br><%=objRSPCC("Phone")%>



					<%'Close and dereference database objects


						objRS1.Close
						Set objRS1 = Nothing


				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					objRS2.Close
					Set objRS2 = Nothing

			End If
			If  Request.Form("btnSubmit")="Create LTFU Letter" then
' *******************************************************************************************************
' * Step2: Display the letter for list of Tests  for Donors
' *******************************************************************************************************

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000
						objRS1.Fields.Append "AppointmentOther", adVarChar, 2000

        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50

        				objRS1.Fields.Append "PatientID", adInteger, 20


						'Open the recordset
						objRS1.Open




				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF


					If Request.Form("txtLetterSent"&objRS("ScheduleID"))=1 Then

						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))

								objRS1("Appointment") = objRS("TestName")
								objRS1("AppointmentOther") = objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If


				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing

				objRS1.Sort = "AppointDate , AppointTime "

				Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * from PatientDemographic where PatientID ="&objRS1("PatientID")&" ", Oconn, 1, 3

				Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				objRS2.Open "Select organ, FullName,NurseCoordID, Laboratory, NPI from qSummary where Organ<>'Liver' and PatientID ="&objRS1("PatientID")&" order by ReferralDate desc", Oconn, 1, 3

				Set objRSNC =  Server.CreateObject("ADODB.Recordset")
				objRSNC.Open "Select * from HeartEmployees where EmployeeID ='"&objRS2("NurseCoordID")&"' ", Oconn, 1, 3

							%>

					<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select* from Immunosup where (PatientID =" & objRS1("PatientID")&") and Category='TCell Inhibitor' and StopDate Is Null ", oConn, 1, 3%>
						<%if not objRS3.EOF then
							if objRS3("immuno")="Tac" then
							TcellInhibitor = "Tacrolimus"
							Elseif objRS3("immuno")="CSA" then
							TcellInhibitor = "Cyclosporin"
							Elseif objRS3("immuno")="Modified CSA" then
							TcellInhibitor = "Modified Cyclosporin"
							else
							TcellInhibitor = objRS3("immuno")
							End if
						end If%>
						<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
						objRS4.Open "Select* from Immunosup where (PatientID =" & objRS1("PatientID")&") and Category ='Antimetabolite' and StopDate Is Null ", oConn, 1, 3
						if not objRS4.EOF then
							if objRS4("immuno")="MMF" then
							Antimetabolite = "Cellcept"
							Elseif objRS4("immuno")="MMF Generic" then
							Antimetabolite = "Mycophenolate Mofetil"
							else
							Antimetabolite = objRS4("immuno")
							End if
						end If%>


						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table20">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<%=FormatDateTime(Date,1)%>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br><br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,
					    <p>
					    <br>This letter is to confirm your appointments at the University of Washington Medical Center for Post-<%=objRS2("Organ") %> transplant follow-up. <b>Some dietary restrictions may be required and will be noted with the tests listed below</b>.
						<br>Note: All UW Medicine clinics and hospitals will be asking patients
						to provide <b>photo identification and insurance information</b> at <i>each clinic visit</i> for identity verification purposes.
						<%PreviousDate=objRS1("AppointDate")%>
						<br>

						<br>
						<br>

						<%Do While Not objRS1.EOF %>

						<p>
						<%if  objRS1("Appointment") = "Nephrology Appoint"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Long Term Follow-up Clinic with Dr. <%=objRS2("FullName")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Long Term Follow-up Clinic with Dr. <%=objRS2("FullName")%></b>
							<%end If%>

						<ul>
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Surgeon Eval" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Surgeon Evaluation <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Surgeon Evaluation <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>Check into the Kidney Care Transplant Clinic which is located in Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators. You will be meeting with one of our transplant surgeons to discuss your medical condition.
						</li>
						</ul>
						<%end If%>
						<p>


						<%if Left(objRS1("Appointment"),9) = "LTFU Labs" or Left(objRS1("Appointment"),8) = "Standard" or Left(objRS1("Appointment"),7) = "Bx Labs"  then%>
							<br><b>Lab Draw</b>

						<ul>
						<li>To be done 2 weeks prior to clinic appointment at your local laboratory: <%if Len(objRS2("Laboratory"))>0 then response.Write objRS2("Laboratory") else response.Write "UWMC Lab Draw 3rd Floor"%></li>
						</ul>
						Your labs will include:
						<%if Request.Form("checkFasting")=1 then %>
						<br><li>Fasting lipid panel
						<br>Water only after dinner the night before your labs are drawn</li>
						<%end if %>
						<%if Request.Form("check24Urine")=1 then %>
						<br><br><li>24 Hour Urine
						<br>Containers for your urine collection can be picked up at your local lab or doctor's office. Begin your collection the day prior and bring it with you to your lab. Instructions are enclosed for your review.</li>
						<%end if %>
						<%if Request.Form("checkTrough")=1 then %>
						<br><br><li>Trough Levels
						<br>Please have your labs drawn prior to your morning dose of:
						<b><%if Len(TcellInhibitor)>0 and Len(Antimetabolite)>0 then response.Write TcellInhibitor&" and "&Antimetabolite else response.Write TcellInhibitor&""&Antimetabolite%></b></li>
						<%end if %>

						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Nutritional consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%end If%>

						<ul>
						<li>Meet with kidney transplant dietician. You will need to take the Pacific Elevators to the 7th floor of the Medical Center. You will then need to follow the signs to Nutrition Clinic, which is not far from the Pacific elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Bone Scan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4240</b>
							<%end If%>

						<ul>
						<li>Check-in at Nuclear Medicine, located near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Admitting" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Admitting (206)598-4310</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Admitting (206)598-4310</b>
							<%end If%>

						<ul>

						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk, you will be given an identification wrist band. After checking in please go to your appointments.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "EKG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206)598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206)598-7000</b>
							<%end If%>

						<ul>
						<li>Check-in at the Regional Heart Center located on the 3rd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Infusion" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infusion (206)598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infusion (206)598-4670</b>
							<%end If%>

						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then check-in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hydration" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hydration (206)598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hydration (206)598-4670</b>
							<%end If%>

						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then check-in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators to begin hydration. You will be transported to Radiology for your procedure and then back to Special Procedures Unit for completion of your hydration.</li>
						<li>Anticipate to be at the hospital for <%=objRS1("AppointmentOther") %>.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Chest CT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6214</b>
							<%end If%>

						<ul>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>

						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Dexa Scan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dexa Scan (Bone Density Screening)</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dexa Scan (Bone Density Screening)</b>
							<%end If%>

						<ul>
						<li>Check in to Roosevelt Radiology, on the 2nd floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.
						<br><b><u>Note:</u><i> do not take any Calcium supplements 24 hours prior to the Dexa Scan.</i></b></li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal Tx biopsy"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Transplant Biopsy (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Transplant Biopsy (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. After checking in please go to Radiology on the 2nd floor for the biopsy. Following the biopsy, you will be taken to 4 South (Special Procedures Unit) for 2-4 hours of observation and recovery. </li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "CXR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206)598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206)598-6200</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>



						<p>
						<%if objRS1("Appointment") = "PFTs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206)598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206)598-4265</b>
							<%end If%>

						<ul>
						<li>This test is performed in the Pulmonary Diagnostic Services lab. The lab is room EC 236, located on the 2nd floor of the Medical Center near the Emergency Room.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Iothalamate" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206)598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206)598-4240</b>
							<%end If%>

						<ul>
						<li>Please drink <b>20 ml of water per kilogram of body weight, or about 1-2 liters 90 minutes</b> before the scan.</li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about 4 hours.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "ECHO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206)598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206)598-7000</b>
							<%end If%>

						<ul>
						<li>Check-in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal CT" then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>


						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>


						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI" then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>


						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>


						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Abdominal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206)598-6211</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Cardiac Stress Test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206)598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206)598-4240</b>
							<%end If%>

						<ul>
						<li><b>Do not eat for 6 hours prior</b> to your cardiac stress study, water is OK.
						<br><b>Do not eat or drink any caffeine or "decaffeinated products 24 hours before</b> the stress study. This includes, coffee, "decaffeinated" coffee, tea (even herbal), hot chocolate, colas, or other soft drinks (i.e. Mountain Dew), chocolate, or cocoa.
						<br>Do <b>not smoke</b> cigarettes or cigars for <b>at least 4 hours</b> before the study.
						<br>If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study. <b>A full instruction sheet is enclosed for the cardiac stress study. Please read these instructions carefully, and follow the dietary restrictions.</b></li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end if %>


						<p>
						<%if objRS1("Appointment") = "Picc Port" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Port Test</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Port Test</b>
							<%end If%>

						<ul>
						<li>This test is done at UWMC Pulmonary Medicine. Check into the Medical Specialties Center located on the 3rd floor near the Cascade elevators. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Picc Placement" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Placement</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Placement</b>
							<%end If%>

						<ul>
						<li>Please check-in at the special procedure dept, located on the 4th floor of the medical center. Take the pacific elevators to the 4th floor. </li>
						</ul>
						<%end If%>

					<%PreviousDate=objRS1("AppointDate")
						objRS1.MoveNext
						Loop%>



						<br>

						<br>To reschedule your clinic appointment, please call me at 206-598-9071.
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>Jestine Quinto-Tila
						<br>Program Coordinator
						<p style="page-break-before: always">

						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table21">
						<tr><td width="70%">TRANSPLANT SERVICES<br>1959 NE Pacific Street, Box 356174<br>Seattle, WA 98195</td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>

						<font size="+1">TO PATIENT:</font>
						<br><br>
						<b>PLEASE GIVE THIS SHEET TO YOUR LAB WITH THE LAB SLIPS.</b>
						<br><br>
						<%objRS1.MoveFirst
						Do While Not objRS1.EOF %>
						<%if objRS1("Appointment") = "Nephrology Appoint" then%>
						<b>To be done 2 weeks prior to clinic appointment on: <%=objRS1("AppointDate")%></b>
						<%end If%>
						<%
						objRS1.MoveNext
						Loop%>
						<br>
						<br>Your labs will include:
						<%if Request.Form("checkFasting")=1 then %>
						<br><li>Fasting lipid panel
						<br>Water only after dinner the night before your labs are drawn</li>
						<%end if %>
						<%if Request.Form("check24Urine")=1 then %>
						<br><br><li>24 Hour Urine
						<br>Containers for your urine collection can be picked up at your local lab or doctor's office. Begin your collection the day prior and bring it with you to your lab. Instructions are enclosed for your review.</li>
						<%end if %>
						<%if Request.Form("checkTrough")=1 then %>
						<br><br><li>Trough Levels
						<br>Please have your labs drawn prior to your morning dose of:
						<b><%if Len(TcellInhibitor)>0 and Len(Antimetabolite)>0 then response.Write TcellInhibitor&" and "&Antimetabolite else response.Write TcellInhibitor&""&Antimetabolite%></b></li>
						<%end if %>

						<br><br><hr>
						<p>
						<font size="+1">TO LAB:</font>
						<br><br>
						<b>PLEASE PERFORM THE ATTACHED LABS AT YOUR FACILITY AND FAX RESULTS TO:</b>
						<%If not objRSNC.EOF then%>
						<center><p><b><%=objRSNC("EmployFname")&" "&objRSNC("EmployLname")%>, <%=objRSNC("Prefixe")%>
						<br>Phone: <%=objRSNC("Phone")%>
						<br>Fax: <%=objRSNC("Fax")%></b></center>
						<%end If%>
						<br>
						<br>Our mailing address is :
						<center><p>1959 NE Pacific Street
						<br>Box 356174
						<br>Seattle, WA 98195-6174</center>
						<br>
						<br>Ordering physician: Dr. <%=objRS2("FullName")%>, NPI: <%=objRS2("NPI")%>

						<center><p>Please continue to fax future lab results to Dr. <%=objRS2("FullName")%> at <font size="+1"><b>206-598-8740</b></font>
						<br>And to:
						</center>
					<%'Close and dereference database objects


						objRS1.Close
						Set objRS1 = Nothing

						objRS2.Close
						Set objRS2 = Nothing

						objRSNC.Close
						Set objRSNC = Nothing

						objRS3.Close
						Set objRS3 = Nothing

						objRS4.Close
						Set objRS4 = Nothing

						Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = objRS("PatientID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute

							Do While Not objRS1.EOF%>

								<%if objRS1("Referring") then%>
								<center><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%>
								<%if Len(objRS1("Address1"))>0 then response.Write "<br>"&objRS1("Address1")%>
								<%if Len(objRS1("Address2"))>0 then response.Write "<br>"&objRS1("Address2")%>
								<br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%></center>
								<%End If
								objRS1.MoveNext


							Loop%>
							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing


			End If


			If  Request.Form("btnSubmit")="LTFU UW Labs Letter" then
' *******************************************************************************************************
' * Step2: Display the letter for list of Tests  for Donors
' *******************************************************************************************************

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000
						objRS1.Fields.Append "AppointmentOther", adVarChar, 2000

        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50

        				objRS1.Fields.Append "PatientID", adInteger, 20


						'Open the recordset
						objRS1.Open




				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF


					If Request.Form("txtLetterSent"&objRS("ScheduleID"))=1 Then

						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))

								objRS1("Appointment") = objRS("TestName")
								objRS1("AppointmentOther") = objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If


				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing

				objRS1.Sort = "AppointDate , AppointTime "

				Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * from PatientDemographic where PatientID ="&objRS1("PatientID")&" ", Oconn, 1, 3

				Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				objRS2.Open "Select organ, FullName,NurseCoordID, Laboratory, NPI from qSummary where Organ<>'Liver' and PatientID ="&objRS1("PatientID")&" order by ReferralDate desc", Oconn, 1, 3

				Set objRSNC =  Server.CreateObject("ADODB.Recordset")
				objRSNC.Open "Select * from HeartEmployees where EmployeeID ='"&objRS2("NurseCoordID")&"' ", Oconn, 1, 3

							%>

					<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select* from Immunosup where (PatientID =" & objRS1("PatientID")&") and Category='TCell Inhibitor' and StopDate Is Null ", oConn, 1, 3%>
						<%if not objRS3.EOF then
							if objRS3("immuno")="Tac" then
							TcellInhibitor = "Tacrolimus"
							Elseif objRS3("immuno")="CSA" then
							TcellInhibitor = "Cyclosporin"
							Elseif objRS3("immuno")="Modified CSA" then
							TcellInhibitor = "Modified Cyclosporin"
							else
							TcellInhibitor = objRS3("immuno")
							End if
						end If%>
						<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
						objRS4.Open "Select* from Immunosup where (PatientID =" &objRS1("PatientID")&") and Category ='Antimetabolite' and StopDate Is Null ", oConn, 1, 3
						if not objRS4.EOF then
							if objRS4("immuno")="MMF" then
							Antimetabolite = "Cellcept"
							Elseif objRS4("immuno")="MMF Generic" then
							Antimetabolite = "Mycophenolate Mofetil"
							else
							Antimetabolite = objRS4("immuno")
							End if
						end If%>


						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table19">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<%=FormatDateTime(Date,1)%>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br><br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,
					    <p>
					    <br>This letter is to confirm your appointments at the University of Washington Medical Center for Post-<%=objRS2("Organ") %> transplant follow-up. <b>Some dietary restrictions may be required and will be noted with the tests listed below</b>.
						<br>Note: All UW Medicine clinics and hospitals will be asking patients
						to provide <b>photo identification and insurance information</b> at <i>each clinic visit</i> for identity verification purposes.
						<%PreviousDate=objRS1("AppointDate")%>
						<br>
						<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
						<br>
						<br>

						<%Do While Not objRS1.EOF %>

						<p>
						<%if  objRS1("Appointment") = "Nephrology Appoint"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Long Term Follow-up Clinic with Dr. <%=objRS2("FullName")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Long Term Follow-up Clinic with Dr. <%=objRS2("FullName")%></b>
							<%end If%>

						<ul>
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Surgeon Eval" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Surgeon Evaluation <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Surgeon Evaluation <%=objRSPCC("Phone")%></b>
							<%end If%>

						<ul>
						<li>Check into the Kidney Care Transplant Clinic which is located in Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators. You will be meeting with one of our transplant surgeons to discuss your medical condition.
						</li>
						</ul>
						<%end If%>
						<p>

						<%if Left(objRS1("Appointment"),9) = "LTFU Labs" or Left(objRS1("Appointment"),8) = "Standard" or Left(objRS1("Appointment"),7) = "Bx Labs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206)598-6153</b>
							<%end If%>

						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>

						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Nutritional consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%end If%>

						<ul>
						<li>Meet with kidney transplant dietician. You will need to take the Pacific Elevators to the 7th floor of the Medical Center. You will then need to follow the signs to Nutrition Clinic, which is not far from the Pacific elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Bone Scan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-4240</b>
							<%end If%>

						<ul>
						<li>Check-in at Nuclear Medicine, located near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Infusion" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infusion (206)598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infusion (206)598-4670</b>
							<%end If%>

						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then check-in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hydration" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hydration (206)598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hydration (206)598-4670</b>
							<%end If%>

						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then check-in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators to begin hydration. You will be transported to Radiology for your procedure and then back to Special Procedures Unit for completion of your hydration.</li>
						<li>Anticipate to be at the hospital for <%=objRS1("AppointmentOther") %>.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Picc Port" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Port Test</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Port Test</b>
							<%end If%>

						<ul>
						<li>This test is done at UWMC Pulmonary Medicine. Check into the Medical Specialties Center located on the 3rd floor near the Cascade elevators. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Picc Placement" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Placement</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Placement</b>
							<%end If%>

						<ul>
						<li>Please check-in at the special procedure dept, located on the 4th floor of the medical center. Take the pacific elevators to the 4th floor. </li>
						</ul>
						<%end If%>
						<p>

						<%if objRS1("Appointment") = "EKG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206)598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206)598-7000</b>
							<%end If%>

						<ul>
						<li>Check-in at the Regional Heart Center located on the 3rd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Chest CT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6214</b>
							<%end If%>

						<ul>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>

						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal Tx biopsy"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Transplant Biopsy (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Transplant Biopsy (206)598-6211</b>
							<%end If%>

						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. After checking in please go to Radiology on the 2nd floor for the biopsy. Following the biopsy, you will be taken to 4 South (Special Procedures Unit) for 2-4 hours of observation and recovery. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206)598-6211</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>



						<%if objRS1("Appointment") = "Abdominal CT" then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>


						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>


						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI" then



							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206)598-6214</b>
							<%end If%>

						<ul>


						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg, Benadryl 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>


						<%end If%>


						<p>
						<%if objRS1("Appointment") = "Dexa Scan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dexa Scan (Bone Density Screening)</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dexa Scan (Bone Density Screening)</b>
							<%end If%>

						<ul>
						<li>Check in to Roosevelt Radiology, on the 2nd floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.
						<br><b><u>Note:</u><i> do not take any Calcium supplements 24 hours prior to the Dexa Scan.</i></b></li>
						<li>The UWMC Roosevelt Shuttle departs from the UWMC, across the main entrance on NE Pacific Street above the Triangle Garage, every 15 minutes beginning at 6am until its last run at 6:15pm.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "CXR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206)598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206)598-6200</b>
							<%end If%>

						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "ECHO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206)598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206)598-7000</b>
							<%end If%>

						<ul>
						<li>Check-in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PFTs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206)598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206)598-4265</b>
							<%end If%>

						<ul>
						<li>This test is performed in the Pulmonary Diagnostic Services lab. The lab is room EC 236, located on the 2nd floor of the Medical Center near the Emergency Room.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Iothalamate" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206)598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206)598-4240</b>
							<%end If%>

						<ul>
						<li>Please drink <b>20 ml of water per kilogram of body weight, or about 1-2 liters 90 minutes</b> before the scan.</li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about 4 hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Admitting" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Admitting (206)598-4310</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Admitting (206)598-4310</b>
							<%end If%>

						<ul>

						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk, you will be given an identification wrist band. After checking in please go to your appointments.</li>
						</ul>
						<%end If%>

						<p>
						<%if objRS1("Appointment") = "Cardiac Stress Test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206)598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206)598-4240</b>
							<%end If%>

						<ul>
						<li><b>Do not eat for 6 hours prior</b> to your cardiac stress study, water is OK.
						<br><b>Do not eat or drink any caffeine or "decaffeinated products 24 hours before</b> the stress study. This includes, coffee, "decaffeinated" coffee, tea (even herbal), hot chocolate, colas, or other soft drinks (i.e. Mountain Dew), chocolate, or cocoa.
						<br>Do <b>not smoke</b> cigarettes or cigars for <b>at least 4 hours</b> before the study.
						<br>If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study. <b>A full instruction sheet is enclosed for the cardiac stress study. Please read these instructions carefully, and follow the dietary restrictions.</b></li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end if %>





					<%PreviousDate=objRS1("AppointDate")
						objRS1.MoveNext
						Loop%>



						<br>

						<br>To reschedule your clinic appointment, please call me at 206-598-9071.
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>Jestine Quinto-Tila
						<br>Program Coordinator


					<%'Close and dereference database objects


						objRS1.Close
						Set objRS1 = Nothing

						objRS2.Close
						Set objRS2 = Nothing

						objRSNC.Close
						Set objRSNC = Nothing

						objRS3.Close
						Set objRS3 = Nothing

						objRS4.Close
						Set objRS4 = Nothing



				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing


			End If

			If  Request.Form("btnSubmit")="General Surgery Letter" then
' *******************************************************************************************************
' * Step2: Display the letter for list of Tests
' *******************************************************************************************************

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000
						objRS1.Fields.Append "AppointmentOther", adVarChar, 2000

        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50

        				objRS1.Fields.Append "PatientID", adInteger, 20


						'Open the recordset
						objRS1.Open




				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF


					If Request.Form("txtLetterSent"&objRS("ScheduleID"))=1 Then

						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))

								objRS1("Appointment") = objRS("TestName")
								objRS1("AppointmentOther") = objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If


				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing

				objRS1.Sort = "AppointDate , AppointTime "

				Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * from PatientDemographic where PatientID ="&objRS1("PatientID")&" ", Oconn, 1, 3


				Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				objRS2.Open "Select* from max_adm.qHeartTestToSchedule where PatientID="&objRS1("PatientID")&" and DateScheduled Is NOT Null and  TestName='Admission' order by DateScheduled desc ", oConn, 1, 3
							%>

					<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table26">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<%=FormatDateTime(Date,1)%>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>U#: <%=objRS("HospitalNum")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
						<br>This letter contains information about the surgery you are scheduled for at the University of Washington Medical Center (UWMC). Please read this letter carefully so that you know what to expect and how to prepare.
						Your surgeon's name is: <b><%=objRS2("Orderor")%>, MD</b>.
						<br>
						<br>Your surgery plan is as follows:
						<br>




						<Table border=1 cellpadding="10" cellspacing="0" width="100%" ID="Table27">
						<th>Appointment Name</th>
						<th>DATE</th>
						<th>TIME</th>
						<th>Place</th>

							<%Do While Not objRS1.EOF %>

						<%if objRS1("Appointment") = "Pre-Op Surgeon" then%>
						<tr>
						<td align="center"><b>Pre-Op Surgeon<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical<br>Specialties Clinic<br>(3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Anesthesiology Appoint" then%>
						<tr>
						<td align="center"><b>Anesthesiology<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Pre-Anesthesiology Clinic<br>New Surgery Pavilion<br>(3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Admission" then%>
						<tr>
						<td align="center"><b>Admission for Surgery</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%>
						<br>The Preanesthesia Clinic nurse will call you with the time to check in.</td>
						<td align="center"><b>Surgery Center<br>New Surgery Pavilion<br>(2nd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Post-Op Surgeon" then%>
						<tr>
						<td align="center"><b>Post-Op Surgeon<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical<br>Specialties Clinic<br>(3rd floor)</td>
						</tr>
						<%end If%>
						<%
						objRS1.MoveNext
						Loop%>

						</table>
						<p>
						<b><u>What time should I arrive?</u></b>
						<br>A nurse from the Preanesthesia Clinic will call you by 5
p.m. the day before your surgery. The nurse will give you instructions and tell
you the exact time to arrive. Your arrival time depends on what other surgeries
are planned on the same day as your surgery. That is why we will not be able to
tell you your exact arrival time until the day before. If you are having
surgery on a Monday, the nurse will call you the Friday before. If you do not
hear from the Preanesthesia Clinic nurse by 5 p.m., please call 206-598-6334.
						<br>
						<br><b><u>How long will I be in the hospital?</u></b>
						<br>You are scheduled to stay in the hospital for <%=objRS2("Other")%>.
						<br>
						<br><b><u>Going Home On The Same Day As Your Surgery:</u></b>
						<br>If you are going home on the same day as your surgery,
you must arrange for a responsible adult to drive you home and stay with you
for at least 24 hours after surgery. This person should be able to take you
home within 30 minutes of your discharge time. <b>Your surgery may be cancelled if you do not make these arrangements.</b>
We cannot discharge you to a taxi, bus, or other public transportation without
a responsible adult to ride with you.
						<br>
						<br><b><u>Should I stop taking my medications?</u></b>
						<br>Your surgeon or other health care provider will tell you
what medicines you should take or not take in the days and weeks before your
surgery. The Preanesthesia Clinic nurse, who calls you the day before your
surgery, will remind you which medicines to take or not take on the day of your
surgery. Please closely follow the instructions you receive.
						<br>
						<br><b><u>Where do I check in for surgery?</u></b>
						<br>
						<Table border=1 cellpadding="10" cellspacing="0" width="100%" ID="Table28">
						<tr>
							<td>Surgery Location</td>
							<td>Report to:</td>
							<td>Parking Notes</td>
						</tr>
						<tr>
							<td>UWMC Main Operating Room OR Surgery Pavilion Operating Room AND <b >you are checking in on the day of surgery</b></td>
							<td>Surgery Pavilion, Surgery Reception Center, 2<sup>nd</sup> floor, UWMC, 1959 NE Pacific; Seattle, Washington 98195</td>
							<td>If you park in the <b>Surgery Pavilion Garage</b>, take the
elevators from the garage to the 2nd floor (L2) of the Surgery Pavilion. Make a
right turn off the elevators. If you park in the <b >Triangle Garage</b>, you will enter UWMC lobby on the 3<sup>rd</sup>
floor. Turn left (east) and cross the Surgery Pavilion Sky Bridge. Take the
Surgery Pavilion elevators to the 2nd floor, and turn right off the elevators</td>
						</tr>
						<tr>
							<td>UWMC Main Operating Room OR Surgery Pavilion Operating Room AND <b >you are being admitted the day before surgery</b></td>
							<td>UWMC Admitting - 3<sup>rd</sup> floor; 1959 NE Pacific; Seattle, Washington 98195</td>
							<td>From the <b>Triangle Garage</b>, go to UWMC Admitting, inside the main entrance of UWMC. Admitting is at the back of the lobby</td>
						</tr>
						</table>
						<br><b><u>Should I follow any special instructions?</u></b>
						<br>Any special instructions will be included with this letter. All patients must:
						<ul>
						<li>Take a shower the night before and the morning of surgery. Use the special soap you received from your neck down. Use your own soap and shampoo on your face and hair.</li>
						<li><b>Do not eat or drink anything (not even water, candy or gum) after midnight the night before your surgery or in the morning before surgery (unless you are told otherwise).</b>
						Take any pills you have been told to take morning of surgery with small sips of water.</li>
						<li>Remove all jewelry. This includes body piercings.</li>
						<li>Please do not bring any valuables to UWMC.</li>
						</ul>
						<p>
						<br><b><u>What if I have insurance questions?</u></b>
						<br>If you have questions about whether your insurance
company has authorized (approved) your surgery, or if your medical insurance
has recently changed, call your Patient Care Coordinator. UWMC will contact
your insurance company if pre-approval for your surgery is needed. Please
contact your insurance company directly if you have questions about your
benefits.

						<br>
						<br><b><u>How do I cancel my surgery?</u></b> If you need to cancel or reschedule your surgery, and
						<ul>
						<li><b>you are calling later than noo the day before surgery or on the day of surgery</b>, please call the Operating Room front desk at 206-598-4270.</li>
						<li><b>you are calling any time before noon the day before surgery</b>, please call your Patient Care Coordinator.</li>
						</ul>
						<p>
							<br><b><u>What will I need to arrange for after I leave the hospital?</u></b>
						<ul>
						<li>Cash/Charge Card/Check to pay for discharge medicines.</li>
						<li>A ride home from the hospital.</li>
						<li>Someone to help care for you at home who can shop for food, prepare meals, take care of any pets, and do other household chores and run errands.</li>
						<li>Someone to help care for children or anyone else you normally care for.</li>
						<li>A ride to your follow-up appointment after surgery, if you will have a follow-up appointment.</li>
						</ul>
						<p>
						<br><b><u>Where can I get more information about?</u></b>
						<ul>
						<li>Scheduling appointments: Call your Patient Care Coordinator.</li>
						<li>Driving directions, hospital floor maps, parking, and shuttle/bus service: <u>http://uwmedicine.washington.edu/Patient-Care/Locations/UWMC/Campus/Getting-to-UW-Medical-Center/pages/default.aspx</u></li>
						<li>Hotels/Temporary Housing: <u>www.uwmcpatientfamilyhousing.org</u>.</li>
						</ul>
						<p>
						<br><b><u>Other helpful information:</u></b>
						<ul>
						<li>UWMC is a <b>fragrance-free facility</b>. Please do not use any scented products on the day of your appointments or surgery. This includes perfume, aftershave, and scented hair products, lotions, etc.</li>
						<li>Please <b>bring a photo ID, your insurance cards, and insurance co-pays</b> with you to surgery and all of your appointments.</li>
						</ul>
						<p>
						Please call your Patient Care Coordinator if you have any questions this letter did not answer.
						<br>
						<br>Thank you for choosing the University of Washington Medical Center.
						<br>
						<br>
						<br>
						<br>
						<br>
						<br>
						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Patient Care Coordinator
						<br><%=objRSPCC("Phone")%>



					<%'Close and dereference database objects


						objRS1.Close
						Set objRS1 = Nothing


				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					objRS2.Close
					Set objRS2 = Nothing

			End If

			If  Request.Form("btnSubmit")="Recipient Tx Letter" then
' *******************************************************************************************************
' * Step2: Display the letter for list of Tests  for Donors
' *******************************************************************************************************

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000
						objRS1.Fields.Append "AppointmentOther", adVarChar, 2000

        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50

        				objRS1.Fields.Append "PatientID", adInteger, 20


						'Open the recordset
						objRS1.Open




				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qHeartTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF


					If Request.Form("txtLetterSent"&objRS("ScheduleID"))=1 Then

						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))

								objRS1("Appointment") = objRS("TestName")
								objRS1("AppointmentOther") = objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If


				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing

				objRS1.Sort = "AppointDate , AppointTime "

				Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * from PatientDemographic where PatientID ="&objRS1("PatientID")&" ", Oconn, 1, 3


				Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				objRS2.Open "Select* from max_adm.qHeartTestToSchedule where PatientID="&objRS1("PatientID")&" and DateScheduled Is NOT Null and  TestName='Admission' order by DateScheduled desc ", oConn, 1, 3
							%>

					<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table22">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<%=FormatDateTime(Date,1)%>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>U#: <%=objRS("HospitalNum")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
						<br>This letter contains information about the surgery you are scheduled for at the University of Washington Medical Center (UWMC). Please read this letter carefully so that you know what to expect and how to prepare.
						Your surgeon's name is: <b><%=objRS2("Orderor")%>, MD</b>.
						<br>
						<br>Your surgery plan is as follows:
						<br>




						<Table border=1 cellpadding="10" cellspacing="0" width="100%" ID="Table17">
						<th>Appointment Name</th>
						<th>DATE</th>
						<th>TIME</th>
						<th>Place</th>

							<%Do While Not objRS1.EOF %>
						<%if objRS1("Appointment") = "Blood draw" then%>
						<tr>
						<td align="center"><b>Blood Draw<br>No restrictions with diet or meds</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Blood Draw<br>(3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Pre-Op Surgeon" then%>
						<tr>
						<td align="center"><b>Pre-Op Surgeon<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Kidney Care<br>Transplantation Clinic<br>(3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Anesthesiology Appoint" then%>
						<tr>
						<td align="center"><b>Anesthesiology<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Pre-Anesthesiology Clinic<br>New Surgery Pavilion<br>(3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Admission" then%>
						<tr>
						<td align="center"><b>Admission for Surgery</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%>
						<br>The Preanesthesia Clinic nurse will call you with the time to check in.</td>
						<td align="center"><b>Surgery Center<br>New Surgery Pavilion<br>(2nd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Nephrology Appoint" then%>
						<tr>
						<td align="center"><b>Pre-OP Nephrology<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Kidney Care<br>Transplantation Clinic<br>(3rd floor)</td>
						</tr>
						<%end If%>
						<%
						objRS1.MoveNext
						Loop%>

						</table>
						<p>
						<b><u>What time should I arrive?</u></b>
						<br>A nurse from the Preanesthesia Clinic will call you by 5
p.m. the day before your surgery. The nurse will give you instructions and tell
you the exact time to arrive. Your arrival time depends on what other surgeries
are planned on the same day as your surgery. That is why we will not be able to
tell you your exact arrival time until the day before. If you are having
surgery on a Monday, the nurse will call you the Friday before. If you do not
hear from the Preanesthesia Clinic nurse by 5 p.m., please call 206-598-6334.
						<br>
						<br><b><u>How long will I be in the hospital?</u></b>
						<br>You are scheduled to stay in the hospital for 4 days.
						<br>

						<br><b><u>Should I stop taking my medications?</u></b>
						<br>Your surgeon or other health care provider will tell you
what medicines you should take or not take in the days and weeks before your
surgery. The Preanesthesia Clinic nurse, who calls you the day before your
surgery, will remind you which medicines to take or not take on the day of your
surgery. Please closely follow the instructions you receive.
						<br>
						<br><b><u>Where do I check in for surgery?</u></b>
						<br>
						<Table border=1 cellpadding="10" cellspacing="0" width="100%" ID="Table23">
						<tr>
							<td>Surgery Location</td>
							<td>Report to:</td>
							<td>Parking Notes</td>
						</tr>
						<tr>
							<td>UWMC Main Operating Room OR Surgery Pavilion Operating Room AND <b >you are checking in on the day of surgery</b></td>
							<td>Surgery Pavilion, Surgery Reception Center, 2<sup>nd</sup> floor, UWMC, 1959 NE Pacific; Seattle, Washington 98195</td>
							<td>If you park in the <b>Surgery Pavilion Garage</b>, take the
elevators from the garage to the 2nd floor (L2) of the Surgery Pavilion. Make a
right turn off the elevators. If you park in the <b >Triangle Garage</b>, you will enter UWMC lobby on the 3<sup>rd</sup>
floor. Turn left (east) and cross the Surgery Pavilion Sky Bridge. Take the
Surgery Pavilion elevators to the 2nd floor, and turn right off the elevators</td>
						</tr>
						<tr>
							<td>UWMC Main Operating Room OR Surgery Pavilion Operating Room AND <b >you are being admitted the day before surgery</b></td>
							<td>UWMC Admitting - 3<sup>rd</sup> floor; 1959 NE Pacific; Seattle, Washington 98195</td>
							<td>From the <b>Triangle Garage</b>, go to UWMC Admitting, inside the main entrance of UWMC. Admitting is at the back of the lobby</td>
						</tr>
						</table>
						<br><b><u>Should I follow any special instructions?</u></b>
						<br>Any special instructions will be included with this letter. All patients must:
						<ul>
						<li>Take a shower the night before and the morning of surgery. Use the special soap you received from your neck down. Use your own soap and shampoo on your face and hair.</li>
						<li><b>Do not eat or drink anything (not even water, candy or gum) after midnight the night before your surgery or in the morning before surgery (unless you are told otherwise).</b>
						Take any pills you have been told to take morning of surgery with small sips of water.</li>
						<li>Remove all jewelry. This includes body piercings.</li>
						<li>Please do not bring any valuables to UWMC.</li>
						</ul>
						<p>
						<br><b><u>What if I have insurance questions?</u></b>
						<br>If you have questions about whether your insurance
company has authorized (approved) your surgery, or if your medical insurance
has recently changed, call your Patient Care Coordinator. UWMC will contact
your insurance company if pre-approval for your surgery is needed. Please
contact your insurance company directly if you have questions about your
benefits.
						<br>
						<br><b><u>How do I cancel my surgery?</u></b>
						<br>If you need to cancel or reschedule your surgery, please call your Transplant Coordinator or your Patient Care Coordinator.
						<p>
							<br><b><u>What will I need to arrange for after I leave the hospital?</u></b>
						<ul>
						<li>Cash/Charge Card/Check to pay for discharge medicines.</li>
						<li>A ride home from the hospital.</li>
						<li>Someone to help care for you at home who can shop for food, prepare meals, take care of any pets, and do other household chores and run errands.</li>
						<li>Someone to help care for children or anyone else you normally care for.</li>
						<li>A ride to your follow-up appointments after surgery.</li>
						</ul>
						<p>
						<br><b><u>Where can I get more information about?</u></b>
						<ul>
						<li>Scheduling appointments: Call your Transplant Coordinator.</li>
						<li>Driving directions, hospital floor maps, parking, and shuttle/bus service: <u>http://uwmedicine.washington.edu/Patient-Care/Locations/UWMC/Campus/Getting-to-UW-Medical-Center/pages/default.aspx</u></li>
						<li>Hotels/Temporary Housing: <u>www.uwmcpatientfamilyhousing.org</u>.</li>
						</ul>
						<p>
						<br><b><u>Other helpful information:</u></b>
						<ul>
						<li>UWMC is a <b>fragrance-free facility</b>. Please do not use any scented products on the day of your appointments or surgery. This includes perfume, aftershave, and scented hair products, lotions, etc.</li>
						<li>Please <b>bring a photo ID, your insurance cards, and insurance co-pays</b> with you to surgery and all of your appointments.</li>
						</ul>
						<p>
						Please call your Patient Care Coordinator if you have any questions this letter did not answer.
						<br>
						<br>Thank you for choosing the University of Washington Medical Center.
						<br>
						<br>
						<br>
						<br>
						<br>
						<br>
						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Patient Care Coordinator
						<br><%=objRSPCC("Phone")%>



					<%'Close and dereference database objects


						objRS1.Close
						Set objRS1 = Nothing


				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					objRS2.Close
					Set objRS2 = Nothing

			End If


			Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
							if Request.Form("txtSchedulorID")="1" then
							objRS1.Open "Select* from max_adm.qHeartTestToSchedule where ( LetterSent=0 ) and  LetterNotNeeded=0 and DateCancelled IS NULL  and ScheduledBy="&Request.Form("txtSchedulorID")&" ", oConn, 1, 3
							Else
							objRS1.Open "Select* from max_adm.qHeartTestToSchedule where ( LetterSent=0 ) and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled IS NOT NULL and ScheduledBy="&Request.Form("txtSchedulorID")&" ", oConn, 1, 3
							End IF
					Else
				objRS1.Open "Select* from max_adm.qHeartTestToSchedule where DateScheduled Is NOT Null and ( LetterSent=0)  and LetterNotNeeded=0 and DateCancelled IS NULL and  (ScheduledBy<>1 or ScheduledBy Is Null)", oConn, 1, 3
						End If

				Do While not objRS1.EOF
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TestScheduling SET "

					'Add the value to the SQL string
					strSQL = strSQL & "PatientID = "& CStr(objRS1("PatientID"))
					If Request.Form("txtLetterSent"&objRS1("ScheduleID"))=1 Then
					strSQL = strSQL & ", LetterSent = 1 "
					End If



					'Set the Where clause
					strSQL = strSQL & " Where (ScheduleID =" & objRS1("ScheduleID")&") "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing


					objRS1.MoveNext
					Loop

				objRS1.Close
				Set objRS1 = Nothing

					objRSPCC.Close
					Set objRSPCC = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
