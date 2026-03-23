<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >



				
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS2
					Dim objRS4
					Dim UserRS
					Dim note
					Dim patno
					Dim objRS1
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objCmd1
					Dim rs1
					Dim objParm
					Dim objParm1
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim objCmd4
					Dim  objRS3
					Dim strSQL3
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim pp1
					Dim pp2
					Dim pp3
					Dim RecCMV
					Dim attendeesIDs
					attendeesIDs = "0"
					RecCMV=" "
					Dim DonorCMV
					DonorCMV=" "
					Dim pendingNote
					pendingNote = ""
					Dim contraindicationsNote
					contraindicationsNote = ""
					note= ""
					

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

                     Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					
					Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	                objRS4.Open "Select * from Employees Where EmployeeLogin='"&UserRS("UserLogin")&"' ", oConn, 1, 3
	                
	                pendingNote = ""
	                %>
	               
	               <%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where  StudyDate is Null and (Required=1 or Routine=1 or Phase2=1 or Miscellaneous=1) and (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                        Do While not objRS2.EOF 
						 
						 pendingNote = pendingNote &"- "& objRS2("Study")&"<br>"
						
						objRS2.MoveNext
							Loop
							
						objRS2.Close
					    Set objRS2 = Nothing
					    
					  
                   
                   
				
	               
		            adCmdText = 1

' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LetterPatientCommittee"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDConference"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Conf")



					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					
					If objRS("Gender") = "F" Then
							pp1 = "she"
							pp2 = "her"
							pp3 = "Ms."
						Else
							pp1 = "he"
							pp2 = "his"
							pp3 = "Mr."
						End If
                        
                        
                           if objRS("ReasonGraftLoss") then note = note &"<br>- Renal disease with a significant potential for recurrence and early kidney graft loss"
					       if objRS("ReasonLupus") then note = note &"<br>- Active inflammatory kidney disease"
					       if objRS("ReasonTreatInf") then note = note &"<br>- Acute or chronic medical condition such as active infection or open wound that requires ongoing treatment"
					       if objRS("ReasonWeight") then note = note &"<br>- BMI>38"
					       if objRS("ReasonAbdSurgery") then note = note &"<br>- Multiple prior abdominal surgeries"
					       if objRS("ReasonOncology") then note = note &"<br>- History of malignancy within the window for recurrence surveillance"
					       if objRS("ReasonCardiac") then note = note &"<br>- Significant cardiac disease"
					       if objRS("ReasonVascular") then note = note &"<br>- Significant vascular disease including peripheral or cerebrovascular"
					       if objRS("ReasonDecompensation") then note = note &"<br>- Medical conditions with substantial potential for decompensation and deterioration in quality of life after exposure to immunosuppression and kidney transplantation"
					       if objRS("ReasonMobility") then note = note &"<br>- Limited mobility or inability to move and or walk, this includes the inability to participate in physical therapy as directed"
					       if objRS("ReasonInadequateSupport") then note = note &"<br>- Limited care support. Patients will need to continue to identify appropriate caregivers. Kidney  transplant candidates are required to identify several caregivers, including both a primary caregiver as well as one or more secondary caregivers who could assume care of the patient if the primary caregiver is unavailable or unable to provide all support needs. This includes incarceration preventing immediate access to adequate transplant medical care"
					       if objRS("ReasonNotRelocating") then note = note &"<br>- Inability to relocate to the greater Seattle area for at least 6 weeks after the transplant for ongoing specialized care, for those patients who reside away from immediate access to specialized care"
					       if objRS("ReasonGraftFailureHx") then note = note &"<br>- Failure of prior kidney graft from non-compliance"
					       if objRS("ReasonLifeExpect") then note = note &"<br>- Life expectancy less than 5 years"
					       if objRS("ReasonInfection") then note = note &"<br>- Chronic active infection that cannot be treated eg: as bone infection or decubitus ulcers"
					       if objRS("ReasonCancer") then note = note &"<br>- Active malignancy /history of malignancy with a prohibitively high risk of cancer recurrence after transplant"
					       if objRS("ReasonPulmonary") then note = note &"<br>- Severe pulmonary disease"
					       if objRS("ReasonVesselDz") then note = note &"<br>- Severe blood vessel disease (peripheral, coronary, cerebral)"
					       if objRS("ReasonPsychia") then note = note &"<br>- Severe debility"
					       if objRS("ReasonAtheros") then note = note &"<br>- Severe aortoiliac atherosclerosis precluding successful transplant or to induce significant risk to the patient from surgery (limb loss or death)"
					       if objRS("ReasonNutrition") then note = note &"<br>- Severe malnutrition"
					       if objRS("ReasonGastroparesis") then note = note &"<br>- Severe untreatable diabetic gastroparesis and/or bowel dismotility"
					       if objRS("ReasonPGraftFailureHx") then note = note &"<br>- Failure of prior pancreas graft from non-compliance"
					       if objRS("ReasonThrombosis") then note = note &"<br>- Severe thrombophilia/hypercoagulability with significant risk of thrombosis (blood clot)"
					       if objRS("ReasonBMI30") then note = note &"<br>- BMI>30"
					       if objRS("ReasonObesity") then note = note &"<br>- Morbid obesity, defined as BMI>40"
					       if objRS("ReasonAdvLDz") then note = note &"<br>- Advanced liver disease where a patient is not eligible for simultaneous liver tx"
					       if objRS("ReasonShortGut") then note = note &"<br>- Short gut syndrome / severe malabsorption disorder"
					       if objRS("ReasonHIV") then note = note &"<br>- HIV + status with CD4 counts < 200/mm3 / detectable viral load"
					       if objRS("ReasonAnatomie") then note = note &"<br>- Anatomic issues technically precluding  the transplantation including multiple prior abdominal surgeries, radiation exposure, extensive scarring"
					       if objRS("ReasonDrug") then note = note &"<br>- Active substance (which could include prescription medications, illicit drugs, alcohol and Marijuana) use deemed to be harmful by team member specialists "
					       if objRS("ReasonTreatSubst") then note = note &"<br>- Refusal of evaluation, treatment and follow up for substance use history when required"
					       if objRS("ReasonSmoking") then note = note &"<br>- Tobacco use"
					       if objRS("ReasonNonCompl") then note = note &"<br>- History of noncompliance with high potential for noncompliance as assessed by the team member specialists"
					       if objRS("ReasonPsychSo") then note = note &"<br>- Poorly controlled mental illness or mental illness that is refractory to treatment/medication"
					       if objRS("ReasonRefuseBlood") then note = note &"<br>- A priori refusal of blood products by a patient with a significant likelyhood of requiring lifesaving blood products in the perioperative period"
					       if objRS("ReasonMedsCompl") then note = note &"<br>- Inability to personally understand and manage, or have a caregiver help to manage, the medical treatments that are needed for a successful transplant patient including inability or unwillingness to take medications, attend all follow-up visits, and complete treatment or studies as prescribed"
					       if objRS("ReasonFin") then note = note &"<br>- Inadequate insurance to cover the evaluation, pre-transplant care, transplant, and post-transplant care including medications"
					       
					       if Len(objRS("OtherContraindications"))>0 then note = note &"<br>- "&Replace(objRS("OtherContraindications"),vbCrLf,"<BR>")
					        
					        
                             contraindicationsNote = note
                                
                                note= ""

				
												
						note = "<html>"
						note = note & objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")
						note = note & "<br>DOB: "&objRS("DOB")&", Gender: "&objRS("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
						note = note & "<br>Kidney/Pancreas Transplant Selection Committee Summary"
						note = note & "<br>Selection Committee Date: "&objRS("Committee")
						note = note & "<br>MAX Clinic Note authenticated by "&Cstr(userRS("userName")) & ", "&objRS4("Prefixe")&" on "&Date&" "&Time
					
					
						
						note = note & "<br><br><br><b><font size=+1>Kidney/Pancreas Transplant Selection Committee Summary</font></b>"
						note = note &"<br>"
						note = note &"<br>This summary reflects the unanimous decision of all members of the UWMC Kidney/Pancreas Transplant Recipient Selection Committee, based on utilization of the UWMC Kidney/Pancreas Transplant Recipient Selection Criteria."
						note = note &"<br>"
						note = note &"<br><b>Selection committee date: </b>"&objRS("Committee")
						note = note &"<br><br><b>Attendees:</b>"
						
						If not isNull(objRS("MD1ID")) then attendeesIDs = attendeesIDs&", "&objRS("MD1ID")
						If not isNull(objRS("MD2ID")) then attendeesIDs = attendeesIDs&", "&objRS("MD2ID")
						If not isNull(objRS("MD3ID")) then attendeesIDs = attendeesIDs&", "&objRS("MD3ID")
						If not isNull(objRS("MD4ID")) then attendeesIDs = attendeesIDs&", "&objRS("MD4ID")
						If not isNull(objRS("MD5ID")) then attendeesIDs = attendeesIDs&", "&objRS("MD5ID")
						If not isNull(objRS("MD6ID")) then attendeesIDs = attendeesIDs&", "&objRS("MD6ID")
						If not isNull(objRS("MD7ID")) then attendeesIDs = attendeesIDs&", "&objRS("MD7ID")
						If not isNull(objRS("MD8ID")) then attendeesIDs = attendeesIDs&", "&objRS("MD8ID")
						If not isNull(objRS("MD9ID")) then attendeesIDs = attendeesIDs&", "&objRS("MD9ID")
						If not isNull(objRS("MD10ID")) then attendeesIDs = attendeesIDs&", "&objRS("MD10ID")
						If not isNull(objRS("MD11ID")) then attendeesIDs = attendeesIDs&", "&objRS("MD11ID")
						If not isNull(objRS("MD12ID")) then attendeesIDs = attendeesIDs&", "&objRS("MD12ID")
						
												
						Set rs1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeID in ("&attendeesIDs&") order by EmployLName")
						Do While Not rs1.EOF
							note = note & "<br>"&rs1("EmployFName")&" "&rs1("EmployLName")
							If Len(rs1("Prefixe")) > 0 Then note = note & ", "&rs1("Prefixe")
							rs1.MoveNext
						Loop
						rs1.Close
						Set rs1 = Nothing
						
						If Len(objRS("OtherMD1")) > 0 Then note = note & "<br>"&objRS("OtherMD1")
						If Len(objRS("OtherMD2")) > 0 Then note = note & "<br>"&objRS("OtherMD2")
						If Len(objRS("OtherMD3")) > 0 Then note = note & "<br>"&objRS("OtherMD3")
						If Len(objRS("OtherMD4")) > 0 Then note = note & "<br>"&objRS("OtherMD4")
						
						attendeesIDs = "0"
						If not isNull(objRS("SW1ID")) then attendeesIDs = attendeesIDs&", "&objRS("SW1ID")
						If not isNull(objRS("SW2ID")) then attendeesIDs = attendeesIDs&", "&objRS("SW2ID")
						If not isNull(objRS("SW3ID")) then attendeesIDs = attendeesIDs&", "&objRS("SW3ID")
						If not isNull(objRS("SW4ID")) then attendeesIDs = attendeesIDs&", "&objRS("SW4ID")
						If not isNull(objRS("Diet1ID")) then attendeesIDs = attendeesIDs&", "&objRS("Diet1ID")
						If not isNull(objRS("Diet2ID")) then attendeesIDs = attendeesIDs&", "&objRS("Diet2ID")
						If not isNull(objRS("Diet3ID")) then attendeesIDs = attendeesIDs&", "&objRS("Diet3ID")
						If not isNull(objRS("Diet4ID")) then attendeesIDs = attendeesIDs&", "&objRS("Diet4ID")
						If not isNull(objRS("TxCoord1ID")) then attendeesIDs = attendeesIDs&", "&objRS("TxCoord1ID")
						If not isNull(objRS("TxCoord2ID")) then attendeesIDs = attendeesIDs&", "&objRS("TxCoord2ID")
						If not isNull(objRS("TxCoord3ID")) then attendeesIDs = attendeesIDs&", "&objRS("TxCoord3ID")
						If not isNull(objRS("TxCoord4ID")) then attendeesIDs = attendeesIDs&", "&objRS("TxCoord4ID")
						If not isNull(objRS("TxTeam1ID")) then attendeesIDs = attendeesIDs&", "&objRS("TxTeam1ID")
						If not isNull(objRS("TxTeam2ID")) then attendeesIDs = attendeesIDs&", "&objRS("TxTeam2ID")
						If not isNull(objRS("TxTeam3ID")) then attendeesIDs = attendeesIDs&", "&objRS("TxTeam3ID")
						If not isNull(objRS("TxTeam4ID")) then attendeesIDs = attendeesIDs&", "&objRS("TxTeam4ID")
						If not isNull(objRS("TxTeam5ID")) then attendeesIDs = attendeesIDs&", "&objRS("TxTeam5ID")
						If not isNull(objRS("TxTeam6ID")) then attendeesIDs = attendeesIDs&", "&objRS("TxTeam6ID")
						If not isNull(objRS("TxTeam7ID")) then attendeesIDs = attendeesIDs&", "&objRS("TxTeam7ID")
						If not isNull(objRS("TxTeam8ID")) then attendeesIDs = attendeesIDs&", "&objRS("TxTeam8ID")
						
						Set rs1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeID in ("&attendeesIDs&") order by EmployLName")
						Do While Not rs1.EOF
							note = note & "<br>"&rs1("EmployFName")&" "&rs1("EmployLName")
							If Len(rs1("Prefixe")) > 0 Then note = note & ", "&rs1("Prefixe")
							rs1.MoveNext
						Loop
						rs1.Close
						Set rs1 = Nothing
						
						note = note &"<br>"
						note = note &"<br><b>Diagnosis:</b> "&objRS("KPrimDx")&" "&objRS("KPrimDxSpecify")&" "&objRS("PPrimDx")&" "&objRS("PPrimDxSpecify")
						note = note &"<br><br><b>Indications for "&objRS("Organ")&" Tranplant:</b>"
						if objRS("IndOrganFailure") then note = note &"<br>- End stage renal disease on dialysis"
						if objRS("IndKStage4") then note = note &"<br>- Stage 4 and 5 chronic kidney disease: approaching the need for dialysis. GFR (Glomerular Filtration Rate)/creatinine clearance < 20 cc/min"
						if objRS("IndType1DM") then note = note &"<br>- Type 1 DM with end organ damage (kidney disease, retinopathy, neuropathy), frequent acute severe life threatening complications ( Hypoglycemic unawareness, marked hyperglycemia, ketoacidosis), clinical and emotional issues with exogenous insulin therapy"
						if objRS("IndType2DM") then note = note &"<br>- Very select Type 2 DM with BMI<30 and insulin requirement and no evidence of insulin resistance in addition to end organ damage (kidney disease, retinopathy, neuropathy), frequent acute severe life threatening complications ( Hypoglycemic unawareness, marked hyperglycemia, ketoacidosis), clinical and emotional issues with exogenous insulin therapy"
						if objRS("IndPancreatectomy") then note = note &"<br>- Post prophylactic pancreatectomy"
						
						
						note = note &"<br><br><b>Selection Committee Decision:</b>"
						
						
						If Len(objRS("Decision"))=0 or IsNull(objRS("Decision")) then
						    If Len(pendingNote)>0 then
						    note = note &"<br><br>The following items are required to be completed:"
					        note = note &"<br>"&pendingNote  
					        End if
					        
						
						elseIf objRS("Decision")="Denied"  then
					    	note = note &"<br>Patient is not a candidate for a  transplant at UWMC as "&pp1&" does not meet the selection criteria, due to the presence of the following absolute and/or relative contraindications as outlined below: "
					        note = note &"<br><br><b>Contraindications for "&objRS("Organ")&" Tranplant:</b>"
					        note = note &contraindicationsNote
					        
					       
					         
					    elseIf objRS("Decision")="Delisted"  then
					    	note = note &"<br>Patient has been delisted from "&objRS("Organ")&" transplant waitlist at UWMC as "&pp1&" does not meet the selection criteria, due to the presence of the following absolute and/or relative contraindications as outlined below: "
					        note = note &"<br><br><b>Contraindications for "&objRS("Organ")&" Tranplant:</b>"
					        note = note &contraindicationsNote
					        
					        
					        					    
					    ElseIf objRS("Decision")="Deferred" then
					    
					        note = note &"<br>Patient's candidacy is deferred from listing at this time." 
					         note = note &"<br><br><b>Contraindications for "&objRS("Organ")&" Tranplant:</b>"
					        note = note &"<br>The following relative contraindications were identified during the evaluation and will require additional review, diagnostic studies and/or completion prior to re-consideration for placement on the waiting list:"
					        note = note &contraindicationsNote
					         
					        If Len(pendingNote)>0 then
					        note = note &"<br><br>The following studies, labs, appointments and/or actions will need to be completed as the next steps in assessing the patient's candidacy for "&objRS("Organ")&" transplant.  Once the recommended diagnostic studies/tests and/or consultative appointments are completed to assess these relative contraindications, the patient's case will be re-presented for further recommendations regarding "&pp2&" placement on the waiting list." 
					        note = note &"<br>"&pendingNote  
					        end if
					        
					     ElseIf objRS("Decision")="Deferred-COVID Wait Time"   then
					    
					        note = note &"<br>Patient discussed and conditionally approved pending completion of testing. Due to coronavirus infectious concerns the ability to complete the work up is currently limited and will be deferred until infectious concerns ameliorate." 
					      
					     ElseIf objRS("Decision")="Approved-COVID Wait Time"  then
					        note = note &"<br>Patient meets selection criteria set forth by the UWMC Kidney/Pancreas Transplant Selection Committee for full evaluation for a "&objRS("Organ")&" transplant including."
					        If objRS("organ")="Kidney" then
					        note = note &"<br> - Have life expectancy of 5 years."
					        note = note &"<br> - Have adequate nutritional status and appropriate physical conditioning to tolerate the transplant."
					        note = note &"<br> - Have reliable, consistent caregivers. This means having friends or family available right after transplant 24 hours / day who can help drive you to and from appointments, help with house care needs, assist with your medicines and medical care, and who can be there to assist you if you become ill."
					        note = note &"<br> - Demonstrate the ability to understand and manage or have someone help you manage the medical treatments that are needed to have a successful outcome after transplant. Since transplant is a treatment, not a cure, a patient takes medicines, has blood tests, and goes to doctor visits for the rest of his life."
					        note = note &"<br> - Carry adequate insurance to cover the cost of transplant and medications needed after transplant."
					        note = note &"<br> - Patient discussed and conditionally approved pending completion of testing. Due to coronavirus infectious concerns the ability to complete the work up is currently limited and will be deferred until infectious concerns ameliorate." 
					        End If
					        
					        If objRS("organ")="Pancreas"  or objRS("organ")="Kidney&Pancreas" then
					        note = note &"<br> - Need for less than or equal to 2 units of insulin per kilogram body weight per day."
					        note = note &"<br> - Have hypoglycemic unawareness, meaning that low blood sugar levels cannot be felt. Or have more than 500mg of protein in the urine per day while on optimal medical treatment."
					        note = note &"<br> - Have life expectancy of 5 years."
					        note = note &"<br> - Be between the age of 18 and 60 years old."
					        note = note &"<br> - Have adequate nutritional status and appropriate physical conditioning to tolerate the transplant."
					        note = note &"<br> - Have reliable, consistent caregivers. This means having friends or family available right after transplant 24 hours / day who can help drive you to and from appointments, help with house care needs, assist with your medicines and medical care, and who can be there to assist you if you become ill."
					        note = note &"<br> - Demonstrate the ability to understand and manage or have someone help you manage the medical treatments that are needed to have a successful outcome after transplant. Since transplant is a treatment, not a cure, a patient takes medicines, has blood tests, and goes to doctor visits for the rest of his life."
					        note = note &"<br> - Carry adequate insurance to cover the cost of transplant and medications needed after transplant."
					        note = note &"<br> - Patient discussed and conditionally approved pending completion of testing. Due to coronavirus infectious concerns the ability to complete the work up is currently limited and will be deferred until infectious concerns ameliorate." 
					        
					        End If
					       
					        
					        If Len(pendingNote)>0 then
					        note = note &"<br><br>The following items are required to be completed:"
					        note = note &"<br>"&pendingNote  
					        End If      
					        
					     ElseIf objRS("Decision")="Approved Pending" then
					        note = note &"<br>Patient meets selection criteria set forth by the UWMC Kidney/Pancreas Transplant Selection Committee for full evaluation for a "&objRS("Organ")&" transplant including."
					        If objRS("organ")="Kidney" then
					        note = note &"<br> - Have life expectancy of 5 years."
					        note = note &"<br> - Have adequate nutritional status and appropriate physical conditioning to tolerate the transplant."
					        note = note &"<br> - Have reliable, consistent caregivers. This means having friends or family available right after transplant 24 hours / day who can help drive you to and from appointments, help with house care needs, assist with your medicines and medical care, and who can be there to assist you if you become ill."
					        note = note &"<br> - Demonstrate the ability to understand and manage or have someone help you manage the medical treatments that are needed to have a successful outcome after transplant. Since transplant is a treatment, not a cure, a patient takes medicines, has blood tests, and goes to doctor visits for the rest of his life."
					        note = note &"<br> - Carry adequate insurance to cover the cost of transplant and medications needed after transplant."
					        
					        End If
					        
					        If objRS("organ")="Pancreas"  or objRS("organ")="Kidney&Pancreas" then
					        note = note &"<br> - Need for less than or equal to 2 units of insulin per kilogram body weight per day."
					        note = note &"<br> - Have hypoglycemic unawareness, meaning that low blood sugar levels cannot be felt. Or have more than 500mg of protein in the urine per day while on optimal medical treatment."
					        note = note &"<br> - Have life expectancy of 5 years."
					        note = note &"<br> - Be between the age of 18 and 60 years old."
					        note = note &"<br> - Have adequate nutritional status and appropriate physical conditioning to tolerate the transplant."
					        note = note &"<br> - Have reliable, consistent caregivers. This means having friends or family available right after transplant 24 hours / day who can help drive you to and from appointments, help with house care needs, assist with your medicines and medical care, and who can be there to assist you if you become ill."
					        note = note &"<br> - Demonstrate the ability to understand and manage or have someone help you manage the medical treatments that are needed to have a successful outcome after transplant. Since transplant is a treatment, not a cure, a patient takes medicines, has blood tests, and goes to doctor visits for the rest of his life."
					        note = note &"<br> - Carry adequate insurance to cover the cost of transplant and medications needed after transplant."
					        
					        End If
					       
					        
					        If Len(pendingNote)>0 then
					        note = note &"<br><br>The following items are required to be completed:"
					        note = note &"<br>"&pendingNote  
					        End If    
					   
					     ElseIf objRS("Decision")="Approved" then
					        note = note &"<br>Patient meets selection criteria set forth by the UWMC Kidney/Pancreas Transplant Selection Committee for placement on the waiting list for a "&objRS("Organ")&" transplant including:"   
					        If objRS("organ")="Kidney" then
					        note = note &"<br> - Have life expectancy of 5 years."
					        note = note &"<br> - Have adequate nutritional status and appropriate physical conditioning to tolerate the transplant."
					        note = note &"<br> - Have reliable, consistent caregivers. This means having friends or family available right after transplant 24 hours / day who can help drive you to and from appointments, elp with house care needs, assist with your medicines and medical care, and who can be there to assist you if you become ill."
					        note = note &"<br> - Demonstrate the ability to understant and manage or have someone help you manage the medical treatments that are needed to have a successful outcome after transplant. Since transplant is a treatment, not a cure, a patient takes medicines, has blood tests, and goes to doctor visits for the rest of their life."
					        note = note &"<br> - Carry adequate insurance to cover the cost of transplant and medications neededafter transplant."
					        
					        End If
					        
					        If objRS("organ")="Pancreas" or objRS("organ")="Kidney&Pancreas" then
					        note = note &"<br> - Need for less than or equal to 2 units of insulin per kilogram body weight per day."
					        note = note &"<br> - Have hypoglycemic unawareness, meaning that low blood sugar levels cannot be felt. Or have more than 500mg of protein in the urine per day while on optimal medical treatment."
					        note = note &"<br> - Have life expectancy of 5 years."
					        note = note &"<br> - Be between the age of 18 and 60 years old."
					        note = note &"<br> - Have adequate nutritional status and appropriate physical conditioning to tolerate the transplant."
					        note = note &"<br> - Have reliable, consistent caregivers. This means having friends or family available right after transplant 24 hours / day who can help drive you to and from appointments, elp with house care needs, assist with your medicines and medical care, and who can be there to assist you if you become ill."
					        note = note &"<br> - Demonstrate the ability to understant and manage or have someone help you manage the medical treatments that are needed to have a successful outcome after transplant. Since transplant is a treatment, not a cure, a patient takes medicines, has blood tests, and goes to doctor visits for the rest of their life."
					        note = note &"<br> - Carry adequate insurance to cover the cost of transplant and medications neededafter transplant."
					        
					        End If
					        
					        
					     ElseIf objRS("Decision")="Status Changed" then
					        note = note &"<br>The UWMC Kidney/Pancreas Transplant Selection Committee has decided on a waiting list status change. "& objRS("CommComments")  
					        
					        
					     ElseIf objRS("Decision")="Status Unchanged" then
					        note = note &"<br>The UWMC Kidney/Pancreas Transplant Selection Committee as decided to keep the waiting list status unchanged. "& objRS("CommComments")  
					        
					        If Len(pendingNote)>0 then
					        note = note &"<br><br>The following items are required to be completed:"
					        note = note &"<br>"&pendingNote  
					        End if 
					        
					     ElseIf objRS("Decision")="Patient Withdraw" then
					        note = note &"<br>The UWMC Kidney/Pancreas Transplant Selection Committee has reviewed the patient withdrawal from the UWMC Kidney/Pancreas Transplant Program. "& objRS("CommComments")  
					             
					         
					    End If
					    
					    note = note & "<p><br><br><b>Signature Line</b>"
						note = note & "<br>Electronically Reviewed/Signed On: "&Date
                        note = note & "<br>______________________________________________________"
						note = note & "<br><br>Transplant Team"
						note = note & "<br>UWMC Kidney/Pancreas Transplant Services"
						note = note & "<br>Box 356174"
						note = note & "<br></html>"
						
						
	    If Request.Form("btnSubmit") = "SEND" Then 
	
	         	         
	    	    patno = "U" & Replace(objRS("HospitalNum"),"-","")
		        saveNote Mid(patno,1,8),request.form("txtNote"),"TRANO^flex","Transplant Services",objRS("Committee"),"","","","","",""		
		        
		                'Start building the SQL string to update insurance table
					    strSQL = "UPDATE CommitteeConf SET "

					    'Add the value to the SQL string
					    strSQL = strSQL & "WLastChange = '"& Cstr(Date) & "'"
					
						strSQL = strSQL & ", MinutesAuthDate = '"& Cstr(Date) & "'"
						
						strSQL = strSQL & ", MinutesAuthBy = '"&Cstr(userRS("userName")) & ", "&objRS4("Prefixe")&"'"
					

					    'Set the Where clause
					    strSQL = strSQL & " Where (ConfID =" & Request.QueryString("Conf")&") "

					    'Create the command object
					    Set objCmd4 = Server.CreateObject("ADODB.Command")

					    'Set the command object properties
					    Set objCmd4.ActiveConnection = oConn
					    objCmd4.CommandText = strSQL
					    objCmd4.CommandType = adCmdText

					    'Execute the command
					    objCmd4.Execute

					    'Close and dereference database objects
					    Set objCmd4 = Nothing	
					    
					    'Start building the SQL string to insert regulation of form signed
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'KP Selection Committee summary to EMR','"&Date&"', '"& Cstr(UserRS("UserName"))&"'  "
                        'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strInsert &") "& strValues &")"
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference
						Set objCmd4 = Nothing
    	    
	  
	    
	    Else			%>
				<form action="KPcommitteeSummary.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form1">
		        <font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>
		    	<input type=submit name=btnSubmit value="SEND" >
		        
		        <input type=hidden name="txtNote" value="<%=note%>" ></form>
                <br><br>						
				
				<%
	    End If	
	        
	    		response.write note%>					
						
						
				

				 <%
				'Close and dereference database objects
					UserRS.Close
					Set UserRS=Nothing
					objRS4.Close
		            Set objRS4 = Nothing
		            
		           
		            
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
