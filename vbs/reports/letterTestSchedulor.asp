<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859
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
					Dim objRS1bis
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
					Dim HadStressTest
					HadStressTest = 0

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set objRSPCC =  Server.CreateObject("ADODB.Recordset")
					objRSPCC.Open "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3
                    
					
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
							objRS1.Open "Select* from max_adm.qTestToSchedule where ( LetterSent=0 ) and  LetterNotNeeded=0 and DateCancelled IS NULL  and ScheduledBy="&Request.Form("txtSchedulorID")&" ", oConn, 1, 3
							Else
							objRS1.Open "Select* from max_adm.qTestToSchedule where ( LetterSent=0 ) and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled IS NOT NULL and ScheduledBy="&Request.Form("txtSchedulorID")&" ", oConn, 1, 3
							End IF
					Else
				objRS1.Open "Select* from max_adm.qTestToSchedule where DateScheduled Is NOT Null and ( LetterSent=0)  and LetterNotNeeded=0 and DateCancelled IS NULL and  (ScheduledBy<>1 or ScheduledBy Is Null)", oConn, 1, 3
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
				
		
				
		If Request.Form("btnSubmit")="Create Pre-L Letter" or Request.Form("btnSubmit")="Create New Pre-L Letter" or Request.Form("btnSubmit")="Create Surgery Letter"  then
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
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and  DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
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
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<hr>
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
						<%if objRS1("Appointment") = "Tx Surgical Consult" or objRS1("Appointment") = "Tx Surgeon Talk" or objRS1("Appointment") = "Tx Surgeon Eval" then%>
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
								strSQL3 = "Select * from max_adm.qTestToSchedule where   LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled IS NOT NULL and ScheduledBy="&Request.Form("txtSchedulorID")&" "
								Else
								strSQL3 = "Select * from max_adm.qTestToSchedule where  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled IS NOT NULL and  (ScheduledBy<>1 or ScheduledBy Is Null) "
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
						<br>The Pre-Anesthesia Clinic staff will call you the day before your surgery to tell you when to come to the hospital and where to report. If you do not have a way to receive this information, please call the Pre-Anesthesia Clinic at 206-598-6334 <u>no earlier than 4:00PM the day before your surgery</u>.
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
						<br>If you have questions about authorization, or if your medical insurance has recently changed, please contact the liver transplant patient care coordinator at <%=objRSPCC("Phone")%>
						<br>
						<br><b>Any further questions or concerns?</b>
						<br>Please contact the patient care coordinator at <%=objRSPCC("Phone")%>. 
						<br><br>
							<br>Sincerely,
						
						<br>
						<br>
						<br>
						
						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Liver <%=objRSPCC("Title")%>
						<br>University of Washington Medical Center
						<br>Phone: <%=objRSPCC("Phone")%>
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)		
					
				<%ElseIf Request.Form("btnSubmit")="Create Pre-L Letter" or Request.Form("btnSubmit")="Create New Pre-L Letter"  then%>
					
						<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
					    <%If Request.Form("btnSubmit")="Create New Pre-L Letter" then %>
					
						<br>This letter is to confirm your appointment in the liver transplant clinic and your pre-clinic blood draw at the University of Washington Medical Center. This letter contains important information. Please read it carefully and contact me if you have any questions or concerns.
						 <br>
						 <br>Please <b>call patient registration</b> at 206-598-4388 or toll-free at 1-800-283-6185, unless you already pre-registered at the time of scheduling. In addition, you must <b>bring your primary support person(s)</b> to this appointment, such as a spouse, partner, relative, friend, etc. You are required to <b>show photo identification and proof of insurance</b> at the front desk. In order to insure proper billing, you need to notify us of any changes in your insurance benefits. It's your responsibility to provide us with updated information as soon as your insurance benefits change. For general insurance questions, you can contact patient financial services at 206-598-4320. Furthermore, they are located on the third floor of the Medical Center in EA-310 and are open Monday through Friday from 8:00am to 4:30pm. Enclosed are directions to the hospital and parking areas. There are two patient/visitor garages: the triangle parking garage and the surgery pavilion garage. Also, valet parking is available near the main hospital entrance. Partial validation, or reduced-rate parking, is available for all three methods. Remember to <b>have your parking validated</b> when you check in at the clinic reception desk.
						<br>
						<br><b>Patient Information/Medication History Forms:</b> Please fill out both of these forms and bring them with you to your appointment. Make sure to include strength and dosage for both prescription and over-the-counter medications. Please include current pharmacy information as well.
						<br>
						<br><b>3-day Food Record for Patients with Liver Disease Form:</b> Please complete the 3-day dietary record included in this package.
						<br />
						<br />
						<%end if %>
						<%If Request.Form("btnSubmit")="Create Pre-L Letter" then %>
						<br>This letter is to confirm your appointments at the University of Washington Medical Center for pre-liver transplant follow-up <b>and we require that you bring this letter each day of your appointments.</b>
						 All UW Medicine clinics and hospitals will be asking patients 
						to provide <b>photo identification and insurance information</b> at <i>each clinic visit</i> for identity.
						
						<br>
						<br><b><i>Important financial information:</i> In order to insure proper billing, you will need to notify us if there has been any change in your insurance benefits. If your insurance benefits have changed <u>or</u> if you need 
						a referral from your primary physician to see a specialist, it is your responsibility to request the referral and provide us with any/all the updated information. **Remember <u>if</u> your insurance requires a referral they <u>do</u> have expiration dates and will need to be renewed. 
						For insurance questions please contact your Patient Financial Coordinator at 206-598-6083.</b>
						<br>
						<br>
						<%end if %>
							
						<%PreviousDate=objRS1("AppointDate")%>
						
						<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
						<br>
						<br>
						<%Do While Not objRS1.EOF %>
						<p>
						<%if objRS1("Appointment") = "LVWBP,LVWSR 1st/2nd ABO/RH" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Function Tests & 1st/2nd Blood Typing (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Function Tests & 1st/2nd Blood Typing (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "LVWBP,LVWSR 1st ABO/RH" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Function Tests & 1st Blood Typing (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Function Tests & 1st Blood Typing (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Carotid Dopplers" or  objRS1("Appointment") = "Lower Extremity Arterial Doppler Study" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4449</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4449</b>
							<%end If%>
							
						<ul>
						<li>Check in to the Vascular Laboratory on the 1st floor of the Surgery Pavilion. Please arrive 5 minutes before your scheduled appointment.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Molina Vascular"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Vascular Study (206) 598-4449</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Vascular Study (206) 598-4449</b>
							<%end If%>
							
						<ul>
						<li>Check in to the Vascular Laboratory on the 1st floor of the Surgery Pavilion. Please arrive 5 minutes before your scheduled appointment.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Liver Bx-Transjugular" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transjugular Liver Biopsy (206) 598-6209</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transjugular Liver Biopsy (206) 598-6209</b>
							<%end If%>
							
						<ul>
						<li><b>Have <u>nothing to eat or drink</u> after midnight.</b> Take any prescribed medications with a little bit of water.</li>
						<li>If you are diabetic, take half of your normal AM dose of insulin. The nurse will monitor your blood sugar on 4 South.</li>
						<li>You will need someone to drive you home after your liver biopsy.</li>
						<li>Check into or return to the front desk at Radiology for the Transjugular liver biopsy. Following the biopsy, you will be taken to 4 South (Special Procedures Unit) for 4 hours of observation and recovery. <b><u>Note:</u> <i>the person responsible for your transportation may call 4 South
						directly for an approximate time that you will be discharged from the unit. The telephone number is: (206) 598-4670.</i></b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "SCCA Lung Nodule"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lung Nodule (SCCA)</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lung Nodule (SCCA)</b>
							<%end If%>
							
						<ul>
						<li>Check in 15 minutes prior to your appointment to prepare you for your visit with your provider.</li>
						<li>Go to Seattle Cancer Care Alliance (SCCA) located on 825 Eastlake Avenue E. for this appointment. 
						<li>For direction, please visit the website at www.seattlecca.org</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "1st ABO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 1st Blood Typing (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 1st Blood Typing (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "2nd ABO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 2nd Blood Typing (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 2nd Blood Typing (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PEth" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Fat Soluble Vitamins for PSC/PBC" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Fat Soluble Vitamins for PSC/PBC (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Fat Soluble Vitamins for PSC/PBC (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CT KUB" then
									
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")&" "&objRS1("AppointmentOther")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")&" "&objRS1("AppointmentOther")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center. It should take about a half hour to run the test.</li>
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
						<li>Check in at the Diabetes Care Center, on the 2nd floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Endocrine Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Endocrine Consult</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Endocrine Consult</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Endocrine and Diabetes Care Center, on the 2nd floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Molina Labs"  or objRS1("Appointment") = "PSA" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Serology" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "PET CT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pet CT Exam</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pet CT Exam</b>
							<%end If%>
							
						<ul>
						<li>Do not eat or drink anything besides water starting 12 hours before your appointment. You should try to have a low carbohydrate meal as your last meal before you begin your fast. </li>
						<li>Drink 6 to 8 glasses of water the day before the exam, and several on the day of the exam to prevent dehydration. </li>
						<li>If you are DIABETIC, please call to discuss diet and medication instructions with our staff at 206-598-4240 as soon as possible.  Unless otherwise instructed, you may take your prescribed medications (except cough syrup) on the day of your exam if they can be tolerated on an empty stomach.</li>
						<li>You should expect to be in the Medical Imaging Department for about two and a half to three hours for your PET/CT scan.</li>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Quantiferon Blood Test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Quantiferon Blood Test (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Quantiferon Blood Test (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hydration" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hydration (206) 598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hydration (206) 598-4670</b>
							<%end If%>
							
						<ul>
						<li>Please check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators to begin hydration. You will be transported to Radiology for your procedure and then back to Special Procedures Unit for completion of your hydration.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Coronary Angio" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Coronary Angiogran Scan (206) 598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Coronary Angiogran Scan (206) 598-6200</b>
							<%end If%>
							
						<ul>
						<li>Please note the important dietary instructions sheet enclosed with your letter.</li>
						<li>Check in at the Cardiology Diagnostic Center, on 3rd floor of the Medical Center across from the main entrance.</li>
						
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Blood draw (Roosevelt)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw at Roosevelt (206)598-5566</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw at Roosevelt (206)598-5566</b>
							<%end If%>
							
						<ul>
						<li>Check in at Blood Draw on the first floor in the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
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
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. 
						</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Blood draw (Bellevue)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw at Bellevue (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw at Bellevue (425)646-7777</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Blood Draw of the UW Eastside Specialty Center located at 3100 Northup Way, Bellevue, WA 98004.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") ="Interventional Radiology" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6209</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6209</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") ="Interventional Radiology Followup" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6209</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6209</b>
							<%end If%>
							
						<ul>
						<li>Check in on the 3rd Floor of the Surgery Pavilion at Surgical Specialties Clinic. Please arrive 15 minutes prior to your appointment to prepare you for your visit with your provider.</li>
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
						<li>Check in at the Digestive Disease Center, on 3rd floor of the University Medical Center in the Surgery Pavilion.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") ="Paracentesis"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound/Guided Paracentesis <%=objRS1("AppointmentOther")%> (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound/Guided Paracentesis <%=objRS1("AppointmentOther")%> (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "GI Procedures" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - GI Procedures</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - GI Procedures</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Digestive Disease Center, on 3rd floor of the University Medical Center in the Surgery Pavilion.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US guided Liver Bx" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound/US Guided Liver Biopsy (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound/US Guided Liver Biopsy (206) 598-6211</b>
							<%end If%>
							
						<ul>
						
						<li><b>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. </b>Clear liquids include water, tea, black coffee, juices, clear broth, and Jell-O.
						Continue taking any prescribed medications.</li>
						
						<li>Check in or return to the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "MRA of Head" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - MRA of Head (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - MRA of Head (206) 598-6211</b>
							<%end If%>
							
						<ul>
											
						<li>Check in or return to the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PET Mycocardial Perfusion" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - PET Mycocardial Perfusion (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - PET Mycocardial Perfusion (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li><b>Do not eat or drink for 6 hours before</b> your scan. It is OK to drink water. If you are scheduled for an afternoon appointment, you may have a very light breakfast before 7am on the day of your scan. 
						<br><b>Do not eat or drink any caffeine or "decaffeinated products 24 hours before</b> your scan. This includes, coffee, "decaffeinated" coffee, tea (even herbal), hot chocolate, colas, or other soft drinks (i.e. Mountain Dew), chocolate, or cocoa. Do not eat chocolate.
						<br>Do <b>not smoke</b> cigarettes or cigars, or chew tobacco, for <b>at least 4 hours</b> before your scan.</li>
						<li>Go to Radiology/Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "LVOPP" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (LVOPP) (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (LVOPP) (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hemochromatosis" or objRS1("Appointment") = "HLA tissue typing for listing for kidney" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Admitting Office" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Admitting Office (206) 598-4310</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Admitting Office (206) 598-4310</b>
							<%end If%>
							
						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Urine Toxicology" or objRS1("Appointment") = "Urinalysis" or  objRS1("Appointment") = "Urine Cotinine" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Blood draw" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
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
						<li>Check in at the Outpatient Laboratory to drop off your urine collection. The Lab is located on the 3rd floor of the medical center near the Cascade elevators.</li>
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
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (<%=objRS1("Appointment")%>) (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (<%=objRS1("Appointment")%>) (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Chest CT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>This prescription will be available for pickup at your preferred pharmacy.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PFT" or objRS1("Appointment") = "PFTs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206) 598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206) 598-4265</b>
							<%end If%>
							
						<ul>
						<li>This test is performed in the Lung Function Testing lab. Lung Function Testing is located on the 5th floor of the Medical Center across from the Pacific elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Picc Port Blood Draw" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Port Blood Draw</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Port Blood Draw</b>
							<%end If%>
							
						<ul>
						<li>This test is done at UWMC Pulmonary Medicine. Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>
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
						<li>Please Check in at the Special Procedure Department, located on the 4th floor of the medical center. Take the Pacific elevators to the 4th floor. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Picc Removal" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Removal</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Removal</b>
							<%end If%>
							
						<ul>
						<li>Please Check in at the Special Procedure Department, located on the 4th floor of the medical center. Take the Pacific elevators to the 4th floor. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Picc Removal (Med Spec)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Removal</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Removal</b>
							<%end If%>
							
						<ul>
						<li>This test is done at UWMC Pulmonary Medicine. Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>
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
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>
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
						<li>Meet with financial counselor Catherine Villiers. Check into the Medical Center in Financial Counseling Office located on the 3rd floor next to the information desk. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Infusion" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infusion (206) 598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infusion (206) 598-4670</b>
							<%end If%>
							
						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ABGs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206) 598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206) 598-4265</b>
							<%end If%>
							
						<ul>
						<li>This test is performed in the Lung Function Testing lab. Lung Function Testing is located on the 5th floor of the Medical Center across from the Pacific elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Urology Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4294</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4294</b>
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
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, on Bay #3 located on the 1st floor, outside, next to the entrance, across the Cascade elevators.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Dermatology Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dermatology Consult 206-598-4067</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dermatology Consult 206-598-4067</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Dermatology Clinic in the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, on Bay #3 located on the 1st floor, outside, next to the entrance, across the Cascade elevators.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Mammogram"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Mammogram 206-288-7800</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Mammogram 206-288-7800</b>
							<%end If%>
							
						<ul>
						<li>No deodorants or powders to be used day of appointment.</li>
						<li>Check in 15 minutes prior to your appointment to prepare you for your visit with your provider.</li>
						<li>Check in at the Women's Clinic in the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, on Bay #3 located on the 1st floor, outside, next to the entrance, across the Cascade elevators.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Mammogram (SCCA)"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Mammogram 206-288-7800</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Mammogram 206-288-7800</b>
							<%end If%>
							
						<ul>
						<li>No deodorants or powders to be used day of appointment.</li>
						<li>Check in 15 minutes prior to your appointment to prepare you for your visit with your provider.</li>
						<li>Check in on the 3rd Floor at the Seattle Cancer Care Alliance (SCCA) - Breast Center, 825 Eastlake Avenue East, Seattle WA 98109. For direction, please visit the website at www.seattlecca.org</li>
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
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. 
						</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Tx Nephrology Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Nephrology Consult</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Nephrology Consult</b>
							<%end If%>
							
						<ul>
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. 
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Tx Education" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Class (206) 598-6658</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Class (206) 598-6658</b>
							<%end If%>
							
						<ul>
						<li>Our transplant nurse coordinator and pharmacist conduct this class. Check-in for class starts at 8:30AM and the class will end at 12:00PM. The class is held in the back of the Plaza Cafe (take Pacific Elevators to the 1st floor in the Medical Center)
						in the conference rooms A and B. <br><b>You must bring an identified caregiver (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process. No children under 12 years are allowed.</b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Tx Surgical Consult" or objRS1("Appointment") = "Tx Surgeon Talk" or objRS1("Appointment") = "Tx Surgeon Eval" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Surgeon's Consult <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Surgeon's Consult <%=objRSPCC("Phone")%></b>
							<%end If%>
							
						<ul>
						<li>Check into Medical Specialties for the Liver Care Transplant Clinic which is located on the 3rd floor of the Medical Center near the Montlake elevators. You will be meeting with one of our transplant surgeons to discuss your future surgical needs. <i>Please note that all evaluation testing performed at UWMC must be completed prior to this appointment. Cancellation and/or rescheduling of UWMC evaluation testing will result in the cancellation of this appointment until all testing is completed.</i>
						<br><b>You must bring your primary support person (spouse/partner/friend and/or other family members) to this appointment.</b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Vascular Consult" or  objRS1("Appointment") = "Venous Vascular Duplex" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4449</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4449</b>
							<%end If%>
							
						<ul>
						<li>Check in to the Vascular Laboratory on the 1st floor of the Surgery Pavilion. Please arrive 5 minutes before your scheduled appointment. It should take about two hours to run the test.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "VQ Scan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - VQ Scan (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - VQ Scan (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center.</li>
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
						<li>Check into Medical Specialties for the Liver Care Transplant Clinic which is located on the 3rd floor of the Medical Center near the Montlake elevators.
						We request that you Check in 15 minutes prior to your scheduled appointment time to help expedite the Check in/registration process that we are required to ask upon arrival. <b>Due to the nature of these appointments please plan to spend an 1.5 to 2 hours at this appointment.</b> Thank you in advance for your cooperation.
						<br><b>You must bring your primary support person (spouse/partner/friend and/or other family members) to this appointment.</b></li>
						<%if objRSPCC("EmployLName")="Way" then%>
						<li>Enclosed is a Pharmacy & Medical update form we request you bring with you to your clinic appointment. Please do not mail it back to us.</li>
						<%end If%>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "New-OLT Clinic" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - New Liver Transplant Clinic <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - New Liver Transplant Clinic <%=objRSPCC("Phone")%></b>
							<%end If%>
							
						<ul>
						<li>The Liver Transplant Clinic is located in Medical Specialties Clinic on the 3rd floor of the Medical Center near the Montlake elevators.
						We request that you <b>Check in 15 minutes prior to your scheduled appointment time </b>to help expedite the Check in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "General Hepatology Visit" or objRS1("Appointment") = "Hepatology Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%end If%>
							
						<ul>
						<li>The Hepatology Clinic is located in Medical Specialties Clinic on the 3rd floor of the Medical Center near the Montlake elevators.
						We request that you <b>Check in 15 minutes prior to your scheduled appointment time</b> to help expedite the Check in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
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
						<li>The Low MELD Transplant Clinic is located in Medical Specialties Clinic on the 3rd floor of the Medical Center near the Montlake elevators.
						We request that you <b>Check in 15 minutes prior to your scheduled appointment time</b> to help expedite the Check in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						</ul>
						<%end If%>
						
						
						<p>
						<%if objRS1("Appointment") = "Social Work Evaluation" or  objRS1("Appointment") = "Social Work Follow-up" then
						If not  objRSSW.EOF then
						If objRSSW("SocialWorker")="Stacey McCandlish" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206) 598-4599</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206) 598-4599</b>
							<%end If%>
							<ul>
						<li>Take the Montlake Elevators (next to Medical Specialties Clinic) to the 7th Floor and check in at the Montlake Tower 7SA front desk. You will meet with liver transplant social worker, <b>Stacey McCandlish</b>. 
						<br><b>You must bring an identified main caregiver (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process therefore the appointment will be cancelled if your support person is not able to attend. Please plan on bringing a maximum of 4 caregivers if you have a large group of potential caregivers. Please also note that sensitive topics such as finances will be discussed during this meeting. Be prepared to pause the interview and ask a caregiver to leave if you feel uncomfortable answering a question in front of him or her.</b></li>
						</ul>
						<%Elseif  objRSSW("SocialWorker")="Sara Houck" then	
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206) 598-3870</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206) 598-3870</b>
							<%end If%>
							<ul>
						<li>Take the Montlake Elevators (next to Medical Specialties Clinic) to the 7th Floor and check in at the Montlake Tower 7SA front desk. You will meet with liver transplant social worker, <b>Sara Houck</b>. 
						<br><b>You must bring an identified main caregiver (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process therefore the appointment will be cancelled if your support person is not able to attend. Please plan on bringing a maximum of 4 caregivers if you have a large group of potential caregivers. Please also note that sensitive topics such as finances will be discussed during this meeting. Be prepared to pause the interview and ask a caregiver to leave if you feel uncomfortable answering a question in front of him or her.</b></li>
						</ul>
						<% End If%>
						<%else%>
						<br><font color=red>ENTER SOCIAL WORKER IN WORKUP SCREEN</font>
						<%End If	%>
							
						
						<%end If%>
						
						
						<p>
						<%if objRS1("Appointment") = "Nutritional Follow-up" or objRS1("Appointment") = "Nutritional Evaluation" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206) 598-6658</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206) 598-6658</b>
							<%end If%>
							
						<ul>
						<li>You will meet with liver transplant dietician, Andrea Lopriore in Medical Specialties Clinic. Check into the Medical Specialties Clinic located on the 3rd floor near the Montlake elevators.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CXR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206) 598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206) 598-6200</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						
						
						<p>
						<%if objRS1("Appointment") = "CT of Head"  then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						
						
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>This prescription will be available for pickup at your preferred pharmacy.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Abdominal CT" OR objRS1("Appointment") = "Abdominal CT Multi-phase" OR objRS1("Appointment") = "Abdominal CT Multi-phase/Pelvis CT"  or objRS1("Appointment") = "Pelvis CT" or objRS1("Appointment") = "Abdomen/Chest CT" or objRS1("Appointment") = "Abdomen/Chest/Pelvis CT" or objRS1("Appointment") = "CTA of Abdomen-4 phase" or objRS1("Appointment") = "Abdomen/Pelvis CT with contrast" then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>It is OK to eat a light meal before your CT scan. Drink plenty of fluids on the day of your scan.</li>
						<li>Continue taking any prescribed medications by your doctor. If you have any questions regarding your medications please call your nurse coordinator.</li>
						
						<%if objRS("CrOver") then%>
						<li><b>Due to an elevated Creatinine level on your most recent blood work, we ask that you hydrate as much as possible starting the day before your CT scan. You may be asked to do additional hydration before your CT scan by the radiology staff if your blood work results taken the day of the scan still show an elevated Creatinine level.</b></li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>This prescription will be available for pickup at your preferred pharmacy.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal CT (Bellevue)"  then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT at Bellevue (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT at Bellevue (425)646-7777</b>
							<%end If%>
							
						<ul>
						<li>It is OK to eat a light meal before your CT scan. Drink plenty of fluids on the day of your scan.</li>
						<li>Continue taking any prescribed medications by your doctor. If you have any questions regarding your medications please call your nurse coordinator.</li>
						
						<%if objRS("CrOver") then%>
						<li><b>Due to an elevated Creatinine level on your most recent blood work, we ask that you hydrate as much as possible starting the day before your CT scan. You may be asked to do additional hydration before your CT scan by the radiology staff if your blood work results taken the day of the scan still show an elevated Creatinine level.</b></li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>This prescription will be available for pickup at your preferred pharmacy.</li>
						<%end if%>
						<li>Check in at the UW Eastside Specialty Center, located at 3100 Northup Way, Bellevue, WA, 98004.</li>
						</ul>
												
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI" or objRS1("Appointment") = "Abdominal MRI Multi-phase" or objRS1("Appointment") = "Cardiac MRI" or objRS1("Appointment") = "Pelvis MRI" or objRS1("Appointment") = "MRI Enterography"  then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your MRI. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<%if objRS("CrOver") then%>
						<li><b>Due to an elevated Creatinine level on your most recent blood work, we ask that you hydrate as much as possible starting the day before your CT scan. You may be asked to do additional hydration before your CT scan by the radiology staff if your blood work results taken the day of the scan still show an elevated Creatinine level.</b></li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>This prescription will be available for pickup at your preferred pharmacy.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI (Bellevue)"  then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal MRI at Bellevue (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal MRI at Bellevue (425)646-7777</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your MRI. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<%if objRS("CrOver") then%>
						<li><b>Due to an elevated Creatinine level on your most recent blood work, we ask that you hydrate as much as possible starting the day before your CT scan. You may be asked to do additional hydration before your CT scan by the radiology staff if your blood work results taken the day of the scan still show an elevated Creatinine level.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>This prescription will be available for pickup at your preferred pharmacy.</li>
						<%end if%>
						<li>Check in at the UW Eastside Specialty Center, located at 3100 Northup Way, Bellevue, WA, 98004.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Chest CT (Roosevelt)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6868</b>
							<%end If%>
							
						<ul>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>This prescription will be available for pickup at your preferred pharmacy.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>
						<%end If%>
						<p>
						
						
						<%if objRS1("Appointment") = "CXR (Roosevelt)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206) 598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206) 598-6868</b>
							<%end If%>
							
						<ul>
						
						<li>Check in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>
						<%end if%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI (Roosevelt)" then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6868</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your MRI. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<%if objRS("CrOver") then%>
						<li><b>Due to an elevated Creatinine level on your most recent blood work, we ask that you hydrate as much as possible starting the day before your CT scan. You may be asked to do additional hydration before your CT scan by the radiology staff if your blood work results taken the day of the scan still show an elevated Creatinine level.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>This prescription will be available for pickup at your preferred pharmacy.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>
						
						
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Pelvis MRI (Roosevelt)" then
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6868</b>
							<%end If%>
							
						<ul>
						<li>Check in 15 minutes prior to your appointment at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal CT (Roosevelt)"  then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6868</b>
							<%end If%>
							
						<ul>
						<li>It is OK to eat a light meal before your CT scan. Drink plenty of fluids on the day of your scan.</li>
						<li>Continue taking any prescribed medications by your doctor. If you have any questions regarding your medications please call your nurse coordinator.</li>
						
						<%if objRS("CrOver") then%>
						<li><b>Due to an elevated Creatinine level on your most recent blood work, we ask that you hydrate as much as possible starting the day before your CT scan. You may be asked to do additional hydration before your CT scan by the radiology staff if your blood work results taken the day of the scan still show an elevated Creatinine level.</b></li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>This prescription will be available for pickup at your preferred pharmacy.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Brain MRI" then
						
											
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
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
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>This prescription will be available for pickup at your preferred pharmacy.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US contrast enhanced" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal US contrast enhanced (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal US contrast enhanced (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US (Bellevue)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound at Bellevue (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound at Bellevue (425)646-7777</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<li>Check in at the UW Eastside Specialty Center, located at 3100 Northup Way, Bellevue, WA 98004.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US (Roosevelt)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound at Bellevue (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound at Bellevue (425)646-7777</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<li>Check in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Scrotal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Scrotal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Scrotal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Transvaginal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transvaginal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transvaginal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Cardiac Stress Test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li><b>Do not eat for 6 hours prior</b> to your cardiac stress study, water is OK. 
						<br><b>Do not eat or drink any caffeine or "decaffeinated products 24 hours before</b> the stress study. This includes, coffee, "decaffeinated" coffee, tea (even herbal), hot chocolate, colas, or other soft drinks (i.e. Mountain Dew), chocolate, or cocoa.
						<br>Do <b>not smoke</b> cigarettes or cigars for <b>at least 4 hours</b> before the study.
						<br>If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study.</li>
						<li>Go to Radiology/Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Cardiac Stress (day 1)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Day 1 Cardiac Stress Study (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Day 1 Cardiac Stress Study (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li><b>Do not eat for 6 hours prior</b> to your cardiac stress study, water is OK. 
						<br><b>Do not eat or drink any caffeine or "decaffeinated products 24 hours before</b> the stress study. This includes, coffee, "decaffeinated" coffee, tea (even herbal), hot chocolate, colas, or other soft drinks (i.e. Mountain Dew), chocolate, or cocoa.
						<br>Do <b>not smoke</b> cigarettes or cigars for <b>at least 4 hours</b> before the study.
						<br>If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study.</li>
						<li>Go to Radiology/Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Cardiac Stress (day 2)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Day 2 Cardiac Stress Study (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Day 2 Cardiac Stress Study (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li><b>Do not eat for 6 hours prior</b> to your cardiac stress study, water is OK. 
						<br><b>Do not eat or drink any caffeine or "decaffeinated products 24 hours before</b> the stress study. This includes, coffee, "decaffeinated" coffee, tea (even herbal), hot chocolate, colas, or other soft drinks (i.e. Mountain Dew), chocolate, or cocoa.
						<br>Do <b>not smoke</b> cigarettes or cigars for <b>at least 4 hours</b> before the study.
						<br>If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study.</li>
						<li>Go to Radiology/Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Shunt Study" or objRS1("Appointment") = "Shunt Study - NM Liver MAA" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Nuclear Medicine <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Nuclear Medicine <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Surgical Oncology" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Surgical Oncology Appointment</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Surgical Oncology Appointment</b>
							<%end If%>
							
						<ul>
						<li>Check in on the 3rd Floor of the Surgery Pavilion. Please arrive 15 minutes prior to your appointment to prepare you for your visit with your provider.</li>
						</ul>
						<%end If%>
						<p>
						
						<%if objRS1("Appointment") = "ECHO (Bellevue)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram at Bellevue (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram at Bellevue (425)646-7777</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Bellevue Regional Heart Center, 3100 Northup Way, Bellevue, WA 98004.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO (Edmonds)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Edmonds) (425)774-8251</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Edmonds) (425)774-8251</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Edmonds Regional Heart Center, 21701 76th. Ave. W, Suite 201, Edmonds, WA 98026.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO/Bubble Study" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram/Bubble Study (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram/Bubble Study (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Bubble Study" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Bubble Study (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Bubble Study (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "EKG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center located on the 3rd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "EKG (Bellevue)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram at Bellevue (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram at Bellevue (425)646-7777</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Bellevue Regional Heart Center, 3100 Northup Way, Bellevue, WA 98004.</li>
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
						<li>Check in at UWMC Operating Room, on 3rd floor of the Medical Center across from the main entrance.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Iothalamate Clearance" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Please drink <b>20 ml of water per kilogram of body weight, or about 1-2 liters 90 minutes</b> before the scan.</li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about 4 hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Pre-Anesthesia" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre-Anesthesia Clinic Consult (206) 598-6334</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre-Anesthesia Clinic Consult (206) 598-6334</b>
							<%end If%>
							
						<ul>
						<li>Check in to the Pre-Anesthesia Clinic on the 3rd floor of the Surgery Pavilion. You will be meeting with one of the anesthesiologist to discuss important issues surrounding anesthesia use during your surgery.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal Vascular Study" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Vascular Study (206) 598-4449</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Vascular Study (206) 598-4449</b>
							<%end If%>
							
						<ul>
						<li>Please eat a light breakfast and skip lunch.</li>
						<li>Check in to the Vascular Laboratory on the 1st floor of the Surgery Pavilion. Please arrive 5 minutes before your scheduled appointment.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "AFP"  or objRS1("Appointment") = "EBV PCR" or objRS1("Appointment") = "T-Spot (Lab)" or objRS1("Appointment") = "HCV RNA" or objRS1("Appointment") = "HCV Geno Type" or objRS1("Appointment") = "Hemochromatosis" or objRS1("Appointment") = "HLA tissue typing for listing for kidney" or objRS1("Appointment") = "HIV 1&2"    then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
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
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, on Bay #3 located on the 1st floor, outside, next to the entrance, across the Cascade elevators.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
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
						<li>Check in at the Cardiology Diagnostic Center, on 3rd floor of the Medical Center across from the main entrance.</li>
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
						<li>Check in at the Digestive Disease Center, on 3rd floor of the University Medical Center in the Surgery Pavilion.</li>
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
						<li>Check in at Neurology Clinic located on the 8th floor of the University of Washington Medical Center.</li>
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
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, on Bay #3 located on the 1st floor, outside, next to the entrance, across the Cascade elevators.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Psych Evaluation"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-4615</b>
							<%end If%>
							
						<ul>
						<li>Check into the Medical Specialties Clinic which is located on the 3rd floor of the Medical Center. You will meet with Dr. Thomas Soeprono.</li>
						
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "IDA Appoint"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Independent Living Donor Advocate Appointment (206) 598-3873</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Independent Living Donor Advocate Appointment (206) 598-3873</b>
							<%end If%>
							
						<ul>
						<li>Check into the Transplant Clinic which is located on the 3rd floor of the Medical Center. You will meet with our Independent Living Donor Advocate, Kay Zeiss. If possible, please bring the person who will be providing  care for you after surgery to this meeting.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ID Vaccine Assessment"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - ID Vaccine Assessment (206) 598-3873</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - ID Vaccine Assessment(206) 598-3873</b>
							<%end If%>
							
						<ul>
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "MRCP" or objRS1("Appointment") = "TIPPS" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Thoracentesis" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Bone Scan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Check in at Nuclear Medicine, located near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Bone Scan part 1" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Check in at Nuclear Medicine, located near the Pacific elevators on the 2nd floor of the Medical Center. This is a two (2) part test with an injection in the morning and the bone scan in the afternoon. The bone scan will take approximately 90 minutes.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Bone Scan part 2" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Check in at Nuclear Medicine, located near the Pacific elevators on the 2nd floor of the Medical Center. This is the second part of a two (2) part test. The bone scan will take approximately 90 minutes.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "RBC Scan Part 1" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Red Blood Cell Scan Part 1 (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Red Blood Cell Scan Part 1 (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Check in at Nuclear Medicine, located near the Pacific elevators on the 2nd floor of the Medical Center. This is a two (2) part test with an injection in the morning and the bone scan in the afternoon. The bone scan will take approximately 90 minutes.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "RBC Scan Part 2" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Red Blood Cell Scan Part 2 (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Red Blood Cell Scan Part 2 (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Check in at Nuclear Medicine, located near the Pacific elevators on the 2nd floor of the Medical Center. This is the second part of a two (2) part test. The bone scan will take approximately 90 minutes.</li>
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
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Montlake elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Vaccine Hep A"  or objRS1("Appointment") = "Vaccine Hep B"  or  objRS1("Appointment") = "Vaccine Prevnar 13" or objRS1("Appointment") = "Vaccine Pneumovax 23"  or objRS1("Appointment") = "Vaccine Influenza" or objRS1("Appointment") = "Vaccine TDap" or objRS1("Appointment") = "Vaccine Twinrix Double Dose" or objRS1("Appointment") = "Vaccine Shingrix" or objRS1("Appointment") = "Vaccine Zoster"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>
							
						<ul>
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Montlake elevators.</li>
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
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor. 
						To return, the shuttle called <b>"To UMWC"</b> departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a UWMC or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Dobutamine Stress Echo" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dobutamine Stress Echo (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dobutamine Stress Echo (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center located on the 3rd floor of the Medical Center, right off the main entrance by the information desk.</li>
						<li>You should refrain from eating and drinking 2 hours prior (no large meals for 4 hours prior to the study). </li>
						<li>Hold beta-blocker medications such as atenolol (Tenormin), metroprolol (Lopressor, Toprol), or carvedilol (Coreg)and calcium channel blockers such as verapamil (Calan, Isoptin, Covera, Verelan)
						or diltiazem (Cardizem, Cardia, Dilacor, Diltiazem, Taztia, Tiazec) for 24 hours prior to the procedure. </li>
						<li>Hold long acting nitroglycerin medications for 24 hours (Imdur or Isordil) prior unless otherwise instructed.</li>
						<li> Bring in any inhalers prescribed and medications that are held. If insulin requiring diabetic, 
						take 1/2 morning insulin dose before coming in.</li>
						<li> No caffeine for 2 hours prior to the procedure.</li>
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
						
						<%if Request.Form("checkLiverSupport")=1 then %>
						<p>
						<b>Liver Transplant Support Group (206) 598-4973</b>
						<ul>
						<li>You are invited to attend the Liver Transplant Support Group on the 1st and 3rd Tuesday of every month. Please note that this is NOT a mandatory meeting but you are highly encouraged to attend if at all possible.
						The support group is an ideal forum for meeting and exchanging information with other Pre-Liver transplant patients as well as Post-Liver transplant recipients. We look forward to seeing you there. Enclosed is the current Support Group schedule.
						</li></ul>
						<%end if%> 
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
			
	If Request.Form("btnSubmit")="Pre-Intestine Letter"  then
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
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and  DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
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
				objRSSW.Open "Select * from qNurseEmail where PatientID ="&objRS1("PatientID")&" and Organ='Intestine' order by ReferralDate desc ", Oconn, 1, 3
								%>
					
						
					
				<%If Request.Form("btnSubmit")="Pre-Intestine Letter" then%>
					
						<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table37">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
						<br>This letter is to confirm your appointments at the University of Washington Medical Center for intestinal care. <b>We require that you bring this letter to your appointment.</b>
						 All UW Medicine clinics and hospitals will be asking patients 
						to provide <b>photo identification and insurance information</b> at <i>each clinic visit</i> for identity.
						
						<br>
						<br><b><i>Important financial information:</i> In order to insure proper billing, you will need to notify us if there has been any change in your insurance benefits. If your insurance benefits have changed <u>or</u> if you need 
						a referral from your primary physician to see a specialist, it is your responsibility to request the referral and provide us with any/all the updated information. **Remember <u>if</u> your insurance requires a referral they <u>do</u> have expiration dates and will need to be renewed. 
						For insurance questions please contact your Patient Financial Coordinator at 206-598-6083.</b>
						<br>
						<br>
						
							
						<%PreviousDate=objRS1("AppointDate")%>
						
						<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
						<br>
						<br>
						<%Do While Not objRS1.EOF %>
						<p>
						<%if objRS1("Appointment") = "LVWBP,LVWSR 1st/2nd ABO/RH" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Function Tests & 1st/2nd Blood Typing (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Function Tests & 1st/2nd Blood Typing (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "LVWBP,LVWSR 1st ABO/RH" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Function Tests & 1st Blood Typing (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Function Tests & 1st Blood Typing (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Carotid Dopplers" or  objRS1("Appointment") = "Lower Extremity Arterial Doppler Study" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4449</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4449</b>
							<%end If%>
							
						<ul>
						<li>Check in to the Vascular Laboratory on the 1st floor of the Surgery Pavilion. Please arrive 5 minutes before your scheduled appointment.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "2nd ABO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 2nd Blood Typing (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 2nd Blood Typing (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Picc Port Blood Draw" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Port Blood Draw</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Port Blood Draw</b>
							<%end If%>
							
						<ul>
						<li>This test is done at UWMC Pulmonary Medicine. Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "1st ABO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 1st Blood Typing (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 1st Blood Typing (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Quantiferon Blood Test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Quantiferon Blood Test (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Quantiferon Blood Test (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") ="Lower GI Exam" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6209</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6209</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						<li>See attached instructions for this Lower GI Exam.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") ="Interventional Radiology" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6209</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6209</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") ="Upper GI with Small Bowel Follow Through" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6209</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6209</b>
							<%end If%>
							
						<ul>
						<li><b>Have <u>nothing to eat or drink, including antacids</u> after midnight.</b> Do not chew gum or smoke. Take any prescribed medications with a little bit of water.</li>
						<li>The exam can take from 1 to 5 hours, depending on how quickly the barium moves through your body.</li>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") ="Small Bowel Follow Through" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6209</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6209</b>
							<%end If%>
							
						<ul>
						<li><b>Have <u>nothing to eat or drink, including antacids</u> after midnight.</b> Do not chew gum or smoke. Take any prescribed medications with a little bit of water.</li>
						<li>The exam can take from 1 to 5 hours, depending on how quickly the barium moves through your body.</li>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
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
						<li>Check in at the Digestive Disease Center, on 3rd floor of the University Medical Center in the Surgery Pavilion.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Liver Bx-Transjugular" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transjugular Liver Biopsy (206) 598-6209</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transjugular Liver Biopsy (206) 598-6209</b>
							<%end If%>
							
						<ul>
						<li><b>Have <u>nothing to eat or drink</u> after midnight.</b> Take any prescribed medications with a little bit of water.</li>
						<li>If you are diabetic, take half of your normal AM dose of insulin. The nurse will monitor your blood sugar on 4 South.</li>
						<li>You will need someone to drive you home after your liver biopsy.</li>
						<li>Check into or return to the front desk at Radiology for the Transjugular liver biopsy. Following the biopsy, you will be taken to 4 South (Special Procedures Unit) for 4 hours of observation and recovery. <b><u>Note:</u> <i>the person responsible for your transportation may call 4 South
						directly for an approximate time that you will be discharged from the unit. The telephone number is: (206) 598-4670.</i></b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "GI Procedures" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - GI Procedures</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - GI Procedures</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Digestive Disease Center, on 3rd floor of the University Medical Center in the Surgery Pavilion.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PET Mycocardial Perfusion" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - PET Mycocardial Perfusion (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - PET Mycocardial Perfusion (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li><b>Do not eat or drink for 6 hours before</b> your scan. It is OK to drink water. If you are scheduled for an afternoon appointment, you may have a very light breakfast before 7am on the day of your scan. 
						<br><b>Do not eat or drink any caffeine or "decaffeinated products 24 hours before</b> your scan. This includes, coffee, "decaffeinated" coffee, tea (even herbal), hot chocolate, colas, or other soft drinks (i.e. Mountain Dew), chocolate, or cocoa. Do not eat chocolate.
						<br>Do <b>not smoke</b> cigarettes or cigars, or chew tobacco, for <b>at least 4 hours</b> before your scan.</li>
						<li>Go to Radiology/Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "LVOPP" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (LVOPP) (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (LVOPP) (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hemochromatosis" or objRS1("Appointment") = "HLA tissue typing for listing for kidney" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Urine Toxicology" or objRS1("Appointment") = "Urine Cotinine" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Blood draw" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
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
						<li>Check in at the Outpatient Laboratory to drop off your urine collection. The Lab is located on the 3rd floor of the medical center near the Cascade elevators.</li>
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
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (<%=objRS1("Appointment")%>) (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (<%=objRS1("Appointment")%>) (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Chest CT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>This prescription will be available for pickup at your preferred pharmacy.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PFTs" or objRS1("Appointment") = "PFT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206) 598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206) 598-4265</b>
							<%end If%>
							
						<ul>
						<li>This test is performed in the Lung Function Testing lab. Lung Function Testing is located on the 5th floor of the Medical Center across from the Pacific elevators.</li>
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
						<li>This test is done at UWMC Pulmonary Medicine. Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>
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
						<li>Please Check in at the special procedure dept, located on the 4th floor of the medical center. Take the pacific elevators to the 4th floor. </li>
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
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>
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
						<li>Meet with financial counselor Catherine Villiers. Check into the Medical Center in Financial Counseling Office located on the 3rd floor next to the information desk. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Infusion" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infusion (206) 598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infusion (206) 598-4670</b>
							<%end If%>
							
						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ABGs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206) 598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206) 598-4265</b>
							<%end If%>
							
						<ul>
						<li>This test is performed in the Lung Function Testing lab. Lung Function Testing is located on the 5th floor of the Medical Center across from the Pacific elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Urology Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4294</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4294</b>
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
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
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
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. 
						</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Tx Nephrology Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Nephrology Consult</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Nephrology Consult</b>
							<%end If%>
							
						<ul>
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. 
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Tx Education" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Intestine Transplant Class (206) 598-6658</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Intestine Transplant Class (206) 598-6658</b>
							<%end If%>
							
						<ul>
						<li>Our transplant nurse coordinator and pharmacist conduct this class. The class will end at 12:00PM. The class is held in the back of the Plaza Cafe (take Pacific Elevators to the 1st floor in the Medical Center)
						in the conference rooms A and B. <br><b>You must bring an identified caregiver (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process. No children under 12 years are allowed.</b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Tx Surgical Consult" or objRS1("Appointment") = "Tx Surgeon Talk" or objRS1("Appointment") = "Tx Surgeon Eval" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Intestine Surgeon's Consult <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Intestine Surgeon's Consult <%=objRSPCC("Phone")%></b>
							<%end If%>
							
						<ul>
						<li>Check into Medical Specialties for the Intestine Care Transplant Clinic which is located on the 3rd floor of the Medical Center near the Montlake elevators. You will be meeting with one of our transplant surgeons to discuss your future surgical needs.
						<br><b>You must bring your primary support person (spouse/partner/friend and/or other family members) to this appointment.</b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Intestinal Initial Consult"   then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Intestinal Care Consult <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Intestinal Care Consult <%=objRSPCC("Phone")%></b>
							<%end If%>
							
						<ul>
						<li>Check into Medical Specialties for the Intestinal Care and Transplantation Clinic which is located on the 3rd floor of the Medical Center near the Montlake elevators. You will be meeting with several team members (surgeon, gastroenterologist, nurse practitioner, or nutritionist). Please plan to stay until 1:00PM.						
						<br><b>You are strongly encouraged to bring your primary support person (spouse/partner/friend and/or other family members) to this appointment.</b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Intestinal Followup"   then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Intestinal Care Follow-up Visit <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Intestinal Care Follow-up Visit <%=objRSPCC("Phone")%></b>
							<%end If%>
							
						<ul>
						<li>Check into Medical Specialties for the Intestinal Care and Transplantation Clinic which is located on the 3rd floor of the Medical Center near the Montlake elevators. You will be meeting with one or several team members (surgeon, gastroenterologist, nurse practitioner, or nutritionist).						
						<br><b>You are strongly encouraged to bring your primary support person (spouse/partner/friend and/or other family members) to this appointment.</b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Vascular Consult" or  objRS1("Appointment") = "Venous Vascular Duplex" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4449</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4449</b>
							<%end If%>
							
						<ul>
						<li>Check in to the Vascular Laboratory on the 1st floor of the Surgery Pavilion. Please arrive 5 minutes before your scheduled appointment. It should take about two hours to run the test.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Pre-OLT Clinic" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre Intestine Transplant Clinic <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre Intestine Transplant Clinic <%=objRSPCC("Phone")%></b>
							<%end If%>
							
						<ul>
						<li>Check into Medical Specialties for the Intestine Care Transplant Clinic which is located on the 3rd floor of the Medical Center near the Montlake elevators.
						We request that you Check in 15 minutes prior to your scheduled appointment time to help expedite the Check in/registration process that we are required to ask upon arrival. <b>Due to the nature of these appointments please plan to spend an 1.5 to 2 hours at this appointment.</b> Thank you in advance for your cooperation.
						<br><b>You must bring your primary support person (spouse/partner/friend and/or other family members) to this appointment.</b></li>
						<%if objRSPCC("EmployLName")="Way" then%>
						<li>Enclosed is a Pharmacy & Medical update form we request you bring with you to your clinic appointment. Please do not mail it back to us.</li>
						<%end If%>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "New-OLT Clinic" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - New Liver Transplant Clinic <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - New Liver Transplant Clinic <%=objRSPCC("Phone")%></b>
							<%end If%>
							
						<ul>
						<li>The Liver Transplant Clinic is located in Medical Specialties Clinic on the 3rd floor of the Medical Center near the Montlake elevators.
						We request that you <b>Check in 15 minutes prior to your scheduled appointment time </b>to help expedite the Check in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "General Hepatology Visit" or objRS1("Appointment") = "Hepatology Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%end If%>
							
						<ul>
						<li>The Hepatology Clinic is located in Medical Specialties Clinic on the 3rd floor of the Medical Center near the Montlake elevators.
						We request that you <b>Check in 15 minutes prior to your scheduled appointment time</b> to help expedite the Check in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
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
						<li>The Low MELD Transplant Clinic is located in Medical Specialties Clinic on the 3rd floor of the Medical Center near the Montlake elevators.
						We request that you <b>Check in 15 minutes prior to your scheduled appointment time</b> to help expedite the Check in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Social Work Evaluation" or  objRS1("Appointment") = "Social Work Follow-up" then
						if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206) 598-4599</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206) 598-4599</b>
							<%end If%>
							<ul>
						<li>Take the Montlake Elevators (next to Medical Specialties Clinic) to the 7th Floor and check in at the Montlake Tower 7SA front desk. You will meet with intestine transplant social worker. 
						<br><b>You must bring an identified main caregiver (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process therefore the appointment will be cancelled if your support person is not able to attend. Please plan on bringing a maximum of 4 caregivers if you have a large group of potential caregivers. Please also note that sensitive topics such as finances will be discussed during this meeting. Be prepared to pause the interview and ask a caregiver to leave if you feel uncomfortable answering a question in front of him or her.</b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Nutritional Follow-up" or objRS1("Appointment") = "Nutritional Evaluation" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206) 598-6658</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206) 598-6658</b>
							<%end If%>
							
						<ul>
						<li>You will meet with our transplant dietician, Kay Kolahi, in Medical Specialties Clinic. Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CXR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206) 598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206) 598-6200</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						
						
						<p>
						<%if objRS1("Appointment") = "CT of Head"  then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						
						
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>This prescription will be available for pickup at your preferred pharmacy.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Abdominal CT" OR objRS1("Appointment") = "Abdominal CT Multi-phase" or objRS1("Appointment") = "Pelvis CT" or objRS1("Appointment") = "Abdomen/Chest CT" or objRS1("Appointment") = "Abdomen/Chest/Pelvis CT" or objRS1("Appointment") = "CTA of Abdomen-4 phase" or objRS1("Appointment") = "Abdomen/Pelvis CT with contrast"  then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>It is OK to eat a light meal before your CT scan. Drink plenty of fluids on the day of your scan.</li>
						<li>Continue taking any prescribed medications by your doctor. If you have any questions regarding your medications please call your nurse coordinator.</li>
						
						<%if objRS("CrOver") then%>
						<li><b>Due to an elevated Creatinine level on your most recent blood work, we ask that you hydrate as much as possible starting the day before your CT scan. You may be asked to do additional hydration before your CT scan by the radiology staff if your blood work results taken the day of the scan still show an elevated Creatinine level.</b></li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>This prescription will be available for pickup at your preferred pharmacy.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI" or objRS1("Appointment") = "Abdominal MRI Multi-phase" or objRS1("Appointment") = "Cardiac MRI" or objRS1("Appointment") = "Pelvis MRI" then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your MRI. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<%if objRS("CrOver") then%>
						<li><b>Due to an elevated Creatinine level on your most recent blood work, we ask that you hydrate as much as possible starting the day before your CT scan. You may be asked to do additional hydration before your CT scan by the radiology staff if your blood work results taken the day of the scan still show an elevated Creatinine level.</b></li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>This prescription will be available for pickup at your preferred pharmacy.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Chest CT (Roosevelt)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6868</b>
							<%end If%>
							
						<ul>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>This prescription will be available for pickup at your preferred pharmacy.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI (Roosevelt)" then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6868</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your MRI. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<%if objRS("CrOver") then%>
						<li><b>Due to an elevated Creatinine level on your most recent blood work, we ask that you hydrate as much as possible starting the day before your CT scan. You may be asked to do additional hydration before your CT scan by the radiology staff if your blood work results taken the day of the scan still show an elevated Creatinine level.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>This prescription will be available for pickup at your preferred pharmacy.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal CT (Roosevelt)"  then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6868</b>
							<%end If%>
							
						<ul>
						<li>It is OK to eat a light meal before your CT scan. Drink plenty of fluids on the day of your scan.</li>
						<li>Continue taking any prescribed medications by your doctor. If you have any questions regarding your medications please call your nurse coordinator.</li>
						
						<%if objRS("CrOver") then%>
						<li><b>Due to an elevated Creatinine level on your most recent blood work, we ask that you hydrate as much as possible starting the day before your CT scan. You may be asked to do additional hydration before your CT scan by the radiology staff if your blood work results taken the day of the scan still show an elevated Creatinine level.</b></li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>This prescription will be available for pickup at your preferred pharmacy.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Brain MRI" then
						
											
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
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
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>This prescription will be available for pickup at your preferred pharmacy.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Scrotal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Scrotal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Scrotal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Transvaginal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transvaginal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transvaginal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Cardiac Stress Test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li><b>Do not eat for 6 hours prior</b> to your cardiac stress study, water is OK. 
						<br><b>Do not eat or drink any caffeine or "decaffeinated products 24 hours before</b> the stress study. This includes, coffee, "decaffeinated" coffee, tea (even herbal), hot chocolate, colas, or other soft drinks (i.e. Mountain Dew), chocolate, or cocoa.
						<br>Do <b>not smoke</b> cigarettes or cigars for <b>at least 4 hours</b> before the study.
						<br>If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study.</li>
						<li>Go to Radiology/Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Cardiac Stress (day 1)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Day 1 Cardiac Stress Study (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Day 1 Cardiac Stress Study (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li><b>Do not eat for 6 hours prior</b> to your cardiac stress study, water is OK. 
						<br><b>Do not eat or drink any caffeine or "decaffeinated products 24 hours before</b> the stress study. This includes, coffee, "decaffeinated" coffee, tea (even herbal), hot chocolate, colas, or other soft drinks (i.e. Mountain Dew), chocolate, or cocoa.
						<br>Do <b>not smoke</b> cigarettes or cigars for <b>at least 4 hours</b> before the study.
						<br>If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study.</li>
						<li>Go to Radiology/Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Cardiac Stress (day 2)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Day 2 Cardiac Stress Study (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Day 2 Cardiac Stress Study (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li><b>Do not eat for 6 hours prior</b> to your cardiac stress study, water is OK. 
						<br><b>Do not eat or drink any caffeine or "decaffeinated products 24 hours before</b> the stress study. This includes, coffee, "decaffeinated" coffee, tea (even herbal), hot chocolate, colas, or other soft drinks (i.e. Mountain Dew), chocolate, or cocoa.
						<br>Do <b>not smoke</b> cigarettes or cigars for <b>at least 4 hours</b> before the study.
						<br>If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study.</li>
						<li>Go to Radiology/Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Shunt Study" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Nuclear Medicine Shunt Study (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Nuclear Medicine Shunt Study (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>
						<p>
						
						<%if objRS1("Appointment") = "ECHO (Bellevue)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram at Bellevue (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram at Bellevue (425)646-7777</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Bellevue Regional Heart Center, 3100 Northup Way, Bellevue, WA 98004.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO (Edmonds)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Edmonds) (425)774-8251</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Edmonds) (425)774-8251</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Edmonds Regional Heart Center, 21701 76th. Ave. W, Suite 201, Edmonds, WA 98026.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "EKG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center located on the 3rd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "EKG (Bellevue)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram at Bellevue (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram at Bellevue (425)646-7777</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Bellevue Regional Heart Center, 3100 Northup Way, Bellevue, WA 98004.</li>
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
						<li>Check in at UWMC Operating Room, on 3rd floor of the Medical Center across from the main entrance.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Iothalamate Clearance" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Please drink <b>20 ml of water per kilogram of body weight, or about 1-2 liters 90 minutes</b> before the scan.</li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about 4 hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Pre-Anesthesia" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre-Anesthesia Clinic Consult (206) 598-6334</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre-Anesthesia Clinic Consult (206) 598-6334</b>
							<%end If%>
							
						<ul>
						<li>Check in to the Pre-Anesthesia Clinic on the 3rd floor of the Surgery Pavilion. You will be meeting with one of the anesthesiologist to discuss important issues surrounding anesthesia use during your surgery.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal Vascular Study" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Vascular Study (206) 598-4449</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Vascular Study (206) 598-4449</b>
							<%end If%>
							
						<ul>
						<li>Please eat a light breakfast and skip lunch.</li>
						<li>Check in to the Vascular Laboratory on the 1st floor of the Surgery Pavilion. Please arrive 5 minutes before your scheduled appointment.</li>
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
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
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
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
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
						<li>Check in at the Cardiology Diagnostic Center, on 3rd floor of the Medical Center across from the main entrance.</li>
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
						<li>Check in at the Digestive Disease Center, on 3rd floor of the University Medical Center in the Surgery Pavilion.</li>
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
						<li>Check in at Neurology Clinic located on the 8th floor of the University of Washington Medical Center.</li>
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
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Psych Evaluation"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-4615</b>
							<%end If%>
							
						<ul>
						<li>Check into the Medical Specialties Clinic which is located on the 3rd floor of the Medical Center. You will meet with Dr. Thomas Soeprono.</li>
						
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "IDA Appoint"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Independent Living Donor Advocate Appointment (206) 598-3873</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Independent Living Donor Advocate Appointment (206) 598-3873</b>
							<%end If%>
							
						<ul>
						<li>Check into the Transplant Clinic which is located on the 3rd floor of the Medical Center. You will meet with our Independent Living Donor Advocate, Kay Zeiss. If possible, please bring the person who will be providing  care for you after surgery to this meeting.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ID Vaccine Assessment"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - ID Vaccine Assessment (206) 598-3873</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - ID Vaccine Assessment(206) 598-3873</b>
							<%end If%>
							
						<ul>
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "MRCP" or objRS1("Appointment") = "TIPPS" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Thoracentesis" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Bone Scan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Check in at Nuclear Medicine, located near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Bone Scan part 1" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Check in at Nuclear Medicine, located near the Pacific elevators on the 2nd floor of the Medical Center. This is a two (2) part test with an injection in the morning and the bone scan in the afternoon. The bone scan will take approximately 90 minutes.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Bone Scan part 2" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Check in at Nuclear Medicine, located near the Pacific elevators on the 2nd floor of the Medical Center. This is the second part of a two (2) part test. The bone scan will take approximately 90 minutes.</li>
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
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Montlake elevators.</li>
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
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Dobutamine Stress Echo" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dobutamine Stress Echo (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dobutamine Stress Echo (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center located on the 3rd floor of the Medical Center, right off the main entrance by the information desk.</li>
						<li>You should refrain from eating and drinking 2 hours prior (no large meals for 4 hours prior to the study). </li>
						<li>Hold beta-blocker medications such as atenolol (Tenormin), metroprolol (Lopressor, Toprol), or carvedilol (Coreg)and calcium channel blockers such as verapamil (Calan, Isoptin, Covera, Verelan)
						or diltiazem (Cardizem, Cardia, Dilacor, Diltiazem, Taztia, Tiazec) for 24 hours prior to the procedure. </li>
						<li>Hold long acting nitroglycerin medications for 24 hours (Imdur or Isordil) prior unless otherwise instructed.</li>
						<li> Bring in any inhalers prescribed and medications that are held. If insulin requiring diabetic, 
						take 1/2 morning insulin dose before coming in.</li>
						<li> No caffeine for 2 hours prior to the procedure.</li>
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
						
						<%if Request.Form("checkLiverSupport")=1 then %>
						<p>
						<b>Liver Transplant Support Group (206) 598-4973</b>
						<ul>
						<li>You are invited to attend the Liver Transplant Support Group on the 1st and 3rd Tuesday of every month. Please note that this is NOT a mandatory meeting but you are highly encouraged to attend if at all possible.
						The support group is an ideal forum for meeting and exchanging information with other Pre-Liver transplant patients as well as Post-Liver transplant recipients. We look forward to seeing you there. Enclosed is the current Support Group schedule.
						</li></ul>
						<%end if%> 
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
						<br>Intestinal Care Program Coordinator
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
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and  DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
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
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
						<%if objRS1("Appointment") = "LVWBP,LVWSR 1st/2nd ABO/RH" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Function Tests & 1st/2nd Blood Typing (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Function Tests & 1st/2nd Blood Typing (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "LVWBP,LVWSR 1st ABO/RH" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Function Tests & 1st Blood Typing (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Function Tests & 1st Blood Typing (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "2nd ABO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 2nd Blood Typing (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 2nd Blood Typing (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Quantiferon Blood Test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Quantiferon Blood Test (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Quantiferon Blood Test (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "LVOPP" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (LVOPP) (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (LVOPP) (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hyper coag panel" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hypercoagulable Lab (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hypercoagulable Lab (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PSA" or objRS1("Appointment") = "b-HCG" or objRS1("Appointment") = "Alpha 1 Antitrypsin Quant Phenotype" or objRS1("Appointment") = "Hemochromatosis" or objRS1("Appointment") = "HLA tissue typing for listing for kidney" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Urine Toxicology" or objRS1("Appointment") = "Urine Cotinine" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Blood draw" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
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
						<li>Check in at the Outpatient Laboratory to drop off your urine collection. The Lab is located on the 3rd floor of the medical center near the Cascade elevators.</li>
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
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (<%=objRS1("Appointment")%>) (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (<%=objRS1("Appointment")%>) (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Chest CT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PFTs" or objRS1("Appointment") = "PFT"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206) 598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206) 598-4265</b>
							<%end If%>
							
						<ul>
						<li>This test is performed in the Lung Function Testing lab. Lung Function Testing is located on the 5th floor of the Medical Center across from the Pacific elevators.</li>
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
						<li>This test is done at UWMC Pulmonary Medicine. Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>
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
						<li>Please Check in at the special procedure dept, located on the 4th floor of the medical center. Take the pacific elevators to the 4th floor. </li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Infusion" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infusion (206) 598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infusion (206) 598-4670</b>
							<%end If%>
							
						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ABGs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206) 598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206) 598-4265</b>
							<%end If%>
							
						<ul>
						<li>This test is performed in the Lung Function Testing lab. Lung Function Testing is located on the 5th floor of the Medical Center across from the Pacific elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Urology Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4294</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4294</b>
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
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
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
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. 
						</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Tx Surgical Consult" or objRS1("Appointment") = "Tx Surgeon Talk"  or objRS1("Appointment") = "Tx Surgeon Eval" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Surgeon's Consult <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Surgeon's Consult <%=objRSPCC("Phone")%></b>
							<%end If%>
							
						<ul>
						<li>Check into Medical Specialties for the Liver Care Transplant Clinic which is located on the 3rd floor of the Medical Center near the Montlake elevators. You will be meeting with one of our transplant surgeons to discuss your future surgical needs. <i>Please note that all evaluation testing performed at UWMC must be completed prior to this appointment. Cancellation and/or rescheduling of UWMC evaluation testing will result in the cancellation of this appointment until all testing is completed.</i>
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
						<li>Check into Medical Specialties for the Liver Care Transplant Clinic which is located on the 3rd floor of the Medical Center near the Montlake elevators.
						We request that you Check in 15 minutes prior to your scheduled appointment time to help expedite the Check in/registration process that we are required to ask upon arrival. <b>Due to the nature of these appointments please plan to spend an 1.5 to 2 hours at this appointment.</b> Thank you in advance for your cooperation.
						<br><b>You must bring your primary support person (spouse/partner/friend and/or other family members) to this appointment.</b></li>
						<%if objRSPCC("EmployLName")="Way" then%>
						<li>Enclosed is a Pharmacy & Medical update form we request you bring with you to your clinic appointment. Please do not mail it back to us.</li>
						<%end If%>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "General Hepatology Visit" or objRS1("Appointment") = "Hepatology Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hepatology Clinic Appointment <%=objRSPCC("Phone")%></b>
							<%end If%>
							
						<ul>
						<li>The Hepatology Clinic is located in Medical Specialties Clinic on the 3rd floor of the Medical Center near the Montlake elevators.
						We request that you <b>Check in 15 minutes prior to your scheduled appointment time</b> to help expedite the Check in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Social Work Evaluation" or  objRS1("Appointment") = "Social Work Follow-up" then
						
						if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206) 598-3873</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206) 598-3873</b>
							<%end If%>
							<ul>
						<li>Check into Medical Specialties which is located on the 3rd floor of the Medical Center. You will meet with our Living Donor Social Worker, Bethany Zornes. If possible, please bring the person who will be providing care for you after surgery to this meeting.</li></ul>
						
							
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Nutritional Follow-up" or objRS1("Appointment") = "Nutritional Evaluation" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206) 598-6362</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206) 598-6362</b>
							<%end If%>
							
						<ul>
						<li>Meet with liver transplant dietician, Andrea Lopriore. Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CXR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206) 598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206) 598-6200</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						
						
						<p>
						<%if objRS1("Appointment") = "CT of Head"  then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						
						
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Abdominal CT" or objRS1("Appointment") = "Pelvis CT" or objRS1("Appointment") = "Abdomen/Chest CT" or objRS1("Appointment") = "Abdomen/Chest/Pelvis CT" or objRS1("Appointment") = "CTA of Abdomen-4 phase" then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>It is OK to eat a light meal before your CT scan. Drink plenty of fluids on the day of your scan.</li>
						<li>Continue taking any prescribed medications by your doctor. If you have any questions regarding your medications please call your nurse coordinator.</li>
						
						<%if objRS("CrOver") then%>
						<li><b>Due to an elevated Creatinine level on your most recent blood work, we ask that you hydrate as much as possible starting the day before your CT scan. You may be asked to do additional hydration before your CT scan by the radiology staff if your blood work results taken the day of the scan still show an elevated Creatinine level.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI" or objRS1("Appointment") = "Abdominal MRI with MR-CP" or objRS1("Appointment") = "Pelvis MRI" then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your MRI. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<%if objRS("CrOver") then%>
						<li><b>Due to an elevated Creatinine level on your most recent blood work, we ask that you hydrate as much as possible starting the day before your CT scan. You may be asked to do additional hydration before your CT scan by the radiology staff if your blood work results taken the day of the scan still show an elevated Creatinine level.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Chest CT (Roosevelt)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6868</b>
							<%end If%>
							
						<ul>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI (Roosevelt)" then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6868</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your MRI. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<%if objRS("CrOver") then%>
						<li><b>Due to an elevated Creatinine level on your most recent blood work, we ask that you hydrate as much as possible starting the day before your CT scan. You may be asked to do additional hydration before your CT scan by the radiology staff if your blood work results taken the day of the scan still show an elevated Creatinine level.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal CT (Roosevelt)"  then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6868</b>
							<%end If%>
							
						<ul>
						<li>It is OK to eat a light meal before your CT scan. Drink plenty of fluids on the day of your scan.</li>
						<li>Continue taking any prescribed medications by your doctor. If you have any questions regarding your medications please call your nurse coordinator.</li>
						
						<%if objRS("CrOver") then%>
						<li><b>Due to an elevated Creatinine level on your most recent blood work, we ask that you hydrate as much as possible starting the day before your CT scan. You may be asked to do additional hydration before your CT scan by the radiology staff if your blood work results taken the day of the scan still show an elevated Creatinine level.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Brain MRI" then
						
											
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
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
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US" or objRS1("Appointment") = "Abdominal US with Flows"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Transvaginal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transvaginal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transvaginal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Cardiac Stress Test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li><b>Do not eat for 6 hours prior</b> to your cardiac stress study, water is OK. 
						<br><b>Do not eat or drink any caffeine or "decaffeinated products 24 hours before</b> the stress study. This includes, coffee, "decaffeinated" coffee, tea (even herbal), hot chocolate, colas, or other soft drinks (i.e. Mountain Dew), chocolate, or cocoa.
						<br>Do <b>not smoke</b> cigarettes or cigars for <b>at least 4 hours</b> before the study.
						<br>If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study.</li>
						<li>Go to Radiology/Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "ECHO (Bellevue)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram at Bellevue (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram at Bellevue (425)646-7777</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Bellevue Regional Heart Center, 3100 Northup Way, Bellevue, WA 98004.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO (Edmonds)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Edmonds) (425)774-8251</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Edmonds) (425)774-8251</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Edmonds Regional Heart Center, 21701 76th. Ave. W, Suite 201, Edmonds, WA 98026.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "EKG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center located on the 3rd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "EKG (Bellevue)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram at Bellevue (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram at Bellevue (425)646-7777</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Bellevue Regional Heart Center, 3100 Northup Way, Bellevue, WA 98004.</li>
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
						<li>Check in at UWMC Operating Room, on 3rd floor of the Medical Center across from the main entrance.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Iothalamate Clearance" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Please drink <b>20 ml of water per kilogram of body weight, or about 1-2 liters 90 minutes</b> before the scan.</li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about 4 hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Pre-Anesthesia" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre-Anesthesia Clinic Consult (206) 598-6334</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre-Anesthesia Clinic Consult (206) 598-6334</b>
							<%end If%>
							
						<ul>
						<li>Check in to the Pre-Anesthesia Clinic on the 3rd floor of the Surgery Pavilion. You will be meeting with one of the anesthesiologist to discuss important issues surrounding anesthesia use during your surgery.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal Vascular Study" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Vascular Study (206) 598-4449</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Vascular Study (206) 598-4449</b>
							<%end If%>
							
						<ul>
						<li>Please eat a light breakfast and skip lunch.</li>
						<li>Check in to the Vascular Laboratory on the 1st floor of the Surgery Pavilion. Please arrive 5 minutes before your scheduled appointment.</li>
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
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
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
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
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
						<li>Check in at the Cardiology Diagnostic Center, on 3rd floor of the Medical Center across from the main entrance.</li>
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
						<li>Check in at the Digestive Disease Center, on 3rd floor of the University Medical Center in the Surgery Pavilion.</li>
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
						<li>Check in at Neurology Clinic located on the 8th floor of the University of Washington Medical Center.</li>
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
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Psych Evaluation"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-4615</b>
							<%end If%>
							
						<ul>
						<li>Check into the Medical Specialties Clinic which is located on the 3rd floor of the Medical Center. You will meet with Dr. Thomas Soeprono.</li>
						
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "IDA Appoint"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Independent Living Donor Advocate Appointment (206) 598-3873</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Independent Living Donor Advocate Appointment (206) 598-3873</b>
							<%end If%>
							
						<ul>
						<li>Check into the Transplant Clinic which is located on the 3rd floor of the Medical Center. You will meet with our Independent Living Donor Advocate, Kay Zeiss.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "MRCP" or objRS1("Appointment") = "TIPPS" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Bone Scan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Check in at Nuclear Medicine, located near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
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
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Montlake elevators.</li>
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
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Dobutamine Stress Echo" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dobutamine Stress Echo (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dobutamine Stress Echo (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center located on the 3rd floor of the Medical Center, right off the main entrance by the information desk.</li>
						<li>You should refrain from eating and drinking 2 hours prior (no large meals for 4 hours prior to the study). </li>
						<li>Hold beta-blocker medications such as atenolol (Tenormin), metroprolol (Lopressor, Toprol), or carvedilol (Coreg)and calcium channel blockers such as verapamil (Calan, Isoptin, Covera, Verelan)
						or diltiazem (Cardizem, Cardia, Dilacor, Diltiazem, Taztia, Tiazec) for 24 hours prior to the procedure. </li>
						<li>Hold long acting nitroglycerin medications for 24 hours (Imdur or Isordil) prior unless otherwise instructed.</li>
						<li> Bring in any inhalers prescribed and medications that are held. If insulin requiring diabetic, 
						take 1/2 morning insulin dose before coming in.</li>
						<li> No caffeine for 2 hours prior to the procedure.</li>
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
			
					
			
	If Request.Form("btnSubmit")="Create Pre-KP Letter including Team" or Request.Form("btnSubmit")="Create Pre-KP Letter" then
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
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and  DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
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
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						<%=FormatDateTime(Date,1)%>
						<br><br><br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,
					
					<%if objRS1("AppointmentOther")="ESC" then %>
					<p>
			            <br>This letter is being sent to confirm your appointments at the University of Washington Eastside Specialty Center for pre-kidney transplant workup and updates. Please look over the information carefully, as some tests have dietary instructions, and call me if you have any questions regarding your appointments.
					    <br>
						<br>
					<% elseIf Request.Form("btnSubmit")="Create Pre-KP Letter including Team" then %>
					<p>
						<br>This letter is your confirmation letter for your appointment for transplant evaluation at the University of Washington Medical Center. 
						<b>You are required to bring your primary support person (spouse/partner/friend and/or other family member) to this appointment.</b> Please make childcare arrangements or bring another responsible person to watch young children.
						<br /><b>Valet Parking</b> is available at the main entrance of the medical center weekdays from 8 a.m. to 5 p.m. Fees are the same as the parking garage fees.
					    <br /><br /> 
					<%else %>	
					<p>
			            <br>This letter is being sent to confirm your appointments at the University of Washington Medical Center for pre-kidney transplant workup and updates. Please look over the information carefully and call me if you have any questions regarding your appointments.
			            Please note the important dietary instructions for some of the tests.
			            <br /><b>Valet Parking</b> is available at the main entrance of the medical center weekdays from 8 a.m. to 5 p.m. Fees are the same as the parking garage fees.
					    <br>
						<br>
					<%end if %>
						
							
						<%PreviousDate=objRS1("AppointDate")%>
						
						<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
						<br>
						<br>
						<%Do While Not objRS1.EOF %>
						<p>
						
						
						
						<%if objRS1("Appointment") = "3hr glucose tolerance testBeta HCG" or objRS1("Appointment") = "Thyroid Function test" or objRS1("Appointment") = "ABO" or objRS1("Appointment") = "GFR" or objRS1("Appointment") = "Toxicology screening" or objRS1("Appointment") = "Quantiferon - QFTB" or objRS1("Appointment") = "Hyper Coag work-up" or objRS1("Appointment") = "Lab draw" or objRS1("Appointment") = "Prostate Specific Antigen" or objRS1("Appointment") = "Initial Crossmatch and HLA Testing" or objRS1("Appointment") = "HLA Testing" or objRS1("Appointment") = "CMV Immune Status"  or objRS1("Appointment") = "HSV 1&2" or objRS1("Appointment") = "EBV Immune Status" or objRS1("Appointment") = "HIV 1&2 EIA" or objRS1("Appointment") = "HIC PCR" or objRS1("Appointment") = "VZV Immune Status"  or objRS1("Appointment") = "Hepatitis A,B,C Panel" or objRS1("Appointment") = "HBV PCR (if core or antigen +)" or objRS1("Appointment") = "HCV RNA (if HCV+)"  then
							
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b>Walk-in test - Blood Draw (206) 598-6153</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b>Walk-in test - Blood Draw (206) 598-6153</b>
							<%end If%>
											
						<br>
						Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.<br />This test may be conducted at any time on the day of your appointment.
						
						<%end If%>
						
						
						<p>
						<%if objRS1("Appointment") = "24CrCL/Total Protein" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b>Walk-in test - Drop Off 24-hour Urine Collection (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b>Walk-in test - Drop Off 24-hour Urine Collection (206) 598-6153</b>
							<%end If%>
												
						<br>
						Check in at the Outpatient Laboratory to drop off your urine collection. The Lab is located on the 3rd floor of the medical center near the Cascade elevators.
						<ul>
						<li>Instructions are enclosed for 24-hour urine collection that you will need to complete at home. Please bring the finished collection with you to the UWMC lab. <b><i>You must bring your collection on the day you will have your blood drawn. The collection
						will not be accepted without a blood drawn.</i></b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "EKG" then
						    if objRS1("AppointDate")=Previousdate then%>
							<br><b>Walk-in test - EKG Electrocardiogram </b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b>Walk-in test - EKG Electrocardiogram </b>
							<%end If%>
													
						<br>
						<%If objRS1("AppointmentOther")="HMC" then %>
						Check-in at the Cardiology Clinic at Harborview 325 9th Ave., Ground East Clinic (206)744-8448. This test may be conducted at any time before 4:00pm on the day of your appointments.
						<%elseIf objRS1("AppointmentOther")="ESC" then %>
						Check-in at the Cardiology Clinic at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000. This test may be conducted at any time before 4:00pm on the day of your appointments.
						<%else %>
						Check-in at the Regional Heart Center on the 3rd floor near the main entrance (206) 598-2625. This test may be conducted at any time before 4:00pm on the day of your appointments.
						<%end if %>
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CXR" then
						    if objRS1("AppointDate")=Previousdate then%>
							<br><b>Walk-in test - Chest X-Ray (206) 598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b>Walk-in test - Chest X-Ray </b>
							<%end If%>
						    
														
						<br>
						<%If objRS1("AppointmentOther")="HMC" then %>
						Check-in at Radiology/Imaging Services at Harborview on the 1st floor, 325 9th Ave. (206)744-3105. This test may be conducted at any time on the day of your appointments.
						<%elseIf objRS1("AppointmentOther")="ESC" then %>
						Check-in at Radiology/Imaging Services at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000. This test may be conducted at any time on the day of your appointments.
						<%else %>
						Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center (206) 598-6200. This test may be conducted at any time on the day of your appointments.
						<%end if %>
						
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI" or objRS1("Appointment") = "Cardiac MRI" or objRS1("Appointment") = "Pelvis MRI" or objRS1("Appointment") = "Brain MRI" then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>
							
						<br>
						<%If objRS1("AppointmentOther")="HMC" then %>
						Check-in at Radiology/Imaging Services at Harborview on the 1st floor, 325 9th Ave. (206)744-3105. 
						<%elseIf objRS1("AppointmentOther")="ESC" then %>
						Check-in at Radiology/Imaging Services at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000.
						<%else %>
						Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center (206) 598-6200. 
						<%end if %>
						It should take about 1 hour to run the test.
						
						
						
						<%end If%>
					
						<p>
						<%if  objRS1("Appointment") = "Cardiac Consult"  or objRS1("Appointment") = "Coronary Angio" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")&" "&objRS1("AppointmentOther")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")&" "&objRS1("AppointmentOther")%></b>
							<%end If%>
							
						<br>
						Check in at the Cardiology Diagnostic Center, on 3rd floor of the Medical Center across from the main entrance.
						
						<%end If%>
						<p>
						
						
						<%if  objRS1("Appointment") = "Cardiac Consult (ESC)"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardialogy Evaluation <%=objRS1("AppointmentOther")%> 425-646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardialogy Evaluation <%=objRS1("AppointmentOther")%> 425-646-7777</b>
							<%end If%>
							
						<br>
						Check in at the UW Eastside Specialty Center, located at 3100 Northup Way, Bellevue, WA, 98004.
						
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "ECHO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram exam</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram exam</b>
							<%end If%>
							
						<br>
						<%If objRS1("AppointmentOther")="HMC" then %>
						Check-in at the Cardiology Clinic at Harborview 325 9th Ave., Ground East Clinic (206)744-8448. It should take about 80 minutes to run the test.
						<%elseIf objRS1("AppointmentOther")="ESC" then %>
						Check-in at the Cardiology Clinic at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000. It should take about 80 minutes to run the test.
						<%else %>
						Check in at the Regional Heart Center, on 3rd floor of the Medical Center (206)598-7000. They are located right off the main entrance by the information desk. It should take about 80 minutes to run the test.
						<%end if %>
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "KUB" or objRS1("Appointment") = "CT KUB" then
									
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")&" "&objRS1("AppointmentOther")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")&" "&objRS1("AppointmentOther")%> </b>
							<%end If%>
							
						<br>
						<%If objRS1("AppointmentOther")="HMC" then %>
						Check-in at Radiology/Imaging Services at Harborview on the 1st floor, 325 9th Ave. (206)744-3105. It should take about 45 minutes to run the test.
						<%elseIf objRS1("AppointmentOther")="ESC" then %>
						Check-in at Radiology/Imaging Services at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000. It should take about 45 minutes to run the test.
						<%else %>
						Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center (206) 598-6200. It should take about 45 minutes to run the test.
						<%end if %>
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Thyroid US"  then
									
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Thyroid Ultrasound (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Thyroid Ultrasound (206) 598-6214</b>
							<%end If%>
							
						<br>
						Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Stress ECHO" then
						   
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Stress ECHO </b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Stress ECHO </b>
							<%end If%>
						<br />	
						<%If objRS1("AppointmentOther")="HMC" then %>
						Check-in at the Cardiology Clinic at Harborview 325 9th Ave., Ground East Clinic (206)744-8448. It should take about 60 minutes to run the test.
						<%elseIf objRS1("AppointmentOther")="ESC" then %>
						Check-in at the Cardiology Clinic at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000. It should take about 60 minutes to run the test.
						<%else %>
						Check-in at the Regional Heart Center on the 3rd floor near the main entrance (206)598-7000. It should take about 60 minutes to run the test.
						<%end if %>	
						<ul>
						<li>Please drink water only for 2 hours prior to this test, do not have any food or dairy.</li>
						<li>Please do not have any large meals 4 hours prior to this test. Please have no caffeine or "decaffeinated" products for 2 hours prior to this test.</li>
						<li>Please hold if you take any beta blocker or nitrate medications 24 hours (the night before and the morning of the test).</li>
						<li>Echo Lab nurse will call you a day or two before your test to confirm special instruction for this test.</li>
			        	<li>Please wear comfortable clothing for this test.</li>
						
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Cardiac Stress Part 1" then
						    HadStressTest = 1
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Day 1 Cardiac Stress Study </b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Day 1 Cardiac Stress Study</b>
							<%end If%>
						<br />
						<%If objRS1("AppointmentOther")="HMC" then %>
						Check-in at Radiology/Imaging Services at Harborview on the 1st floor, 325 9th Ave. (206)744-3105. It should take about 90 minutes to run the test.
						<%elseIf objRS1("AppointmentOther")="ESC" then %>
						Check-in at Radiology/Imaging Services at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000. It should take about 90 minutes to run the test.
						<%else %>
						Check-in at Radiology near the Pacific elevators on the 2nd floor of the Medical Center. It should take about 90 minutes to run the test.
						<%end if %>	
						<ul>
						<li>Please drink water only for 6 hours prior to this test, do not have any food or dairy.</li>
						<li>Please have no caffeine or "decaffeinated" products for 12 hours prior to this test.</li>
						<li>Please hold if you take any beta blocker or nitrate medications the morning of test.</li>
						<li>Please wear comfortable clothing for this test.</li>
						
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Cardiac Stress Part 2" then
						    HadStressTest = 1
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Day 2 Cardiac Stress Study</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Day 2 Cardiac Stress Stud</b>
							<%end If%>
						<br />
						<%If objRS1("AppointmentOther")="HMC" then %>
						Check-in at Radiology/Imaging Services at Harborview on the 1st floor, 325 9th Ave. (206)744-3105. It should take about 2 hours to run the test.
						<%elseIf objRS1("AppointmentOther")="ESC" then %>
						Check-in at Radiology/Imaging Services at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000. It should take about 2 hours to run the test.
						<%else %>
						Check-in at Radiology near the Pacific elevators on the 2nd floor of the Medical Center. It should take about 2 hours to run the test.
						<%end if %>	
						<ul>
						<li>Please drink water only for 6 hours prior to this test, do not have any food or dairy.</li>
						<li>Please have no caffeine or "decaffeinated" products for 12 hours prior to this test.</li>
						<li>Please hold if you take any beta blocker or nitrate medications the morning of test.</li>
						<li>Please wear comfortable clothing for this test.</li>
						
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hematology Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")&" "&objRS1("AppointmentOther")%> (206)288-1260</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")&" "&objRS1("AppointmentOther")%> (206)288-1260</b>
							<%end If%>
							
						<br>
						Go to Seattle Cancer Care Alliance (SCCA) located on 825 Eastlake Avenue E. for this appointment. 
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ENT Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")&" "&objRS1("AppointmentOther")%> (206) 598-4022</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")&" "&objRS1("AppointmentOther")%> (206) 598-4022</b>
							<%end If%>
							
						<br>
						Check in at Otolaryngology/Head and Neck Surgery located on the 3rd floor of the main hospital. 
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Dental"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")&" "&objRS1("AppointmentOther")%> (206)543-1511</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")&" "&objRS1("AppointmentOther")%> (206)543-1511</b>
							<%end If%>
							
						<br>
						Check in at Dental Clinic located on the 2nd floor of the main hospital. 
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Duplex Carotid Arterial"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4449</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4449</b>
							<%end If%>
							
						<br>
						 Check-in at the Vascular Lab on the 1st floor of the Surgery Pavilion. It should take about 1 hour to run the test.
					
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Duplex Low Ext Artery" or objRS1("Appointment") = "Duplex Iliac, Low Ext Artery" or  objRS1("Appointment") = "Duplex Carotid, Iliac, Low Ext Artery" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4449</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4449</b>
							<%end If%>
							
						<br>Check in to the Vascular Laboratory on the 1st floor of the Surgery Pavilion. It should take about 90 minutes to run the test.
						<ul>
						<li>Please do not eat anything for 6 hours prior to this test. If you have diabetes, you may have a light meal (dry toast and water) along with your normal medications prior to the test.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CT"  or objRS1("Appointment") = "CT Aortogram" or objRS1("Appointment") = "CTA" or objRS1("Appointment") = "Chest CT" or objRS1("Appointment") = "CTChest" or objRS1("Appointment") = "Head CT" or objRS1("Appointment") = "Neck CT" or objRS1("Appointment") = "Abdomen/Pelvis CTA Runoff" or objRS1("Appointment") = "Abdomen/Pelvis CT" or objRS1("Appointment") = "Chest/Abdomen/Pelvis CT" or objRS1("Appointment") = "Chest/Abdomen/Pelvis CTA Runoff"  or objRS1("Appointment") = "Chest/Abdomen CT" or objRS1("Appointment") = "Pelvis CT"  or objRS1("Appointment") = "Abdominal CT"   then
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>
							
						<br>
						<%If objRS1("AppointmentOther")="HMC" then %>
						Check-in at Radiology/Imaging Services at Harborview on the 1st floor, 325 9th Ave. (206)744-3105. It should take about 30 minutes to run the test.
						<%elseIf objRS1("AppointmentOther")="ESC" then %>
						Check-in at Radiology/Imaging Services at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000. It should take about 30 minutes to run the test.
						<%else %>
						Check-in at Radiology near the Pacific elevators on the 2nd floor of the Medical Center (206) 598-6200. It should take about 30 minutes to run the test.
						<%end if %>
						
						
						
						
						<%end If%>
						
						<p>
						
						<%if objRS1("Appointment") = "PFT" or objRS1("Appointment") = "PFTs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206) 598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206) 598-4265</b>
							<%end If%>
							
						<br>
						Check-in on the 5th floor near the Pacific Elevators; go directly ahead and to the right. Door will say Lung Function Test.
						It should take about 80 minutes to run the test.
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ABGs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206) 598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206) 598-4265</b>
							<%end If%>
							
						<br>
						This test is performed in the Lung Function Testing lab. Lung Function Testing is located on the 5th floor of the Medical Center across from the Pacific elevators.
						
						<%end If%>
						
						
						<p>
						<%if objRS1("Appointment") = "Tx Surgeon Visit" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Surgeon Evaluation <%=objRS1("AppointmentOther") %> (206) 598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Surgeon Evaluation <%=objRS1("AppointmentOther") %> (206) 598-4615</b>
							<%end If%>
							
						<br>
						Check into Medical Specialties which is located on the 3rd floor of the Medical Center near the Cascade elevators. 
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Tx Team Visit" then
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - CLINIC APPOINTMENT </b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - CLINIC APPOINTMENT </b>
							<%end If%>
							
						
						<br />Your clinic appointment is scheduled in the <b>3rd floor Medical Specialties Clinic.</b> Please plan to stay until at least 3:30 PM. 
						<br><b>You are required to bring your primary support person (spouse/partner/friend and/or family member) to this appointment.</b> 
						Please make childcare arrangements or bring another responsible person to watch young children. 
						
						<%end If%>
						<p>
						
						<%if  objRS1("Appointment") = "Vaccinations"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Vaccinations: <%=objRS1("AppointmentOther")%> (206) 598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Vaccinations: <%=objRS1("AppointmentOther")%> (206) 598-4615</b>
							<%end If%>
							
						<br>
						Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators. Please bring a record of your previous vaccinations with you.
						
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "PPD skin test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4615</b>
							<%end If%>
							
						<br>
						Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators. Please bring a record of your previous vaccinations with you to this appointment.
						<br />Please have the PPD skin test checked by a nurse in 48 hours.
						
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Heptovax" or objRS1("Appointment") = "Tetanus" or objRS1("Appointment") = "Pneumovax" or objRS1("Appointment") = "Influenza" or objRS1("Appointment") = "HPV" or objRS1("Appointment") = "Hep A" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4615</b>
							<%end If%>
							
						<br>
						Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators. Please bring a record of your previous vaccinations with you.
					
						<%end If%>
						
						
						
						<p>
						<%if objRS1("Appointment") = "Nephrology Visit" or objRS1("Appointment") = "Tx Nephrology Visit"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Briana Brewer, ARNP Nephrology Evaluation <%=objRS1("AppointmentOther") %> </b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Briana Brewer, ARNP Nephrology Evaluation <%=objRS1("AppointmentOther") %> </b>
							<%end If%>
							
						<br>
						Check in at the Medical Specialties Clinic on the 3rd floor of the Medical Center near the Cascade elevators.
						<br>Clinic Front Desk Phone: (206)598-4615
						
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Social Work" then
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Social Work Evaluation (206) 598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Social Work Evaluation (206) 598-4615</b>
							<%end If%>
							<br>
						Check in at the Medical Specialties Clinic on the 3rd floor of the Medical Center near the Cascade elevators.
						
											
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Dexascan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dexa Scan (Bone Density Screening) (206)598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dexa Scan (Bone Density Screening) (206)598-6868</b>
							<%end If%>
							
						<br>
						Check in to Roosevelt Radiology, on the 2nd floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE. Please arrive early (15-30min) to complete paperwork.
						<br>Please inquire at the front desk of the main hospital for information on the shuttle service to the Roosevelt Clinic.
						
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
							
						<br>
						Check in at the Diabetes Center, on the 2nd floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.
						<br>Please inquire at the front desk of the main hospital for information on the shuttle service to the Roosevelt Clinic.
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Nutritional Consult" or objRS1("Appointment") = "Dietary"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Renal Dietitian Evaluation (206) 598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Renal Dietitian Evaluation (206) 598-4615</b>
							<%end If%>
							
						<br>
						Check into the Medical Specialties Center located on the 3rd floor near the Cascade elevators. 
					
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ID Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infectious Disease Consult (206) 598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infectious Disease Consult (206) 598-4615</b>
							<%end If%>
							
						<br>
						Check into the Medical Specialties Center located on the 3rd floor near the Cascade elevators. 
						
						<%end If%>
								
						
						<p>
						
						
						<%if  objRS1("Appointment") = "Abdominal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound </b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound </b>
							<%end If%>
						<br />
						<%If objRS1("AppointmentOther")="HMC" then %>
						Check-in at Radiology/Imaging Services at Harborview on the 1st floor, 325 9th Ave. (206)744-3105. It should take about 45 minutes to run the test.
						<%elseIf objRS1("AppointmentOther")="ESC" then %>
						Check-in at Radiology/Imaging Services at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000. It should take about 45 minutes to run the test.
						<%else %>
						Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center (206) 598-6200. It should take about 45 minutes to run the test. 
						<%end if %>	
								
						<br>Please drink clear liquids only for 6 hours prior to this exam, do not have any food or dairy.
						
						<%end If%>
						
						
						<p>
						
						
						<%if  objRS1("Appointment") = "Pelvis US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pelvis Ultrasound (206) 598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pelvis Ultrasound (206) 598-6200</b>
							<%end If%>
							
						<br>
						Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center. It should take about 45 minutes to run the test. Please drink clear liquids only for 6 hours prior to this exam, but do not have any food or dairy.
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO (Edmonds)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Edmonds) (425)774-8251</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Edmonds) (425)774-8251</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Edmonds Regional Heart Center, 21701 76th. Ave. W, Suite 201, Edmonds, WA 98026.</li>
						</ul>
						<%end If%>
						
						<p>
						
						
						<%if  objRS1("Appointment") = "Renal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound</b>
							<%end If%>
							
						<br>
						<%If objRS1("AppointmentOther")="HMC" then %>
						Check-in at Radiology/Imaging Services at Harborview on the 1st floor, 325 9th Ave. (206)744-3105. It should take about 90 minutes to run the test. Please drink clear liquids only for 6 hours prior to this exam, but do not have any food or dairy.
						<%elseIf objRS1("AppointmentOther")="ESC" then %>
						Check-in at Radiology/Imaging Services at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000. It should take about 90 minutes to run the test. Please drink clear liquids only for 6 hours prior to this exam, but do not have any food or dairy.
						<%else %>
						Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center (206) 598-6200. It should take about 90 minutes to run the test. Please drink clear liquids only for 6 hours prior to this exam, but do not have any food or dairy. 
						<%end if %>
						
						<%end If%>
						<p>
						
						
						<%if  objRS1("Appointment") = "US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")&" "&objRS1("AppointmentOther")%> (206) 598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")&" "&objRS1("AppointmentOther")%> (206) 598-6200</b>
							<%end If%>
							
						<br>
						Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center. It should take about 45 minutes to run the test. Please drink clear liquids only for 6 hours prior to this exam, but do not have any food or dairy.
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Mammogram" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Mammogram (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Mammogram (206) 598-6211</b>
							<%end If%>
							
						<br>
						Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.
						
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
							
						<br>
						Go to Seattle Cancer Care Alliance (SCCA) located on 825 Eastlake Avenue E. for this appointment. 
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Cardiac Stress" then
						    HadStressTest = 1
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Test</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Test</b>
							<%end If%>
						<br />	
						<%If objRS1("AppointmentOther")="HMC" then %>
						Check-in at Radiology/Imaging Services at Harborview on the 1st floor, 325 9th Ave. (206)744-3105. This test will take about three and a half hours.
						<%elseIf objRS1("AppointmentOther")="ESC" then %>
						Check-in at Radiology/Imaging Services at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000. This test will take about three and a half hours.
						<%else %>
						Check-in at Radiology near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about three and a half hours.
						<%end if %>	
						<ul>
						<li>Please drink water only for 6 hours prior to this test, do not have any food or dairy. Please have no caffeine or "decaffeinated" products for 12 hours prior to this test.</li>
						<li>Please hold if you take any beta blocker or nitrate medications the morning of test. Please wear comfortable clothing for this test.</li>
						
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Iothalamate" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Creatine Clearance (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Creatine Clearance (206) 598-4240</b>
							<%end If%>
						
						<br>Check in at Radiology/Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about 5 hours.
							
						<ul>
						<li>Drink 20 ml of water per kilogram of body weight in the 90 minutes before arriving in the department. For most people, this is about 1 to 2 1-liter bottles of water.</li>
						<li>Drink lots of fluids throughout the 4-hour study. The study may be continued for more time if more urine is needed.</li>
						<li>You need to be able to empty your bladder completely.</li>
						<li>Most patients are required to withhold diuretics the day of the test. Check with your doctor if you take diuretics.</li>
						<li>Do not consume any caffeine the morning of the study. Please wear comfortable clothing for this test.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if   objRS1("Appointment") = "Bariatric Surgery Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>
							
						<br>
						Check in at the Surgery Center, on 3rd floor of the University Medical Center in the Surgery Pavilion.
					
						<%end If%>
						<p>
						<%if   objRS1("Appointment") = "Colonoscopy" or objRS1("Appointment") = "Colon" or objRS1("Appointment") = "EGD" or objRS1("Appointment") = "EUS"  or objRS1("Appointment") = "GI Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")&" "&objRS1("AppointmentOther")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")&" "&objRS1("AppointmentOther")%></b>
							<%end If%>
							
						<br>
						Check in at the Digestive Disease Center, on 3rd floor of the University Medical Center in the Surgery Pavilion.
						
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Neurology Consult"   then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")&" "&objRS1("AppointmentOther")%> 206-598-7688</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")&" "&objRS1("AppointmentOther")%> 206-598-7688</b>
							<%end If%>
							
						<br>
						Check in at Neurology Clinic located on the 8th floor of the University of Washington Medical Center.
						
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
							
						<br>
						Check in at Eye Center located left of the main entrance on the 3rd floor of the University of Washington Medical Center.
						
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
							
						<br>
						Check in at the Women's Clinic in the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.<br>
						Please inquire at the front desk of the main hospital for information on the shuttle service to the Roosevelt Clinic.
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Psych Consult" or objRS1("Appointment") = "Psych"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Psychiatric Evaluation with Dr. Thomas Soeprono 206-598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Psychiatric Evaluation with Dr. Thomas Soeprono 206-598-4615</b>
							<%end If%>
							
						<br>
						Check into the Medical Specialties Clinic which is located on the 3rd floor of the Medical Center.
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Stool Guiac x3"  or objRS1("Appointment") = "Cystoscopy with bilateral retrograde"  or objRS1("Appointment") = "Urodynamics"  or objRS1("Appointment") = "BVI&Uroflow"  or objRS1("Appointment") = "Urology Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4294</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4294</b>
							<%end If%>
							
						<br>
						Check into the Urology Clinic on the first floor of the Surgery Pavilion.
					
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "VCUG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - VCUG (Voiding Cysto-Urethrogram) (206) 598-4294</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - VCUG (Voiding Cysto-Urethrogram) (206) 598-4294</b>
							<%end If%>
							
						<br>
						Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center. It should take about 30 minutes to run the test. Please check in 15 minutes prior to testing.
						
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Thyroid Sestamibi" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Thyroid Sestamibi (Parathyroid)</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Thyroid Sestamibi (Parathyroid)</b>
							<%end If%>
							
						<br>
						Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center. It should take about 4 hours to run the test.
					
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "PET CT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pet CT Exam </b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pet CT Exam </b>
							<%end If%>
						<br />	
						<%If objRS1("AppointmentOther")="HMC" then %>
						Check-in at Radiology/Imaging Services at Harborview on the 1st floor, 325 9th Ave. (206)744-3105.
						<%elseIf objRS1("AppointmentOther")="ESC" then %>
						Check-in at Radiology/Imaging Services at UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue (877)520-5000.
						<%else %>
						Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center (206) 598-6200. 
						<%end if %>	
						<ul>
						<li>Do not eat or drink anything besides water starting 12 hours before your appointment. You should try to have a low carbohydrate meal as your last meal before you begin your fast. </li>
						<li>Drink 6 to 8 glasses of water the day before the exam, and several on the day of the exam to prevent dehydration.
						<li>If you are DIABETIC, please call to discuss diet and medication instructions with our staff at 206-598-4240 as soon as possible. Unless otherwise instructed, you may take your prescribed medications (except cough syrup) on the day of your exam if they can be tolerated on an empty stomach.</li>
						<li>You should expect to be in the Medical Imaging Department for about two and a half to three hours for your PET/CT scan.</li>
						
						</ul>
						<%end If%>
						<p>
						<%if   objRS1("Appointment") = "Hepatology Consult" or objRS1("Appointment") = "Pulmonary Consult" or objRS1("Appointment") = "Pulm Consult"   then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>
							
						<br>
						Check into Medical Specialties on the 3rd floor of the Medical Center near the Cascade elevators.
						
						<%end If%>
						<p>
						<%if   objRS1("Appointment") = "6min Walk"   then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 6 Minute Walk</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 6 Minute Walk</b>
							<%end If%>
							
						<br>
						Check into Pulmonary Diagnostic Service - UWMC Muilenburg Tower, 2nd floor near the emergency room.
						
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
						<% If Request.Form("btnSubmit")="Create Pre-KP Letter including Team" then %>
						<br>If you have questions about your appointments, call <b><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%> at <%=objRSPCC("Phone")%></b>.
						<br>If you have any concerns or grievances with your transplant program you are always welcome to call the Transplant Team at the UWMC at 206-598-6994 or the UNOS hotline number through OPTN at 888-894-6361.
						<br>
						<br>
						<br>We look forward to meeting you.
						<br>
						<br>
						<br />The Transplant Team
						<br /> UWMC Transplant Services
						
						<%else %>
						<br>We look forward to assisting you through your transplant process. Please do not hesitate to contact me with any questions or concerns at <%=objRSPCC("Phone")%>.
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						
						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br><%= objRSPCC("Title")%>
						<br>UWMC Kidney & Pancreas Transplant Services
						<br>University of Washington Medical Center
						
						<% end if%>
						
						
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
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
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
				objRSSW.Open "Select * from qNurseEmail where PatientID ="&objRS1("PatientID")&" and Organ<>'Liver' and Organ<>'Intestine' and Status<>'Inactive' order by ReferralDate desc ", Oconn, 1, 3
								%>
					
					
						<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table29">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						<br><br><%=FormatDateTime(Date,1)%>
						<br><br><br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br><br><br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,
					
					
					<p>
						<br>This letter is to confirm your appointments at the University of Washington Medical Center for post-transplant follow-up. <b>Please note the important dietary instructions</b>. 
						 All UW Medicine clinics and hospitals will be asking patients 
						to provide <b>photo identification and insurance information</b> at <i>each clinic visit</i> for identity.
						
						
						<br /><br /><b>Please bring all your prescribed medications to your Nephrology appointment.</b>
						
						
						<br>
						
							
						<%PreviousDate=objRS1("AppointDate")%>
						
						<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
						<br>
						<br>
						<%Do While Not objRS1.EOF %>
						<p>
						
						
						
						<%if objRS1("Appointment") = "3hr glucose tolerance testBeta HCG" or objRS1("Appointment") = "PSA (Total and Free)" or objRS1("Appointment") = "Initial Crossmatch and HLA Testing" or objRS1("Appointment") = "HLA Testing" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PreK Labs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre Kidney Transplant Labs (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre Kidney Transplant Labs (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "MORL" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Molecular Otolaryngology and Renal Research Laboratories</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Molecular Otolaryngology and Renal Research Laboratories</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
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
						<li>Check into Medical Specialties for the Kidney Care Transplant Clinic which is located in Medical Specialties on the 3rd floor of the Medical Center near the Montlake elevators. You will be meeting with one of our transplant surgeons to discuss your medical condition.
						</li>
						</ul>
						<%end If%>
						<p>
						
						<%if objRS1("Appointment") = "RN Visit" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Nurse Coordinator Visit <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Nurse Coordinator Visit <%=objRSPCC("Phone")%></b>
							<%end If%>
							
						<ul>
						<li>Check into the Kidney Care Transplant Clinic which is located in Medical Specialties on the 3rd floor of the Medical Center near the Montlake elevators.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Pre-Admit" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre-Admit (206) 598-4310</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre-Admit (206) 598-4310</b>
							<%end If%>
							
						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Admitting" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Admitting (206) 598-4310</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Admitting (206) 598-4310</b>
							<%end If%>
							
						<ul>
						
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk, you will be given an identification wrist band. After checking in please go to your appointments.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Lasix Renogram" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Check in at Nuclear Medicine, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hyper Coag work-up" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hypercoag Lab (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hypercoag Lab (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "4S-Post Bx" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 4S-Post Biopsy (206) 598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 4S-Post Biopsy (206) 598-4670</b>
							<%end If%>
							
						<ul>
						<li>Please Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal Tx US modified" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Tx Renal Ultrasound modified (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Tx Renal Ultrasound modified (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						
						<%if objRS1("Appointment") = "Post Bx Labs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Post Biopsy Lab Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Post Biopsy Lab Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Nutritional consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206) 598-6362</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206) 598-6362</b>
							<%end If%>
							
						<ul>
						<li>Meet with kidney transplant dietician. Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "GFR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - GFR - labs Mag 3 (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - GFR - labs Mag 3 (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Blood draw" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PFTs" or objRS1("Appointment") = "PFT"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206) 598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206) 598-4265</b>
							<%end If%>
							
						<ul>
						<li>This test is performed in the Lung Function Testing lab. Lung Function Testing is located on the 5th floor of the Medical Center across from the Pacific elevators.</li>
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
						<li>This test is done at UWMC Pulmonary Medicine. Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "EKG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center located on the 3rd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Pentamidine inhalation" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pentamidine Inhalation Treatment (206) 598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pentamidine Inhalation Treatment (206) 598-4670</b>
							<%end If%>
							
						<ul>
						<li>Please Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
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
						<li>Please Check in at the special procedure dept, located on the 4th floor of the medical center. Take the pacific elevators to the 4th floor. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hydration" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hydration (206) 598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hydration (206) 598-4670</b>
							<%end If%>
							
						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators to begin hydration. You will be transported to Radiology for your procedure and then back to Special Procedures Unit for completion of your hydration.</li>
						<li>Anticipate to be at the hospital for <%=objRS1("AppointmentOther") %>.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PreKP Labs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre Kidney/Pancreas Transplant Labs (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre Kidney/Pancreas Transplant Labs (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
					
						<p>
						<%if objRS1("Appointment") = "Renal Tx biopsy"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Transplant Biopsy (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Transplant Biopsy (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Please check into Radiology on the 2nd floor for the biopsy. Following the biopsy, you will be taken to 4 South (Special Procedures Unit) for 2-4 hours of observation and recovery. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Pancreas biopsy"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pancreas Transplant Biopsy (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pancreas Transplant Biopsy (206) 598-6211</b>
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
						<li>Check in at the Cardiology Diagnostic Center, on 3rd floor of the Medical Center across from the main entrance.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "ECHO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk. It should take about 80 minutes to run the test.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Duplex Carotid Arterial" or  objRS1("Appointment") = "Duplex Iliac, Low Ext Artery" or  objRS1("Appointment") = "Duplex Carotid, Iliac, Low Ext Artery" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4449</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4449</b>
							<%end If%>
							
						<ul>
						<li>Please eat a light breakfast and skip lunch.</li>
						<li>Check in to the Vascular Laboratory on the 1st floor of the Surgery Pavilion. Please arrive 5 minutes before your scheduled appointment.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal CT" then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>It is OK to eat a light meal before your CT scan. Drink plenty of fluids on the day of your scan.</li>
						<li>Continue taking any prescribed medications by your doctor. If you have any questions regarding your medications please call your nurse coordinator.</li>
						
						
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI" then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						
						
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						
						
						<p>
						<%if objRS1("Appointment") = "CTA" or objRS1("Appointment") = "CT" or objRS1("Appointment") = "MRI"  or objRS1("Appointment") = "CTAbdomen" then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						
						
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						
						
						<p>
						<%if objRS1("Appointment") = "PFT" or objRS1("Appointment") = "PFTs"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206) 598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206) 598-4265</b>
							<%end If%>
							
						<ul>
						<li>This test is performed in the Lung Function Testing lab. Lung Function Testing is located on the 5th floor of the Medical Center across from the Pacific elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ABGs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206) 598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206) 598-4265</b>
							<%end If%>
							
						<ul>
						<li>This test is performed in the Lung Function Testing lab. Lung Function Testing is located on the 5th floor of the Medical Center across from the Pacific elevators.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Bx Labs"  or objRS1("Appointment") = "Bx Labs/CSA" or objRS1("Appointment") = "Bx Labs/FK" or objRS1("Appointment") = "Bx Labs/RAPA" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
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
						<li>Check into Medical Specialties for the Kidney Care Transplant Clinic which is located on the 3rd floor of the Medical Center near the Montlake elevators. You will be meeting with one of our transplant surgeons to discuss your future surgical needs.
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
						<li>Check in at the Outpatient Laboratory to drop off your urine collection. The Lab is located on the 3rd floor of the medical center near the Cascade elevators.</li>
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
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Montlake elevators. Please bring a record of your previous vaccinations with you.</li>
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
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Montlake elevators. Please have the results of this test checked 48 hours later.</li>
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
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Montlake elevators. Please bring a record of your previous vaccinations with you.</li>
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
						<li>Check into Medical Specialties for the Kidney Care Transplant Clinic which is located in Medical Specialties on the 3rd floor of the Medical Center near the Montlake elevators. You will be meeting with one of our transplant surgeons to discuss your medical condition.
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
						<li>The Kidney Care Clinic is located in Medical Specialties Clinic on the 3rd floor of the Medical Center near the Montlake elevators.
						We request that you <b>Check in 15 minutes prior to your scheduled appointment time</b> to help expedite the Check in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "EKG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center, on 3rd floor of the Medical Center across from the main entrance.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Social Work" then
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206) 598-4676</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206) 598-4676</b>
							<%end If%>
							<ul>
						<li>Meet with kidney transplant social worker, <b><%If len(objRSSW("SocialWorker"))>0 then response.write objRSSW("SocialWorker") else response.write "Jeff Harder"%></b>. 
							<br><b>You must bring an identified caregiver (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process therefore the appointment will be cancelled if your support person is not able to attend.</b></li>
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
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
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
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Dietary"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206) 598-6362</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206) 598-6362</b>
							<%end If%>
							
						<ul>
						<li>Meet with kidney transplant dietician, Andrea Lopriore. Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>						</ul>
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
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. 
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CXR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206) 598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206) 598-6200</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CTChest" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
											
						<%if objRS1("Appointment") = "Pancreas US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pancreas Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pancreas Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center. It should take about 45 minutes to run the test. Please do not eat or drink prior to this test. You are free to eat after the test.</li>
						</ul>
						<%end If%>
						<p>
											
						<%if objRS1("Appointment") = "US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center. It should take about 45 minutes to run the test. Please do not eat or drink prior to this test. You are free to eat after the test.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Mammogram" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Mammogram (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Mammogram (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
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
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Have <b><u>water only</u></b> for 6 hours before the cardiac stress study. Have <b><u>no caffeine</u></b> for 24 hours before the stress study.
						If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study.</li>
						<li>Go to Radiology/Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about three and a half hours.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Iothalamate" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206) 598-4240</b>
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
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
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
						<li>Check in at the Digestive Disease Center, on 3rd floor of the University Medical Center in the Surgery Pavilion.</li>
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
						<li>Check in at Neurology Clinic located on the 8th floor of the University of Washington Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Allergy Consult"   then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> 206-598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> 206-598-4615</b>
							<%end If%>
							
						<ul>
						<li>Check in at Allergy Clinic located on the 8th floor of the University of Washington Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "ENT Consult"   then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> 206-598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> 206-598-4615</b>
							<%end If%>
							
						<ul>
						<li>Check in at Otolaryngology-Head and Neck Surgery Center located right of the main entrance on the 3rd floor of the University of Washington Medical Center.</li>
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
						<li>Check in at Eye Center located right of the main entrance on the 3rd floor of the University of Washington Medical Center.</li>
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
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Psych"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-4615</b>
							<%end If%>
							
						<ul>
						<li>Check into the Medical Specialties Clinic which is located on the 3rd floor of the Medical Center. You will meet with Dr. Thomas Soeprono.</li>
						
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Stool Guiac x3"  or objRS1("Appointment") = "Cystoscopy with bilateral retrograde"  or objRS1("Appointment") = "Urodynamics"  or objRS1("Appointment") = "BVI&Uroflow"  or objRS1("Appointment") = "VCUG" or objRS1("Appointment") = "Urology Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4294</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4294</b>
							<%end If%>
							
						<ul>
						<li>Check into the Urology Clinic on the first floor of the Surgery Pavilion.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO (Bellevue)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram at Bellevue (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram at Bellevue (425)646-7777</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Bellevue Regional Heart Center, 3100 Northup Way, Bellevue, WA 98004.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO (Edmonds)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Edmonds) (425)774-8251</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Edmonds) (425)774-8251</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Edmonds Regional Heart Center, 21701 76th. Ave. W, Suite 201, Edmonds, WA 98026.</li>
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
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Montlake elevators.</li>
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
			
			
			If Request.Form("btnSubmit")="UW Letter"  or Request.Form("btnSubmit")="Local Dexa"   or Request.Form("btnSubmit")="Local Dexa/CXR/24hrCr" or Request.Form("btnSubmit")="Local CXR/24hrCr" or Request.Form("btnSubmit")="Local CXR"  or Request.Form("btnSubmit")="All Local Labs" or Request.Form("btnSubmit")="Local 24hrCr" or Request.Form("btnSubmit")="Surgery Letter" or Request.Form("btnSubmit")="Inpatient Letter" then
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
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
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
				objRSSW.Open "Select * from qNurseEmail where PatientID ="&objRS1("PatientID")&" and Organ='Liver' and Status<>'Inactive' order by ReferralDate desc ", Oconn, 1, 3
								
				Set objRS2 = Server.CreateObject("ADODB.Recordset")
				objRS2.Open "Select * from TestScheduling Where PatientID="&objRS1("PatientID")&" and (TestName='Tx Clinic Visit' or TestName='Tx Surgery Visit') Order by DateScheduled desc", Oconn, 1, 3
				%>
				<%If Request.Form("btnSubmit")="Surgery Letter" or Request.Form("btnSubmit")="Inpatient Letter" then%>
						
						
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table10">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
								strSQL3 = "Select * from max_adm.qTestToSchedule where  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled IS NOT NULL and ScheduledBy="&Request.Form("txtSchedulorID")&" "
								Else
								strSQL3 = "Select * from max_adm.qTestToSchedule where  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled IS NOT NULL and  (ScheduledBy<>1 or ScheduledBy Is Null) "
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
						<br>The Pre-Anesthesia Clinic staff will call you the day before your surgery to tell you when to come to the hospital and where to report. If you do not have a way to receive this information, please call the Pre-Anesthesia Clinic at 206-598-6334 <u>no earlier than 4:00PM the day before your surgery</u>.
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
						<br>If you have questions about authorization, or if your medical insurance has recently changed, please contact the liver transplant patient care coordinator at <%=objRSPCC("Phone")%>
						<br>
						<br><b>Any further questions or concerns?</b>
						<br>Please contact the patient care coordinator at <%=objRSPCC("Phone")%>. 
						<br><br>
							<br>Sincerely,
						
						<br>
						<br>
						<br>
						
						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Liver <%=objRSPCC("Title")%>
						<br>University of Washington Medical Center
						<br>Phone: <%=objRSPCC("Phone")%>
						
					
				<%Else%>
							
					<%If Request.Form("btnSubmit")="Local Dexa"   then%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
						<br>Diagnosis: <%if len(objRSSW("PrimDx"))>0 then response.Write Right(objRSSW("PrimDx"), Len(objRSSW("PrimDx"))-6)%> 
						<br>Ordering Physician: Scott Biggins, MD, NPI: 1861443145
						<br>
						<br>Please fax the results to the Liver Transplant Clinic Coordinator:
						<br>
						
						
						<br /><%=objRSSW("EmployFName")&" "&objRSSW("EmployLName")&", "&objRSSW("Prefixe")%>
						<br>Fax: <%=objRSSW("Fax")%>
						<br>Phone: <%=objRSSW("Phone")%>
						<br>
						<br>If you have any questions or concerns, please do not hesitate to contact me at <%=objRSPCC("Phone")%>. thank you very much for your assistance.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Patient Care Coordinator
						<br>Liver Transplant Team
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)
						<p style="page-break-before: always">	
					<%end If%>	
					
					<%If Request.Form("btnSubmit")="Local CXR"  then%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table18">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
						<br>Diagnosis: <%if len(objRSSW("PrimDx"))>0 then response.Write Right(objRSSW("PrimDx"), Len(objRSSW("PrimDx"))-6)%> 
						<br>Ordering Physician: Scott Biggins, MD, NPI: 1861443145
						<br>
						<br>Please fax the results to the Liver Transplant Clinic Coordinator:
						<br>
						<br /><%=objRSSW("EmployFName")&" "&objRSSW("EmployLName")&", "&objRSSW("Prefixe")%>
						<br>Fax: <%=objRSSW("Fax")%>
						<br>Phone: <%=objRSSW("Phone")%>
						<br>
						<br>If you have any questions or concerns, please do not hesitate to contact me at <%=objRSPCC("Phone")%>. thank you very much for your assistance.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Patient Care Coordinator
						<br>Liver Transplant Team
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)
						<p style="page-break-before: always">	
					<%end If%>	
					
					<%If Request.Form("btnSubmit")="All Local Labs" then%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table32">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
							<br /><br />																
							<textarea rows=15 cols=90  style="border: none; overflow:hidden">
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; Basic Metabolic Panel (NA, K, CL, CO2, GLU, BUN, CREAT, CA)
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; Hepatic Function Panel (ALB, TP, TBILI, DBILI, ALK, AST, ALT)
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; CBC with platelet count; CBC with Differential
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; Magnesium
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; PT
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; PO4
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; GGT
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; Lipid Panel (Total CHOL, TRIG, HDL, LDL)
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; 24-hour urine collection for creatinine clearance & total protein
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&#149; Tacrolimus (FK-506); Cyclosporine, or Rapamune, as appropriate
							</textarea>	
							
						
						
						
						<br>Diagnosis: <%if len(objRSSW("PrimDx"))>0 then response.Write Right(objRSSW("PrimDx"), Len(objRSSW("PrimDx"))-6)%> 
						<br>Ordering Physician: Scott Biggins, MD, NPI: 1861443145
						<br>
						<br>Please fax the results to the Liver Transplant Clinic Coordinator:
						<br>
						<br /><%=objRSSW("EmployFName")&" "&objRSSW("EmployLName")&", "&objRSSW("Prefixe")%>
						<br>Fax: <%=objRSSW("Fax")%>
						<br>Phone: <%=objRSSW("Phone")%>
						<br>
						<br>If you have any questions or concerns, please do not hesitate to contact me at <%=objRSPCC("Phone")%>. thank you very much for your assistance.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Patient Care Coordinator
						<br>Liver Transplant Team
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)
						<p style="page-break-before: always">
					
					<%end If%>
					
					
					<%If Request.Form("btnSubmit")="Local 24hrCr" then%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
						<br />- 24-hour urine collection for creatinine clearance & total protein (instructions enclosed)
						
						<br>
						<br>Diagnosis: <%if len(objRSSW("PrimDx"))>0 then response.Write Right(objRSSW("PrimDx"), Len(objRSSW("PrimDx"))-6)%> 
						<br>Ordering Physician: Scott Biggins, MD, NPI: 1861443145
						<br>
						<br>Please fax the results to the Liver Transplant Clinic Coordinator:
						<br>
						<br /><%=objRSSW("EmployFName")&" "&objRSSW("EmployLName")&", "&objRSSW("Prefixe")%>
						<br>Fax: <%=objRSSW("Fax")%>
						<br>Phone: <%=objRSSW("Phone")%>
						<br>
						<br>If you have any questions or concerns, please do not hesitate to contact me at <%=objRSPCC("Phone")%>. thank you very much for your assistance.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Patient Care Coordinator
						<br>Liver Transplant Team
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)
						<p style="page-break-before: always">
					
					<%end If%>
					
					<%If  Request.Form("btnSubmit")="Local Dexa/CXR/24hrCr" then%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table30">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
						<br>Diagnosis: <%if len(objRSSW("PrimDx"))>0 then response.Write Right(objRSSW("PrimDx"), Len(objRSSW("PrimDx"))-6)%> 
						<br>Ordering Physician: Scott Biggins, MD, NPI: 1861443145
						<br>
						<br>Please fax the results to the Liver Transplant Clinic Coordinator:
						<br>
						<br /><%=objRSSW("EmployFName")&" "&objRSSW("EmployLName")&", "&objRSSW("Prefixe")%>
						<br>Fax: <%=objRSSW("Fax")%>
						<br>Phone: <%=objRSSW("Phone")%>
						<br>
						<br>If you have any questions or concerns, please do not hesitate to contact me at <%=objRSPCC("Phone")%>. thank you very much for your assistance.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Patient Care Coordinator
						<br>Liver Transplant Team
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)
						<p style="page-break-before: always">
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table31">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
						<br />- 24-hour urine collection for creatinine clearance & total protein (instructions enclosed)
						
						<br>
						<br>Diagnosis: <%if len(objRSSW("PrimDx"))>0 then response.Write Right(objRSSW("PrimDx"), Len(objRSSW("PrimDx"))-6)%> 
						<br>Ordering Physician: Scott Biggins, MD, NPI: 1861443145
						<br>
						<br>Please fax the results to the Liver Transplant Clinic Coordinator:
						<br>
						<br /><%=objRSSW("EmployFName")&" "&objRSSW("EmployLName")&", "&objRSSW("Prefixe")%>
						<br>Fax: <%=objRSSW("Fax")%>
						<br>Phone: <%=objRSSW("Phone")%>
						<br>
						<br>If you have any questions or concerns, please do not hesitate to contact me at <%=objRSPCC("Phone")%>. thank you very much for your assistance.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Patient Care Coordinator
						<br>Liver Transplant Team
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)
						<p style="page-break-before: always">
					<%end If%>
					
					<%If Request.Form("btnSubmit")="Local CXR/24hrCr"  then%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
						<br>Diagnosis: <%if len(objRSSW("PrimDx"))>0 then response.Write Right(objRSSW("PrimDx"), Len(objRSSW("PrimDx"))-6)%> 
						<br>Ordering Physician: Scott Biggins, MD, NPI: 1861443145
						<br>
						<br>Please fax the results to the Liver Transplant Clinic Coordinator:
						<br>
						<br /><%=objRSSW("EmployFName")&" "&objRSSW("EmployLName")&", "&objRSSW("Prefixe")%>
						<br>Fax: <%=objRSSW("Fax")%>
						<br>Phone: <%=objRSSW("Phone")%>
						<br>
						<br>If you have any questions or concerns, please do not hesitate to contact me at <%=objRSPCC("Phone")%>. thank you very much for your assistance.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br>Patient Care Coordinator
						<br>Liver Transplant Team
						<br>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)
						<p style="page-break-before: always">
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table8">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
						<br />- 24-hour urine collection for creatinine clearance & total protein (instructions enclosed)
						
						<br>
						<br>Diagnosis: <%if len(objRSSW("PrimDx"))>0 then response.Write Right(objRSSW("PrimDx"), Len(objRSSW("PrimDx"))-6)%> 
						<br>Ordering Physician: Scott Biggins, MD, NPI: 1861443145
						<br>
						<br>Please fax the results to the Liver Transplant Clinic Coordinator:
						<br>
						<br /><%=objRSSW("EmployFName")&" "&objRSSW("EmployLName")&", "&objRSSW("Prefixe")%>
						<br>Fax: <%=objRSSW("Fax")%>
						<br>Phone: <%=objRSSW("Phone")%>
						<br>
						<br>If you have any questions or concerns, please do not hesitate to contact me at <%=objRSPCC("Phone")%>. thank you very much for your assistance.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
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
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
						<br>This letter is to confirm your appointments at the University of Washington Medical Center for post-liver transplant follow-up. <b>Some dietary restrictions may be required and, if needed, will be noted with the tests listed below</b>. 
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
						
						
						<%If Request.Form("btnSubmit")="Local 24hrCr" or Request.Form("btnSubmit")="All Local Labs" or Request.Form("btnSubmit")="Local Dexa/CXR/24hrCr" or Request.Form("btnSubmit")="Local CXR/24hrCr" then%>
						<br>
						<br>Instructions are enclosed for a 24-hour urine collection that you will need to complete at home. Please bring the finished collection to your local laboratory and have results faxed to us at (206) 598-5976. An order for your lab is enclosed.
						<%end If%>
						
						<br>
						
						<%Set objRS3 = Server.CreateObject("ADODB.Recordset")	
						objRS3.Open "Select* from max_adm.qTestToSchedule where (TestName ='Liver Bx-Perc' or TestName ='Liver Bx-Transjugular' or TestName = 'Abdominal US guided Liver Bx' or TestName = 'Transjugular Bx with pressure gradients' )     ", oConn, 1, 3
						Do While not objRS3.EOF 
						
						if Request.Form("txtLetterSent"&objRS3("ScheduleID"))=1 then%>
						<br /><b><u>IMPORTANT:</u> Before going to your appointments here listed below, Check in at Admitting Department located on the 3rd floor (main floor) in the Medical Center to the right of the Information Desk.</b>
						<br />
						<%end If
						objRS3.MoveNext
						Loop
				        
				        objRS3.Close
				    	Set objRS3 = Nothing%> 
				    	
				    	<br>
						
						<%Set objRS3 = Server.CreateObject("ADODB.Recordset")	
						objRS3.Open "Select* from max_adm.qTestToSchedule where (TestName ='Liver Bx-Transjugular')     ", oConn, 1, 3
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
						<li>Check in at the Outpatient Laboratory to drop off your urine collection. The Lab is located on the 3rd floor of the medical center near the Cascade elevators.</li>
						<li>Do not take your cyclosporine or FK 506 (tacrolimus) dose until after the blood draw.</li>
						<li>Instructions are enclosed for 24-hour urine collection that you will need to complete at home. Please bring the finished collection with you to the UWMC lab. <b><i>You must bring your collection on the day you will have your blood drawn. The collection
						will not be accepted without a blood draw. Please do not use any lab orders you may have. Orders are sent from the Transplant Department for this visit.</i></b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CMV by PCR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - CMV by PCR (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - CMV by PCR (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Quantiferon Blood Test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Quantiferon Blood Test (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Quantiferon Blood Test (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CMV Buffy coat" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - CMV Buffy coat (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - CMV Buffy coat (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Vascular Diagnostics" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Vascular Diagnostics (206) 598-4449</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Vascular Diagnostics (206) 598-4449</b>
							<%end If%>
							
						<ul>
						<li>Check in to the Vascular Laboratory on the 1st floor of the Surgery Pavilion. Please arrive 5 minutes before your scheduled appointment.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Urine Toxicology" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Evening Blood Draw" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Evening Lab Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Evening Lab Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Evening Blood Draw to have blood drawn. The Lab is located on the 2nd floor of the Medical Center; Pacific elevators.</li>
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
						<li>Check into Medical Specialties for the Liver Care Transplant Clinic which is located on the 3rd floor of the Medical Center near the Montlake elevators. You will be meeting with one of our transplant surgeons.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Admitting Office" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Admitting Office (206) 598-4310</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Admitting Office (206) 598-4310</b>
							<%end If%>
							
						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk.</li>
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
						<li>Check into the Hepatology Clinic which is located on the 3rd floor of the Medical Center near the Montlake elevators.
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
						<li>The Hepatology Clinic is located in Medical Specialties Clinic on the 3rd floor of the Medical Center near the Montlake elevators.
						We request that you <b>Check in 15 minutes prior to your scheduled appointment time</b> to help expedite the Check in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						</ul>
						<%end If%>
						<p>
						
						<%if  objRS1("Appointment") = "Cardiology Consult"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4300</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4300</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Cardiology Diagnostic Center, on 3rd floor of the Medical Center across from the main entrance.</li>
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
						<li><b>Please note we have moved to 8SE; </b>take the Cascade elevators to the 8th floor, as you exit the elevator turn right and follow the signs to the Hepatology Clinic Check in desk.
						We request that you <b>Check in 15 minutes prior to your scheduled appointment time</b> to help expedite the Check in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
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
						<li>Check into the Nephrology Clinic which is located on the 3rd floor of the Medical Center near the Montlake elevators.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Mammogram/Roosevelt" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Mammogram (206) 598-5500</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Mammogram (206) 598-5500</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Women's Clinic in the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Picc Port Blood Draw" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Port Blood Draw</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Picc Port Blood Draw</b>
							<%end If%>
							
						<ul>
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>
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
						<li>Check into Medical Specialties for the Liver Care Transplant Clinic which is located on the 3rd floor of the Medical Center near the Montlake elevators. You will be meeting with one of our transplant surgeons.
						</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Pre-Anesthesia" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre-Anesthesia Clinic Consult (206) 598-6334</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre-Anesthesia Clinic Consult (206) 598-6334</b>
							<%end If%>
							
						<ul>
						<li>Check in to the Pre-Anesthesia Clinic on the 3rd floor of the Surgery Pavilion. You will be meeting with one of the anesthesiologist to discuss important issues surrounding anesthesia use during your surgery.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Transvaginal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transvaginal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transvaginal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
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
						<li>Check into the Renal Care Clinic which is located on the 3rd floor of the Medical Center near the Montlake elevators. 
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Special Procedures 4S" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Special Procedures Unit (206) 598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Special Procedures Unit (206) 598-4670</b>
							<%end If%>
							
						<ul>
						<li>Check into the Special Procedures Unit 4S which is located on the 4th floor of the Medical Center near the Pacific elevators. 
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal Ultrasound" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "DTPA GFR w/Limited CT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - DTPA GFR w/Limited CT (206) 598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - DTPA GFR w/Limited CT (206) 598-6200</b>
							<%end If%>
							
						<ul>
						<li>Do not eat or drink any caffeine or decaffeinated products 4 hours prior to your test.</li>
						<li>You need to be well hydrated for this test. Please drink 32oz. of water 4 hours prior to your test.</li>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Cavagram-IR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cavagram (in Intervention Radiology) (206) 598-6209</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cavagram (in Intervention Radiology) (206) 598-6209</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Bone scan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Bone Scan (206) 598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Bone Scan (206) 598-6200</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						<li>You will receive an injection for this scan and asked to return to Radiology at a later time, instructions will be provided by the Radiology Department.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Nuclear Med Renal Scan" or objRS1("Appointment") = "MAG3 Renal Study" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - MAG3 Renal Study (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - MAG3 Renal Study (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "DMSA Renal Study" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - DMSA Renal Study (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - DMSA Renal Study (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Sniff X-ray in Flouro" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Sniff X-ray (in Flouroscopy) (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Sniff X-ray (in Flouroscopy) (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "T-Tube Study in Flouro" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - T-Tube Study (in Flouroscopy) (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - T-Tube Study (in Flouroscopy) (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "T-Tube Study in IR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - T-Tube Study (in Interventional Radiology) (206) 598-6209</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - T-Tube Study (in Interventional Radiology) (206) 598-6209</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "IVC/hepatic vein Venogram +/- Venoplasty" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - IVC/hepatic vein Venogram with pressure +/- Venoplasty (in Interventional Radiology) (206) 598-6209</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - IVC/hepatic vein Venogram with pressure +/- Venoplasty (in Interventional Radiology) (206) 598-6209</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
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
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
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
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. 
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
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. 
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Derm Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dermatology Consult (206) 598-4067</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dermatology Consult (206) 598-4067</b>
							<%end If%>
							
						<ul>
						<li>Check in to Dermatology Clinic at UWMC-Roosevelt, on the 4th floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.</li>
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal CT/Hydration w/Mucomyst" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT/Hydration Protocol w/Mucomyst (206) 598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT/Hydration Protocol w/Mucomyst (206) 598-6200</b>
							<%end If%>
							
						<ul>
						<li>Hydration: on the day of your CT scan appointment, please bring with you two 16oz bottles of water. You will need to drink all of it 1-2 hours before the CT scan. This is in addition to your usual fluid intake.</li>
						<li>Medication: Mucomyst 600mg capsules take orally once 24 hours prior to CT scan appointment (2 capsules, one in the morning, one in the evening) and once again on the day of the appointment, approximately 1-2 hours prior to the appointment (2 capsules, one before the scan, one after the scan). Your nurse coordinator will call the medication in to the UW pharmacy. You should have a total of 4 capsules.</li>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Chest CT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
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
						<li>Check in at Neurology Clinic located on the 8th floor of the University of Washington Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "EKG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center located on the 3rd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PFTs" or objRS1("Appointment") = "PFT"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206) 598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206) 598-4265</b>
							<%end If%>
							
						<ul>
						<li>This test is performed in the Lung Function Testing lab. Lung Function Testing is located on the 5th floor of the Medical Center across from the Pacific elevators.</li>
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
						<li>Check in at the Digestive Disease Center, on 3rd floor of the University Medical Center in the Surgery Pavilion.</li>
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
						<li>Check into the Liver Care Transplant Clinic which is located on the 3rd floor of the Medical Center near the Montlake elevators. You will be meeting with one of our hepatologist.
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
						<li>Check into the Medical Specialties Clinic which is located on the 3rd floor of the Medical Center near the Montlake elevators. You will be meeting with one of our surgeon.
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
						<li>You will meet with the Liver Team. The Transplant Clinic is located on the 3rd floor of the Medical Center in Medical Specialties. </li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Social Work Follow-up" then
						If objRSSW("SocialWorker")="Stacey McCandlish" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206) 598-4599</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206) 598-4599</b>
							<%end If%>
							<ul>
						<li>Take the Montlake Elevators (next to Medical Specialties Clinic) to the 7th Floor and check in at the Montlake Tower 7SA front desk. You will meet with liver transplant social worker, <b>Stacey McCandlish</b>. 
						<br><b>You must bring an identified main caregiver (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process therefore the appointment will be cancelled if your support person is not able to attend. Please plan on bringing a maximum of 4 caregivers if you have a large group of potential caregivers. Please also note that sensitive topics such as finances will be discussed during this meeting. Be prepared to pause the interview and ask a caregiver to leave if you feel uncomfortable answering a question in front of him or her.</b></li>
						</ul>
						<%Elseif  objRSSW("SocialWorker")="Sara Houck" then	
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206) 598-3870</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206) 598-3870</b>
							<%end If%>
							<ul>
						<li>Take the Montlake Elevators (next to Medical Specialties Clinic) to the 7th Floor and check in at the Montlake Tower 7SA front desk. You will meet with liver transplant social worker, <b>Sara Houck</b>. 
						<br><b>You must bring an identified main caregiver (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process therefore the appointment will be cancelled if your support person is not able to attend. Please plan on bringing a maximum of 4 caregivers if you have a large group of potential caregivers. Please also note that sensitive topics such as finances will be discussed during this meeting. Be prepared to pause the interview and ask a caregiver to leave if you feel uncomfortable answering a question in front of him or her.</b></li>
						</ul>
						<%else%>
						<br><font color=red>ENTER SOCIAL WORKER IN WORKUP SCREEN</font>
						<%End If	%>
							
						
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "CXR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206) 598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206) 598-6200</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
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
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Montlake elevators.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Chest CT Non-Contrast" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT Non-Contrast scan (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT Non-Contrast scan (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI"  then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Thoracentesis"  then
											
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Thoracentesis Diagnostic and Therapeutic"  then
											
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Head MRI"  then
											
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Head MRI with contrast"  then
											
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CT with Cavagram" or objRS1("Appointment") = "Abdominal CT"  then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>Continue taking any prescribed medications by your doctor. If you have any questions regarding your medications please call your nurse coordinator.</li>
						
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal CT/KUB"  then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT/Kidney Ureter Bladder (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT/Kidney Ureter Bladder (206) 598-6214</b>
							<%end If%>
							
						<ul>
						
						<li>Continue taking any prescribed medications by your doctor. If you have any questions regarding your medications please call your nurse coordinator.</li>
						
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal CT/IVP"  then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT/IVP (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT/IVP (206) 598-6214</b>
							<%end If%>
							
						<ul>
						
						<li>Continue taking any prescribed medications by your doctor. If you have any questions regarding your medications please call your nurse coordinator.</li>
						
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "KUB"  then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Ureter Bladder (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Ureter Bladder (206) 598-6214</b>
							<%end If%>
							
						<ul>
						
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Abdominal CT/Roosevelt"  then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT (206) 598-6214</b>
							<%end If%>
							
						<ul>
						
						<li>Continue taking any prescribed medications by your doctor. If you have any questions regarding your medications please call your nurse coordinator.</li>
						
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in to Roosevelt Radiology, on the 2nd floor of the UWMC-Roosevelt building. UWMC-Roosevelt is located at 4245 Roosevelt Way NE.
						</li>
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						
						
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "MRCP" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						
						<li>Check in or return to the front desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US guided Liver Bx" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound/US Guided Liver Biopsy (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound/US Guided Liver Biopsy (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<%Set objRSUS =  Server.CreateObject("ADODB.Recordset")
						objRSUS.Open "Select* from max_adm.qTestToSchedule where PatientID ="&objRS1("PatientID")&" and DateScheduled='"&objRS1("AppointDate")&"'  and  (TestName= 'Transjugular Bx with pressure gradients' or TestName= 'Liver Bx-Transjugular')  ", oConn, 1, 3
				
						If objRSUS.EOF then%>
						<li><b>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. </b>Clear liquids include water, tea, black coffee, juices, clear broth, and Jell-O.
						Continue taking any prescribed medications.</li>
						<%End If
							objRSUS.Close
							Set objRSUS = Nothing
						%>
						<li>Check in or return to the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US mark for paracentesis" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound/Mark for Paracentesis (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound/Mark for Paracentesis (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US guided paracentesis" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound/Guided Paracentesis <%=objRS1("AppointmentOther")%> (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound/Guided Paracentesis <%=objRS1("AppointmentOther")%> (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US mark for biopsy" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound mark for biopsy (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound mark for biopsy (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<%Set objRSUS =  Server.CreateObject("ADODB.Recordset")
						objRSUS.Open "Select* from max_adm.qTestToSchedule where PatientID ="&objRS1("PatientID")&" and DateScheduled='"&objRS1("AppointDate")&"'  and  (TestName= 'Transjugular Bx with pressure gradients' or TestName= 'Liver Bx-Transjugular')  ", oConn, 1, 3
				
						If objRSUS.EOF then%>
						<li><b>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. </b>Clear liquids include water, tea, black coffee, juices, clear broth, and Jell-O.
						Continue taking any prescribed medications.</li>
						<%End If
							objRSUS.Close
							Set objRSUS = Nothing
						%>
						<li>Check in or return to the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						
						<p>
						
						<%if objRS1("Appointment") = "Liver/Kidney US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver/Kidney Abdominal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver/Kidney Abdominal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						
						<li>Check in or return to the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Liver US with dopplers" or  objRS1("Appointment") = "Abdominal US with Elastography" or  objRS1("Appointment") = "Abdominal US with dopplers" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6211</b>
							<%end If%>
							
						<ul>
						
						<li>Check in or return to the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Inhaled Pentamidine" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Inhaled Pentamidine Treatment (206) 598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Inhaled Pentamidine Treatment (206) 598-4670</b>
							<%end If%>
							
						<ul>
						<li>Please Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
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
						<li>Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Psych Evaluation"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation 206-598-4615</b>
							<%end If%>
							
						<ul>
						<li>Check into the Medical Specialties Clinic which is located on the 3rd floor of the Medical Center. You will meet with Dr. Thomas Soeprono.</li>
						
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Transjugular Bx with pressure gradients" or objRS1("Appointment") = "Liver Bx-Transjugular" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transjugular Liver Biopsy (206) 598-6209</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transjugular Liver Biopsy (206) 598-6209</b>
							<%end If%>
							
						<ul>
						<li><b>Have <u>nothing to eat or drink</u> after midnight.</b> Take any prescribed medications with a little bit of water.</li>
						<li>If you are on Coumadin or Plavix, you must stop taking your anti-coagulant 3 days before the Transjugular liver biospy. If you have a question regarding this instruction, please contact the Interventional Radiology nurse at (206) 598-6209.</li>
						<li>If you are diabetic, take half of your normal AM dose of insulin. The nurse will monitor your blood sugar on 4 South.</li>
						<li>You will need someone to drive you home after your liver biopsy.</li>
						<li>Check into or return to the front desk at Radiology for the Transjugular liver biopsy. Following the biopsy, you will be taken to 4 South (Special Procedures Unit) for 4 hours of observation and recovery. <b><u>Note:</u> <i>the person responsible for your transportation may call 4 South
						directly for an approximate time that you will be discharged from the unit. The telephone number is: (206) 598-4670.</i></b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Liver Bx-Perc"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Biopsy (206) 598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Biopsy (206) 598-4670</b>
							<%end If%>
							
						<ul>
						<li><b>DO NOT TAKE ANY ASPIRIN OR IBUPROFEN FOR TEN DAYS PRIOR TO THE BIOPSY.</b></li>
						<li>You can have <u>clear liquids only</u> after midnight. Clear liquids include water, tea, black coffee, juices, and Jell-O. Continue taking any prescribed medications.</li>
						<li>If you are diabetic, take half of your normal AM dose of insulin. Inform your nurse that your blood sugar needs to be monitored while on 4 South.</li>
						<li><b>You will need someone to drive you home after your liver biopsy.</b></li>
						<li>Check in or return to the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.
						After 4 hours of recovery, a meal will be provided and you may be discharged from 4 South with someone to drive you home. Your driver may contact the 4 South unit
						for an estimated time of discharge (206) 598-4670.</li>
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
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
										
						<%if objRS1("Appointment") = "LVLTF"  or objRS1("Appointment") = "LVLTF/FK" or objRS1("Appointment") = "LVLTF/CSA" or objRS1("Appointment") = "LVLTF/FK/RAPA"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw Laboratory on the 3rd floor of the Medical Center to have blood drawn for lab tests.</li>
						<li>Do not take your cyclosporine or FK 506 (tacrolimus) dose until after the blood draw.</li>
						<li><b>Please do not use any lab orders you may have. Orders are sent from the Transplant Department for the visit.</b></li>
						</ul>
						<%end If%>
						<p>
										
						<%if   objRS1("Appointment") = "High Risk Donor Labs"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators.</li>
						<li><b>Please do not use any lab orders you may have. Orders are sent from the Transplant Department for the visit.</b></li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "LVOPD1" or objRS1("Appointment") = "FE, Ferritin" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (<%=objRS1("Appointment")%>) (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (<%=objRS1("Appointment")%>) (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators.</li>
						<li><b>Please do not use any lab orders you may have. Orders are sent from the Transplant Department for the visit.</b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "LVOPP" or objRS1("Appointment") = "LVOPP/FK" or objRS1("Appointment") = "LVOPP/CSA" or objRS1("Appointment") = "LVOPP/FK/RAPA"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators.</li>
						<li><b>Please do not use any lab orders you may have. Orders are sent from the Transplant Department for the visit.</b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") ="Tsh"  or  objRS1("Appointment") ="Genotype"  or objRS1("Appointment") ="Iron Studies"  or objRS1("Appointment") ="Testosterone"  or objRS1("Appointment") = "Bone specific Alk" or objRS1("Appointment") ="MPA level" or objRS1("Appointment") ="TIBC"  or objRS1("Appointment") ="PTT" or objRS1("Appointment") ="Parathyroid Hormone" or objRS1("Appointment") ="Vit D" or objRS1("Appointment") = "Cylex" or objRS1("Appointment") = "AFP"  or objRS1("Appointment") = "24Ca" or objRS1("Appointment") = "%Sat" or objRS1("Appointment") = "HBVsag" or objRS1("Appointment") = "HBVsAB Titer" or objRS1("Appointment") = "HBV PCR" or objRS1("Appointment") = "HCV RNA Quant" or objRS1("Appointment") = "HCV RNA Genotype" or objRS1("Appointment") = "Hep Angiogram with possible Angioplasty" or objRS1("Appointment") ="HIV" or objRS1("Appointment") ="EBV PCR"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Fibroscan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Fibroscan </b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Fibroscan </b>
							<%end If%>
							
						<ul>
						<li>Check into the Medical Specialties and Transplantation Center front desk located on the 3rd floor of the main medical center.</li>
						<li>Please fast for three (3) hours prior to this exam.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Nutritional Evaluation" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206) 598-6362</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206) 598-6362</b>
							<%end If%>
							
						<ul>
						<li>Meet with liver transplant dietician in Medical Specialties Clinic. Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Nutritional Follow-up" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206) 598-6362</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206) 598-6362</b>
							<%end If%>
							
						<ul>
						<li>Meet with liver transplant dietician, Andrea Lopriore. Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Angiogram" or objRS1("Appointment") = "Roux Tube Study" or objRS1("Appointment") = "Biliary Drain Tube Check" or objRS1("Appointment") = "Angiogram with tube check" or objRS1("Appointment") = "Angiogram with possible IVC stent" or objRS1("Appointment") = "Angiogram with possible balloon angioplasty" or objRS1("Appointment") = "Cholangiogram"  or objRS1("Appointment") = "IR Clinic for possible TIPPS" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PTC" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Percutaneous Transhepatic Cholangiogram (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Percutaneous Transhepatic Cholangiogram (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ERCP-stent change" or objRS1("Appointment") = "ERCP-r/o Bil Dil" or objRS1("Appointment") = "EGD" or objRS1("Appointment") = "EUS"   then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%></b>
							<%end If%>
							
						<ul>
						<li>Check in at the Digestive Disease Center, on 3rd floor of the University Medical Center in the Surgery Pavilion.</li>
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
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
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
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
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
						<li>Please Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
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
						<li>Check in at the Outpatient Blood Draw Laboratory on the 3rd floor of the Medical Center to have blood drawn for lab tests.</li>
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
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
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
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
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
						<br>Liver <%=objRSPCC("Title")%>
						<br>University of Washington Medical Center
						<br>Phone: <%=objRSPCC("Phone")%>
						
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
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null)  ", oConn, 1, 3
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
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
						<br>This letter is to confirm your appointments at the University of Washington Medical Center for Hepatology follow-up. <b>Some dietary restrictions may be required and, if needed, will be noted with the tests listed below.</b> 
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
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult </b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult </b>
							<%end If%>
							<ul>
						<li>Meet with liver care line social worker, her office is room SE 4103, across from the Cascade Elevators on the 4th floor of the Medical Center.
						<br><b>You must bring an identified main caregiver (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process therefore the appointment will be cancelled if your support person is not able to attend. Please plan on bringing a maximum of 4 caregivers if you have a large group of potential caregivers. Please also note that sensitive topics such as finances will be discussed during this meeting. Be prepared to pause the interview and ask a caregiver to leave if you feel uncomfortable answering a question in front of him or her.</b></li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Blood draw (PICC RN)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - PICC RN Blood Draw (206) 598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - PICC RN Blood Draw (206) 598-4615</b>
							<%end If%>
							
						<ul>
						<li>Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "LVOPP" or objRS1("Appointment") = "LVOPP/AFP" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (<%=objRS1("Appointment")%>) (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood draw (<%=objRS1("Appointment")%>) (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Tx Surgery Visit" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Surgeon Clinic Appointment</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Surgeon Clinic Appointment</b>
							<%end If%>
							
						<ul>
						<li>Check into Medical Specialties for the Liver Care Clinic which is located on the 3rd floor of the Medical Center near the Montlake elevators. You will be meeting with one of our liver surgeons.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Urine Toxicology" or objRS1("Appointment") = "Urine Cotinine" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Ultrasound Guided Paracentesis" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Ultrasound Guided Paracentesis (206) 598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Ultrasound Guided Paracentesis (206) 598-6200</b>
							<%end If%>
							
						<ul>
						<li>We have placed an order for you to have a paracentesis. Radiology will call you to schedule this procedure. Please call 206-598-6200 if you have not heard from them within two days.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Blood draw" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Blood draw (Radiology)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (Radiology) (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (Radiology) (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>Radiology will draw your blood with your imaging study. Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Blood draw (afterhours)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Afterhours Blood Draw (206) 598-6224</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Afterhours Blood Draw (206) 598-6224</b>
							<%end If%>
							
						<ul>
						<li>The afterhours blood draw is open from 6:00pm until 6:30am on weeknights and 24 hours on the weekends. Bring your blood draw slip to the laboratory located on the 2nd floor down the Pacific Elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Blood draw (Roosevelt)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw at Roosevelt (206) 598-5566</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw at Roosevelt (206) 598-5566</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Blood Draw on the 1st floor of the Roosevelt Clinic located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Blood draw (Bellevue)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw at Bellevue (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw at Bellevue (425)646-7777</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Blood Draw of the UW Eastside Specialty Center located at 3100 Northup Way, Bellevue, WA 98004.</li>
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
						<li>Check into Medical Specialties for the Liver Care Transplant Clinic which is located on the 3rd floor of the Medical Center near the Montlake elevators.
						We request that you Check in 15 minutes prior to your scheduled appointment time to help expedite the Check in/registration process that we are required to ask upon arrival. <b>Due to the nature of these appointments please plan to spend an 1.5 to 2 hours at this appointment.</b> Thank you in advance for your cooperation.
						<br><b>You must bring your primary support person (spouse/partner/friend and/or other family members) to this appointment.</b></li>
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
						<li>The Hepatology Clinic is located in Medical Specialties Clinic on the 3rd floor of the Medical Center near the Montlake elevators.
						We request that you <b>Check in 15 minutes prior to your scheduled appointment time</b> to help expedite the Check in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Cardiology Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4300</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment") %> (206) 598-4300</b>
							<%end If%>
							
						<ul>
						<li>We have placed a referral for you to see the Cardiology clinic at the University of Washington Medical Center. They will call you to schedule your appointment. Please call 206-598-4300 if you have not heard from them within two weeks.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "Digestive Disease Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment") %> (206) 598-4377</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4377</b>
							<%end If%>
							
						<ul>
						<li>We have placed a referral for you to see the Digestive Diseases department at the University of Washington Medical Center for a procedure or clinic visit. Please call 206-598-4377 if you have not heard from them within two weeks.</li>
						</ul>
						<%end If%>
						<p>
						<%if  objRS1("Appointment") = "General Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment") %> (206) 598-3270</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-3270</b>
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
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Interventional Radiology Consult (206) 598-6209</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Interventional Radiology Consult (206) 598-6209</b>
							<%end If%>
							
						<ul>
						<li>We have placed a referral for you to see the Interventional Radiology department at the University of Washington Medical Center for a procedure or clinic visit. Please call 206-598-6209 if you have not heard from them within one week.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if  objRS1("Appointment") = "Nephrology Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4615</b>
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
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4282</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4282</b>
							<%end If%>
							
						<ul>
						<li>We have placed a referral for you to see the Pain clinic at the University of Washington Medical Center. They will call you to schedule your appointment. Please call 206-598-4282 if you have not heard from them within two weeks.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if  objRS1("Appointment") = "Pulmonary Disease Consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4615</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4615</b>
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
						<li><b>Please note that on Mondays we are located on 8SE; </b>take the Cascade elevators to the 8th floor, as you exit the elevator turn right and follow the signs to the Hepatology Clinic Check in desk.
						We request that you <b>Check in 15 minutes prior to your scheduled appointment time</b> to help expedite the Check in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						</ul>
						<%end If%>
						<p>
					
						<%if objRS1("Appointment") = "Nutritional Evaluation" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206) 598-6362</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206) 598-6362</b>
							<%end If%>
							
						<ul>
						<li>Meet with liver transplant dietician, Andrea Lopriore. Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal CT (Roosevelt)"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> at Roosevelt (206) 598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> at Roosevelt (206) 598-6868</b>
							<%end If%>
							
						<ul>
						<li>It is OK to eat a light meal before your CT scan. Drink plenty of fluids on the day of your scan.</li>
						<li>Continue taking any prescribed medications by your doctor. If you have any questions regarding your medications please call your nurse coordinator.</li>
						
						<%if objRS("CrOver") then%>
						<li><b>Due to an elevated Creatinine level on your most recent blood work, we ask that you hydrate as much as possible starting the day before your CT scan. You may be asked to do additional hydration before your CT scan by the radiology staff if your blood work results taken the day of the scan still show an elevated Creatinine level.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI (Roosevelt)"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> at Roosevelt (206) 598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> at Roosevelt (206) 598-6868</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your MRI. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						</li>
						<li>Continue taking any prescribed medications. If you have any questions regarding your medications please call the hepatology nurse line at 206-598-4615.</li>
						
						<%if objRS("CrOver") then%>
						<li><b>Due to an elevated Creatinine level on your most recent blood work, we ask that you hydrate as much as possible starting the day before your CT scan. You may be asked to do additional hydration before your CT scan by the radiology staff if your blood work results taken the day of the scan still show an elevated Creatinine level.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal CT (Bellevue)"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT at Bellevue (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT at Bellevue (425)646-7777</b>
							<%end If%>
							
						<ul>
						<li>It is OK to eat a light meal before your CT scan. Drink plenty of fluids on the day of your scan.</li>
						<li>Continue taking any prescribed medications by your doctor. If you have any questions regarding your medications please call your nurse coordinator.</li>
						
						<%if objRS("CrOver") then%>
						<li><b>Due to an elevated Creatinine level on your most recent blood work, we ask that you hydrate as much as possible starting the day before your CT scan. You may be asked to do additional hydration before your CT scan by the radiology staff if your blood work results taken the day of the scan still show an elevated Creatinine level.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the UW Eastside Specialty Center, located at 3100 Northup Way, Bellevue, WA 98004.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI (Bellevue)"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal MRI at Bellevue (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal MRI at Bellevue (425)646-7777</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your MRI. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						</li>
						<li>Continue taking any prescribed medications. If you have any questions regarding your medications please call the hepatology nurse line at 206-598-4615.</li>
						
						<%if objRS("CrOver") then%>
						<li><b>Due to an elevated Creatinine level on your most recent blood work, we ask that you hydrate as much as possible starting the day before your CT scan. You may be asked to do additional hydration before your CT scan by the radiology staff if your blood work results taken the day of the scan still show an elevated Creatinine level.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the UW Eastside Specialty Center, located at 3100 Northup Way, Bellevue, WA 98004.</li>
						</ul>
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Chest CT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Abdominal CT"  then
																		
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>It is OK to eat a light meal before your CT scan. Drink plenty of fluids on the day of your scan.</li>
						<li>Continue taking any prescribed medications by your doctor. If you have any questions regarding your medications please call your nurse coordinator.</li>
						
						<%if objRS("CrOver") then%>
						<li><b>Due to an elevated Creatinine level on your most recent blood work, we ask that you hydrate as much as possible starting the day before your CT scan. You may be asked to do additional hydration before your CT scan by the radiology staff if your blood work results taken the day of the scan still show an elevated Creatinine level.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI"  then
																		
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your MRI. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						</li>
						<li>Continue taking any prescribed medications. If you have any questions regarding your medications please call the hepatology nurse line at 206-598-4615.</li>
						
						<%if objRS("CrOver") then%>
						<li><b>Due to an elevated Creatinine level on your most recent blood work, we ask that you hydrate as much as possible starting the day before your CT scan. You may be asked to do additional hydration before your CT scan by the radiology staff if your blood work results taken the day of the scan still show an elevated Creatinine level.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call the hepatology nurse line at 206-598-4615.</li>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
					    <p>
						<%if objRS1("Appointment") = "Abdominal US (Roosevelt)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound at Roosevelt (206) 598-6868</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound at Roosevelt (206) 598-6868</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call the hepatology nurse line at 206-598-4615.</li>
						<li>Check in at the main desk in Radiology on the 2nd Floor of the Roosevelt Clinic, located at 4245 Roosevelt Way NE, Seattle, WA 98105.</li>
						</ul>
						<%end If%>
						 <p>
						<%if objRS1("Appointment") = "Abdominal US (Bellevue)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound at Bellevue (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound at Bellevue (425)646-7777</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call the hepatology nurse line at 206-598-4615.</li>
						<li>Check in at the UW Eastside Specialty Center, located at 3100 Northup Way, Bellevue, WA 98004.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO (Edmonds)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Edmonds) (425)-774-8251</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Edmonds) (425)-774-8251</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Edmonds Regional Heart Center, 21701 76th. Ave. W, Suite 201, Edmonds, WA 98026.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "ECHO (Bellevue)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram at Bellevue (425)-646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram at Bellevue (425)-646-7777</b>
							<%end If%>
							
						<ul>
						<li>Go to the Cardiology Clinic at Bellevue and Check in at the UW Medicine Eastside Specialty Center, 3100 Northup Way, Bellevue, WA 98004.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "ECHO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "EKG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center, on 3rd floor of the Medical Center across from the main entrance.</li>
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
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Liver Bx-Transjugular" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transjugular Liver Biopsy (206) 598-6209</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transjugular Liver Biopsy (206) 598-6209</b>
							<%end If%>
							
						<ul>
						<li><b>Have <u>nothing to eat or drink</u> after midnight.</b> Take any prescribed medications with a little bit of water.</li>
						<li>If you are diabetic, take half of your normal AM dose of insulin. The nurse will monitor your blood sugar on 4 South.</li>
						<li>You will need someone to drive you home after your liver biopsy.</li>
						
						<li>Checking in at the front desk of Radiology for the Transjugular liver biopsy. Following the biopsy, you will be taken to 4 South (Special Procedures Unit) for 4 hours of observation and recovery. <b><u>Note:</u> <i>the person responsible for your transportation may call 4 South
						directly for an approximate time that you will be discharged from the unit. The telephone number is: (206) 598-4670.</i></b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Liver Bx-Perc"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Biopsy (206) 598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Biopsy (206) 598-4670</b>
							<%end If%>
							
						<ul>
						<li><b>DO NOT TAKE ANY ASPIRIN OR IBUPROFEN FOR TEN DAYS PRIOR TO THE BIOPSY.</b></li>
						<li>You can have <u>clear liquids only</u> after midnight. Clear liquids include water, tea, black coffee, juices, and Jell-O. Continue taking any prescribed medications.</li>
						<li>If you are diabetic, take half of your normal AM dose of insulin. Inform your nurse that your blood sugar needs to be monitored while on 4 South.</li>
						<li><b>You will need someone to drive you home after your liver biopsy.</b></li>
						<li>Check in or return to the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center. You will remain on 4 South for 4 hours <b>after</b> the biopsy for observation and recovery. 
						After 4 hours of recovery, a meal will be provided and you may be discharged from 4 South with someone to drive you home. Your driver may contact the 4 South unit
						for an estimated time of discharge (206) 598-4670.</li>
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
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Montlake elevators.</li>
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
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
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
						
						

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					
			End If
			
			
			If Request.Form("btnSubmit")="UW Donor Letter"  or Request.Form("btnSubmit")="UW Post Donor Letter"  or Request.Form("btnSubmit")="Childrens Donor Letter" then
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
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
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
				<% if Request.Form("btnSubmit")="UW Donor Letter" and objRS1("Appointment") = "24h Ur" then%>
							<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table34">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
					    <br>This letter is to confirm your appointment at the University of Washington Medical Center (1959 NE Pacific Street, Seattle, WA 98195) for living donor testing. 
						<br><br />All UW Medicine clinics and hospitals will be asking patients 
						to provide <b>photo identification</b> at <i>each clinic visit</i> for identity.
						<br /><br />
						<b>Testing needed:</b>	
						<ul>
						<li><b>24 hour urine collection for protein, creatinine, and albumin. Please note the lab will draw your blood for creatinine at the time of completing the 24 hour urine collection.</b><br>
								<br />The lab may give you general 24 hour urine collection instructions, but we would like you to use the attached instructions.
								<%if objRS("Gender")="F" then %>
						        <br />Women that menstruate need to schedule 24 hour urine collection to be completed at least 3 days before the start of their period or at least 3 days after their cycle has ended. This is to avoid contaminated specimens and the need for repeat testing.
						        <%End If %>
						        <br /><br />
						</li>
						<li><b>Please inform Priscilla when all testing has been completed at 206-598-8197.</b><br /><br /></li>
						<li>Check in at the Outpatient Blood Draw. The lab is located on the 3rd floor of the main hospital across from the Cascade elevators. Their hours are 6:30AM-6:00PM, Monday-Friday and 8:00AM-1:00PM Saturday-Sunday.
						</li>
						</ul>
						
						<p><b>Medical Claims for these pre-approved services SHOULD NOT be submitted to your private health insurance carrier. Payment for these services is the responsibility of the Living Donor Program at the University of Washington Medical Center.
						Please inform us as soon as possible if you experience otherwise.</b>
						<br />
						<br />Please do not hesitate to contact me at 206-598-8197 if you have any questions.
						
						<br>
						<br>
						<br>Sincerely,
						
						
						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br><%=objRSPCC("Title")%>
						<br>UWMC Living Donor Program
						
				<% elseif Request.Form("btnSubmit")="UW Donor Letter" and objRS1("Appointment") = "US" then%>
							<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table35">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
					    <br>This letter is to confirm your appointment at the University of Washington Medical Center (1959 NE Pacific Street, Seattle, WA 98195) for living donor testing. 
						<br><br />All UW Medicine clinics and hospitals will be asking patients 
						to provide <b>photo identification</b> at <i>each clinic visit</i> for identity.
						<br /><br />
						<u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
						<br />Check into Radiology which is located on the 2nd floor of the Medical Center by the Pacific elevators.
						
						<p><b>Medical Claims for these pre-approved services SHOULD NOT be submitted to your private health insurance carrier. Payment for these services is the responsibility of the Living Donor Program at the University of Washington Medical Center.
						Please inform us as soon as possible if you experience otherwise.</b>
						<br />
						<br />If you have any questions or need to reschedule your appointment, please do not hesitate to contact me at (206)598-8197, or Kami Sneddon, RN at (206)598-8134.
						<br>
						<br>
						<br>Sincerely,
						
						
						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br><%=objRSPCC("Title")%>
						<br>UWMC Living Donor Program
						
				<% elseif Request.Form("btnSubmit")="UW Donor Letter" and objRS1("Appointment") = "HLA Typing/Crossmatch/ABO" then%>
							<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table36">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
					    <br>This letter is to confirm your appointment at the University of Washington Medical Center (1959 NE Pacific Street, Seattle, WA 98195) for living donor testing. 
						<br><br />All UW Medicine clinics and hospitals will be asking patients 
						to provide <b>photo identification</b> at <i>each clinic visit</i> for identity.
						<br /><br />
						<u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b>No appointment time necessary - HLA Typing/Crossmatch/ABO (206) 598-6153</b>
						<br />Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday.
																
						<p><b>Medical Claims for these pre-approved services SHOULD NOT be submitted to your private health insurance carrier. Payment for these services is the responsibility of the Living Donor Program at the University of Washington Medical Center.
						Please inform us as soon as possible if you experience otherwise.</b>
						<br />
						<br /><b>Final test results take 10-14 business days for completion. If you have not been notified of your test results, please call Kami Sneddon, RN at (206)598-8134.</b>
						<br />
						<br />If you have any questions or need to reschedule your appointment, please do not hesitate to contact me at (206)598-8197. Once we have all results and have them reviewed by a physician, we will be contacting you with the next step.
						<br>
						<br>
						<br>Sincerely,
						
						
						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br><%=objRSPCC("Title")%>
						<br>UWMC Living Donor Program
						
				
				
				<%else %>
					
						<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
					
					<% if Request.Form("btnSubmit")="UW Post Donor Letter" then%>
					    <br>This letter is to confirm your appointments at the University of Washington Medical Center (1959 NE Pacific Street, Seattle, WA 98195) for living donor follow up. 
						<br><br />All UW Medicine clinics and hospitals will be asking patients to provide <b>photo identification</b> at <i>each clinic visit</i> for identity.
					
					
					<%else %>
					
						<br>This letter is to confirm your appointments at the University of Washington Medical Center (1959 NE Pacific Street, Seattle, WA 98195) for living donor evaluation. 
						This schedule can be changed or cancelled at any time during your visit due to unforeseen circumstances that may arise. We apologize for any inconvenience this may cause.
						<br><br />All UW Medicine clinics and hospitals will be asking patients 
						to provide <b>photo identification</b> at <i>each clinic visit</i> for identity.
						<br /><br />We ask that you do not bring your potential recipient to this evaluation in order to protect your privacy and confidentiality.
					    <br /><br /><b><i>Please arrive 15 minutes prior to your first appointment.</i></b>
					<%end if %>	
						<br>
											
							
						<%PreviousDate=objRS1("AppointDate")%>
						<%PreviousTime=objRS1("AppointTime")%>
						
						<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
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
						<li>Check in at the Outpatient Laboratory to drop off your urine collection and have blood draw for lab tests. The Lab is located on the 3rd floor of the medical center near the Cascade elevators.</li>
						<li>Please see the attached instructions. Note the lab will draw your blood for creatinine at the time of completing the 24hr urine.</li>
						</ul>
						<%end If%>
						
						
						
						<%if objRS1("Appointment") = "HLA Typing" or objRS1("Appointment") = "HLA Typing/Crossmatch/ABO" or objRS1("Appointment") = "HLA Typing/NKR Typing/ABO" or objRS1("Appointment") = "HLA Typing/ABO/A1 Lectin/NKR Typing" then
						
											
							if objRS1("AppointDate")=Previousdate then%>
								<br><b>No appointment time necessary - <%=objRS1("Appointment")%> (206) 598-6153</b>
																
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b>No appointment time necessary - <%=objRS1("Appointment")%> (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday.</li>
						</ul>
						
						
						
						<%end If%>
						
						
						<%if objRS1("Appointment") = "ABGs" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206) 598-4265</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206) 598-4265</b>
							<%end If%>
							
						<ul>
						<li>This test is performed in the Lung Function Testing lab. Lung Function Testing is located on the 5th floor of the Medical Center across from the Pacific elevators.</li>
						</ul>
						<%end If%>
						
						
						<%if objRS1("Appointment") = "Cardiac Stress" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206) 598-4240</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Have <b><u>water only</u></b> for 6 hours before the cardiac stress study. Have <b><u>no caffeine</u></b> for 24 hours before the stress study.
						If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study.</li>
						<li>Go to Radiology/Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>
						
						<%if  objRS1("Appointment") = "CTChest"  then
											
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT Scan</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT Scan</b>
							<%end If%>
							
						<ul>
						<li>Check into Radiology which is located on the 2nd floor of the Medical Center by the Pacific elevators.</li>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						
						</ul>
						
						
						<%end If%>
						
						<%if objRS1("Appointment") = "CTAbdomen" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT Scan</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br><b><i>Please arrive 15 minutes prior to your first appointment.</i></b>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT Scan</b>
							<%end If%>
							
						<ul>
						<li><b>There are dietary restrictions for this test. You may have a light meal within the four hours prior to your abdominal CTA scan.  Please do not eat a heavy meal.</b></li>
						<li>If you have allergies to contrast or iodine, please call Nurse Coordinator, Kami Sneddon at (206) 598-8134.</li>
						<li>Check into Radiology which is located on the 2nd floor of the Medical Center by the Pacific elevators.</li>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						</ul>
											
						<%end If%>
						
						<%if objRS1("Appointment") = "Hyper coag panel" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hypercoag Lab (206) 598-6153</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hypercoag Lab (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						
						<%if objRS1("Appointment") = "Urine Toxicology" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						
						<%if objRS1("Appointment") = "Blood draw - Post" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Laboratory Testing (206) 598-6153</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Laboratory Testing (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li><b>Post donation labs</b></li>
						<li><b>Urinalysis. Vitamin C supplement needs to be stopped 2 days prior to urine testing. Please resume vitamin C after urine testing is completed.</b>
						<%if objRS("Gender")="F" then %>
						<br />Note: Women that menstruate will need to complete the urinalysis at least 3 days before the start of their period or at least 3 days after their period has ended. This is to avoid contaminated specimens and the need for repeat testing. Please inform Priscilla if you need to rearrange this test. This can be done at a future date after your appointments.
						<%End If %>
						</li>
						<li>Check into the Outpatient Blood Draw to have blood drawn and provide urine sample. The lab is located on the 3rd floor of the Medical Center by the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday.</li>
						</ul>
						<%end If%>
						
						<%if objRS1("Appointment") = "HBA1C Type1" then
							if objRS1("AppointDate")=Previousdate then%>
							
								<br><b>No appointment time necessary - Blood Draw/HBA1C Type1</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b>No appointment time necessary - Blood Draw/HBA1C Type1</b>
							<%end If%>
							
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						
						
						<%if objRS1("Appointment") = "HBA1C Type2" then
							if objRS1("AppointDate")=Previousdate then%>
							
								<br><b>No appointment time necessary - Blood Draw/HBA1C Type2</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b>No appointment time necessary - Blood Draw/HBA1C Type2</b>
							<%end If%>
							
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						
						<%if objRS1("Appointment") = "Nutrition Eval" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult</b>
							<%end If%>
							
						<ul>
						<li>Check into Medical Specialties which is located on the 3rd floor of the Medical Center by the Montlake elevators. You will meet with transplant dietician, Susan Bussell.</li>
						</ul>
						<%end If%>
						
						<%if objRS1("Appointment") = "CXR" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b>No appointment time necessary - Chest X-Ray</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b>No appointment time necessary - Chest X-Ray</b>
							<%end If%>
							
						<ul>
						<li>Check into Radiology which is located on the 2nd floor of the Medical Center by the Pacific elevators.</li>
						</ul>
						<%end If%>
						
						<%if objRS1("Appointment") = "EKG" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b>No appointment time necessary - EKG Electrocardiogram</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b>No appointment time necessary - EKG Electrocardiogram</b>
							<%end If%>
							
						<ul>
						<li>Check into the Regional Heart Center located on the 3rd floor of the Medical Center by the main entrance. Their hours are 8:00AM-4:00PM, Monday-Friday.</li>
						</ul>
						<%end If%>
						
						
						
						<%if objRS1("Appointment") = "Pulmonary Consult" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Consult</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Consult</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Medical Specialties Clinic located on the 3rd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						
						<%if objRS1("Appointment") = "Program Coord Appoint" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Living Kidney Donor Program Coordinator Appointment (206) 598-8197</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Living Kidney Donor Program Coordinator Appointment (206) 598-8197</b>
							<%end If%>
							
						<ul>
						<li>Check into Medical Specialties which is located on the 3rd floor of the Medical Center by the Montlake elevators. You will meet with our Program Coordinator, Priscilla Estrada. Please bring demographic forms to this appointment.</li>
						</ul>
						<%end If%>
						
						<%if objRS1("Appointment") = "Pharmacy Eval" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pharmacy Evaluation</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pharmacy Evaluation</b>
							<%end If%>
							
						<ul>
						<li>Check into Medical Specialties which is located on the 3rd floor of the Medical Center by the Montlake elevators. You will meet with a transplant pharmacist.</li>
						</ul>
						<%end If%>
						
						
						<%if objRS1("Appointment") = "ECHO" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206) 598-7000</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk.</li>
						</ul>
						<%end If%>
						
						<%if objRS1("Appointment") = "Treadmill Stress Echo" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Treadmill Stress Echocardiogram (206) 598-7000</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Treadmill Stress Echocardiogram (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li><b>Do not</b> eat a large meal before your exam. If you need to eat, a light meal such as a slice of toast or bagel with juice or water is okay <b>up to 2 hours</b> before the exam.</li>
						<li>If you must take medicines in the 2 hours before your exam, please take them with <b>small sips of water</b>, not more.</li>
						<li>Check in at the Regional Heart Center, on 3rd floor of the Medical Center by the main entrance. Their hours are 8:00AM-4:00PM, Monday-Friday.</li>
						</ul>
						<%end If%>
						
						<%if objRS1("Appointment") = "3hr Glucose Tol" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 3hr Glucose Tolerance Lab (206) 598-6153</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 3hr Glucose Tolerance Lab (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li><b>Please do not eat anything after midnight the night before your test. You may drink plain water, but no tea, coffee, or other beverages.</b></li>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near from the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						
						<%if objRS1("Appointment") = "2hr Glucose Tol" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 2hr Glucose Tolerance Lab (206) 598-6153</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 2hr Glucose Tolerance Lab (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li><b>You will need to be fasting for this test. Please do not eat anything for 12 hours before your test. You may drink plain water, but no tea, coffee, or other beverages.</b></li>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near from the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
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
						<li>Check into Medical Specialties which is located on the 3rd floor of the Medical Center by the Montlake elevators. You will meet with transplant infectious diseases doctor.</li>
						</ul>
						<%end If%>
						
						<%if objRS1("Appointment") = "Colonoscopy" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Colonoscopy </b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Colonoscopy </b>
							<%end If%>
							
						<ul>
						<li>Check in at the Digestive Disease Center, on 3rd floor of the University Medical Center in the Surgery Pavilion.</li>
						</ul>
						<%end If%>
						
						
						<%if objRS1("Appointment") = "Follow-up 6 mos" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 6 Months Follow-up Appointment </b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 6 Months Follow-up Appointment </b>
							<%end If%>
							
						<ul>
						<li>Check into the Medical Specialties which is located on the 3rd floor of the Medical Center by the Montlake elevators. You will meet with Briana Brewer, ARNP. </li>
						</ul>
						<%end If%>
						
						<%if objRS1("Appointment") = "Follow-up 1 yr" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 1 Year Follow-up Appointment </b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 1 Year Follow-up Appointment </b>
							<%end If%>
							
						<ul>
						<li>Check into Medical Specialties which is located on the 3rd floor of the Medical Center by the Montlake elevators. You will meet with Briana Brewer, ARNP. </li>
						</ul>
						<%end If%>
						
						<%if objRS1("Appointment") = "Follow-up 2 yrs" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 2 Years Follow-up Appointment </b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 2 Years Follow-up Appointment </b>
							<%end If%>
							
						<ul>
						<li>Check into Medical Specialties which is located on the 3rd floor of the Medical Center by the Montlake elevators. You will meet with Briana Brewer, ARNP. </li>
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
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						
						<%if objRS1("Appointment") = "IDA Appoint" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Independent Living Donor Advocate Appointment (206) 598-3873</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br><b><i>Please arrive 15 minutes prior to your first appointment.</i></b>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Independent Living Donor Advocate Appointment (206) 598-3873</b>
							<%end If%>
							
						<ul>
						<li>Check into Medical Specialties which is located on the 3rd floor of the Medical Center by the Montlake elevators. You will meet with our Independent Living Donor Advocate, Kay Zeiss. 
						
						</ul>
						<%end If%>
						
						
						<%if objRS1("Appointment") = "RN Appoint" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Nurse Coordinator Clinic Appointment (206) 598-8134</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Nurse Coordinator Clinic Appointment (206) 598-8134</b>
							<%end If%>
							
						<ul>
						<li>Check into Medical Specialties which is located on the 3rd floor of the Medical Center by the Montlake elevators. You will meet with transplant Nurse Coordinator, Kami Sneddon.</li>
						</ul>
						<%end If%>
						
						<%if objRS1("Appointment") = "Social Work Appoint" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Appointment</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br><b><i>Please arrive 15 minutes prior to your first appointment.</i></b>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Appointment</b>
							<%end If%>
							
						<ul>
						<li>Check into Medical Specialties which is located on the 3rd floor of the Medical Center by the Montlake elevators. You will meet with transplant social worker, Bethany Zornes. If possible, please bring the person who will be providing care for you after surgery to this appointment.</li>
						</ul>
						<%end If%>
						
						<%if objRS1("Appointment") = "PCC Appoint" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Patient Care Coordinator Appointment (206) 598-8197</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Patient Care Coordinator Appointment (206) 598-8197</b>
							<%end If%>
							
						<ul>
						<li>Check into Medical Specialties which is located on the 3rd floor of the Medical Center by the Montlake elevators. You will meet with Patient Care Coordinator, Priscilla Estrada. Please bring demographic forms to this appointment.</li>
						</ul>
						<%end If%>
						
						
						<%if objRS1("Appointment") = "Iothalamate" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206) 598-4240</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Please drink <b>20 ml of water per kilogram of body weight, or about 1-2 liters 90 minutes</b> before the scan. Do not eat or drink coffee, cola, chocolate, or caffeine the morning of the testing.</li>
						<li>There will be down time during your testing. Feel free to bring your laptop or something to do while your test is being conducted. There is free WiFi in the hospital with no password required.</li>
						<li>Check into Radiology/Nuclear Medicine which is located on the 2nd floor of the Medical Center by the Pacific elevators. This test will take about four hours.</li>
						</ul>
						<%end If%>
						
						<%if objRS1("Appointment") = "MRI" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal MRI scan (206) 598-6214</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal MRI scan (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						
						
						<%if objRS1("Appointment") = "Nephrology Appoint" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Nephrology Clinic Appointment </b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br><b><i>Please arrive 15 minutes prior to your first appointment.</i></b>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Nephrology Clinic Appointment </b>
							<%end If%>
							
						<ul>
						<li>Check into Medical Specialties which is located on the 3rd floor of the Medical Center by the Montlake elevators. You will meet with transplant nephrology nurse practitioner, Briana Brewer.</li>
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
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
							
								
							
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
											
						
						
						<%if objRS1("Appointment") = "Psych"  then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Psychiatry Evaluation</b>
							<%end If%>
							
						<ul>
						<li>Check into Medical Specialties which is located on the 3rd floor of the Medical Center by the Montlake elevators. You will meet with Dr. Soeprono.</li>
						
						</ul>
						<%end If%>
						
						<%if objRS1("Appointment") = "Surgeon Eval" then
							if objRS1("AppointDate")=Previousdate then%>
								
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Surgeon Clinic Appointment</b>
									
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
					
							<br>
							<br><b><i>Please arrive 15 minutes prior to your first appointment.</i></b>
							<br>
		
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Surgeon Clinic Appointment</b>
							<%end If%>
						
						<ul>
						<li>Check into Medical Specialties which is located on the 3rd floor of the Medical Center by the Montlake elevators. You will meet with transplant surgeon.</li>
						</ul>
						
						<%end If%>
						
						<%if objRS1("Appointment") = "Renogram" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renogram </b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renogram </b>
							<%end If%>
							
						<ul>
						<li>Please be well hydrated for this test. Drink at least 24 to 36 oz. of water, 1 or 2 hours before the exam.</li>
						<li>Check into Radiology, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about an hour and a half.</li>
						</ul>
						<%end If%>
						
						
						<%if objRS1("Appointment") = "Split Renal Function" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Split Renal Function </b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Split Renal Function </b>
							<%end If%>
							
						<ul>
						<li>Please be well hydrated for this test. Drink at least 24 to 36 oz. of water, 1 or 2 hours before the exam.</li>
						<li>Go to Radiology/Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about an hour and a half.</li>
						</ul>
						<%end If%>
						
						<%if objRS1("Appointment") = "Alb/Cr Ratio" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Alb/Cr Ratio </b>
									
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Alb/Cr Ratio </b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Laboratory to give a urine sample and have blood draw for lab tests. The Lab is located on the 3rd floor of the medical center near the Cascade elevators.</li>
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
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Montlake elevators.</li>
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
						<li>Check in at the Outpatient Blood Draw to give a urine sample and have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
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
						<li>Check into the Medical Specialties Clinic which is located on the 3rd floor of the Medical Center near the Montlake elevators. </li>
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
						<li>Check in at the Outpatient Laboratory to drop off your urine collection and have blood drawn for lab tests. The Lab is located on the 3rd floor of the medical center near the Cascade elevators.</li>
						</ul>
						<%end If%>
						
						<%if  objRS1("Appointment") = "Blood draw" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Laboratory Testing</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Laboratory Testing</b>
							<%end If%>
						
						<% if Request.Form("btnSubmit")="UW Post Donor Letter" then%>
						<ul>
						<li><b>Post donation labs</b></li>
						<li><b>Urinalysis. Vitamin C supplement needs to be stopped 2 days prior to urine testing. Please resume vitamin C after urine testing is completed.</b>
						<%if objRS("Gender")="F" then %>
						<br />Note: Women that menstruate will need to complete the urinalysis at least 3 days before the start of their period or at least 3 days after their period has ended. This is to avoid contaminated specimens and the need for repeat testing. Please inform Priscilla if you need to rearrange this test. This can be done at a future date after your appointments.
						<%End If %>
						</li>
						<li>Check into the Outpatient Blood Draw to have blood drawn and provide urine sample. The lab is located on the 3rd floor of the Medical Center by the Cascade elevators. Their hours are 6:30AM-6:00PM, Monday-Friday.</li>
						</ul>
						<%else %>	
						<ul>
						<li><b>Blood draw for comprehensive and serology testing including HIV, hepatitis, and other viruses. This includes a cholesterol test. <i>You will need to be fasting for this test. Do not eat or drink anything for (12) twelve hours prior to this test. Plain water is okay. Please continue taking any prescribed medications.</i></b></li>
						<li><b>Urinalysis. Vitamin C supplement needs to be stopped 2 days prior to urine testing. Please resume vitamin C supplement after urine testing is completed.</b>
						<%if objRS("Gender")="F" then %>
						<br />Note: Women that menstruate will need to complete the urinalysis at least 3 days before the start of their period or at least 3 days after their period has ended. This is to avoid contaminated specimens and the need for repeat testing. Please inform Priscilla if you need to rearrange this test. This can be done at a future date after your appointments.
						<%End If %>
						</li>
						<li><b>2 Hour Glucose Tolerance Test. <i>You will need to be fasting for this test. Please do not eat or drink anything for (12) twelve hours before your test. Plain water is okay.</i></b></li>
						<li>Check into the Outpatient Blood Draw to have blood drawn and provide urine sample. The lab is located on the 3rd floor of the Medical Center by the Cascade elevators. Their hours are 6:30AM-6:00PM, Monday-Friday. You will need to be fasting for this testing. <b>You may have water only (12) twelve hours prior to this testing. Continue taking any prescribed medications.</b></li>
						</ul>
						<%end if %>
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
								
								<br><b>No appointment time necessary - Fasting Lipid Testing (206) 598-6153</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b>No appointment time necessary - Fasting Lipid Testing (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li><b>You will need to be fasting for this test. Do not eat or drink anything 12 hours prior to this test.</b></li>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators.</li>
						</ul>
						<%end If%>
						
						
						
						<p>
						<%PreviousDate=objRS1("AppointDate")
						PreviousTime=objRS1("AppointTime")
						objRS1.MoveNext
						Loop%>	
						
						<br>
						<%if Request.Form("btnSubmit")="Childrens Donor Letter" then%>
						<br><b>Medical Claims for these pre-approved services SHOULD NOT be submitted to your private health insurance carrier. Payment for these services is the responsibility of the Living Donor Program at the Seattle Children's Hospital.
						Please inform us as soon as possible if you experience otherwise.</b>
						<%Else%>
						<br><b>Medical Claims for these pre-approved services SHOULD NOT be submitted to your private health insurance carrier. Payment for these services is the responsibility of the Living Donor Program at the University of Washington Medical Center.
						Please inform us as soon as possible if you experience otherwise.</b>
						<%end If%>
						
						<%if Request.Form("btnSubmit")="UW Post Donor Letter" then %>
						<%else %>
						<br>
						<br /><b>Final Test results take 10-14 days for completion. If you have not been notified of your test results, please call Kami Sneddon, RN at (206) 598-8134.</b>
						<%end if %>
						<br />
						<br>If you have any questions or need to reschedule any of the above appointments, please do not hesitate to contact me at (206) 598-8197, or Kami Sneddon, RN at (206) 598-8134.
						<br>
						<br>
						<br>
						<br>Sincerely,
						
						
						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br><%=objRSPCC("Title")%>
						<br>UWMC Living Donor Program
						
					
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)
						
					<%End if
					
					
					'Close and dereference database objects
							
						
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
						Set objRS1bis = Server.CreateObject("ADODB.Recordset")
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
						
						objRS1bis.Fields.Append "Appointment", adVarChar, 2000
						objRS1bis.Fields.Append "AppointmentOther", adVarChar, 2000
						
        				objRS1bis.Fields.Append "AppointDate", adDate, 50

						objRS1bis.Fields.Append "AppointTime", adDate, 50
        				
        				objRS1bis.Fields.Append "PatientID", adInteger, 20

					
						'Open the recordset
						objRS1bis.Open	
					
					
				Set objRS =  Server.CreateObject("ADODB.Recordset")
				
				If Request.Form("Action") = "UpdateDonor" Then
				
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qTestToSchedule where  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If
				
				Else
				
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If
				
				End If

				Do While not objRS.EOF
				    if objRS("TestName") = "HLA Typing/Crossmatch/ABO" or objRS("TestName") = "HLA Typing/NKR Typing/ABO" or objRS("TestName") = "HLA Typing/ABO/A1 Lectin/NKR Typing" then
					 
					        If Request.Form("txtLetterSent"&objRS("ScheduleID"))=1 Then 
        						
						        Schedulor=objRS("ScheduledBy")
							        'Create a new row in our recordset
     					   		        objRS1bis.AddNew
     					  		        objRS1bis("PatientID") = CLng(objRS("PatientID"))
     					  		        objRS1bis("Appointment") = objRS("TestName")
								        objRS1bis("AppointmentOther") = objRS("Other")
        			      	 	        objRS1bis.Update
					        End If
					else
					
					        If Request.Form("txtLetterSent"&objRS("ScheduleID"))=1 Then 
        						
						        Schedulor=objRS("ScheduledBy")
							        'Create a new row in our recordset
     					   		        objRS1.AddNew
     					  		        objRS1("PatientID") = CLng(objRS("PatientID"))
     					  		        objRS1("Appointment") = objRS("TestName")
								        objRS1("AppointmentOther") = objRS("Other")
        			      	 	        objRS1.Update
					        End If
					 End If       
						
				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing
				
				objRS1.Sort = "Appointment "	
				objRS1bis.Sort = "Appointment "
				
				if objRS1.EOF then
				Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * from PatientDemographic where PatientID ="&objRS1bis("PatientID")&" ", Oconn, 1, 3
				Else				
				Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * from PatientDemographic where PatientID ="&objRS1("PatientID")&" ", Oconn, 1, 3
				End If
					
								%>
					
					
						<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
							<textarea rows=5 cols=100 name="txtDonor" ID="Textarea5">This letter is to inform you of testing needed for donor evaluation. These labs/tests can be done at <%=objRS("Laboratory")%></textarea>	
											
						    <input type="hidden" name="Action" value="UpdateDonor" ID="Hidden8">
							<br><input type=submit value="Print Preview" ID="Submit3" NAME="Submit2">
							<input type="hidden" name="btnSubmit" value="<%=Request.Form("btnSubmit")%>" ID="Hidden9">
							<%Set objRS3 = Server.CreateObject("ADODB.Recordset")	%>
							<%if Len(Request.Form("txtSchedulorID"))>0 then%>
								<input type="hidden" name="txtSchedulorID" value="<%=Request.Form("txtSchedulorID")%>" ID="Hidden10">
								<%
								strSQL3 = "Select * from max_adm.qTestToSchedule where LetterSent=0  and LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled IS NOT NULL and ScheduledBy="&Request.Form("txtSchedulorID")&" "
								Else
								strSQL3 = "Select * from max_adm.qTestToSchedule where LetterSent=0  and LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled IS NOT NULL and  (ScheduledBy<>1 or ScheduledBy Is Null) "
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
						
						    <%If not objRS1bis.EOF then%>
						         <li><b>Blood Draw for HLA matching</b>   	
								 <br>
								 <br>Kit instructions:
								 <br />
								 <br />1) Call Priscilla when you receive this kit in order to set draw date. 206-598-8197.
								 <br />
								 <br />2) Take the kit to the outpatient lab at 					
								 <br />Ordering information and instructions for the kit draw are attached to the kit in the envelope addressed to the lab. Please remember to bring the FedEx bag and the label with you. <b>If there are any questions regarding the kit when you arrive at the lab, please have the lab call Priscilla. 206-598-8197.</b>
								 <br />   
								 <br />3) Have blood drawn on a Monday-Thursday, preferably in the morning.
								 <br />
								 <br />4) Ship kit back using FedEx bag and label provided in the right side of the enclosed folder. We recommend placing the FedEx label on the bag prior to putting the kit inside. It must be shipped the same day. The lab may do this for you. If the lab does not send the kit for you, you will need to bring it to a FedEx office or drop off location to ship.
								 <br />
								 <br />5) It takes approximately 10-14 <u>business days</u> for results after samples have been received by our lab.
								 <br />
								 <br />
								 </li>
								 <br />
								 <p>
						            <b>Medical claims for these pre-approved services SHOULD NOT  be submitted to your private health insurance carrier. Payment for these services is the responsibility of the Living Donor Program at the University of Washington. Please inform us as soon as possible if you experience otherwise.</b>
						            <br >
						            <br>Please call me when you receive this kit. Once we receive all results and have them reviewed by a physician, we will be contacting you with the next step.
						            <br>
            						
						            <br>Sincerely,
						            <br>
						            <br>
						            <br>
            						
						            <br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						            <br><%=objRSPCC("Title")%>
						            <br>University of Washington Medical Center
						            <br>Phone: <%=objRSPCC("Phone")%>
						            <br>
							
						
						<%Else%>	
						
					        <%Do While Not objRS1.EOF %>
						
						<%if objRS1("Appointment") = "Blood draw" then%>
								<li><b>Comprehensive and serology blood draw test for HIV, Hepatitis and other viruses. This includes a cholesterol test. <i>You will need to be fasting for this test. Do not eat or drink anything 12 hours prior to this test. Plain water is okay. Please continue taking any medications.</i></b><br></li>
								<br> <li><b>Urinalysis. Vitamin C supplement needs to be stopped 2 days prior to urine testing. Please resume vitamin C after urine testing is completed.</b></li><br>
								 <br>
						<%elseif objRS1("Appointment") = "24h Ur" then%>
								<li><b>24 hour urine collection for protein, creatinine, and albumin. Please note the lab will draw your blood for creatinine at the time of completing the 24 hour urine collection.</b><br>
								<br />The lab may give you general 24 hour urine collection instructions, but we would like you to use the attached instructions.
								<%if objRS("Gender")="F" then %>
						        <br />Women that menstruate need to schedule 24 hour urine collection to be completed at least 3 days before the start of their period or at least 3 days after their cycle has ended. This is to avoid contaminated specimens and the need for repeat testing.
						        <%End If %>
						        </li>
						        <br>
						        <br>
						
						<%elseif objRS1("Appointment") = "Pr/Cr Ratio" then%>
								<li><b>Spot urine for Albumin (protein/creatinine ratio). This can be one void or spot sample. No special dietary or testing restrictions needed.</b><br></li>
						         <br>
						         <br>
						
						<%elseif objRS1("Appointment") = "HLA Typing" then%>
								<li><b>Blood Draw for HLA matching</b><br></li>
								<br />
								<br />
								
						
						<%elseif objRS1("Appointment") = "3hr Glucose Tol" then%>
							    <li><b>3-Hour Glucose Tolerance Test. <i>You will need to be fasting for this test. Do not eat or drink anything after midnight the night before this test. Plain water is ok.</i></b><br></li>
							     <br>
							     <br>
						<%elseif objRS1("Appointment") = "2hr Glucose Tol" then%>
							    <li><b>2-Hour Glucose Tolerance Test. <i>You will need to be fasting for this test. Please do not eat anything for 12 hours before your test. Plain water is ok.</i></b><br></li>
							     <br>
							     <br>										
						<%else%>
						        <li><b><%=objRS1("Appointment")&" "&objRS1("AppointmentOther")%></b><br></li>
						         <br>
						         <br>	
						<%end If%>
						
						<%
						objRS1.MoveNext
						Loop%>	
						<li><b>Please inform the lab that orders have been electronically entered through LabCorp Link.</b></li>
						<br >
						<br >
						<li><b>Please inform Priscilla when all testing has been completed. 206-598-8197.</b></li>
						</ul>
						<p>
						<b>Medical claims for these pre-approved services SHOULD NOT  be submitted to your private health insurance carrier. Payment for these services is the responsibility of the Living Donor Program at the University of Washington. Please inform us as soon as possible if you experience otherwise.</b>
						<br >
						<br>Please call me at <%=objRSPCC("Phone")%> with any questions. Once we receive all results and have them reviewed by a physician, we will be contacting you with the next step.
						<br>
						
						<br>Sincerely,
						<br>
						<br>
						<br>
						
						<br><%=objRSPCC("EmployFName")&" "& objRSPCC("EmployLName")%>
						<br><%=objRSPCC("Title")%>
						<br>University of Washington Medical Center
						<br>Phone: <%=objRSPCC("Phone")%>
						<br>
					
							
					<%End If %>		
						
						
					<%'Close and dereference database objects
							
						
						objRS1.Close
						Set objRS1 = Nothing
						
						objRS1bis.Close
						Set objRS1bis = Nothing
						
						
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
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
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
				objRS2.Open "Select* from max_adm.qTestToSchedule where PatientID="&objRS1("PatientID")&" and DateScheduled Is NOT Null and  (TestName='Admission' or TestName='Admission to ER') order by DateScheduled desc ", oConn, 1, 3
							%>
					
					<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table16">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
						<br>U<%=Replace(objRS("HospitalNum"),"-","")%>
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
						<%if objRS1("Appointment") = "Blood draw" or objRS1("Appointment") = "Blood draw - Post"  then%>
						<tr>
						<td align="center"><b>Blood Draw and Urinalysis<br>No restrictions with diet or meds</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Blood Draw<br>(3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "PCC Appoint" then%>
						<tr>
						<td align="center"><b>Patient Care Coordinator <br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical Specialties<br>and Transplantation<br>Clinic (3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "RN Appoint" then%>
						<tr>
						<td align="center"><b>Nurse Coordinator <br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical Specialties<br>and Transplantation<br>Clinic (3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Pre-Op Surgeon" then%>
						<tr>
						<td align="center"><b>Pre-Operative Surgeon<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical Specialties<br>and Transplantation<br>Clinic (3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "IDA Appoint" then%>
						<tr>
						<td align="center"><b>Independent Donor Advocate <br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical Specialties<br>and Transplantation<br>Clinic (3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Social Work Appoint" then%>
						<tr>
						<td align="center"><b>Social Work<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical Specialties<br>and Transplantation<br>Clinic (3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "ID Consult" then%>
						<tr>
						<td align="center"><b>Infectious Disease<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical Specialties<br>and Transplantation<br>Clinic (3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Pharmacy Eval" then%>
						<tr>
						<td align="center"><b>Pharmacist<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical Specialties<br>and Transplantation<br>Clinic (3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Nutrition Eval" then%>
						<tr>
						<td align="center"><b>Nutritionist<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical Specialties<br>and Transplantation<br>Clinic (3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Anesthesiology Appoint" then%>
						<tr>
						<td align="center"><b>Pre-Anesthesia<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Pre-Anesthesia Clinic<br>Surgery Pavilion<br>(3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Anesthesiology Call" then%>
						<tr>
						<td align="center"><b>Pre-Anesthesia<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Pre-Anesthesia Clinic<br>will call you</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Admission" then%>
						<tr>
						<td align="center"><b>Admission for Surgery</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b>The Surgery Services Scheduling Office will call you with your check in time.</td>
						<td align="center"><b>Surgery Pavilion<br>(2nd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Admission to ER" then%>
						<tr>
						<td align="center"><b>Admission for Surgery</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b>The Pre-anesthesia Clinic nurse will call you with the time to check in.</td>
						<td align="center"><b>Emergency Department<br>Main hospital<br>(2nd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Post-Op Surgeon" then%>
						<tr>
						<td align="center"><b>Post-Operative<br>Surgeon Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical Specialties<br>and Transplantation<br>Clinic (3rd floor)</td>
						</tr>
						<%end If%>
						<%
						objRS1.MoveNext
						Loop%>	
						
						</table>
						<p>
						<b><u>What time should I arrive?</u></b>
						<br>A staff member from the Surgical Services Scheduling Office will call you 1 to 2 days before your surgery date, between 2 p.m. and 5 p.m. They will tell you where to check in, what time to arrive, and what to bring with you. If your surgery is on a Monday, this call will be made on the Friday afternoon before. If you have not received this call from the Scheduling Office by 5 p.m. the day before your surgery, please call 206-598-6541.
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
						<br>Your surgeon or other health care provider will tell you what medicines you should take or not take in the days and weeks before your surgery. Please closely follow the instructions you receive. 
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
							<td>UWMC Main Operating Room and <b >you are checking in on the day of surgery</b></td>
							<td>UWMC Surgery Pavilion, Surgery Reception Center, 2<sup>nd</sup> floor, 1959 NE Pacific St. Seattle, Washington 98195</td>
							<td>If you park in the <b>Surgery Pavilion Garage</b>, take the
elevators from the garage to the 2nd floor (L2) of the Surgery Pavilion. Make a
right turn off the elevators. If you park in the <b >Triangle Garage</b>, you will enter UWMC lobby on the 3<sup>rd</sup>
floor. Turn left (east) and cross the Surgery Pavilion Sky Bridge. Take the
Surgery Pavilion elevators to the 2nd floor, and turn right off the elevators.</td>
						</tr>
						<tr>
							<td>UWMC Main Operating Room and <b >you are being admitted the day before surgery</b></td>
							<td>UWMC Admitting, 3<sup>rd</sup> floor, 1959 NE Pacific St. Seattle, Washington 98195</td>
							<td>From the <b>Triangle Garage</b>, go to UWMC Admitting, inside the main entrance of UWMC. Admitting is at the back of the lobby, to the right of the Information Desk.</td>
						</tr>
						</table>
						<br><b><u>Should I follow any special instructions?</u></b>
						<br>Any special instructions will be included with this letter and can be found at http://www.uwmedicine.org/patient-care/how-to-prepare/uwmc. All patients must:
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
						<li>Someone to help care for you at home who can shop for food, prepare meals, take care of any pets, do other household chores, and run errands.</li>
						<li>Someone to help care for children or anyone else you normally care for.</li>
						<li>A ride to your follow-up appointment after surgery, if you will have a follow-up appointment.</li>
						</ul>
						<p>
						<br><b><u>Where can I get more information about?</u></b>
						<ul>
						<li><b>"Surgery at UW Medical Center" YouTube video link: </b><u>https://www.youtube.com/watch?v=2nvh2rsJnhg&feature=youtu.be</u></li>
						<li>Scheduling appointments: Call your Patient Care Coordinator at 206-598-8197.</li>
						<li>Medicines or the procedure I am having: Call Kami Sneddon at 206-598-8134.</li>
						<li>Directions/Parking/Shuttle Service: <u>https://www.uwmedicine.org/locations/uw-medical-center</u></li>
						<li>Lodging Options: <u>https://www.uwmedicine.org/patient-resources/lodging-options</u></li>
						<li>Preparing for Your Clinic or Hospital Stay: <u>https://www.uwmedicine.org/patient-resources/preparing-for-your-appointment-or-hospital-stay</u></li>
						<li>Patient Resource Page: <u>https://www.uwmedicine.org/patient-resources/</u></li>
						</ul>
						<p>
						<br><b><u>Other helpful information:</u></b>
						<ul>
						<li>UWMC is a <b>fragrance-free facility</b>. Please do not use any scented products on the day of your appointments or surgery. This includes perfume, aftershave, and scented hair products, lotions, etc.</li>
						<li>Please <b>bring a photo ID</b> with you to surgery and all of your appointments.</li>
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
						<br><%=objRSPCC("Title")%>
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
			If  Request.Form("btnSubmit")="Create LTFU KP Letter" then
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
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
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
				objRS2.Open "Select organ, FullName,NurseCoordID, Laboratory, NPI from qSummary where Organ<>'Liver' and Status<>'Inactive' and PatientID ="&objRS1("PatientID")&" order by ReferralDate desc", Oconn, 1, 3
				
				Set objRSNC =  Server.CreateObject("ADODB.Recordset")
				objRSNC.Open "Select * from Employees where EmployeeID ='"&objRS2("NurseCoordID")&"' ", Oconn, 1, 3
										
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
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						<%=FormatDateTime(Date,1)%>
						<br><br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br><br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,
					    <p>
					    <br>This letter is to confirm your appointments at the University of Washington Medical Center for Post-<%=objRS2("Organ") %> transplant follow-up. <b>Some dietary restrictions may be required and, if needed, will be noted with the tests listed below</b>. 
						<br>Note: All UW Medicine clinics and hospitals will be asking patients 
						to provide <b>photo identification and insurance information</b> at <i>each clinic visit</i> for identity verification purposes.
						
						<br /><br /><b>Please bring all your prescribed medications to your Nephrology appointment.</b>
						
						<%PreviousDate=objRS1("AppointDate")%>
											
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
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Montlake elevators.</li>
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
						<li>Check into Medical Specialties for the Kidney Care Transplant Clinic which is located in Medical Specialties on the 3rd floor of the Medical Center near the Montlake elevators. You will be meeting with one of our transplant surgeons to discuss your medical condition.
						</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "RN Visit" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Nurse Coordinator Visit <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Nurse Coordinator Visit <%=objRSPCC("Phone")%></b>
							<%end If%>
							
						<ul>
						<li>Check into the Kidney Care Transplant Clinic which is located in Medical Specialties on the 3rd floor of the Medical Center near the Montlake elevators.
						</li>
						</ul>
						<%end If%>
						<p>
						
						
						<%if Left(objRS1("Appointment"),9) = "LTFU Labs" or Left(objRS1("Appointment"),11) = "P LTFU Labs" or Left(objRS1("Appointment"),8) = "Standard" or Left(objRS1("Appointment"),7) = "Bx Labs"  then%>
							<b>Lab Draw</b>
																					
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
						
						<br><br><li>Trough Levels
						<br>Please have your labs drawn prior to your morning dose of immunosuppression medication and 12hrs after your last dose.</li>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Nutritional consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206) 598-6362</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206) 598-6362</b>
							<%end If%>
							
						<ul>
						<li>Meet with kidney transplant dietician. Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>
						</ul>
						<%end If%>
						<p>
						
						<%if objRS1("Appointment") = "Pharmacy consult" then
							if objRS1("AppointDate")=Previousdate then%>
								
								<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pharmacy Evaluation</b>
								
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pharmacy Evaluation</b>
							<%end If%>
							
						<ul>
						<li>Check into Medical Specialties which is located on the 3rd floor of the Medical Center by the Montlake elevators. You will meet with a transplant pharmacist.</li>
						</ul>
						<%end If%>
						<p>
											
						<%if objRS1("Appointment") = "Pancreas US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pancreas Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pancreas Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center. It should take about 45 minutes to run the test. Please do not eat or drink prior to this test. You are free to eat after the test.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Bone Scan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Check in at Nuclear Medicine, located near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Lasix Renogram" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Check in at Nuclear Medicine, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Admitting" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Admitting (206) 598-4310</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Admitting (206) 598-4310</b>
							<%end If%>
							
						<ul>
						
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk, you will be given an identification wrist band. After checking in please go to your appointments.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal Tx US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Renal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "EKG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center located on the 3rd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Infusion" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infusion (206) 598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infusion (206) 598-4670</b>
							<%end If%>
							
						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Pancreas biopsy"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pancreas Transplant Biopsy (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pancreas Transplant Biopsy (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Please check into Radiology on the 2nd floor for the biopsy. Following the biopsy, you will be taken to 4 South (Special Procedures Unit) for 2-4 hours of observation and recovery. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Pre-Admit" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre-Admit (206) 598-4310</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre-Admit (206) 598-4310</b>
							<%end If%>
							
						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hydration" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hydration (206) 598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hydration (206) 598-4670</b>
							<%end If%>
							
						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators to begin hydration. You will be transported to Radiology for your procedure and then back to Special Procedures Unit for completion of your hydration.</li>
						<li>Anticipate to be at the hospital for <%=objRS1("AppointmentOther") %>.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Pentamidine inhalation" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pentamidine Inhalation Treatment (206) 598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pentamidine Inhalation Treatment (206) 598-4670</b>
							<%end If%>
							
						<ul>
						<li>Please Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "4S-Post Bx" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 4S-Post Biopsy (206) 598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 4S-Post Biopsy (206) 598-4670</b>
							<%end If%>
							
						<ul>
						<li>Please Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal Tx US modified" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Tx Renal Ultrasound modified (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Tx Renal Ultrasound modified (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						
						<%if objRS1("Appointment") = "Post Bx Labs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Post Biopsy Lab Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Post Biopsy Lab Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Chest CT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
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
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal Tx biopsy"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Transplant Biopsy (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Transplant Biopsy (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. After checking in please go to Radiology on the 2nd floor for the biopsy. Following the biopsy, you will be taken to 4 South (Special Procedures Unit) for 2-4 hours of observation and recovery. </li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "CXR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206) 598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206) 598-6200</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						
												
						
						<p>
						<%if objRS1("Appointment") = "PFTs" or objRS1("Appointment") = "PFT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206) 598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206) 598-4265</b>
							<%end If%>
							
						<ul>
						<li>This test is performed in the Lung Function Testing lab. Lung Function Testing is located on the 5th floor of the Medical Center across from the Pacific elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Iothalamate" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Please drink <b>20 ml of water per kilogram of body weight, or about 1-2 liters 90 minutes</b> before the scan.</li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about 4 hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO (Bellevue)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram at Bellevue (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram at Bellevue (425)646-7777</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Bellevue Regional Heart Center, 3100 Northup Way, Bellevue, WA 98004.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO (Edmonds)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Edmonds) (425)774-8251</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Edmonds) (425)774-8251</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Edmonds Regional Heart Center, 21701 76th. Ave. W, Suite 201, Edmonds, WA 98026.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal CT" then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>It is OK to eat a light meal before your CT scan. Drink plenty of fluids on the day of your scan.</li>
						<li>Continue taking any prescribed medications by your doctor. If you have any questions regarding your medications please call your nurse coordinator.</li>
						
						
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI" then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						
						
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Abdominal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Cardiac Stress Test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li><b>Do not eat for 6 hours prior</b> to your cardiac stress study, water is OK. 
						<br><b>Do not eat or drink any caffeine or "decaffeinated products 24 hours before</b> the stress study. This includes, coffee, "decaffeinated" coffee, tea (even herbal), hot chocolate, colas, or other soft drinks (i.e. Mountain Dew), chocolate, or cocoa.
						<br>Do <b>not smoke</b> cigarettes or cigars for <b>at least 4 hours</b> before the study.
						<br>If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study.</li>
						<li>Go to Radiology/Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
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
						<li>This test is done at UWMC Pulmonary Medicine. Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>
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
						<li>Please Check in at the special procedure dept, located on the 4th floor of the medical center. Take the pacific elevators to the 4th floor. </li>
						</ul>
						<%end If%>
						
					<%PreviousDate=objRS1("AppointDate")
						objRS1.MoveNext
						Loop%>	
						
						
												
						<br>To reschedule your clinic appointment, please call me at 206-598-1979.
						<br> 
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>Sonu Romana
						<br>Kidney Transplant Program Coordinator
						<br>University of Washington Medical Center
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
						
						<br><br><li>Trough Levels
						<br>Please have your labs drawn prior to your morning dose of immunosuppression medication and 12hrs after your last dose.</li>
						
						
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
			
			
			If  Request.Form("btnSubmit")="LTFU KP-UW Labs Letter" then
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
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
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
				objRS2.Open "Select organ, FullName,NurseCoordID, Laboratory, NPI from qSummary where Organ<>'Liver'  and Status<>'Inactive' and PatientID ="&objRS1("PatientID")&" order by ReferralDate desc", Oconn, 1, 3
				
				Set objRSNC =  Server.CreateObject("ADODB.Recordset")
				objRSNC.Open "Select * from Employees where EmployeeID ='"&objRS2("NurseCoordID")&"' ", Oconn, 1, 3
										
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
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						<%=FormatDateTime(Date,1)%>
						<br><br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br><br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,
					    <p>
					    <br>This letter is to confirm your appointments at the University of Washington Medical Center for Post-<%=objRS2("Organ") %> transplant follow-up. <b>Some dietary restrictions may be required and, if needed, will be noted with the tests listed below</b>. 
						<br>Note: All UW Medicine clinics and hospitals will be asking patients 
						to provide <b>photo identification and insurance information</b> at <i>each clinic visit</i> for identity verification purposes.
						
						<br /><br /><b>Please bring all your prescribed medications to your Nephrology appointment.</b>
						
						
						<%PreviousDate=objRS1("AppointDate")%>
						<br>
						<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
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
						<li>Check into Medical Specialties on the 3rd floor of the Medical Center near the Montlake elevators.</li>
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
						<li>Check into Medical Specialties for the Kidney Care Transplant Clinic which is located in Medical Specialties on the 3rd floor of the Medical Center near the Montlake elevators. You will be meeting with one of our transplant surgeons to discuss your medical condition.
						</li>
						</ul>
						<%end If%>
						<p>
						
						<%if Left(objRS1("Appointment"),9) = "LTFU Labs" or Left(objRS1("Appointment"),11) = "P LTFU Labs" or Left(objRS1("Appointment"),8) = "Standard" or Left(objRS1("Appointment"),7) = "Bx Labs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Lab Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Pentamidine inhalation" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pentamidine Inhalation Treatment (206) 598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pentamidine Inhalation Treatment (206) 598-4670</b>
							<%end If%>
							
						<ul>
						<li>Please Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Lasix Renogram" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Check in at Nuclear Medicine, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "4S-Post Bx" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 4S-Post Biopsy (206) 598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 4S-Post Biopsy (206) 598-4670</b>
							<%end If%>
							
						<ul>
						<li>Please Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						
						<%if objRS1("Appointment") = "Renal Tx US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						
						<%if objRS1("Appointment") = "Renal Tx US modified" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Tx Renal Ultrasound modified (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Tx Renal Ultrasound modified (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						
						<%if objRS1("Appointment") = "Post Bx Labs" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Post Biopsy Lab Draw (206) 598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Post Biopsy Lab Draw (206) 598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Outpatient Blood Draw to have blood drawn. The Lab is located on the 3rd floor of the medical center near the Cascade elevators. Their hours are 6:30am-6:00pm, Monday-Friday. Your paperwork will already be available at the lab.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "RN Visit" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Nurse Coordinator Visit <%=objRSPCC("Phone")%></b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Kidney Transplant Nurse Coordinator Visit <%=objRSPCC("Phone")%></b>
							<%end If%>
							
						<ul>
						<li>Check into the Kidney Care Transplant Clinic which is located in Medical Specialties on the 3rd floor of the Medical Center near the Montlake elevators.
						</li>
						</ul>
						<%end If%>
						<p>
											
						<%if objRS1("Appointment") = "Pancreas US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pancreas Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pancreas Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center. It should take about 45 minutes to run the test. Please do not eat or drink prior to this test. You are free to eat after the test.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Nutritional consult" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206) 598-6362</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206) 598-6362</b>
							<%end If%>
							
						<ul>
						<li>Meet with kidney transplant dietician. Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Pancreas biopsy"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pancreas Transplant Biopsy (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pancreas Transplant Biopsy (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Please check into Radiology on the 2nd floor for the biopsy. Following the biopsy, you will be taken to 4 South (Special Procedures Unit) for 2-4 hours of observation and recovery. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Bone Scan" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Check in at Nuclear Medicine, located near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Infusion" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infusion (206) 598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Infusion (206) 598-4670</b>
							<%end If%>
							
						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators .</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Pre-Admit" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre-Admit (206) 598-4310</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pre-Admit (206) 598-4310</b>
							<%end If%>
							
						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Hydration" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hydration (206) 598-4670</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Hydration (206) 598-4670</b>
							<%end If%>
							
						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. Then Check in at to the Special Procedures Unit on 4 South, on the 4th floor of the Medical Center, located near the Pacific elevators to begin hydration. You will be transported to Radiology for your procedure and then back to Special Procedures Unit for completion of your hydration.</li>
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
						<li>This test is done at UWMC Pulmonary Medicine. Check into the Medical Specialties Center located on the 3rd floor near the Montlake elevators. </li>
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
						<li>Please Check in at the special procedure dept, located on the 4th floor of the medical center. Take the pacific elevators to the 4th floor. </li>
						</ul>
						<%end If%>
						<p>
						
						<%if objRS1("Appointment") = "EKG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - EKG Electrocardiogram (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center located on the 3rd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Chest CT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Renal Tx biopsy"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Transplant Biopsy (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Transplant Biopsy (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk. After checking in please go to Radiology on the 2nd floor for the biopsy. Following the biopsy, you will be taken to 4 South (Special Procedures Unit) for 2-4 hours of observation and recovery. </li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal US" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206) 598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206) 598-6211</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						
						
						
						<%if objRS1("Appointment") = "Abdominal CT" then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						<li>It is OK to eat a light meal before your CT scan. Drink plenty of fluids on the day of your scan.</li>
						<li>Continue taking any prescribed medications by your doctor. If you have any questions regarding your medications please call your nurse coordinator.</li>
						
						
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before CT scan: </b>Prednisone 50 mg
						<br><b>7 hours before CT scan: </b>Prednisone 50 mg
						<br><b>1 hour before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Abdominal MRI" then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - <%=objRS1("Appointment")%> (206) 598-6214</b>
							<%end If%>
							
						<ul>
						
						
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the MRI. A prescription is enclosed for prednisone and diphenydramine (Benadryl).
						<br><b>Night prior to CT scan: </b>Benadryl 50 mg
						<br><b>13 hours before MRI: </b>Prednisone 50 mg
						<br><b>7 hours before MRI: </b>Prednisone 50 mg
						<br><b>1 hour before MRI: </b>Prednisone 50 mg, Benadryl 50 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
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
						<li>The Health Sciences Express shuttle departs from the UWMC every 15 minutes beginning at 6am until its last run at 6:15pm, located on NE Pacific Street outside the main entrance of the hospital on the 3rd floor.
						 The shuttle departs UWMC-Roosevelt Clinics every 15 minutes, on the West side of Roosevelt Way NE, south of NE 43rd Street.
						<br>The shuttle is a white/purple bus with a Roosevelt or Harborview Shuttle sign in the windshield.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "CXR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206) 598-6200</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray (206) 598-6200</b>
							<%end If%>
							
						<ul>
						<li>Check in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO (Bellevue)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram at Bellevue (425)646-7777</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram at Bellevue (425)646-7777</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Bellevue Regional Heart Center, 3100 Northup Way, Bellevue, WA 98004.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO (Edmonds)" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Edmonds) (425)774-8251</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (Edmonds) (425)774-8251</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Edmonds Regional Heart Center, 21701 76th. Ave. W, Suite 201, Edmonds, WA 98026.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECHO" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206) 598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206) 598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PFTs" or objRS1("Appointment") = "PFT"  then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206) 598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Testing (206) 598-4265</b>
							<%end If%>
							
						<ul>
						<li>This test is performed in the Lung Function Testing lab. Lung Function Testing is located on the 5th floor of the Medical Center across from the Pacific elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Iothalamate" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Iothalamate Clearance (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li>Please drink <b>20 ml of water per kilogram of body weight, or about 1-2 liters 90 minutes</b> before the scan.</li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about 4 hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Admitting" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Admitting (206) 598-4310</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Admitting (206) 598-4310</b>
							<%end If%>
							
						<ul>
						
						<li>Please check into UWMC Admitting desk located on the 3rd floor of the hospital behind the information desk, you will be given an identification wrist band. After checking in please go to your appointments.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "Cardiac Stress Test" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206) 598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206) 598-4240</b>
							<%end If%>
							
						<ul>
						<li><b>Do not eat for 6 hours prior</b> to your cardiac stress study, water is OK. 
						<br><b>Do not eat or drink any caffeine or "decaffeinated products 24 hours before</b> the stress study. This includes, coffee, "decaffeinated" coffee, tea (even herbal), hot chocolate, colas, or other soft drinks (i.e. Mountain Dew), chocolate, or cocoa.
						<br>Do <b>not smoke</b> cigarettes or cigars for <b>at least 4 hours</b> before the study.
						<br>If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study.</li>
						<li>Go to Radiology/Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end if %>
						
						
						
						
						
					<%PreviousDate=objRS1("AppointDate")
						objRS1.MoveNext
						Loop%>	
						
						
						
						
						<br>To reschedule your clinic appointment, please call me at 206-598-1979.
						<br> 
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>Sonu Romana
						<br>Kidney Transplant Program Coordinator
						<br>University of Washington Medical Center
						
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
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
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
				objRS2.Open "Select* from max_adm.qTestToSchedule where PatientID="&objRS1("PatientID")&" and DateScheduled Is NOT Null and  TestName='Admission' order by DateScheduled desc ", oConn, 1, 3
							%>
					
					<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table26">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
						
						
						<%if objRS1("Appointment") = "Blood draw"  or objRS1("Appointment") = "Blood draw - Post" then%>
						<tr>
						<td align="center"><b>Blood Draw<br>No restrictions with diet or meds</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Blood Draw<br>(3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "RN Visit" or objRS1("Appointment") = "RN Appoint"  then%>
						<tr>
						<td align="center"><b>Nurse Visit with <br><%=objRS1("AppointmentOther")%></td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical<br>Specialties Clinic<br>(3rd floor)</td>
						</tr>
						<%end If%>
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
						<%if objRS1("Appointment") = "IDA Appoint" then%>
						<tr>
						<td align="center"><b>Independent Donor Advocate<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical<br>Specialties Clinic<br>(3rd floor)</td>
						</tr>
						<%end If%>
						
						<%if objRS1("Appointment") = "Social Work Appoint" then%>
						<tr>
						<td align="center"><b>Social Work<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical<br>Specialties Clinic<br>(3rd floor)</td>
						</tr>
						<%end If%>
						
						<%if objRS1("Appointment") = "Nutrition Eval" then%>
						<tr>
						<td align="center"><b>Nutritionist<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical<br>Specialties Clinic<br>(3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Pharmacy Eval" then%>
						<tr>
						<td align="center"><b>Pharmacist<br>Appointment</td>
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
						<br>Any special instructions will be included with this letter and can be found at http://www.uwmedicine.org/patient-care/how-to-prepare/uwmc. All patients must:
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
						<li><b>"Surgery at UW Medical Center" YouTube video link: </b><u>https://www.youtube.com/watch?v=2nvh2rsJnhg&feature=youtu.be</u></li>
						<li>Scheduling appointments: Call your Patient Care Coordinator.</li>
						<li>Medicines or the procedure I am having: Call your Transplant Nurse Coordinator.</li>
						<li>Directions/Parking/Shuttle Service: <u>https://www.uwmedicine.org/locations/uw-medical-center</u></li>
						<li>Lodging Options: <u>https://www.uwmedicine.org/patient-resources/lodging-options</u></li>
						<li>Preparing for Your Clinic or Hospital Stay: <u>https://www.uwmedicine.org/patient-resources/preparing-for-your-appointment-or-hospital-stay</u></li>
						<li>Patient Resource Page: <u>https://www.uwmedicine.org/patient-resources/</u></li>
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
						<br><%=objRSPCC("Title")%>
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
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where LetterSent=0  and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled Is NOT Null and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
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
				objRS2.Open "Select* from max_adm.qTestToSchedule where PatientID="&objRS1("PatientID")&" and DateScheduled Is NOT Null and  TestName='Admission' order by DateScheduled desc ", oConn, 1, 3
							%>
					
					<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table22">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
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
						<br>U<%=objRS("HospitalNum")%>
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
						<%if objRS1("Appointment") = "Blood draw"  or objRS1("Appointment") = "Blood draw - Post" then%>
						<tr>
						<td align="center"><b>Blood Draw and Urinalysis<br>No restrictions with diet or meds</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Blood Draw<br>(3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "RN Visit" or objRS1("Appointment") = "RN Appoint"  then%>
						<tr>
						<td align="center"><b>Nurse Coordinator Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical Specialties<br>and Transplantation<br>Clinic (3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Pre-Op Surgeon" then%>
						<tr>
						<td align="center"><b>Pre-Operative Surgeon<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical Specialties<br>and Transplantation<br>Clinic (3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Anesthesiology Appoint" then%>
						<tr>
						<td align="center"><b>Pre-Anesthesia<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Pre-Anesthesia Clinic<br>Surgery Pavilion<br>(3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Admission" then%>
						<tr>
						<td align="center"><b>Admission for Surgery</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b>The Surgery Services Scheduling Office will call you with your check in time.</td>
						<td align="center"><b>Surgery Pavilion<br>(2nd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Nephrology Appoint" then%>
						<tr>
						<td align="center"><b>Pre-Operative Nephrology<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical Specialties<br>and Transplantation<br>Clinic (3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "IDA Appoint" then%>
						<tr>
						<td align="center"><b>Independent Donor Advocate<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical Specialties<br>and Transplantation<br>Clinic (3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Social Work Appoint" then%>
						<tr>
						<td align="center"><b>Social Work<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical Specialties<br>and Transplantation<br>Clinic (3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Post-Op Surgeon" then%>
						<tr>
						<td align="center"><b>Post-Operative Surgeon<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical Specialties<br>and Transplantation<br>Clinic (3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Nutrition Eval" then%>
						<tr>
						<td align="center"><b>Nutritionist<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical Specialties<br>and Transplantation<br>Clinic (3rd floor)</td>
						</tr>
						<%end If%>
						<%if objRS1("Appointment") = "Pharmacy Eval" then%>
						<tr>
						<td align="center"><b>Pharmacist<br>Appointment</td>
						<td align="center"><b><%=WeekDayName(WeekDay(objRS1("AppointDate")))%>,<br><%=objRS1("AppointDate")%></td>
						<td align="center"><b><%If InStr(1,objRS1("AppointTime"),":",1)=2 then response.Write Left(objRS1("AppointTime"),4)&Right(objRS1("AppointTime"),2) else response.Write Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%></td>
						<td align="center"><b>Medical Specialties<br>and Transplantation<br>Clinic (3rd floor)</td>
						</tr>
						<%end If%>
						<%
						objRS1.MoveNext
						Loop%>	
						
						</table>
						<p>
						<b><u>What time should I arrive?</u></b>
						<br>A staff member from the Surgical Services Scheduling Office will call you 1 to 2 days before your surgery date, between 2 p.m. and 5 p.m. They will tell you where to check in, what time to arrive, and what to bring with you. If your surgery is on a Monday, this call will be made on the Friday afternoon before. If you have not received this call from the Scheduling Office by 5 p.m. the day before your surgery, please call 206-598-6541.
						<br>
						<br><b><u>How long will I be in the hospital?</u></b>
						<br>You are scheduled to stay in the hospital for 4 days.
						<br>
						
						<br><b><u>Should I stop taking my medications?</u></b>
						<br>Your surgeon or other health care provider will tell you what medicines you should take or not take in the days and weeks before your surgery. Please closely follow the instructions you receive.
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
							<td>UWMC Main Operating Room and <b >you are checking in on the day of surgery</b></td>
							<td>UWMC Surgery Pavilion, Surgery Reception Center, 2<sup>nd</sup> floor, 1959 NE Pacific St. Seattle, Washington 98195</td>
							<td>If you park in the <b>Surgery Pavilion Garage</b>, take the
elevators from the garage to the 2nd floor (L2) of the Surgery Pavilion. Make a
right turn off the elevators. If you park in the <b >Triangle Garage</b>, you will enter UWMC lobby on the 3<sup>rd</sup>
floor. Turn left (east) and cross the Surgery Pavilion Sky Bridge. Take the
Surgery Pavilion elevators to the 2nd floor, and turn right off the elevators.</td>
						</tr>
						<tr>
							<td>UWMC Main Operating Room and <b >you are being admitted the day before surgery</b></td>
							<td>UWMC Admitting, 3<sup>rd</sup> floor, 1959 NE Pacific St. Seattle, Washington 98195</td>
							<td>From the <b>Triangle Garage</b>, go to UWMC Admitting, inside the main entrance of UWMC. Admitting is at the back of the lobby, to the right of the Information Desk.</td>
						</tr>
						</table>
						<br><b><u>Should I follow any special instructions?</u></b>
						<br>Any special instructions will be included with this letter and can be found at http://www.uwmedicine.org/patient-care/how-to-prepare/uwmc. All patients must:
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
						<li>Cash or card to pay for discharge medicines.</li>
						<li>A ride home from the hospital.</li>
						<li>Someone to help care for you at home who can shop for food, prepare meals, take care of any pets, do other household chores, and run errands.</li>
						<li>Someone to help care for children or anyone else you normally care for.</li>
						<li>A ride to your follow-up appointments after surgery.</li>
						</ul>
						<p>
						<br><b><u>Where can I get more information about?</u></b>
						<ul>
						<li><b>"Surgery at UW Medical Center" YouTube video link: </b><u>https://www.youtube.com/watch?v=2nvh2rsJnhg&feature=youtu.be</u></li>
						<li>Scheduling appointments: Call your Patient Care Coordinator at 206-598-8197.</li>
						<li>Medicines or the procedure I am having: Call your Transplant Nurse Coordinator.</li>
						<li>Directions/Parking/Shuttle Service: <u>https://www.uwmedicine.org/locations/uw-medical-center</u></li>
						<li>Lodging Options: <u>https://www.uwmedicine.org/patient-resources/lodging-options</u></li>
						<li>Preparing for Your Clinic or Hospital Stay: <u>https://www.uwmedicine.org/patient-resources/preparing-for-your-appointment-or-hospital-stay</u></li>
						<li>Patient Resource Page: <u>https://www.uwmedicine.org/patient-resources/</u></li>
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
						<br><%=objRSPCC("Title")%>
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
							objRS1.Open "Select* from max_adm.qTestToSchedule where ( LetterSent=0 ) and  LetterNotNeeded=0 and DateCancelled IS NULL  and ScheduledBy="&Request.Form("txtSchedulorID")&" ", oConn, 1, 3
							Else
							objRS1.Open "Select* from max_adm.qTestToSchedule where ( LetterSent=0 ) and  LetterNotNeeded=0 and DateCancelled IS NULL and DateScheduled IS NOT NULL and ScheduledBy="&Request.Form("txtSchedulorID")&" ", oConn, 1, 3
							End IF
					Else
				objRS1.Open "Select* from max_adm.qTestToSchedule where DateScheduled Is NOT Null and ( LetterSent=0)  and LetterNotNeeded=0 and DateCancelled IS NULL and  (ScheduledBy<>1 or ScheduledBy Is Null)", oConn, 1, 3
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
