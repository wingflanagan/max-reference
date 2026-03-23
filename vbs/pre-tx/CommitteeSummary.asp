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
					

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

                     Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					
					Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	                objRS4.Open "Select * from Employees Where EmployeeLogin='"&UserRS("UserLogin")&"' ", oConn, 1, 3
	                
	                Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from max_adm.CommitteeConfPendings where (ConfID =" & Request.QueryString("Conf")&")", oConn, 1, 3

                     if not objRS1.EOF then
					                 if objRS1("LVOPP") then
                                    note = note &"<br>- LVOPP Blood Draw"
                                    End If

                                    if objRS1("ABO") then
                                    note = note &"<br>- ABO/blood typing" 
                                    End If

                                   if objRS1("ABDCT") then
                                    note = note &"<br>- Abdominal CT" 
                                    End If
                                    
                                    if objRS1("ABDUS") then
                                    note = note &"<br>- Abdominal US" 
                                    End If
                                    
                                    if objRS1("AbdUSEnhanced") then
                                    note = note &"<br>- Abdominal US Contrast Enhanced" 
                                    End If

                                    if objRS1("ABDMRI") then
                                    note = note &"<br>- Abdominal MRI" 
                                    End If

                                    if objRS1("ChestCT") then
                                    note = note &"<br>- Chest CT"  
                                    End If

                                    if objRS1("CardiacCT") then
                                    note = note &"<br>- Cardiac CT"  
                                    End If

                                    if objRS1("PFT") then
                                    note = note &"<br>- Pulmonary Function Testing"  
                                    End If
                                    
                                    if objRS1("AFP") then
                                    note = note &"<br>- AFP Testing"  
                                    End If
                                    
                                    if objRS1("PETH") then
                                    note = note &"<br>- PEth Testing"   
                                    End If

                                    if objRS1("BoneScan") then
                                    note = note &"<br>- Bone Scan"  
                                    End If

                                    if objRS1("Anesthesia") then
                                    note = note &"<br>- Pre-Anesthesia Consult"   
                                    End If
                                    
                                    if objRS1("Hematology") then
                                    note = note &"<br>- Hematology Consult"   
                                    End If
                                    
                                    if objRS1("Rheumatology") then
                                    note = note &"<br>- Rheumatology Consult"   
                                    End If

                                    if objRS1("DDC") then
                                    note = note &"<br>- Digestive Disease Center Consult" 
                                    End If

                                    if objRS1("DTAP") then
                                    note = note &"<br>- DTap Vaccination" 
                                    End If

                                    if objRS1("SCCAOncology") then
                                    note = note &"<br>- SCCA Oncology Consult" 
                                    End If
                                    
                                    if objRS1("IRConsult") then
                                    note = note &"<br>- Interventional Radiology Consult" 
                                    End If

                                    if objRS1("CarotidDop") then
                                    note = note &"<br>- Carotid Doppler" 
                                    End If
                                    if objRS1("ChestXRay") then
                                    note = note &"<br>- Chest X-Ray" 
                                    End If
                                    
                                    
                                    if objRS1("VagUS") then
                                    note = note &"<br>- Transvaginal Ultrasound"  
                                    End If

                                    if objRS1("HeadCT") then
                                    note = note &"<br>- CT of the head" 
                                    End If

                                    if objRS1("HeadMRI") then
                                    note = note &"<br>- MRI of the head" 
                                    End If


                                    if objRS1("StressTest") then
                                    note = note &"<br>- Cardiac Stress test" 
                                    End If

                                    if objRS1("CoronaryAngio") then
                                    note = note &"<br>- Coronary Angiogram" 
                                    End If


                                    if objRS1("ABG") then
                                    note = note &"<br>- Arterial Blood Gas"  
                                    End If

                                    if objRS1("FinClear") then
                                    note = note &"<br>- Financial Clearance" 
                                    End If


                                    if objRS1("EKG") then
                                    note = note &"<br>- EKG"  
                                    End If


                                     if objRS1("ECHO") then
                                    note = note &"<br>- Echocardiogram"  
                                    End If
                                    
                                    if objRS1("ERCP") then
                                    note = note &"<br>- ERCP"  
                                    End If


                                    if objRS1("TXEdClass") then
                                    note = note &"<br>- Transplant Education Class"  
                                    End If
                                    
                                    if objRS1("Nutrition") then
                                    note = note &"<br>- Nutrition follow-up"  
                                    End If


                                    if objRS1("SurgEval") then
                                    note = note &"<br>- Surgeon evaluation"  
                                    End If
                                    
                                    if objRS1("PreLTx") then
                                    note = note &"<br>- Pre-liver Transplant clinic" 
                                    End If


                                    if objRS1("PreOLT") then
                                    note = note &"<br>- Pre-liver Transplant clinic" 
                                    End If


                                    if objRS1("USTIPS") then
                                    note = note &"<br>- Ultrasound of TIPS"
                                    End If


                                    if objRS1("EGD") then
                                    note = note &"<br>- EGD" 
                                    End If


                                    if objRS1("COLON") then
                                    note = note &"<br>- Colonoscopy" 
                                    End If



                                    if objRS1("DEXA") then
                                    note = note &"<br>- Dexascan" 
                                     End If

	                                if objRS1("Influenza") then
		                            note = note &"<br>- Influenza (Flu Vaccine)" 
			                         End If

                                    if objRS1("HepA") then
                                    note = note &"<br>- Hepatitis A"
                                    End If

                                    if objRS1("HepA2") then
                                    note = note &"<br>- Hepatitis A vaccination #2" 
                                    End If

                                    if objRS1("HepB") then
                                    note = note &"<br>- Hepatitis B" 
                                     End If

                                    if objRS1("HepB2") then
                                    note = note &"<br>- Hepatitis B vaccination #2" 
                                    End If

                                    if objRS1("HepB3") then
                                    note = note &"<br>- Hepatitis B vaccination #3" 
                                    End If

                                    if objRS1("HepBBoost") then
                                    note = note &"<br>- Hepatitis B booster" 
                                     End If

                                    if objRS1("Tetanus") then
                                    note = note &"<br>- Diphtheria/tetanus/pertussis booster" 
                                    End If
                                    
                                    if objRS1("TBTreat") then
                                    note = note &"<br>- Latent TB Treatment"
                                    End If


                                    if objRS1("Zoster") then
                                    note = note &"<br>- Shingrix (Shingles Vaccine)" 
                                    End If	


                                    if objRS1("VZV") then
                                    note = note &"<br>- Varivax (VZV Vaccine)" 
                                    End If
                                    
                                    if objRS1("VitD") then
                                    note = note &"<br>- Vitamin D Deficiency" 
                                    End If

                                    if objRS1("Financial") then
                                    note = note &"<br>- Financial Concerns"  
                                    End If

                                    if objRS1("MMR") then
                                    note = note &"<br>- MMR" 
                                    End If



                                    if objRS1("Pneumovax") then
                                    note = note &"<br>- Pneumovax" 
                                    End If

                                    if objRS1("Twinrix") then
                                    note = note &"<br>- Twinrix" 
                                    End If


                                    if objRS1("TSpot") then
                                    note = note &"<br>- T-Spot TB test"
                                     End If

                                    if objRS1("Prevnar") then
                                    note = note &"<br>- Prevnar-13" 
                                    End If

                                    if objRS1("PPD") then
                                    note = note &"<br>- PPD test" 
                                    End If

                                    if objRS1("Quantiferon") then
                                    note = note &"<br>- Quantiferon" 
                                    End If
                                    
                                    
                                    if objRS1("24HrUr") then
                                    note = note &"<br>- 24 hour Urine collection"  
                                    End If



                                    if objRS1("Mammo") then
                                    note = note &"<br>- Mammogram"  
                                    End If

                                    if objRS1("CardiacMRI") then
                                    note = note &"<br>- Cardiac MRI"  
                                    End If
                                    
                                    if objRS1("CardiacFU") then
                                    note = note &"<br>- Cardiac Follow-up"  
                                    End If
                                    
                                    if objRS1("ECHOBubble") then
                                    note = note &"<br>- ECHO Bubble Study"  
                                    End If
                                    
                                    if objRS1("PAP") then
                                    note = note &"<br>- Pap smear" 
                                    End If


                                    if objRS1("EndocrineConsult") then
                                    note = note &"<br>- Endocrine Consult" 
                                    End If

                                    if objRS1("GynConsult") then
                                    note = note &"<br>- Gynecology Consult" 
                                    End If

                                    if objRS1("DENTAL") then
                                    note = note &"<br>- Dental clearance"  
                                    End If


                                    if objRS1("IDConsult") then
                                    note = note &"<br>- Infectious Disease Consultation"  
                                    End If
                                    
                                    
                                     if objRS1("RenalConsult") then
                                    note = note &"<br>- Renal Consultation"  
                                    End If
                                    
                                      if objRS1("TXNeph") then
                                    note = note &"<br>- Transplant Nephrology Consultation"  
                                    End If

                                    if objRS1("CardiacConsult") then
                                    note = note &"<br>- Cardiology Consultation"  
                                    End If

                                    if objRS1("Pulmonary") then
                                    note = note &"<br>- Pulmonary Consultation"
                                    End If

                                      if objRS1("RHeartCath") then
                                        note = note &"<br>- Right Heart Cath" 
                                        End If  

                                    if objRS1("Vascular") then
                                    note = note &"<br>- Vascular Consultation" 
                                    End If



                                    if objRS1("ChemDepend") then
                                    note = note &"<br>- Chemical Dependency Evaluation" 
                                    End If


                                    if objRS1("IOP") then
                                    note = note &"<br>- Intensive Outpatient Chemical Dependency Treatment" 
                                    End If


                                    if objRS1("OutptCD") then
                                    note = note &"<br>- Outpatient Chemical Dependency treatment" 
                                    End If

                                    if objRS1("CDRelapsePrev") then
                                    note = note &"<br>- Relapse Prevention Chemical Dependency treatment"  
                                    End If

                                    if objRS1("CDatLevel") then
                                    note = note &"<br>- Chemical Dependency treatment at level determined by provider" 
                                    End If

                                    if objRS1("Inptreat") then
                                    note = note &"<br>- Inpatient Chemical Dependency Treatment" 
                                    End If
                                    
                                     if objRS1("MaintIOP") then
                                    note = note &"<br>- Maintain compliance with chemical dependency treatment" 
                                    End If

                                    if objRS1("MaintOCD") then
                                    note = note &"<br>- Maintain active participation with your Outpatient Chemical Dependency treatment" 
                                    End If


                                    if objRS1("MaintPsych") then
                                    note = note &"<br>- Maintain Psychiatric Treatment" 
                                    End If


                                    if objRS1("MinNarcotic") then
                                    note = note &"<br>- Minimize Narcotic Use" 
                                    End If


                                    if objRS1("MaintCommRecovery") then
                                    note = note &"<br>- Maintain active participation in Community Recovery"
                                    End If

                                    if objRS1("Methadone") then
                                    note = note &"<br>- Methadone Maintenance" 
                                    End If


                                    if objRS1("CommunityRecovery") then
                                    note = note &"<br>- Community Recovery Participation" 
                                    End If


                                    if objRS1("CareSupport") then
                                    note = note &"<br>- Lack of Consistent Care Support" 
                                    End If
                                    
                                    if objRS1("CarePlan") then
                                    note = note &"<br>- Care Plan" 
                                    End If

                                    if objRS1("AdvanceDirective") then
                                    note = note &"<br>- Advance Directives" 
                                    End If

                                    if objRS1("Psych") then
                                    note = note &"<br>- Psychiatric Evaluation" 
                                    End If


                                    if objRS1("PsychTreat") then
                                    note = note &"<br>- Psychiatric Treatment" 
                                    End If

                                    if objRS1("ReleaseInfo") then
                                    note = note &"<br>- Consent for Release of Information" 
                                    End If

                                    if objRS1("WeightGain") then
                                    note = note &"<br>- Weight Gain" 
                                    End If

                                    if objRS1("WeightLoss") then
                                    note = note &"<br>- Weight Loss" 
                                    End If
                                    
                                    
                                    if objRS1("NoSmoking") then
                                    note = note &"<br>- Abstain from smoking" 
                                    End If

                                    if objRS1("ContinueNoSmoking") then
                                    note = note &"<br>- Maintain Abstinence from Smoking" 
                                    End If

                                    if objRS1("RecommNoSmoking") then
                                    note = note &"<br>- Smoking Recommendations"
                                    End If


                                    if objRS1("Pain") then
                                    note = note &"<br>- Pain Consultation" 
                                    End If

                                    if objRS1("PainDone") then
                                    note = note &"<br>- Pain Consult Recommendations" 
                                    End If

                                    if objRS1("EstPain") then
                                    note = note &"<br>- Establish Pain Management Care" 
                                    End If

                                    if objRS1("SW") then
                                    note = note &"<br>- Social work follow-up"
                                    End If

                                    if objRS1("MedCompliance") then
                                    note = note &"<br>- Compliance with Medications" 
                                    End If

                                    if objRS1("SCA") then
                                    note = note &"<br>- Signed Contractual Agreement"  
                                    End If

                                    if objRS1("UrineCotNic") then
                                    note = note &"<br>- Urine Cotinine and Nicotine"  
                                    End If


                                    if objRS1("ToxScreen") then
                                    note = note &"<br>- Random Drug and Alcohol Screen" 
                                    End If

                                    if objRS1("SoberHome") then
                                    note = note &"<br>- Sober Home Environment"  
                                    End If


                                    if objRS1("UrineScreens") then
                                    note = note &"<br>- Three Negative Urine Drug Screens"  
                                    End If

                                    if Len(objRS1("CONSULT"))>0 then
                                    note = note &"<br>- "&objRS1("CONSULT")&" Consultation"  
                                    End If

                                    if Len(objRS1("CONSULT2"))>0 then
                                    note = note &"<br>- "&objRS1("CONSULT2")&" Consultation" 
                                    End If

                                    if Len(objRS1("CONSULT3"))>0 then
                                    note = note &"<br>- "&objRS1("CONSULT3")&" Consultation"  
                                    End If


                                     if Len(objRS1("Bullet1"))>0 then
                                    note = note &"<br>- "&objRS1("Bullet1")&" "&objRS1("Bullet1Text")  
                                    End If

                                    if Len(objRS1("Bullet2"))>0 then
                                    note = note &"<br>- "&objRS1("Bullet2")&" "&objRS1("Bullet2Text")  
                                    End If

                                    if Len(objRS1("Bullet3"))>0 then
                                    note = note &"<br>- "&objRS1("Bullet3")&" "&objRS1("Bullet3Text")  
                                    End If


                                pendingNote = note
                                
                                note= ""


					            End If   
					            
					objRS1.Close
                    Set objRS1 = Nothing        
	               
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
                        
                        
                            if objRS("ReasonTreatInf") then note = note &"<br>- Acute or chronic infection that requires ongoing treatment"
					        if objRS("ReasonUlcers") then note = note &"<br>- Decubitus ulcers/bed sores"
					        if objRS("ReasonCardiac") then note = note &"<br>- Cardiovascular and/or pulmonary disease requiring treatment, such as coronary artery disease.  If treatment is necessary to be considered for transplant, a follow-up period will be required to ensure treatment has been successful before proceeding with liver transplant"
					        if objRS("ReasonOncology") then note = note &"<br>- Malignancy other than primary liver cancer.  Determination of transplant candidacy for patients with a history of prior non-liver cancer must be individualized based on the patient's oncologic history, histology and treatment response"
					        if objRS("ReasonTreatMental") then note = note &"<br>- Presence of active, treatable mental illness. Mental illness must be well controlled and there must be a treatment plan that includes routine psychology or psychiatry follow-up.  Patients with mental health issues must have a good social support system"
					        if objRS("ReasonMalnutrition") then note = note &"<br>- Malnutrition with BMI < 18, but with adequate functional status and potential for nutritional rehabilitation"
					        if objRS("ReasonWeight") then note = note &"<br>- BMI > 40. Select patients with a BMI>40, but with limited past medical or surgical history. Patients  will need to continue to achieve weight loss in order to maintain candidacy for liver transplant"
					        if objRS("ReasonMobility") then note = note &"<br>- Limited mobility or inability to move and or walk, this includes the inability to participate in physical therapy as directed"
					        if objRS("ReasonTreatSubst") then note = note &"<br>- Significant history of substance abuse but adequate duration of sobriety, and potential for rehabilitation with chemical dependency treatment"
					        if objRS("ReasonInfection") then note = note &"<br>- Chronic, untreatable infection"
					        if objRS("ReasonPulmonary") then note = note &"<br>- Severe pulmonary and/or cardiovascular disease"
					        if objRS("ReasonNutrition") then note = note &"<br>- Severe malnutrition including a BMI less than 18 with associated frailty"
					        if objRS("ReasonObesity") then note = note &"<br>- Severe obesity, defined as BMI>40, with coexisting medical comorbidities and/or prior abdominal surgery"
					        if objRS("ReasonRefuseBlood") then note = note &"<br>- Refusal of blood products"
					        if objRS("ReasonHIV") then note = note &"<br>- HIV infection not meeting the current HIV positive liver transplant protocol"
					        if objRS("ReasonHCC") then note = note &"<br>- Liver cancer (hepatocellular carcinoma) beyond transplant criteria"
					        if objRS("ReasonCancer") then note = note &"<br>- Malignancy or history of malignancy with a prohibitively high risk of cancer recurrence after liver transplant"
					        if objRS("ReasonPsychia") then note = note &"<br>- Mental illness that is refractory to treatment/medication, or with a pervasive history of non-compliance with mental health treatment"
					        if objRS("ReasonDrug") then note = note &"<br>- Illegal drug use within the past six months"
					        if objRS("ReasonETOH") then note = note &"<br>- Alcohol use within the past six months. <i>Select patients who have successfully engaged in chemical dependency treatment, have insight into their alcohol use disorder, have robust social support and lack of untreated psychiatric disease can be considered for listing prior to six months of alcohol abstinence</i>"
					        if objRS("ReasonMarijuana") then note = note &"<br>- Failure to discontinue use of tobacco and/or marijuana if required by the transplant selection committee based on the patient's medical, psychiatric, and/or substance use history"
					        if objRS("ReasonRecidivism") then note = note &"<br>- Patients must not have an excessive risk of drug or alcohol recidivism based on substance abuse history and formal chemical dependency evaluation"
					        if objRS("ReasonMedsCompl") then note = note &"<br>- Inability to personally understand and manage, or have someone help manage, the medical treatments that are needed to be a successful transplant patient.  Transplant is a treatment, not a cure, and requires taking medications for life, regular blood tests and doctor visits"
					        if objRS("ReasonNonCompl") then note = note &"<br>- Inability or unwillingness to follow directions outlined by health care providers and caregivers.  This includes the inability or unwillingness to take medications, attend all follow-up visits, and complete treatment or studies as prescribed.  Ability and willingness to participate in care is determined in large part by adherence to medical recommendations prior to and during the evaluation for liver transplant"
					        if objRS("ReasonInadequateSupport") then note = note &"<br>- Limited care support. Patients will need to continue to identify appropriate caregivers. Liver transplant candidates are required to identify several caregivers, including both a primary caregiver as well as one or more secondary caregivers who could assume care of the patient if the primary caregiver is unavailable or unable to provide all support needs"
					        if objRS("ReasonHomeSupport") then note = note &"<br>- Lack of reliable, consistent caregivers.  This means not having people available before and after transplant to provide care.  Caregivers will need to be available 24 hours a day to help with many tasks, including helping drive to and from appointments, helping with house care needs, assisting with medication and medical care, and being available to assist if the patient becomes ill.  Liver transplant candidates are required to identify several caregivers, including both a primary caregiver as well as one or more secondary caregivers who could assume care of the patient if the primary caregiver is unavailable or unable to provide all support needs"
					        if objRS("ReasonNotRelocating") then note = note &"<br>- Inability to relocate to the greater Seattle area for at least 3 months after the transplant for ongoing care, for those patients who reside > 2 hours away"
					        if objRS("ReasonFin") then note = note &"<br>- Inadequate insurance to cover the evaluation, pre-transplant care, liver transplant, and post-transplant care including medications"
					        if Len(objRS("OtherReason"))>0 then note = note &"<br>- "&objRS("OtherReason") 
					        
					        
                             contraindicationsNote = note
                                
                                note= ""

				
												
						note = "<html>"
						note = note & objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")
						note = note & "<br>DOB: "&objRS("DOB")&", Gender: "&objRS("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
						note = note & "<br>Liver Transplant Selection Committee Summary"
						note = note & "<br>Selection Committee Date: "&objRS("Committee")
						note = note & "<br>MAX Clinic Note authenticated by "&Cstr(userRS("userName")) & ", "&objRS4("Prefixe")&" on "&Date&" "&Time
					
					
						
						note = note & "<br><br><br><b><font size=+1>Liver Transplant Selection Committee Summary</font></b>"
						note = note &"<br>"
						note = note &"<br>This summary reflects the unanimous decision of all members of the UWMC Liver Transplant Recipient Selection Committee, based on utilization of the UWMC Liver Transplant Recipient Selection Criteria."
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
						
						Set rs1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeID in ("&attendeesIDs&") order by EmployLName")
						Do While Not rs1.EOF
							note = note & "<br>"&rs1("EmployFName")&" "&rs1("EmployLName")
							If Len(rs1("Prefixe")) > 0 Then note = note & ", "&rs1("Prefixe")
							rs1.MoveNext
						Loop
						rs1.Close
						Set rs1 = Nothing
						
						note = note &"<br>"
						note = note &"<br><b>Diagnosis:</b> "&objRS("PrimDx")&" "&objRS("PrimDxSpecify")&" "&objRS("SecDx")&" "&objRS("SecDxSpecify")&" "&objRS("OtherDx")
						note = note &"<br><br><b>Indications for Liver Tranplant:</b>"
						if objRS("IndOrganFailure") then note = note &"<br>- Irreversible liver failure"
						if objRS("IndHCC") then note = note &"<br>- Patients with hepatocellular carcinoma (HCC) are potential candidates for liver transplant if they have tumor burden within transplant criteria and absence of vascular invasion or extrahepatic disease.  Selected patients with other hepatic malignancy are candidates for transplant, including patients with fibrolamellar hepatocellular carcinoma or hepatic epithelioid hemangioendothelioma, patients with cholangiocarcinoma meeting inclusion criteria per UW protocol, and select patients with metastatic carcinoid tumors"
						if objRS("IndMetabolicGenetic") then note = note &"<br>- Metabolic or genetic disorder that requires liver transplantation for cure"
						
						
						note = note &"<br><br><b>Selection Committee Decision:</b>"
						
						
						If Len(objRS("Decision"))=0 or IsNull(objRS("Decision")) then
						    If Len(pendingNote)>0 then
						    note = note &"<br><br>The following items are required to be completed:"
					        note = note &pendingNote 
					        End if
					        
						
						elseIf objRS("Decision")="Denied" or objRS("Decision")="Termination of eval" then
					    	note = note &"<br>Patient is not a candidate for a  transplant at UWMC as "&pp1&" does not meet the selection criteria, due to the presence of the following absolute and/or relative contraindications as outlined below: "
					        note = note &"<br><br><b>Contraindications for Liver Tranplant:</b>"
					        note = note &contraindicationsNote
					        
					        note = note &"<br><br>This combination of factors creates a high risk for poor outcome after a liver transplant."
					         
					        if objRS("DenyOption")="Can be re-referred if issues resolved" then note = note &"<br><br>"&pp3&" "&objRS("LastName")&" could be re-referred in the future if the above absolute and/or relative contraindications are achieved/resolved." 
					        
					        If len(pendingNote)>0 then
					        note = note &"<br><br>The following studies, labs, appointments and/or actions will need to be completed as the next steps in assessing the patient's candidacy for liver transplant.  Once the recommended diagnostic studies/tests and/or consultative appointments are completed to assess these relative contraindications, the patient's case will be re-presented for further recommendations regarding "&pp2&" placement on the waiting list." 
					        note = note &pendingNote  
					        End if
					         
					    ElseIf objRS("Decision")="Discussed" then
					        note = note &"<br>The Liver Transplant Selection Committee has reviewed and discussed "&pp3&" "&objRS("LastName")&" case today. The following has been noticed:"
					        
					        
					        If Len(pendingNote)>0 then
					        note = note &"<br><br>The following items are required to be completed:"
					        note = note &pendingNote 
					        End If
					    
					    ElseIf objRS("Decision")="Deferred" then
					    
					        note = note &"<br>Patient's candidacy is deferred from listing at this time." 
					         note = note &"<br><br><b>Contraindications for Liver Tranplant:</b>"
					        note = note &"<br>The following relative contraindications were identified during the evaluation and will require additional review, diagnostic studies and/or completion prior to re-consideration for placement on the waiting list:"
					        note = note &contraindicationsNote
					         
					        If Len(pendingNote)>0 then
					        note = note &"<br><br>The following studies, labs, appointments and/or actions will need to be completed as the next steps in assessing the patient's candidacy for liver transplant.  Once the recommended diagnostic studies/tests and/or consultative appointments are completed to assess these relative contraindications, the patient's case will be re-presented for further recommendations regarding "&pp2&" placement on the waiting list." 
					        note = note &pendingNote 
					        end if
					        
					     ElseIf objRS("Decision")="Approved Med WU" or objRS("Decision")="Proceed with Med WU" then
					        note = note &"<br>Patient meets selection criteria set forth by the UWMC Liver Transplant Selection Committee for full evaluation for a liver transplant."
					        
					        
					        If Len(pendingNote)>0 then
					        note = note &"<br><br>The following items are required to be completed:"
					        note = note &pendingNote 
					        End If    
					   
					    Else
					    
					        note = note &"<br>Patient meets selection criteria set forth by the UWMC Liver Transplant Selection Committee for placement on the waiting list for a liver transplant including:"   
					        if objRS("AdequateNutrition") then note = note &"<br>- Patients must have an adequate nutritional status and appropriate physical conditioning to tolerate the transplant process"
					        if objRS("AcceptBlood") then note = note &"<br>- Patients must be willing to provide consent to accept blood products"
					        if objRS("WillingRelocate") then note = note &"<br>- Patients who reside > 2 hours away must have the ability to relocate to the greater Seattle area for at least 3 months after the transplant for ongoing care"
					        if objRS("ReliableCaregiver") then note = note &"<br>- Patient must have reliable, consistent caregivers.  This means having people available before and after transplant to provide care.  Caregivers will need to be available 24 hours a day to help with many tasks, including helping drive to and from appointments, helping with house care needs, assisting with medication and medical care, and being available to assist if the patient becomes ill"
					        if objRS("AdequateIns") then note = note &"<br>- Patients must have adequate insurance to cover the transplant evaluation, pre-transplant care, liver transplant, and post-transplant care including medications"
					        
					        If Len(pendingNote)>0 then
					        note = note &"<br><br>The following items are required to be completed:"
					        note = note &pendingNote 
					        End if 
					        note = note &"<br>"&contraindicationsNote
					         
					    End If
					    
					    note = note & "<p><br><br><b>Signature Line</b>"
						note = note & "<br>Electronically Reviewed/Signed On: "&Date
                        note = note & "<br>______________________________________________________"
						note = note & "<br><br>"&Cstr(userRS("userName")) & ", "&objRS4("Prefixe")
						note = note & "<br>UWMC Transplant Services"
						note = note & "<br>Box 356175"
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
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Liver Selection Committee summary to EMR','"&Date&"', '"& Cstr(UserRS("UserName"))&"'  "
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
				<form action="committeeSummary.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form1">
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
