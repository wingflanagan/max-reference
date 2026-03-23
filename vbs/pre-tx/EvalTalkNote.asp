<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>Max: Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" bottommargin="0" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objCmd
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objCmd3
					Dim objRS2
					Dim objRSbis
					Dim objCmdbis
					Dim patno
					Dim note
					Dim TextComp
					Dim oConn
					Dim strValues
					Dim PeopleAtTalk
					Dim objCmd1
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm3
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim LastLabDate
					Dim conn_mind
					Dim adParamInput
					Dim LinesCount
					Dim addBlank
					Dim TotalTime
					dim npi1
							npi1 = 0
							dim npi2
							npi2 = 0
							dim npi3
							npi3 = 0
							dim npi4
							npi4 = 0
							dim npi5
							npi5 = 0
					Dim missingNPI
					missingNPI=""

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")



					Dim UserRS
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



' *******************************************************************************************************
' * Step1: Display the brief Eval note for other procedure
' *******************************************************************************************************

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From max_adm.qPreTxSurgEval Where ReferralID="&Request.QueryString("Referral")&" " , oConn, 1, 3


					Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute

			'Create the Mindscape note

				 patno = "U" & Replace(objRS("HospitalNum"),"-","")
				note = "<html>"
				If Len(objRS("EvalAuthenticatedDate"))>0 then note = note &"<br><font color=red><b>DOCUMENT MODIFIED. DISREGARD PRIOR VERSION(S).</b></Font><br>"

                    Set objRS3 = Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3


				note = note & objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")
							note = note & "<br>DOB: "&objRS("DOB")&", Age: "&objRS("PatientAge")&", Gender: "&objRS("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
							note = note & "<br>Surgeon Evaluation Note: "&objRS("Organ")&" Transplantation"
							note = note & "<br>Date/Time: "&objRS("EvalDate")&" "&objRS("EvalTime")
							note = note & "<br>MAX Clinic Note authenticated by Dr. "&UserRS("UserName")&" on "&Date &" "&Time


							PeopleAtTalk=""
							If objRS("SpouseatTalk") then  PeopleAtTalk = " and spouse, "&objRS("SpouseTalk")
							If objRS("MotheratTalk") then PeopleAtTalk = PeopleAtTalk&" and mother, "&objRS("MotherTalk")
							If objRS("FatheratTalk") then PeopleAtTalk = PeopleAtTalk&" and father, "&objRS("FatherTalk")
							If objRS("SonatTalk") then PeopleAtTalk = PeopleAtTalk&" and son(s), "&objRS("SonTalk")
							If objRS("DaughteratTalk") then PeopleAtTalk = PeopleAtTalk&" and daughter(s), "&objRS("DaughterTalk")
							If objRS("InterpretatTalk") then PeopleAtTalk = PeopleAtTalk&" and interpreter, "&objRS("InterpretTalk")
							If objRS("OtheratTalk") then PeopleAtTalk = PeopleAtTalk&" and other(s), "&objRS("OtherTalk")

                            If Len(objRS3("TalkMinutes"))>0 and Len(objRS("EvalMinutes"))>0 then
							TotalTime = (CLng(objRS3("TalkMinutes"))+CLng(objRS("EvalMinutes")))
							Else
							TotalTime = (objRS3("TalkMinutes")+objRS("EvalMinutes"))
							End If

                            If not objRS1.EOF then
							note = note & "<p>Today, "&objRS("FirstName")&" "& objRS("LastName")&" is seen in consultation at the request of Dr. "&objRS1("FName")&" "&objRS1("LName")&" for evaluation of "&objRS("Organ")&" transplant."
							End If
                            note = note & "<br>I spent a total of "&TotalTime&" minutes evaluating for "&objRS("Organ")&" transplant and discussing "&objRS("Organ")&" transplantation and organ allocation face-to-face with "&objRS("FirstName")&" "& objRS("LastName")&PeopleAtTalk&". Over half my time was spent in counseling/coordination of care."

                            if objRS("Organ")="Liver" then
                            note = note & "<br><br><b>PRIMARY DIAGNOSIS:</b> "&objRS("PrimDx")&" "& objRS("PrimDxSpecify")
							note = note & "<br><b>OTHER DIAGNOSIS:</b> "&objRS("SecDx")&" "& objRS("SecDxSpecify")&", "&objRS("OtherDx")
                            Else
                            note = note & "<br><br><b>PRIMARY DIAGNOSIS:</b> "&objRS("KPrimDx")&" "& objRS("KPrimDxSpecify")
							note = note & "<br><b>OTHER DIAGNOSIS:</b> "&objRS("PPrimDx")&" "& objRS("PPrimDxSpecify")&", "&objRS("OtherKPDx")
                            End if

                            note = note &"<br><br><b>CHIEF COMPLAINT</b><br>"& objRS("ChiefComplaint")

                            note = note &"<br><br><b>PATIENT MEDICAL HISTORY</b>"
                            note = note &"<br><b>Previous Abdominal Surgery:</b> "&objRS("PrevAbdSurg")&" "&objRS("PrevAbdSurgDetail")
                            note = note &"<br><b>Previous Transplants:</b> "
                            Set objRS2 = Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * From PreviousTX Where PatientID="&Request.QueryString("ID")&" order by TxDate" , oConn, 1, 3

							Do While Not objRS2.EOF
							 note = note &"<br>on "&objRS2("TxDate")&": "& objRS2("Organ")&" transplant "
							If Len(objRS2("GFailureDate"))>0 Then note = note &" failed on: "& objRS2("GFailureDate")

							objRS2.MoveNext
							Loop

							'Close and dereference database objects
							objRS2.Close
							Set objRS2 = Nothing

						    Set objRS2 = Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * From Transplants Where PatientID="&Request.QueryString("ID")&" order by TxDate" , oConn, 1, 3
						    Do While Not objRS2.EOF
							If Len(objRS2("LiverType"))>0 then note = note &"<br>on "& objRS2("TxDate")&": "& objRS2("LiverType")&" Liver transplant "
							If Len(objRS2("KidneyType"))>0 then note = note &"<br>on "& objRS2("TxDate")&": "& objRS2("KidneyType")&" Kidney transplant "
							If Len(objRS2("PancreasType"))>0 then note = note &"<br>on "& objRS2("TxDate")&": "& objRS2("PancreasType")&" Pancreas transplant "

	    					objRS2.MoveNext
						    Loop

						    'Close and dereference database objects
						    objRS2.Close
						    Set objRS2 = Nothing

                            if objRS("Organ")="Liver" then
                             Set objRS2 = Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * From max_adm.PreOpRiskScore Where ReferralID="&Request.QueryString("Referral")&" order by RiskDate desc" , oConn, 1, 3
						    If Not objRS2.EOF then
						    note = note &"<br><b>Risk Score:</b> Preoperative Risk Score for Liver Transplant = "&objRS2("Risk")
						    End If
                            objRS2.Close
						    Set objRS2 = Nothing
						    End If

                            note = note &"<br><b>Allergies:</b> "&objRS("Allergies")

							note = note &"<br><br><b>SOCIAL HISTORY</b>"
							if Len(objRS("AlcoholHx"))>0 then note = note &"<br><b>Alcohol:</b> "&objRS("AlcoholHx")
                            if Len(objRS("SmokingHx"))>0 then note = note &"<br><b>Smoking:</b> "&objRS("SmokingHx")
                            if Len(objRS("DrugHx"))>0 then note = note &"<br><b>Illicit Drug:</b> "&objRS("DrugHx")
                            if Len(objRS("Education"))>0 then note = note &"<br><b>Highest Education Level:</b> "&objRS("Education")
                            if Len(objRS("Working"))>0  or Len(objRS("EmploymentStatus"))>0 then note = note &"<br><b>Employment Status:</b> "
                            If objRS("Working")="No" then note = note &"<br>Not working, "
                            If objRS("Working")="Yes" then note = note &"<br>Working, "
                            note = note &objRS("EmploymentStatus")

							note = note &"<br><br><b>FAMILY HISTORY</b>"
							If Len(objRS("FamilyHx"))>0 then note = note &"<br>"&objRS("FamilyHx")&". "&objRS("FamilyHxDetail")
							If objRS("FamilyHeartPb")="Yes" then note = note &"<br>Heart problems/murmurs: "&objRS("FamilyHeartPbDetail")
							If objRS("FamilyAllergy")="Yes" then note = note &"<br>Allergy: "&objRS("FamilyAllergyDetail")
							If objRS("FamilyDiabetes")="Yes" then note = note &"<br>Diabetes: "&objRS("FamilyDiabetesDetail")
							If objRS("FamilyCancer")="Yes" then note = note &"<br>Cancer: "&objRS("FamilyCancerDetail")
							If objRS("FamilyBleeding")="Yes" then note = note &"<br>Bleeding disorders: "&objRS("FamilyBleedingDetail")
							If objRS("FamilyNeurological")="Yes" then note = note &"<br>Neurological disorders: "&objRS("FamilyNeurologicalDetail")
							If objRS("FamilyAnesthesiaPb")="Yes" then note = note &"<br>Anesthesia problems: "&objRS("FamilyAnesthesiaPbDetail")
							If objRS("FamilyLiverDz")="Yes" then note = note &"<br>Liver disease: "&objRS("FamilyLiverDzDetail")
							If objRS("FamilyRenalDz")="Yes" then note = note &"<br>Renal disease: "&objRS("FamilyRenalDzDetail")

							note = note &"<br><br><b>REVIEW OF SYSTEMS</b>"
							note = note &"<br><b>General:</b> "
							if objRS("Chills") then note = note &"chills "
                            if objRS("Fever") then note = note &"fever "
							if objRS("Decondition") then note = note &"deconditioning "
                            note = note &objRS("GeneralDetails")
                            if objRS("InadequateNutrition")="Yes" then note = note &", inadequate nutrition: "&objRS("NutritionDetails")
                            if objRS("Malignancy")="Yes" then note = note &", prior malignancy "&objRS("TypeMalignancy")&" "&objRS("MalignancyDetails")

                            if objRS("ImmunoDz")="Yes" or objRS("InfectiousDz")="Yes" then
                            note = note &"<br><b>Immuno/Infection:</b> "
							if objRS("ImmunoDz")="Yes" then note = note &"immunological disease: "&objRS("ImmunoDzDetails")
                            if objRS("InfectiousDz")="Yes" then note = note &" infectious disorder: "&objRS("InfectiousDzDetails")
                            End If


							if objRS("NeuroDz")="Yes" then note = note &"<br><b>Neurological:</b> neurologic disease: "&objRS("NeuroDzDetails")

                            If objRS("EyePain") or objRS("VisionChange") or objRS("ItchyEye") or len(objRS("EyeDetails"))>0 then
                            note = note &"<br><b>Eyes:</b> "
							if objRS("EyePain") then note = note &"pain "
                            if objRS("VisionChange") then note = note &"vision changes "
							if objRS("ItchyEye") then note = note &"itchy "
                            note = note &objRS("EyeDetails")
                            End If


							if objRS("ThyroidDz")="Yes" then note = note &"<br><b>ENT:</b> thyroid disease: "&objRS("ThyroidDzDetails")


							if objRS("PulmDisease") then note = note &"<br><b>Respiratory:</b> pulmonary disease: "&objRS("PulmonaryDzDetails")

                            if objRS("CDVDisease") or objRS("SysHypertension")="Yes" then
                            note = note &"<br><b>Cardiac:</b> "
							if objRS("CDVDisease") then note = note &"cardiovascular disease: "&objRS("CVDzDetails")
                            if objRS("SysHypertension")="Yes" then note = note &"hypertension: "&objRS("HypertensionDetails")
                            End If

                            if  objRS("PrevAbdSurg")="Yes" then note = note &"<br><b>GI:</b> prior abdominal surgery: "&objRS("PrevAbdSurgDetail")


							if objRS("RenalDisease") then note = note &"<br><b>GU:</b> renal disease: "&objRS("RenalDzDetails")

                            if objRS("BleedingDz")="Yes" or objRS("ClottingDz")="Yes" then
                            note = note &"<br><b>Heme/Lym:</b> "
							if objRS("BleedingDz")="Yes" then note = note &"bleeding disorder: "&objRS("BleedingDzDetails")
                            if objRS("ClottingDz")="Yes" then note = note &"clotting disorder: "&objRS("ClottingDzDetails")
                            End If


							if Len(objRS("Diabetes"))>0 then note = note &"<br><b>Endo:</b> "&objRS("Diabetes")&" diabetes "&objRS("DiabetesDetails")


							if objRS("BoneDisease") then note = note &"<br><b>Msk:</b> bone disease: "&objRS("BoneDzDetails")

                            If objRS("SkinRash") or objRS("Hives") or objRS("SkinLesion") or objRS("SkinItch") or Len(objRS("SkinDetails"))>0 then
                            note = note &"<br><b>Skin:</b> "
							if objRS("SkinRash") then note = note &"rash "
                            if objRS("Hives") then note = note &"hives "
							if objRS("SkinLesion") then note = note &"lesion "
                            if objRS("SkinItch") then note = note &"itching "
                            note = note &objRS("SkinDetails")
                            End If

                            if Len(objRS("OtherReviewSystem"))>0 then note = note &"<br><b>Other:</b> "&objRS("OtherReviewSystem")

                            note = note &"<br>All the rest of the systems reviewed are not contributory."

                            note = note &"<br><br><b>PRESENT CONDITION</b>"
							If Len(objRS("MedCondition"))>0 then note = note &"<br><b>Medical Condition:</b> "&objRS("MedCondition")
							If Len(objRS("FunctionStatus"))>0 then note = note &"<br><b>Functional Status:</b> "&objRS("FunctionStatus")
							If Len(objRS("PhyCapacity"))>0 then note = note &"<br><b>Physical Capacity:</b> "&objRS("PhyCapacity")

							note = note &"<br><br><b>PHYSICAL EXAM</b>"

							note = note &"<br>GENERAL: "&objRS("Appearance") &" "
							if objRS("Gender")="F" then note = note &"female "
							if objRS("Gender")="M" then note = note &"male "
							If objRS("MoodAlert")="Yes" then note = note &"alert, "
							If objRS("MoodOriented")="Yes" then note = note &"oriented, "
							If objRS("MoodAnxious")="Yes" then note = note &"anxious, "
							If objRS("MoodConfused")="Yes" then note = note &"confused, "
							If objRS("MoodAcuteDistress")="Yes" then note = note &"in acute distress, "
							If objRS("MoodNoAcuteDistress")="Yes" then note = note &"no acute distress, "
							note = note &"VITAL SIGNS: "
							If len(objRS("WeightLbs"))>0 or len(objRS("Weightkg"))>0 then note = note &"Weight "
							If len(objRS("WeightLbs"))>0 then note = note &""&objRS("WeightLbs")&" lb. "
							If len(objRS("Weightkg"))>0 then note = note &""&objRS("WeightKg")&" kg. "
							If len(objRS("Heightcm"))>0 then note = note &"Height "&objRS("Heightcm")&" cm. "
							If Len(objRS("Weightkg"))>0 and Len(objRS("Heightcm"))>0 then note = note &"BMI "&Round(CDbl( objRS("Weightkg") / (objRS("Heightcm") * objRS("Heightcm") ) * 10000),2)&". "
							note = note &"Blood pressure "
							If len(objRS("BPLArm1"))>0 then note = note &"left arm "&objRS("BPLArm1")
							If len(objRS("BPLArm2"))>0 then note = note &", "&objRS("BPLArm2")
							If len(objRS("BPLArm3"))>0 then note = note &" and "&objRS("BPLArm3")&". "
							If len(objRS("BPRArm1"))>0 then note = note &"Right arm "&objRS("BPRArm1")
							If len(objRS("BPRArm2"))>0 then note = note &", "&objRS("BPRArm2")
							If len(objRS("BPRArm3"))>0 then note = note &" and "&objRS("BPRArm3")&". "
							If len(objRS("Respiration"))>0 then note = note &"Respiration "&objRS("Respiration")&". "
							note = note &"Pulse "
							If len(objRS("PulseR"))>0 then note = note &"R "&objRS("PulseR")&". "
							If len(objRS("PulseL"))>0 then note = note &"L "&objRS("PulseL")&". "
							note = note &"Temperature "&objRS("Temperature")&". "
							note = note &"HEENT: "
							if len(objRS("Fundi"))>0 or len(objRS("FundiPickList"))>0 then note = note &"Fundi "
							If objRS("FundiNotSeen")="Yes" then note = note &"not seen clearly, "
							If len(objRS("FundiPickList"))>0 then note = note &objRS("FundiPickList")&". "
							if len(objRS("Fundi"))>0 then note = note &objRS("Fundi")&". "
							If len(objRS("GRade"))>0 then note = note &"Grade "&objRS("Grade")&". "
							If len(objRS("Sclera"))>0 or len(objRS("ScleraDetail"))>0 then note = note &"Sclera "&objRS("Sclera")
							If len(objRS("ScleraDetail"))>0 then note = note &", "&objRS("ScleraDetail")&". " Else if len(objRS("Sclera"))>0 then note = note &". "
							If len(objRS("Conjunctiva"))>0 or len(objRS("ConjunctivaDetail"))>0 then note = note &"Conjunctiva "&objRS("Conjunctiva")
							If len(objRS("ConjunctivaDetail"))>0 then note = note &", "&objRS("ConjunctivaDetail")&". " Else if len(objRS("Conjunctiva"))>0 then note = note &". "
							If len(objRS("Oropharynx"))>0 or len(objRS("OropharynxDetail"))>0 then note = note &"Oropharynx "&objRS("Oropharynx")
							If len(objRS("OropharynxDetail"))>0 then note = note &", "&objRS("OropharynxDetail")&". " Else if len(objRS("Oropharynx"))>0 then note = note &". "
							If len(objRS("Neck"))>0 then note = note &"Neck "&objRS("Neck")&". "
							If len(objRS("LymphNodes"))>0 then note = note &"Lymphadenopathy "&objRS("LymphNodes")&". "
							If len(objRS("CarotidBruitL"))>0 or len(objRS("CarotidBruitLDetail"))>0 then note = note &"Carotid bruit L "&objRS("CarotidBruitL")
							If len(objRS("CarotidBruitLDetail"))>0 then note = note &", "&objRS("CarotidBruitLDetail")&". " Else if len(objRS("CarotidBruitL"))>0 then note = note &". "
							If len(objRS("CarotidBruitR"))>0 or len(objRS("CarotidBruitRDetail"))>0 then note = note &"Carotid bruit R "&objRS("CarotidBruitR")
							If len(objRS("CarotidBruitRDetail"))>0 then note = note &", "&objRS("CarotidBruitRDetail")&". " Else if len(objRS("CarotidBruitR"))>0 then note = note &". "
							If len(objRS("Thyroid"))>0 or len(objRS("ThyroidDetail"))>0 then note = note &"Thyroid "&objRS("Thyroid")
							If len(objRS("ThyroidDetail"))>0 then note = note &", "&objRS("ThyroidDetail")&". " Else if len(objRS("Thyroid"))>0 then note = note &". "
							If len(objRS("JVP"))>0 or len(objRS("JVPDetail"))>0 then note = note &"JVP "&objRS("JVP")
							If len(objRS("JVPDetail"))>0 then note = note &", "&objRS("JVPDetail")&". " Else if len(objRS("JVP"))>0 then note = note &". "
							note = note &"CARDIAC: "
							If len(objRS("CardiacS1"))>0 then note = note &"S1 "&objRS("CardiacS1")&", "
							If len(objRS("CardiacS2"))>0 then note = note &"S2 "&objRS("CardiacS1")&", "
							If objRS("CardiacRub")="Yes" then note = note &"rub, "
							If objRS("CardiacGallop")="Yes" then note = note &"gallop, "
							If objRS("CardiacMurmur")="Yes" then note = note &"murmur, "
							If len(objRS("CardiacDetail"))>0 then note = note &objRS("CardiacDetail")&". "
							If len(objRS("LungsSound"))>0 or len(objRS("LungsSoundDetail"))>0 then note = note &"LUNGS: "&objRS("LungsSound")
							If len(objRS("LungsSoundDetail"))>0 then note = note &", "&objRS("LungsSoundDetail")
							If len(objRS("Lungs"))>0 then note = note &", "&objRS("Lungs")
							If len(objRS("LungsDetail"))>0 then note = note &", "&objRS("LungsDetail")&". " Else If len(objRS("LungsSound"))>0 or len(objRS("LungsSoundDetail"))>0 then note = note &". "
							If len(objRS("Abdomen"))>0 or len(objRS("AbdomenDetail"))>0  then note = note &"ABDOMEN: "&objRS("Abdomen")
							If len(objRS("Abdomendetail"))>0 then note = note &", "&objRS("Abdomendetail")&". " Else If len(objRS("Abdomen"))>0 then note = note &". "
							If len(objRS("Liver"))>0 or len(objRS("LiverDetail"))>0 then note = note &"Liver "&objRS("Liver")
							If len(objRS("Liverdetail"))>0 then note = note &", "&objRS("Liverdetail")&". " Else If len(objRS("Liver"))>0 then note = note &". "
							If len(objRS("Bowel"))>0 then note = note &"Bowel sounds "&objRS("Bowel")
							If len(objRS("Boweldetail"))>0 then note = note &", "&objRS("Boweldetail")&". " Else If len(objRS("Bowel"))>0 then note = note &". "
							If len(objRS("Renal"))>0 then note = note &"Renal bruit "&objRS("Renal")
							If len(objRS("Renaldetail"))>0 then note = note &", "&objRS("Renaldetail")&". " Else If len(objRS("Renal"))>0 then  note = note &". "
							If len(objRS("Neuro"))>0 or len(objRS("NeuroDetail"))>0 then note = note &"NEUROLOGIC: Cranial nerves "&objRS("Neuro")
							If len(objRS("NeuroDetail"))>0 then note = note &", "&objRS("NeuroDetail")&". " Else If len(objRS("Neuro"))>0 then  note = note &". "
							If len(objRS("Reflex"))>0 then note = note &"Reflexes "&objRS("Reflex")
							If len(objRS("Reflexdetail"))>0 then note = note &", "&objRS("Reflexdetail")&". " Else if len(objRS("Reflex"))>0 then note = note &". "
							If len(objRS("RectalDeferred"))>0 then note = note &"RECTAL/PELVIC: "&objRS("RectalDeferred")&" "&objRS("RectalDetail")&". "
							If len(objRS("Extremity"))>0 or len(objRS("ExtremityDetail"))>0 then note = note &"EXTREMITIES: "&objRS("Extremity")
							If len(objRS("Extremitydetail"))>0 then note = note &", "&objRS("Extremitydetail")&". " Else If len(objRS("Extremity"))>0 then  note = note &". "
							If len(objRS("PulsePopL"))>0 or len(objRS("PulsePopR"))>0  then note = note &"PULSES POPLITEAL: "
							If len(objRS("PulsePopL"))>0 then note = note &"L "&objRS("PulsePopL")&". "
							If len(objRS("PulsePopR"))>0 then note = note &"R "&objRS("PulsePopR")&". "
							If len(objRS("PulseDorsalL"))>0 or len(objRS("PulseDorsalR"))>0  then note = note &"PULSES DORSALIS PEDIS: "
							If len(objRS("PulseDorsalL"))>0 then note = note &"L "&objRS("PulseDorsalL")&". "
							If len(objRS("PulseDorsalR"))>0 then note = note &"R "&objRS("PulseDorsalR")&". "

							If len(objRS("ExamOther"))>0 then note = note &"OTHER: "&objRS("ExamOther")&". "

							note = note &"<br><br><b>LABORATORY</b>"

							Set objRS5 = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc ")
                          
                            Set objRS4 = Server.CreateObject("ADODB.Recordset")
					    	objRS4.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" order by LabDate desc" , oConn, 1, 3

                            If not objRS5.EOF and not objRS4.EOF then
		                    	If objRS5("labdate") > objRS4("labdate") then
		                    	    LastLabDate = objRS5("labdate")
		                    	    note = note &"<br><b>Last lab date "&objRS5("LabDate")&"</b>: "
		                    	    Do While objRS5("labdate")= LastLabDate
							        note = note &objRS5("code")&": "
							        if ISNumeric(objRS5("LabValue")) then
							        note = note &Round(objRS5("LabValue"),2)&"; "
							        else
							        note = note &objRS5("LabValue")&"; "
							        End If

							        objRS5.MoveNext
							        if objRS5.EOF then exit do
							        Loop
							     Else
							         note = note &"<br><b>Last lab date "&objRS4("LabDate")&"</b>: "
							         LastLabDate = objRS4("labdate")
		                    	    Do While objRS4("labdate")= LastLabDate
							        note = note &objRS4("LabType")&": "
							        if ISNumeric(objRS4("LabValue")) then
							        note = note &Round(objRS4("LabValue"),2)&"; "
							        else
							        note = note &objRS4("LabValue")&"; "
							        End If

							        objRS4.MoveNext
							        if objRS4.EOF then exit do
							        Loop
			                    End IF
		                    elseif not objRS5.EOF  then
		                             note = note &"<br><b>Last lab date "&objRS5("LabDate")&"</b>: "
		                              LastLabDate = objRS5("labdate")
		                    	    Do While objRS5("labdate")= LastLabDate
							        note = note &objRS5("code")&": "
							        if ISNumeric(objRS5("LabValue")) then
							        note = note &Round(objRS5("LabValue"),2)&"; "
							        else
							        note = note &objRS5("LabValue")&"; "
							        End If

							        objRS5.MoveNext
							        if objRS5.EOF then exit do
							        Loop
		                    Elseif not objRS4.EOF  then
		                         note = note &"<br><b>Last lab date "&objRS4("LabDate")&"</b>: "
		                          LastLabDate = objRS4("labdate")
		                    	    Do While objRS4("labdate")= LastLabDate
							        note = note &objRS4("LabType")&": "
							        if ISNumeric(objRS4("LabValue")) then
							        note = note &Round(objRS4("LabValue"),2)&"; "
							        else
							        note = note &objRS4("LabValue")&"; "
							        End If

							        objRS4.MoveNext
							        if objRS4.EOF then exit do
							        Loop
							Else
							note = note &"<br>No labs. "
		                    End If

                           objRS5.close
		                    Set objRS5 = Nothing
		                    objRS4.close
		                    Set objRS4 = Nothing


							 Set objRS4 = Server.CreateObject("ADODB.Recordset")
					    	objRS4.Open "Select * From IDClinical Where PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3
                            if not objRS4.EOF  then
		                         note = note &"<br><b>Serology date "&objRS4("SerologyDate")&"</b>: "
		                         if Len(objRS4("Quantiferon"))>0 then
		                         note = note &"TB Test Quantiferon "&objRS4("Quantiferon")&"; "
		                         End If
		                         if Len(objRS4("HIVScreening"))>0 then
		                         note = note &"HIV1&2 EIA "&objRS4("HIVScreening")&"; "
		                         End If
		                         if Len(objRS4("CMVAb"))>0 then
		                         note = note &"CMV Antibody "&objRS4("CMVAb")&"; "
		                         End If
		                         if Len(objRS4("CMVIgG"))>0 then
		                         note = note &"CMV IgG "&objRS4("CMVIgG")&"; "
		                         End If
		                         if Len(objRS4("HBcAb"))>0 then
		                         note = note &"HBV Core Antibody "&objRS4("HBcAb")&"; "
		                         End If
		                         if Len(objRS4("HBsAg"))>0 then
		                         note = note &"HBV Surface Antigen "&objRS4("HBsAg")&"; "
		                         End If
		                         if Len(objRS4("HBsAb"))>0 then
		                         note = note &"HBV Surface Antibody "&objRS4("HBsAb")&"; "
		                         End If
		                         if Len(objRS4("HCAb"))>0 then
		                         note = note &"HCV Antibody "&objRS4("HCAb")&"; "
		                         End If
		                         if Len(objRS4("EBVIgG"))>0 then
		                         note = note &"EBV IgG "&objRS4("EBVIgG")&"; "
		                         End If
		                         if Len(objRS4("EBVIgM"))>0 then
		                         note = note &"EBV IgM "&objRS4("EBVIgM")&"; "
		                         End If
		                         if Len(objRS4("EBVNA"))>0 then
		                         note = note &"EBV Nuclear Antibody "&objRS4("EBVNA")&"; "
		                         End If
		                         if Len(objRS4("HSV1"))>0 then
		                         note = note &"HSV Type I "&objRS4("HSV1")&"; "
		                         End If
		                         if Len(objRS4("HSV2"))>0 then
		                         note = note &"HSV Type II "&objRS4("HSV2")&"; "
		                         End If
		                         if Len(objRS4("RPR"))>0 then
		                         note = note &"Syphilis RPR  "&objRS4("RPR")&"; "
		                         End If
		                         if Len(objRS4("SyphEIA"))>0 then
		                         note = note &"Syphilis Antibody EIA  "&objRS4("SyphEIA")&"; "
		                         End If
		                         if Len(objRS4("HAV"))>0 then
		                         note = note &"HAV Antibody "&objRS4("HAV")&"; "
		                         End If
		                         if Len(objRS4("VZV"))>0 then
		                         note = note &"Varicella "&objRS4("VZV")&"; "
		                         End If
		                         if Len(objRS4("Mumps"))>0 then
		                         note = note &"Mumps "&objRS4("Mumps")&"; "
		                         End If
		                         if Len(objRS4("Rubeola"))>0 then
		                         note = note &"Measles(Rubeola) "&objRS4("Rubeola")&"; "
		                         End If
		                         if Len(objRS4("Rubella"))>0 then
		                         note = note &"Rubella(German Measles) "&objRS4("Rubella")&"; "
		                         End If

		                    End If
		                     objRS4.close
		                    Set objRS4 = Nothing

		                    note = note &"<br><b>Blood type </b>: "&objRS("ABO")&" "&objRS("Rh")

							note = note &"<br><br><b>RADIOLOGY STUDIES</b>"
							If Len(objRS("CTReview"))>0 or Len(objRS("CTReviewDetail"))>0  then
							note = note &"<br>CT Abdomen: "&objRS("CTReview")&" "&objRS("CTReviewDetail")
							End If
							If Len(objRS("MRIReview"))>0 or Len(objRS("MRIReviewDetail"))>0  then
							note = note &"<br>MRI Abdomen: "&objRS("MRIReview")&" "&objRS("MRIReviewDetail")
							End If
							If Len(objRS("ArterioReview"))>0 or Len(objRS("ArterioReviewDetail"))>0  then
							note = note &"<br>Arteriogram: "&objRS("ArterioReview")&" "&objRS("ArterioReviewDetail")
							End If


							note = note &"<br><br><b>SURGICAL IMPRESSION</b>"
							If objRS("SurgImpression")="Other" then
							note = note &"<br>"&objRS("SurgImpressionComment")
							Else
							note = note &"<br>"&objRS("SurgImpression")&". "&objRS("SurgImpressionComment")
							End If

							note = note &"<br><br><b>SURGICAL PLAN</b>"
							If objRS("SurgPlan")="Other" then
							note = note &"<br>"&objRS("SurgPlanComment")
							Else
							note = note &"<br>"&objRS("SurgPlan")&". "&objRS("SurgPlanComment")
							End If

							note = note &"<br><br><b>DISCUSSION</b>"


					If objRS("Organ")="Liver" then


							TextComp = ""
							If objRS3("TxProcedure") then TextComp = " detailed discussion of the surgical procedure"
							If objRS3("TxRiskBlood") then TextComp = TextComp&", risks involved in using blood and blood products"
							If objRS3("TxPostSurg") then TextComp = TextComp&", expected post-surgical course"
							If objRS3("TxRelativeBenefits") then TextComp = TextComp&", benefits/risks of transplant surgery relative to other alternatives"


							note = note & "<br>We discussed complications of transplant surgery including"& TextComp&"."


							TextComp = ""
							If objRS3("LiverBleeding") then TextComp = " bleeding"
							If objRS3("HepVeinStenThromb") then TextComp = TextComp&", hepatic vein stenosis/thrombosis"
							If objRS3("HepArtStenThromb") then TextComp = TextComp&", hepatic artery stenosis/thrombosis"
							If objRS3("PortVeinStenThromb") then TextComp = TextComp&", portal vein stenosis/thrombosis"
							If objRS3("BileDuctLeak") then TextComp = TextComp&", bile duct leaking/stenosis"
							If objRS3("LiverReoperation") then TextComp = TextComp&", re-operation/interventional radiology"
							If objRS3("LiverBiopsies") then TextComp = TextComp&", biopsies and possible complications"
							If objRS3("NonFunctLiver") then TextComp = TextComp&", primary non-function of the liver"
							If objRS3("RecLiverDisease") then TextComp = TextComp&", recurrence of original liver disease"
							If objRS3("UseBowelComplicat") then TextComp = TextComp&", possible use of bowel/complications"
							If Len(objRS3("OtherLTxComplications"))>0 then TextComp = TextComp&", "&objRS3("OtherLTxComplications")


							note = note & "<p>We discussed complications of liver transplantation including"& TextComp&"."


							TextComp = ""
							If objRS3("ImmunoSideEffects") then TextComp = " side effects"
							If objRS3("ImmunoRejection") then TextComp = TextComp&", rejection/treatment"
							If objRS3("ImmunoInfection") then TextComp = TextComp&", infection"
							If objRS3("ImmunoCancer") then TextComp = TextComp&", cancer"
							If objRS3("ImmunoNonCompliance") then TextComp = TextComp&", non-compliance"
							If Len(objRS3("OtherImmunoComplications"))>0 then TextComp = TextComp&", "&objRS3("OtherImmunoComplications")

							note = note & "<p>We discussed complications of immunosuppressive medication including"&TextComp&"."


							TextComp = ""
							If objRS3("SurgWoundHealing") then TextComp = " poor wound healing/dehiscence and other problems"
							If objRS3("SurgCardiac") then TextComp = TextComp&", cardiac problems"
							If objRS3("SurgAnesthetic") then TextComp = TextComp&", anesthetic"
							If objRS3("SurgStroke") then TextComp = TextComp&", stroke and other neurological problems"
							If objRS3("SurgLung") then TextComp = TextComp&", lung problems/pulmonary embolus"
							If objRS3("SurgNutritional") then TextComp = TextComp&", nutritional"
							If objRS3("SurgDeath") then TextComp = TextComp&", death"
							If objRS3("SurgWoundInfect") then TextComp = TextComp&", wound infection"
							If objRS3("SurgPneumonia") then TextComp = TextComp&", pneumonia"
							If objRS3("SurgBloodClot") then TextComp = TextComp&", blood clots"
							If objRS3("SurgArrhythCardio") then TextComp = TextComp&", arrhythmias and cardiovascular collapse"
							If objRS3("SurgMultOrganFailure") then TextComp = TextComp&", multi-organ failure"
							If objRS3("SurgDepression") then TextComp = TextComp&", depression"
							If objRS3("SurgPTSD") then TextComp = TextComp&", PTSD"
							If objRS3("SurgAnxiety") then TextComp = TextComp&", anxiety"
							If objRS3("SurgGuilt") then TextComp = TextComp&", guilt"
							If Len(objRS3("OtherSurgComplications"))>0 then TextComp = TextComp&", other("&objRS3("OtherSurgComplications")&")"

							note = note & "<p>We also discussed complication of major surgery including"&TextComp&"."

							TextComp = ""
							If objRS3("SRTRCtrPtSurvival") then TextComp = " UW SRTR data for center specific 3 month and 1 year patient survival rate"
							If objRS3("SRTRNtlPtSurvival") then TextComp = TextComp&", UW SRTR data for national average of patient survival rate"
							If objRS3("SRTRCtrGraftSurvival") then TextComp = TextComp&", UW SRTR data for center specific 3 month and 1 year graft survival rate"
							If objRS3("SRTRNtlGraftSurvival") then TextComp = TextComp&", UW SRTR data for national average of graft survival rate"

							note = note & "<p>We also discussed the transplant programs outcome statistics including"&TextComp&"."

							TextComp = ""
							If objRS3("DonorUNOSPolicy") then TextComp =" UNOS policy of organ allocation"
							If objRS3("DonorTypes") then TextComp = TextComp&", types of donors"
							If objRS3("DonorInfections") then TextComp = TextComp&", donor acquired infections"
							If objRS3("DonorMalignancy") then TextComp = TextComp&", donor acquired malignancy"
							If Len(objRS3("OtherDonorIssues"))>0 then TextComp = TextComp&", other("&objRS3("OtherDonorIssues")&")"

							note = note & "<p>We discussed donor allocation issues including"&TextComp&"."

							TextComp=""

							If objRS3("AcceptNoRiskDonor")="1" or objRS3("AcceptHCV")="1" or objRS3("AcceptHBcAb")="1"  or objRS3("AcceptLivingLDonor")="1" or objRS3("AcceptSegmentalLiver")="1" or  objRS3("AcceptCardiacDeath")="1" then

								If objRS3("AcceptNoRiskDonor")="0" then TextComp =", accept a PHS increased risk donor"
								If objRS3("AcceptHCV")="1" then TextComp = TextComp&", accept an HCV antibody positive donor"
								If objRS3("AcceptHBcAb")="1" then TextComp = TextComp&", accept an Hep B core antibody positive donor"
								If objRS3("AcceptSegmentalLiver")="1" then TextComp = TextComp&", accept a segmental liver"
								If objRS3("AcceptCardiacDeath")="1" then TextComp = TextComp&", accept a donor after cardiac death"
                                If objRS3("AcceptLivingLDonor")="1" then TextComp = TextComp&", accept a living liver donor"
								note = note & "<p>The patients desires to use the following type of donor organs"&TextComp&"."
							End IF

							If objRS3("AcceptNoRiskDonor")="Pending" or objRS3("AcceptHCV")="Pending" or objRS3("AcceptHBcAb")="Pending" or  objRS3("AcceptLivingLDonor")="Pending" or objRS3("AcceptSegmentalLiver")="Pending"  or objRS3("AcceptCardiacDeath")="Pending" then
							TextComp=""
								If objRS3("AcceptNoRiskDonor")="Pending" then TextComp =", accept a PHS increased risk donor"
								If objRS3("AcceptHCV")="Pending" then TextComp = TextComp&", accept an HCV antibody positive donor"
								If objRS3("AcceptHBcAb")="Pending" then TextComp = TextComp&", accept an Hep B core antibody positive donor"
								If objRS3("AcceptSegmentalLiver")="Pending" then TextComp = TextComp&", accept a segmental liver"
								If objRS3("AcceptCardiacDeath")="Pending" then TextComp = TextComp&", accept a donor after cardiac death"
                                If objRS3("AcceptLivingLDonor")="Pending" then TextComp = TextComp&", accept a living liver donor"

								note = note & "<br>The patient's decision is pending for the following type of donor organs"&TextComp&"."


							End If

							If objRS3("RemovedIfTooSick")="1" Then
							 note = note & "<p>Patient was informed that it is possible for listed patients to be removed from the list if they become too sick to be transplanted."
							End If

							If Len(objRS3("SpecConsider"))>0 Then
							    note = note & "<p>Special considerations: "&objRS3("SpecConsider")
							End If

							If objRS3("QuestionAnswered")="1" Then
							 note = note & "<p>I answered all their questions to their satisfaction but not all complications that might occur can be discussed at this time."
							Else
							 note = note & "<p>I did not answer all their questions to their satisfaction and not all complications that might occur can be discussed at this time."
							End If

                    Elseif objRS("Organ")="Intestine" then


							TextComp = ""
							If objRS3("TxProcedure") then TextComp = " detailed discussion of the surgical procedure"
							If objRS3("TxRiskBlood") then TextComp = TextComp&", risks involved in using blood and blood products"
							If objRS3("TxPostSurg") then TextComp = TextComp&", expected post-surgical course"
							If objRS3("TxRelativeBenefits") then TextComp = TextComp&", benefits/risks of transplant surgery relative to other alternatives"


							note = note & "<br>We discussed complications of transplant surgery including"& TextComp&"."


							TextComp = ""

							If Len(objRS3("OtherITxComplications"))>0 then TextComp = TextComp&", "&objRS3("OtherITxComplications")


							note = note & "<p>We discussed complications of intestine transplantation including"& TextComp&"."


							TextComp = ""
							If objRS3("ImmunoSideEffects") then TextComp = " side effects"
							If objRS3("ImmunoRejection") then TextComp = TextComp&", rejection/treatment"
							If objRS3("ImmunoInfection") then TextComp = TextComp&", infection"
							If objRS3("ImmunoCancer") then TextComp = TextComp&", cancer"
							If objRS3("ImmunoNonCompliance") then TextComp = TextComp&", non-compliance"
							If Len(objRS3("OtherImmunoComplications"))>0 then TextComp = TextComp&", other("&objRS3("OtherImmunoComplications")&")"

							note = note & "<p>We discussed complications of immunosuppressive medication including"&TextComp&"."


							TextComp = ""
							If objRS3("SurgWoundHealing") then TextComp = " poor wound healing/dehiscence and other problems"
							If objRS3("SurgCardiac") then TextComp = TextComp&", cardiac problems"
							If objRS3("SurgAnesthetic") then TextComp = TextComp&", anesthetic"
							If objRS3("SurgStroke") then TextComp = TextComp&", stroke and other neurological problems"
							If objRS3("SurgLung") then TextComp = TextComp&", lung problems/pulmonary embolus"
							If objRS3("SurgNutritional") then TextComp = TextComp&", nutritional"
							If objRS3("SurgDeath") then TextComp = TextComp&", death"
							If objRS3("SurgWoundInfect") then TextComp = TextComp&", wound infection"
							If objRS3("SurgPneumonia") then TextComp = TextComp&", pneumonia"
							If objRS3("SurgBloodClot") then TextComp = TextComp&", blood clots"
							If objRS3("SurgArrhythCardio") then TextComp = TextComp&", arrhythmias and cardiovascular collapse"
							If objRS3("SurgMultOrganFailure") then TextComp = TextComp&", multi-organ failure"
							If objRS3("SurgDepression") then TextComp = TextComp&", depression"
							If objRS3("SurgPTSD") then TextComp = TextComp&", PTSD"
							If objRS3("SurgAnxiety") then TextComp = TextComp&", anxiety"
							If objRS3("SurgGuilt") then TextComp = TextComp&", guilt"
							If Len(objRS3("OtherSurgComplications"))>0 then TextComp = TextComp&", other("&objRS3("OtherSurgComplications")&")"

							note = note & "<p>We also discussed complication of major surgery including"&TextComp&"."

							TextComp = ""
							If objRS3("SRTRCtrPtSurvival") then TextComp = " UW SRTR data for center specific 3 month and 1 year patient survival rate"
							If objRS3("SRTRNtlPtSurvival") then TextComp = TextComp&", UW SRTR data for national average of patient survival rate"
							If objRS3("SRTRCtrGraftSurvival") then TextComp = TextComp&", UW SRTR data for center specific 3 month and 1 year graft survival rate"
							If objRS3("SRTRNtlGraftSurvival") then TextComp = TextComp&", UW SRTR data for national average of graft survival rate"

							note = note & "<p>We also discussed the transplant programs outcome statistics including"&TextComp&"."

							TextComp = ""
							If objRS3("DonorUNOSPolicy") then TextComp =" UNOS policy of organ allocation"
							If objRS3("DonorTypes") then TextComp = TextComp&", types of donors"
							If objRS3("DonorInfections") then TextComp = TextComp&", donor acquired infections"
							If objRS3("DonorMalignancy") then TextComp = TextComp&", donor acquired malignancy"
							If Len(objRS3("OtherDonorIssues"))>0 then TextComp = TextComp&", other("&objRS3("OtherDonorIssues")&")"

							note = note & "<p>We discussed donor allocation issues including"&TextComp&"."

							TextComp=""

							If objRS3("AcceptNoRiskDonor")="1" or objRS3("AcceptHCV")="1" or objRS3("AcceptHBcAb")="1"  or objRS3("AcceptCardiacDeath")="1" then

								If objRS3("AcceptNoRiskDonor")="0" then TextComp =", accept a PHS increased risk donor"
								If objRS3("AcceptHCV")="1" then TextComp = TextComp&", accept an HCV antibody positive donor"
								If objRS3("AcceptHBcAb")="1" then TextComp = TextComp&", accept an Hep B core antibody positive donor"

								If objRS3("AcceptCardiacDeath")="1" then TextComp = TextComp&", accept a donor after cardiac death"

								note = note & "<p>The patients desires to use the following type of donor organs"&TextComp&"."
							End IF

							If objRS3("AcceptNoRiskDonor")="Pending" or objRS3("AcceptHCV")="Pending" or objRS3("AcceptHBcAb")="Pending" or  objRS3("AcceptCardiacDeath")="Pending" then
							TextComp=""
								If objRS3("AcceptNoRiskDonor")="Pending" then TextComp =", accept a PHS increased risk donor"
								If objRS3("AcceptHCV")="Pending" then TextComp = TextComp&", accept an HCV antibody positive donor"
								If objRS3("AcceptHBcAb")="Pending" then TextComp = TextComp&", accept an Hep B core antibody positive donor"

								If objRS3("AcceptCardiacDeath")="Pending" then TextComp = TextComp&", accept a donor after cardiac death"


								note = note & "<br>The patient's decision is pending for the following type of donor organs"&TextComp&"."


							End If

							If objRS3("RemovedIfTooSick")="1" Then
							 note = note & "<p>Patient was informed that it is possible for listed patients to be removed from the list if they become too sick to be transplanted."
							End If

							If Len(objRS3("SpecConsider"))>0 Then
							    note = note & "<p>Special considerations: "&objRS3("SpecConsider")
							End If

							If objRS3("QuestionAnswered")="1" Then
							 note = note & "<p>I answered all their questions to their satisfaction but not all complications that might occur can be discussed at this time."
							Else
							 note = note & "<p>I did not answer all their questions to their satisfaction and not all complications that might occur can be discussed at this time."
							End If

					Elseif objRS("Organ")="Kidney" or objRS("Organ")="Pancreas" or objRS("Organ")="Kidney&Pancreas" Then
					          if objRS("Organ")="Kidney" or objRS("Organ")="Kidney&Pancreas" or objRS("Organ")="Kidney&Pancreas Islet" then
							  TextComp = ""
							  If objRS3("KidneyBleeding") then TextComp = " bleeding"
							  If objRS3("RenalVeinStenThromb") then TextComp = TextComp&", renal vein stenosis/thrombosis"
							  If objRS3("RenalArtStenThromb") then TextComp = TextComp&", renal artery stenosis/thrombosis"
							  If objRS3("UreterLeakSten") then TextComp = TextComp&", ureter leaking/stenosis/stricture"
							  If objRS3("CentralVeinAccess") then TextComp = TextComp&", central venous access"
							  If objRS3("KidneyReoperation") then TextComp = TextComp&", re-operation/interventional radiology"
							  If objRS3("KidneyBiopsies") then TextComp = TextComp&", biopsies and possible complications"
							  If objRS3("NonFunctKidney") then TextComp = TextComp&", kidney non-function/delayed"
							  If objRS3("RecKidneyDisease") then TextComp = TextComp&", recurrence of original kidney disease"
							  If objRS3("Hematoma") then TextComp = TextComp&", hematoma/seroma/lymphocele"
							  If Len(objRS3("OtherKTxComplications"))>0 then TextComp = TextComp&", other("&objRS3("OtherKTxComplications")&")"

							  note = note & "<br>We discussed complications of kidney transplantation including"& TextComp&"."
							End If

							if objRS("Organ")="Pancreas" or objRS("Organ")="Pancreas Islet" or objRS("Organ")="Kidney&Pancreas" or objRS("Organ")="Kidney&Pancreas Islet" then
							  TextComp = ""
							  If objRS3("PancreasBleeding") then TextComp = " bleeding"
							  If objRS3("VeinStenThromb") then TextComp = TextComp&", venous stenosis/thrombosis"
							  If objRS3("ArtStenThromb") then TextComp = TextComp&", arterial stenosis/thrombosis"
							  If objRS3("BladderLeakSten") then TextComp = TextComp&", bladder drainage and leaking/stenosis"
							  If objRS3("BowelLeak") then TextComp = TextComp&", bowel leaking/obstruction/internal hernia"
							  If objRS3("PancreasReoperation") then TextComp = TextComp&", re-operation/interventional radiology"
							  If objRS3("PancreasBiopsies") then TextComp = TextComp&", biopsies and possible complications"
							  If objRS3("NonFunctPancreas") then TextComp = TextComp&", non-function/delayed of the pancreas"
							  If objRS3("GraftPancreatitis") then TextComp = TextComp&", graft pancreatitis"
							  If objRS3("GIBleeding") then TextComp = TextComp&", GI bleeding"
							  If objRS3("HematomaWoundInf") then TextComp = TextComp&", hematoma and wound drainage/infection"
							  If Len(objRS3("OtherPTxComplications"))>0 then TextComp = TextComp&", other("&objRS3("OtherPTxComplications")&")"

							  note = note & "<p>We discussed complications of Pancreas transplantation including"& TextComp&"."
							End If


							TextComp = ""
							If objRS3("ImmunoSideEffects") then TextComp = " side effects"
							If objRS3("ImmunoRejection") then TextComp = TextComp&", rejection/treatment"
							If objRS3("ImmunoInfection") then TextComp = TextComp&", infection"
							If objRS3("ImmunoCancer") then TextComp = TextComp&", cancer"
							If objRS3("ImmunoNonCompliance") then TextComp = TextComp&", non-compliance"
							If Len(objRS3("OtherImmunoComplications"))>0 then TextComp = TextComp&", other("&objRS3("OtherImmunoComplications")&")"

							note = note & "<p>We discussed complications of immunosuppressive medication including"&TextComp&"."

							TextComp = ""
							If objRS3("SurgWoundHealing") then TextComp = " poor wound healing/dehiscence and other problems"
							If objRS3("SurgCardiac") then TextComp = TextComp&", cardiac problems"
							If objRS3("SurgAnesthetic") then TextComp = TextComp&", anesthetic"
							If objRS3("SurgStroke") then TextComp = TextComp&", stroke and other neurological problems"
							If objRS3("SurgDeath") then TextComp = TextComp&", death"
							If Len(objRS3("OtherSurgComplications"))>0 then TextComp = TextComp&", other("&objRS3("OtherSurgComplications")&")"

							note = note & "<p>We also discussed complication of major surgery including"&TextComp&"."

							TextComp = ""
							If objRS3("DonorUNOSPolicy") then TextComp =" UNOS policy of organ allocation"
							If objRS3("DonorTypes") then TextComp = TextComp&", types of donors"
							If objRS3("DonorInfections") then TextComp = TextComp&", donor acquired infections"
							If objRS3("DonorMalignancy") then TextComp = TextComp&", donor acquired malignancy"
							If Len(objRS3("OtherDonorIssues"))>0 then TextComp = TextComp&", other("&objRS3("OtherDonorIssues")&")"

							note = note & "<p>We discussed donor allocation issues including"&TextComp&"."

							TextComp=""

							If objRS3("AcceptNoRiskDonor")="1" or objRS3("AcceptHCV")="1" or objRS3("AcceptHBcAb")="1"  or objRS3("AcceptEnbloc")="1" or objRS3("AcceptExtendedKP")="1" or objRS3("AcceptCardiacDeath")="1" then

								If objRS3("AcceptNoRiskDonor")="0" then TextComp =", accept a PHS increased risk donor"
								If objRS3("AcceptHCV")="1" then TextComp = TextComp&", accept an HCV antibody positive donor"
								If objRS3("AcceptHBcAb")="1" then TextComp = TextComp&", accept an Hep B core antibody positive donor"
								If objRS3("AcceptExtendedKP")="1" then TextComp = TextComp&", accept a donor with KDPI>85%"
								If objRS3("AcceptCardiacDeath")="1" then TextComp = TextComp&", accept a donor after cardiac death"
								If objRS3("AcceptEnbloc")="1" then TextComp = TextComp&", accept an enbloc renal transplant"
                                If Len(objRS3("AcceptKDPI0MismatchLocal"))>0 then TextComp = TextComp&", max KDPI for zero mismatch local: "&objRS3("AcceptKDPI0MismatchLocal")&"%"
								If Len(objRS3("AcceptKDPI0MismatchImport"))>0 then TextComp = TextComp&", max KDPI for zero mismatch import: "&objRS3("AcceptKDPI0MismatchImport")&"%"
								If Len(objRS3("AcceptKDPInon0MismatchLocal"))>0 then TextComp = TextComp&", max KDPI for non-zero mismatch local: "&objRS3("AcceptKDPInon0MismatchLocal")&"%"
								If Len(objRS3("AcceptKDPInon0MismatchImport"))>0 then TextComp = TextComp&", max KDPI for non-zero mismatch import: "&objRS3("AcceptKDPInon0MismatchImport")&"%"

								note = note & "<p>The patients desires to use the following type of donor organs"&TextComp&"."
							End IF

							If objRS3("AcceptNoRiskDonor")="Pending" or objRS3("AcceptHCV")="Pending" or objRS3("AcceptHBcAb")="Pending" or objRS3("AcceptEnbloc")="Pending" or objRS3("AcceptExtendedKP")="Pending" or objRS3("AcceptCardiacDeath")="Pending" then
							TextComp=""
								If objRS3("AcceptNoRiskDonor")="Pending" then TextComp =", accept a PHS increased risk donor"
								If objRS3("AcceptHCV")="Pending" then TextComp = TextComp&", accept an HCV antibody positive donor"
								If objRS3("AcceptHBcAb")="Pending" then TextComp = TextComp&", accept an Hep B core antibody positive donor"
								If objRS3("AcceptExtendedKP")="Pending" then TextComp = TextComp&", accept a donor with KDPI>85%"
								If objRS3("AcceptCardiacDeath")="Pending" then TextComp = TextComp&", accept a donor after cardiac death"
								If objRS3("AcceptEnbloc")="Pending" then TextComp = TextComp&", accept an enbloc renal transplant"
                                If Len(objRS3("AcceptKDPI0MismatchLocal"))>0 then TextComp = TextComp&", max KDPI for zero mismatch local: "&objRS3("AcceptKDPI0MismatchLocal")&"%"
								If Len(objRS3("AcceptKDPI0MismatchImport"))>0 then TextComp = TextComp&", max KDPI for zero mismatch import: "&objRS("AcceptKDPI0MismatchImport")&"%"
								If Len(objRS3("AcceptKDPInon0MismatchLocal"))>0 then TextComp = TextComp&", max KDPI for non-zero mismatch local: "&objRS33("AcceptKDPInon0MismatchLocal")&"%"
								If Len(objRS3("AcceptKDPInon0MismatchImport"))>0 then TextComp = TextComp&", max KDPI for non-zero mismatch import: "&objRS3("AcceptKDPInon0MismatchImport")&"%"

								note = note & "<br>The patient's decision is pending for the following type of donor organs"&TextComp&"."
							End If

							If Len(objRS3("MaxHLAMismatchABDR"))>0 or Len(objRS3("MaxHLAMismatchAB"))>0 or Len(objRS3("MaxHLAMismatchADR"))>0 or Len(objRS3("MaxHLAMismatchBDR"))>0 or Len(objRS3("MaxHLAMismatchA"))>0 or Len(objRS3("MaxHLAMismatchB"))>0 or Len(objRS3("MaxHLAMismatchDR"))>0 Then
							  TextComp=""
							  If Len(objRS3("MaxHLAMismatchABDR"))>0 then TextComp =", "&objRS3("MaxHLAMismatchABDR")&" of HLA ABDR mismatches"
							  If Len(objRS3("MaxHLAMismatchAB"))>0 then TextComp = TextComp&", "&objRS3("MaxHLAMismatchAB")&" of HLA AB mismatches"
							  If Len(objRS3("MaxHLAMismatchADR"))>0 then TextComp = TextComp&", "&objRS3("MaxHLAMismatchADR")&" of HLA ADR mismatches"
							  If Len(objRS3("MaxHLAMismatchBDR"))>0 then TextComp = TextComp&", "&objRS3("MaxHLAMismatchBDR")&" of HLA BDR mismatches"
							  If Len(objRS3("MaxHLAMismatchA"))>0 then TextComp = TextComp&", "&objRS3("MaxHLAMismatchA")&" of HLA A mismatches"
							  If Len(objRS3("MaxHLAMismatchB"))>0 then TextComp = TextComp&", "&objRS3("MaxHLAMismatchB")&" of HLA B mismatches"
							  If Len(objRS3("MaxHLAMismatchDR"))>0 then TextComp = TextComp&", "&objRS3("MaxHLAMismatchDR")&" of HLA DR mismatches"
							  note = note & "<p>The patient accepts the maximum number"&TextComp&"."
							End If

							If objRS3("RemovedIfTooSick")="1" Then
							 note = note & "<p>Patient was informed that it is possible for listed patients to be removed from the list if they become too sick to be transplanted."
							End If

							If Len(objRS3("SpecConsider"))>0 Then
							    note = note & "<p>Special considerations: "&objRS3("SpecConsider")
							End If

							If objRS3("QuestionAnswered")="1" Then
							  note = note & "<p>I answered all their questions to their satisfaction but not all complications that might occur can be discussed at this time."
							Else
							  note = note & "<p>I did not answer all their questions to their satisfaction and not all complications that might occur can be discussed at this time."
							End If

					End IF


							note = note & "<p>Evaluation done by Dr. "&objRS("EvalByWho")&"."


				            note = note &"<br><br><b>Signature Line</b>"
				            note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
				            note = note &"<br><br>________________________________________________"
				            note = note &"<br>By: "&objRS("EvalByWho")&", MD"
				            note = note &"<br>Attending Surgeon<br>Box 356174<br>Seattle, WA<br><br><br>CC:"
							objRS1.Requery
							If objRS1.EOF then note = note &"<br>None"

							Do While Not objRS1.EOF

							note = note &"<br><br>"&objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
							if len(objRS1("Address1"))>0 then note = note &"<br>"&objRS1("Address1")
							if len(objRS1("Address2"))>0 then note = note &"<br>"&objRS1("Address2")
							note = note &"<br>"&objRS1("City")&", "&objRS1("State")&" "&objRS1("Zip")


							objRS1.MoveNext
							Loop

			            	note = note & "</html>"

							%>

		<%If Request.Form("btnSubmit") = "SEND" Then


		'Save Authentication data into Mind/Orca

				'Set required variables
				adCmdText = 1

				'Start building the SQL string to insert regulation of surgeon talk performed

					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Surgeon talk','"&Cstr(objRS3("TalkDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing


						If objRS("Organ")="Kidney" or objRS("Organ")="Pancreas" or objRS("Organ")="Kidney&Pancreas" then

						    'Start building the SQL string
							strInsert = "Insert into max_adm.PreTxDonorAcceptReview (ReferralID"
							strValues = "Values (" &CStr(Request.QueryString("Referral")) & " "

							strInsert = strInsert & ", ReviewDate"
							strValues = strValues &", '" & Cstr(objRS3("TalkDate"))&"' "

							strInsert = strInsert & ", ReviewBy"
							strValues = strValues &", '" & Cstr(UserRS("UserName"))&"' "

							If objRS3("AcceptEnbloc")="1" then
							strInsert = strInsert & ", AcceptEnblocK"
							strValues = strValues &", 'Yes' "
							ElseIf objRS3("AcceptEnbloc")="0" then
							strInsert = strInsert & ", AcceptEnblocK"
							strValues = strValues &", 'No' "
							End if

							If objRS3("AcceptCardiacDeath")="1" then
							strInsert = strInsert & ", AcceptDCD"
							strValues = strValues &", 'Yes' "
							ElseIf objRS3("AcceptCardiacDeath")="0" then
							strInsert = strInsert & ", AcceptDCD"
							strValues = strValues &", 'No' "
							End If

							If objRS3("AcceptHBcAb") = "1" then
							strInsert = strInsert & ", AcceptHBcAb"
							strValues = strValues &", 'Yes' "
							elseIf objRS3("AcceptHBcAb") = "0" then
							strInsert = strInsert & ", AcceptHBcAb"
							strValues = strValues &", 'No' "
							End If

							If objRS3("AcceptExtendedKP") = "1" then
							strInsert = strInsert & ", AcceptKDPI85"
							strValues = strValues &", 'Yes' "
							ElseIf objRS3("AcceptExtendedKP") = "0" then
							strInsert = strInsert & ", AcceptKDPI85"
							strValues = strValues &", 'No' "
							End If

							If objRS3("AcceptHCV")="1" then
							strInsert = strInsert & ", AcceptHCAb"
							strValues = strValues &", 'Yes' "
							elseIf objRS3("AcceptHCV")="0" then
							strInsert = strInsert & ", AcceptHCAb"
							strValues = strValues &", 'No' "
							End If

							If objRS3("AcceptNoRiskDonor")="0" then
							strInsert = strInsert & ", AcceptHighRisk"
							strValues = strValues &", 'Yes' "
							ElseIf objRS3("AcceptNoRiskDonor")="1" then
							strInsert = strInsert & ", AcceptHighRisk"
							strValues = strValues &", 'No' "
							ENd If

							strInsert = strInsert & ", ReviewComment"
							strValues = strValues &", 'from surgeon talk' "


							'Create the command object
							Set objCmd = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd.ActiveConnection = oConn
							objCmd.CommandText = strInsert &") "& strValues &")"
							objCmd.CommandType = adCmdText

							'Execute the command
							objCmd.Execute

							'Close and dereference database objects
							Set objCmd = Nothing


                        End If


				'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxSurgEval SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", EvalAuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
					strSQL = strSQL & ", EvalAuthenticatedDate = '"&Date &" "&Time&"'"
					If Len(objRS("EvalAuthenticatedDate"))>0 then
					strSQL = strSQL & ", EvalReAuthent = 1 "
					End If
					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

					    strSQL = strSQL & ", AcceptHCVDate = '"&Date&"'"
						strSQL = strSQL & ", AcceptHBcAbDate = '"&Date&"'"
						strSQL = strSQL & ", AcceptNoRiskDonorDate = '"&Date&"'"
						strSQL = strSQL & ", QuestionAnsweredDate = '"&Date&"'"
						strSQL = strSQL & ", ContactForResearchDate = '"&Date&"'"
						strSQL = strSQL & ", RemovedIfTooSickDate = '"&Date&"'"
						strSQL = strSQL & ", AcceptCardiacDeathDate = '"&Date&"'"
						strSQL = strSQL & ", TalkAuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
						strSQL = strSQL & ", TalkAuthenticatedDate = '"&Date &" "&Time&"'"
						strSQL = strSQL & ", TalkUpdates = " &Cint(Request.Form("txtTalkUpdates") + 1)
					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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


				objRS1.Requery

				            if not objRS1.EOF then
								if Len(objRS1("npi"))>0 then npi1=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
								objRS1.MoveNext
								if not objRS1.EOF then
									if Len(objRS1("npi"))>0 then npi2=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
									objRS1.MoveNext
									if not objRS1.EOF then
										if Len(objRS1("npi"))>0 then npi3=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
										objRS1.MoveNext
										if not objRS1.EOF then
											if Len(objRS1("npi"))>0 then npi4=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"

										End If
									End If
								End If
							End If

				saveNote Mid(patno,1,8),note,"TRANO^flex","Transplant Services",objRS("EvalDate"),npi1,npi2,npi3,npi4,"",""
				%>

		<%else %>
				<form target="report" action="EvalTalkNote.asp?ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>" method=post name=frmDisplay ID="Form1">
						<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO MINDSCAPE</b>
							<input type=submit name=btnSubmit value="SEND" ID="Submit2">
							</font></form>
		<%end If %>


				<%response.Write note


							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing

					'Close and dereference database objects
                    objRS.Close
					Set objRS = Nothing


					objRS3.Close
					Set objRS3 = Nothing


					UserRS.Close
					Set UserRS=Nothing
                    conn_mind.Close
					Set conn_mind = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
