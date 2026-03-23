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
					Dim objRS3
					Dim objRS2
					Dim objRS1
					Dim adDate
					Dim varchar
					Dim adVarChar
					Dim objParm
					Dim icounter
					Dim PreviousDate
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
					objParm.Value = Request.QueryString("Referral")
					End IF


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>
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
					
					<p>
						<br>This letter is to confirm your appointments at the University of Washington Medical Center for pre-liver transplant follow-up. <b>Please note the important dietary instructions</b>. 
						
						<br>
						<br><b><i>important financial information:</i> In order to insure proper billing, you will need to notify us if there has been any change in your insurance benefits. If your insurance benefits have changed <u>or</u> if you need 
						a referral from your primary physician to see a specialist, it is your responsibility to request the referral and providers us with any/all the updated information. **Remember <u>if</u> your insurance requires a referral they <u>do</u> have expiration dates and will need to be renewed. 
						For insurance questions please contact Diana Rodriguez, Patient Financial Counselor at 206-598-6083.</b>
						<br>
						<br>
						<%Set objRS2 =  Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * from WorkupL where  (ReferralID =" & Request.QueryString("Referral")&") ", Oconn, 1, 3
							
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

					
						'Our LabValue or result field
        				objRS1.Fields.Append "Appointment", adVarChar, 2000

						'Our LabNum field
        				objRS1.Fields.Append "AppointDate", adDate, 50

						'Our LabDate field
        				objRS1.Fields.Append "AppointTime", adDate, 50

					
						'Open the recordset
						objRS1.Open
					
					
						IF Len(objRS2("BloodDrawDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "BloodDraw"
        			      	 	objRS1("AppointDate") = objRS2("BloodDrawDate")
								objRS1("AppointTime") =  Right(objRS2("BloodDrawTime"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("BloodDraw2Date"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "BloodDraw2"
        			      	 	objRS1("AppointDate") = objRS2("BloodDraw2Date")
								objRS1("AppointTime") =  Right(objRS2("BloodDraw2Time"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("BloodDraw3Date"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "BloodDraw3"
        			      	 	objRS1("AppointDate") = objRS2("BloodDraw3Date")
								objRS1("AppointTime") =  Right(objRS2("BloodDraw3Time"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("UrineToxDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "UrineTox"
        			      	 	objRS1("AppointDate") = objRS2("UrineToxDate")
								objRS1("AppointTime") =  Right(objRS2("UrineToxTime"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("ABGDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "ABG"
        			      	 	objRS1("AppointDate") = objRS2("ABGDate")
								objRS1("AppointTime") =  Right(objRS2("ABGTime"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("PFTDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "PFT"
        			      	 	objRS1("AppointDate") = objRS2("PFTDate")
								objRS1("AppointTime") =  Right(objRS2("PFTTime"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("TxClassDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "TxClass"
        			      	 	objRS1("AppointDate") = objRS2("TxClassDate")
								objRS1("AppointTime") =  Right(objRS2("TxClassTime"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("SurgeonTalkDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "SurgeonTalk"
        			      	 	objRS1("AppointDate") = objRS2("SurgeonTalkDate")
								objRS1("AppointTime") =  Right(objRS2("SurgeonTalkTime"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("PreOLTDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "PreOLT"
        			      	 	objRS1("AppointDate") = objRS2("PreOLTDate")
								objRS1("AppointTime") =  Right(objRS2("PreOLTTime"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("SocialWDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "SocialW"
        			      	 	objRS1("AppointDate") = objRS2("SocialWDate")
								objRS1("AppointTime") =  Right(objRS2("SocialWTime"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("DietDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "Diet"
        			      	 	objRS1("AppointDate") = objRS2("DietDate")
								objRS1("AppointTime") =  Right(objRS2("DietTime"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("CXRDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "CXR"
        			      	 	objRS1("AppointDate") = objRS2("CXRDate")
								objRS1("AppointTime") =  Right(objRS2("CXRTime"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("CTDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "CT"
        			      	 	objRS1("AppointDate") = objRS2("CTDate")
								objRS1("AppointTime") =  Right(objRS2("CTTime"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("ChestCTDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "ChestCT"
        			      	 	objRS1("AppointDate") = objRS2("ChestCTDate")
								objRS1("AppointTime") =  Right(objRS2("ChestCTTime"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("AbdMRIDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "AbdMRI"
        			      	 	objRS1("AppointDate") = objRS2("AbdMRIDate")
								objRS1("AppointTime") =  Right(objRS2("AbdMRITime"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("AbdUSDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "AbdUS"
        			      	 	objRS1("AppointDate") = objRS2("AbdUSDate")
								objRS1("AppointTime") =  Right(objRS2("AbdUSTime"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("TIPSDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "TIPS"
        			      	 	objRS1("AppointDate") = objRS2("TIPSDate")
								objRS1("AppointTime") =  Right(objRS2("TIPSTime"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("RenalUSDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "RenalUS"
        			      	 	objRS1("AppointDate") = objRS2("RenalUSDate")
								objRS1("AppointTime") =  Right(objRS2("RenalUSTime"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("TransVagUSDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "TransVagUS"
        			      	 	objRS1("AppointDate") = objRS2("TransVagUSDate")
								objRS1("AppointTime") =  Right(objRS2("TransVagUSTime"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("Cardiac2Date"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "Cardiac2"
        			      	 	objRS1("AppointDate") = objRS2("Cardiac2Date")
								objRS1("AppointTime") =  Right(objRS2("Cardiac2Time"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("RestingDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "Resting"
        			      	 	objRS1("AppointDate") = objRS2("RestingDate")
								objRS1("AppointTime") =  Right(objRS2("RestingTime"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("CardiacDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "Cardiac"
        			      	 	objRS1("AppointDate") = objRS2("CardiacDate")
								objRS1("AppointTime") =  Right(objRS2("CardiacTime"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("EchoDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "Echo"
        			      	 	objRS1("AppointDate") = objRS2("EchoDate")
								objRS1("AppointTime") =  Right(objRS2("EchoTime"),11)
        						objRS1.Update
						End If
						IF Len(objRS2("ECGDate"))>0 THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("Appointment") = "ECG"
        			      	 	objRS1("AppointDate") = objRS2("ECGDate")
								objRS1("AppointTime") =  Right(objRS2("ECGTime"),11)
        						objRS1.Update
						End If
						
					
					objRS1.Sort = "AppointDate , AppointTime "
							
						PreviousDate=objRS1("AppointDate")%>
						
						<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
						<br>
						<br>
						<%Do While Not objRS1.EOF %>
						<p>
						<%if objRS1("Appointment") = "BloodDraw" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Function Tests & 1st Blood Typing (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Function Tests & 1st Blood Typing (206)598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood draw. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "BloodDraw2" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 2nd Blood Typing (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - 2nd Blood Typing (206)598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood draw. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "BloodDraw3" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Blood Draw (206)598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood draw. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "UrineTox" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Urine Tox (206)598-6153</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Urine Tox (206)598-6153</b>
							<%end If%>
							
						<ul>
						<li>Check-in at the Outpatient Blood Draw to have blood draw. The Lab is located on the 3rd floor of the main hospital across the Cascade elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ABG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206)598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Arterial Blood Gas (206)598-4265</b>
							<%end If%>
							
						<ul>
						<li>This blood is drawn in the Pulmonary Diagnostic Services lab. The lab is room EC 236, located on the 2nd floor of the Medical Center near the Emergency Room.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PFT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Test (206)598-4265</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Pulmonary Function Test (206)598-4265</b>
							<%end If%>
							
						<ul>
						<li>This test is performed in the Pulmonary Diagnostic Services lab. The lab is room EC 236, located on the 2nd floor of the Medical Center near the Emergency Room.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "TxClass" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Class (206)598-6658</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Class (206)598-6658</b>
							<%end If%>
							
						<ul>
						<li>Our transplant nurse coordinator and pharmacist conduct this class. The class will run until about 12:00PM. The class is held in the back of the Plaza Cafe (located on the 1st floor of the Medical Center)
						in the conference rooms B and C. <br><b>You must bring all identified caregivers (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process.</b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "SurgeonTalk" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Surgeon's Talk</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Liver Transplant Surgeon's Talk</b>
							<%end If%>
							
						<ul>
						<li>Check into the Liver Care Transplant Clinic which is located on the 3rd floor of the Medical Center near the Cascade elevators. You will be meeting with one of our transplant surgeons to discuss your future surgical needs.
						This process will last approximately 2 hours. <br><b>You must bring your primary support person (spouse/partner/firend and/or other family members) to this appointment.</b></li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "PreOLT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Hepatology Clinic Appointment (206)598-6658</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transplant Hepatology Clinic Appointment (206)598-6658</b>
							<%end If%>
							
						<ul>
						<li><b>Please note we have moved to 8SE; </b>take the Cascade elevators to the 8th floor, as you exit the elevator turn right and follow the signs to the Liver Transplant Clinic check-in desk.
						We request that you check-in 15 minutes prior to your scheduled appointment time to help expedite the check-in/registration process that we are required to ask upon arrival. Thank you in advance for your cooperation.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "SocialW" then
						If objRS2("SocialWName")="Stacey McCandlish" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-4599</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-4599</b>
							<%end If%>
							<ul>
						<li>Meet with liver transplant social worker, <b>Stacey McCandlish</b>. Stacey's office is room SE 4103, across from the Cascade Elevators on the 4th floor of the Medical Center.
						<br><b>You must bring all identified caregivers (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process therefore the appointment will be cancelled if your support person is not able to attend.</b></li>
						</ul>
						<%Elseif  objRS2("SocialWName")="Sara Houck" then	
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-3870</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Social Work Consult (206)598-3870</b>
							<%end If%>
							<ul>
						<li>Meet with liver transplant social worker, <b>Sara Houck</b>. Sara's office is room SE 4101, across from the Cascade Elevators on the 4th floor of the Medical Center.
						<br><b>You must bring all identified caregivers (spouse/partner/friend and/or other family members). This support is an important aspect of the transplant process therefore the appointment will be cancelled if your support person is not able to attend.</b></li>
						</ul>
						<%End If	%>
							
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Diet" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Dietary Consult (206)598-6362</b>
							<%end If%>
							
						<ul>
						<li>Meet with liver transplant dietician, Cathy Seifert. You will need to take the Pacific Elevators to the 7th floor of the Medical Center. You will then need to follow the signs to Nutrition Clinic, which is not far from the Pacific elevators.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "CXR" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest X-Ray</b>
							<%end If%>
							
						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ChestCT" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Chest CT scan (206)598-6214</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone, Zantac, and diphenydramine (Benadryl).
						<br><b>12 hours before CT scan: </b>Prednisone 50 mg
						<br><b>2 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg, Zantac 150 mg</li>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						
						<p>
						<%if objRS1("Appointment") = "CT" then
						
						
						
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT scan (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal CT scan (206)598-6214</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> four hours prior to your CT scan. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<%if objRS("CrOver") then%>
						<li><b><u>Protocol for CT scan for patients with Creatinine levels greater than 1.2</u></b>
						<br>1. <b>Hydration:</b> Active hydration is most helpful in mitigating contrast-induced nephrotoxicity. On the day of your CT scan appointment, please bring with you <b>two</b> 16oz. bottles of water. You will need to drink
						all of it 1-2 hours before the CT scan. This is in addition to your usual fluid intake.
						<br><br>2. <b>Medication:</b> Start taking the Mucomyst 600mg once orally <b><u>24 hours</u></b> prior to CT scan appointment and again <b><u>12 hours</u></b> prior to your appointment. Following your CT scan you will need to take the third dose 
						<b><u>12 hours</u></b> after your CT scan and the last dose <b><u>24 hours</u></b> after your CT, make sure you drink plenty of water.</li>
						<%end If%>
						<%if objRS("ContrastAllergy") then%>
						<li><b><u>Premedication protocol for contrast allergy</u></b>
						<br>Because you have an allergy to contrast dye, you will need to follow a premedication protocol before the CT scan. A prescription is enclosed for prednisone, Zantac, and diphenydramine (Benadryl).
						<br><b>12 hours before CT scan: </b>Prednisone 50 mg
						<br><b>2 hours before CT scan: </b>Prednisone 50 mg, Benadryl 50 mg, Zantac 150 mg</li>
						<%end If%>
						<%if objRS("CrOver") or objRS("ContrastAllergy") then%>
						<li>You will need to take the attached prescription to your local pharmacy of preference and have it filled.</li>
						<%end if%>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						
						
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "AbdMRI" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal MRI scan (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal MRI scan (206)598-6214</b>
							<%end If%>
							
						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "AbdUS" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Abdominal Ultrasound (206)598-6214</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "TIPS" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - TIPS Ultrasound (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - TIPS Ultrasound (206)598-6214</b>
							<%end If%>
							
						<ul>
						<li>You can have <u>clear liquids only</u> six hours prior to your Ultrasound. Clear liquids include water, tea, black coffee, juice, clear broth, and Jell-O.
						Continue taking any prescribed medications. If you have any questions regarding your medications please call your nurse coordinator.</li>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "RenalUS" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206)598-6214</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Renal Ultrasound (206)598-6214</b>
							<%end If%>
							
						<ul>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "TransVagUS" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transvaginal Ultrasound (206)598-6211</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Transvaginal Ultrasound (206)598-6211</b>
							<%end If%>
							
						<ul>
						<li>Please drink 32oz. of water one hour prior to your ultrasound.</li>
						<li>Check-in at the main desk in Radiology, located near the Pacific elevators on the 2nd floor of the Medical Center.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Cardiac2" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206)598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206)598-4240</b>
							<%end If%>
							
						<ul>
						<li>Have <b><u>water only</u></b> for 6 hours before the cardiac stress study. Have <b><u>no caffeine</u></b> for 24 hours before the stress study.
						If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study. <b>A full instruction sheet is enclosed for the cardiac stress study. Please read these instructions carefully, and follow the dietary restrictions.</b></li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Resting" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study Day 2 (206)598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study Day 2 (206)598-4240</b>
							<%end If%>
							
						<ul>
						<li>Have <b><u>water only</u></b> for 6 hours before the cardiac stress study. Have <b><u>no caffeine</u></b> for 24 hours before the stress study.
						If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study. <b>A full instruction sheet is enclosed for the cardiac stress study. Please read these instructions carefully, and follow the dietary restrictions.</b></li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Cardiac" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206)598-4240</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Cardiac Stress Study (206)598-4240</b>
							<%end If%>
							
						<ul>
						<li>Have <b><u>water only</u></b> for 6 hours before the cardiac stress study. Have <b><u>no caffeine</u></b> for 24 hours before the stress study.
						If you are on nitrates or beta-blockers, (Nadolol, Atenolol, Propranolol (Inderal), Metoprolol (Lopresser or Toprol XL)), do not take these medications the morning of
						the cardiac stress study. <b>A full instruction sheet is enclosed for the cardiac stress study. Please read these instructions carefully, and follow the dietary restrictions.</b></li>
						<li>Go to Nuclear Medicine, near the Pacific elevators on the 2nd floor of the Medical Center. This test will take about two-three hours.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "Echo" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206)598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - Echocardiogram (UWMC) (206)598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check-in at the Regional Heart Center, on 3rd floor of the Medical Center. They are located right off the main entrance by the information desk.</li>
						</ul>
						<%end If%>
						<p>
						<%if objRS1("Appointment") = "ECG" then
							if objRS1("AppointDate")=Previousdate then%>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - ECG Electrocardiogram (206)598-7000</b>
							<%Else%>
							<br><u><b><%=FormatDateTime(objRS1("AppointDate"),1)%></b></u>
							<br>
							<br>
							<br><b><%=Left(objRS1("AppointTime"),5)&Right(objRS1("AppointTime"),2)%> - ECG Electrocardiogram (206)598-7000</b>
							<%end If%>
							
						<ul>
						<li>Check-in at the Cardiology Diagnostic Center, on 3rd floor of the Medical Center across from the main entrance.</li>
						</ul>
						<%end If%>
						
						
						<%PreviousDate=objRS1("AppointDate")
						objRS1.MoveNext
						Loop%>	
						
					
						<p>
						<br>If you have any questions or if you need to reschedule any of the above appointments, please do not hesitate to contact me, my direct number is (206)598-6658.
						<br>
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>Tresa McDaniel
						<br>Liver Transplant Program Coordinator
						<br>University of Washinton Medical Center
						<br>Phone: 206-598-6658
						
					<%objRS2.Close
						Set objRS2 = Nothing
						
						objRS1.Close
						Set objRS1 = Nothing%>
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
