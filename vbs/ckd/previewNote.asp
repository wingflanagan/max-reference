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

	<body onUnload=(radiology.close()&pathology.close())&(cardiology.close()&transcripts.close()) bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" bottommargin="0" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim adDate
					Dim objRS1
					Dim objCmd3
					Dim strSQL3
					Dim MyMail
					Dim objRS2
					Dim adLabValue
					Dim objRSMAX
					Dim adLabDate
					Dim MaxRS
					Dim PreviousValue
					Dim MindRS
					Dim MindRS1
					Dim adVarChar
					Dim objRS3
					Dim objRS4
					Dim objParm2
					Dim objCmd2
					Dim objParmbis
					Dim objRS1max
					Dim iDate
					Dim MaxOrigin
					Dim jDate
					Dim MRN
					Dim SQL
					Dim conn_amalga
					Dim maxdate
					Dim objCmd
					Dim amalgaRS
					Dim sqla
					Dim sqlm
					Dim objRSbis
					Dim objCmdbis
					Dim patno
					Dim iAdd
					Dim note
					Dim oConn
					Dim conn_tatyana
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim LinesCount
					Dim objRSIm
					Dim addBlank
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
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_amalga = Server.CreateObject("ADODB.Connection")
					conn_amalga.Open Session("conn_amalga")
					conn_amalga.CommandTimeout = 600

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
				

					Set objRS = Server.CreateObject("ADODB.Recordset")
				    objRS.Open "Select * from qCKDClinic Where (CKDID =" &Request.QueryString("VisitID")&")", oConn, 1, 3

					patno = "U" & Replace(objRS("HospitalNum"),"-","")
					

					Dim UserRS
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

			

				    'Set required variables
				    adCmdText = 1

				
					Set objCmdbis = Server.CreateObject("ADODB.command")
					Set objParmbis = Server.CreateObject("ADODB.Parameter")
					Set objRSbis = Server.CreateObject("ADODB.recordset")

					Set objCmdbis.ActiveConnection = oConn
					objCmdbis.CommandText = "qProviders"
					objCmdbis.CommandType = adCmdStoredProc

					objParmbis.Name = "ID"
					objParmbis.Type = adInteger
					objParmbis.Direction = adParamInput
					objParmbis.Value = Request.QueryString("ID")

					objCmdbis.Parameters.Append objParmbis

					Set objRSbis = objCmdbis.Execute
					
					
	If Request.Form("btnSubmit") = "SEND" Then %>
	 
	 <font color="red"><b>NOTE HAS BEEN SENT TO ORCA/MIND</b></font>
	 <br><br>
	 <%response.write request.Form("txtNote")
	 
else 			


					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From qPhysicians Where PatientID="&Request.QueryString("ID")&" and Referring=1 " , oConn, 1, 3


					
							note = "<html>"
							note = note & objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")
							note = note & "<br>Age: "&Round(objRS("PatientAge"))&", Gender: "&objRS("Gender")
							note = note & "<br>UWMC Nephrology - Outpatient Record"
							note = note & "<br>Service Date: "&objRS("VisitDate")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS("AuthenticatedBy")&" on "&objRS("AuthenticatedDate")

							If objRS("ClinicType")="Initial" then
							note = note & "<p>NEPHROLOGY INITIAL CLINIC VISIT"

							note = note &"<p>IDENTIFICATION/CHIEF COMPLAINT"
							note = note & "<br>Consult is "
							If not objRS1.EOF then
							note = note &"requested by Dr. "&objRS1("FName")&" "& objRS1("LName")
								If Len(objRS1("Address1"))>0 then
								 note = note &" of "&objRS1("Address1")&", "&objRS1("City")&" "&objRS1("state")
								Else
								note = note &" of "&objRS1("City")&" "&objRS1("state")
								End IF
							note = note &" for this " &Round(objRS("PatientAge"))&"-year-old"
							else
							note = note &" for this self-referred " &Round(objRS("PatientAge"))&"-year-old"
							End If
							if objRS("Gender")="F" then
							note = note &" female"
							 elseif objRS("Gender")="M" then
							 note = note &" male"
							End If
							note = note &" for management of chronic kidney disease "
							If Len(objRS("InitialReason"))>0  then
							note = note &"and "&objRS("InitialReason")&"."
							End If
							
							If Len(objRS("ProblemReason"))>0 or Len(objRS("Infection"))>0 then
							note = note &"<p>INTERVAL HISTORY"
							if len(objRS("Infection"))>0 then note = note &"<br>Infection since last seen:  "&objRS("Infection")
							if len(objRS("ProblemReason"))>0 then note = note &"<br>"&objRS("ProblemReason")
							End If

							
							Else

                            objRS1.Close
						    Set objRS1 = Nothing


							note = note &"<p>NEPHROLOGY CLINIC VISIT"

							note = note &"<p>IDENTIFICATION/CHIEF COMPLAINT"
							note = note &"<br>A "&Round(objRS("PatientAge"))&"-year-old"
							if objRS("Gender")="F" then
							note = note &" female"
							 elseif objRS("Gender")="M" then
							 note = note &" male"
							End If
								If len(objRS("ReturnReason"))>0 then
								note = note &" returns to clinic for follow-up for management of chronic kidney disease and "&objRS("ReturnReason")&"."
								else
								note = note &" returns to clinic for follow-up for management of chronic kidney disease."
								End If


							If Len(objRS("ProblemReason"))>0 or Len(objRS("Infection"))>0 then
							note = note &"<p>INTERVAL HISTORY"
							if len(objRS("Infection"))>0 then note = note &"<br>Infection since last seen:  "&objRS("Infection")
							if len(objRS("ProblemReason"))>0 then note = note &"<br>"&objRS("ProblemReason")
							End If
							
							

							End If

							note = note &"<p>REVIEW of SYSTEMS"
							    note = note &"<br>The patient endorses: "
							
							     If objRS("Nausea")="Yes" Then note = note &"nausea, " 
							     If objRS("Anorexia")="Yes" Then note = note &"anorexia, "
							     If objRS("Vomiting")="Yes" Then note = note &"vomiting, "
							    If objRS("WeightChange")="Yes" Then note = note &"weight change, "
							     If objRS("Itching")="Yes" Then note = note &"itching, " 
							    If objRS("Fatigue")="Yes" Then note = note &"fatigue, " 
							    If objRS("ShortBreath")="Yes" Then note = note &"breath shortness, " 
							     If objRS("ChestPain")="Yes" Then note = note &"chest pain with exertion, "
							    If objRS("Lightheadedness")="Yes" Then note = note &"lightheadedness, "
							   If objRS("Fevers")="Yes" Then note = note &"recent fevers, " 
							     If objRS("Sweating")="Yes" Then note = note &"chills or sweat, " 
							    If objRS("Diarrhea")="Yes" Then note = note &"diarrhea, "
							     If objRS("NSAID")="Yes" Then note = note &"NSAID use"

								if Len(objRS("Statement"))>0 then note = note &"<br>the patient endorses also "&objRS("Statement")&"."
							
							    note = note &"<br>The patient denies: "
							
							     If objRS("deniesNausea")="Yes" Then note = note &"nausea, " 
							     If objRS("deniesAnorexia")="Yes" Then note = note &"anorexia, "
							     If objRS("deniesVomiting")="Yes" Then note = note &"vomiting, "
							    If objRS("deniesWeightChange")="Yes" Then note = note &"weight change, "
							     If objRS("deniesItching")="Yes" Then note = note &"itching, " 
							    If objRS("deniesFatigue")="Yes" Then note = note &"fatigue, " 
							    If objRS("deniesShortBreath")="Yes" Then note = note &"breath shortness, " 
							     If objRS("deniesChestPain")="Yes" Then note = note &"chest pain with exertion, "
							    If objRS("deniesLightheadedness")="Yes" Then note = note &"lightheadedness, "
							   If objRS("deniesFevers")="Yes" Then note = note &"recent fevers, " 
							     If objRS("deniesSweating")="Yes" Then note = note &"chills or sweat, " 
							    If objRS("deniesDiarrhea")="Yes" Then note = note &"diarrhea, "
							     If objRS("deniesNSAID")="Yes" Then note = note &"NSAID use"

								if Len(objRS("Statement"))>0 then note = note &"<br>the patient denies also "&objRS("deniesStatement")&"."
							
								
								If objRS("ReviewNegative")="Yes" then note = note &"<br>Other than above, remaining review of systems is negative."
								

							note = note &"<p>PROBLEM LIST" 
							note = note &"<br>1. CKD: "
							if len(objRS("CKDStage"))>0 then note = note &"stage "&objRS("CKDStage")
							if len(objRS("CKDCause"))>0 then note = note &", cause "&objRS("CKDCause")
							if len(objRS("CKDBiopsy"))>0 then note = note &", biopsy "&objRS("CKDBiopsy")
						    
							Set objRS3 = Server.CreateObject("ADODB.Recordset")
			        	    objRS3.Open "Select * from CKDPbList Where (CKDID =" &objRS("CKDID")&") order by OrderNum", oConn, 1, 3
						    Do While not objRS3.EOF  
						    note = note &"<br>"&objRS3("OrderNum")&". "&objRS3("Problem")
						    objRS3.MoveNext
						    Loop

						    objRS3.Close
						    Set objRS3 = Nothing

							note = note &"<p>CURRENT MEDICATIONS"
								Set objRS3= Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("VisitDate")&"') and StartDate<='"&objRS("VisitDate")&"' order by StartDate" , oConn, 1, 3
								If objRS3.EOF then
									note = note &"<br>None "
								Else
								Do While Not objRS3.EOF
									note = note &"<br> "&objRS3("Medication")&" "&objRS3("Dose")&" "&objRS3("Comment")
								objRS3.MoveNext
								Loop

								End If

								objRS3.Close
								Set objRS3 = Nothing

							note = note &"<p>IMMUNIZATION"
								Set objRS3= Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select * From IDClinical Where PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3
								If not objRS3.EOF then
								
								If Len(objRS3("TBDx"))>0 then note = note &"<br>Prior TB Diagnosis: "&objRS3("TBDx") 
					            If Len(objRS3("TBExpose"))>0 then note = note &"<br>TB Exposure: "&objRS3("TBExpose")
					            If Len(objRS3("PPDSkin"))>0 then note = note &"<br>PPD Skin test done: "&objRS3("PPDSkin")
					            if Len(objRS3("PPDSkinDate"))>0 then note = note &". Done on "&objRS3("PPDSkinDate")&", result: "&objRS3("PPDSkinResult")&" "&objRS3("PPDSkinDetail")
					            if Len(objRS3("HxInfections"))>0 then note = note &"<br>History of unusual or severe recurrent or chronic infections: "&objRS3("HxInfections")
					            if Len(objRS3("Granulomatous"))>0 then note = note &"<br>Radiology evidence of prior granulomatous disease: "&objRS3("Granulomatous")
					            if Len(objRS3("ToInfectLocation"))>0 then note = note &"<br>Birth/residence or travel to Africa, Middle East, South or Central America: "&objRS3("ToInfectLocation")
					            If len(objRS3("OtherID"))>0 then note = note &"<br>"&objRS3("OtherID")	
					            note = note &"<br>"
								If Len(objRS3("HIVScreening"))>0 then note = note &" HIV1&2 EIA: "&objRS3("HIVScreening")&";"	
								If Len(objRS3("HIVWBlot"))>0 then note = note &" HIV Western Blot: "&objRS3("HIVWBlot")&";"	
								If Len(objRS3("CMVAb"))>0 then note = note &" CMVAb: "&objRS3("CMVAb")&";"	
								If Len(objRS3("CMVIgG"))>0 then note = note &" CMVIgG: "&objRS3("CMVIgG")&";"	
								If Len(objRS3("CMVIgM"))>0 then note = note &" CMVIgM: "&objRS3("CMVIgM")&";"	
								If Len(objRS3("HAV"))>0 then note = note &" HAV: "&objRS3("HAV")&";"	
								If Len(objRS3("HBcAb"))>0 then note = note &" HBVcAb: "&objRS3("HBcAb")&";"	
								If Len(objRS3("HBsAg"))>0 then note = note &" HBVsAg: "&objRS3("HBsAg")&";"	
								If Len(objRS3("HBsAb"))>0 then note = note &" HBVsAb: "&objRS3("HBsAb")&";"	
								If Len(objRS3("HBeAg"))>0 then note = note &" HBVeAg: "&objRS3("HBeAg")&";"	
								If Len(objRS3("HCAb"))>0 then note = note &" HCVAb: "&objRS3("HCAb")&";"	
								If Len(objRS3("HCVRNA"))>0 then note = note &" HCVRNA: "&objRS3("HCVRNA")&";"	
								If Len(objRS3("EBVIgG"))>0 then note = note &" EBVIgG: "&objRS3("EBVIgG")&";"	
								If Len(objRS3("EBVIgM"))>0 then note = note &" EBVIgM: "&objRS3("EBVIgM")&";"	
								If Len(objRS3("EBVNA"))>0 then note = note &" EBVNA: "&objRS3("EBVNA")&";"	
								If Len(objRS3("HSV1"))>0 then note = note &" HSV1: "&objRS3("HSV1")&";"	
								If Len(objRS3("HSV2"))>0 then note = note &" HSV2: "&objRS3("HSV2")&";"	
								If Len(objRS3("RPR"))>0 then note = note &" RPR: "&objRS3("RPR")&";"	
								If Len(objRS3("SyphEIA"))>0 then note = note &" Syphilis Antibody EIA: "&objRS3("SyphEIA")&";"	
								If Len(objRS3("VDRL"))>0 then note = note &" Syphilis VDRL: "&objRS3("VDRL")&";"	
								If Len(objRS3("VZV"))>0 then note = note &" Varicella: "&objRS3("VZV")&";"	
								If Len(objRS3("Mumps"))>0 then note = note &" MMR: "&objRS3("Mumps")&";"	
								If Len(objRS3("Rubeola"))>0 then note = note &" Measles(Rubeola): "&objRS3("Rubeola")&";"	
								If Len(objRS3("Rubella"))>0 then note = note &" Rubella(German Measles): "&objRS3("Rubella")&";"	
								If Len(objRS3("Toxoplasma"))>0 then note = note &" Toxoplasma: "&objRS3("Toxoplasma")&";"	
								If Len(objRS3("HTLV"))>0 then note = note &" HTLV: "&objRS3("HTLV")&";"	
								If Len(objRS3("StrongylAb"))>0 then note = note &" Strongyloides: "&objRS3("StrongylAb")&";"	
								If objRS3("VaccHepA")="Yes" then note = note &"<br>Vaccine for HepA done "&objRS3("VaccHepADose1")&" "&objRS3("VaccHepADose2")
								If objRS3("VaccHepB")="Yes" then note = note &"<br>Vaccine for HepB done "&objRS3("VaccHepBDose1")&" "&objRS3("VaccHepBDose2")&" "&objRS3("VaccHepBDose3")
								If objRS3("VaccHPapillom")="Yes" then note = note &"<br>Vaccine for Human Papillomavirus done "&objRS3("VaccHPapillomDose1")&" "&objRS3("VaccHPapillomDose2")&" "&objRS3("VaccHPapillomDose3")
								If objRS3("VaccFlu")="Yes" then note = note &"<br>Vaccine for Influenza done "&objRS3("VaccFluDose1")
								If objRS3("VaccMumps")="Yes" then note = note &"<br>Vaccine for Mumps done "&objRS3("VaccMumpsDose1")&" "&objRS3("VaccMumpsDose2")&" "&objRS3("VaccMumpsDose3")
								If objRS3("VaccMeasles")="Yes" then note = note &"<br>Vaccine for Measles done "&objRS3("VaccMeaslesDose1")&" "&objRS3("VaccMeaslesDose2")&" "&objRS3("VaccMeaslesDose3")
								If objRS3("VaccRubella")="Yes" then note = note &"<br>Vaccine for Rubella done "&objRS3("VaccRubellaDose1")&" "&objRS3("VaccRubellaDose2")&" "&objRS3("VaccRubellaDose3")
								If objRS3("VaccMeningo")="Yes" then note = note &"<br>Vaccine for Meningococcus done "&objRS3("VaccMeningoDose1")&" "&objRS3("VaccMeningoDose2")&" "&objRS3("VaccMeningoDose3")
								If objRS3("VaccPneumovax")="Yes" then note = note &"<br>Vaccine for Pneumovax done "&objRS3("VaccPneumovaxDose1")&" "&objRS3("VaccPneumovaxDose2")
								If objRS3("VaccTetDiph")="Yes" then note = note &"<br>Vaccine for Tetanus/Diphtheria done "&objRS3("VaccTetDiphDose1")&" "&objRS3("VaccTetDiphDose2")&" "&objRS3("VaccTetDiphDose3")
								If objRS3("VaccPertussis")="Yes" then note = note &"<br>Vaccine for Pertussis done "&objRS3("VaccPertussisDose1")&" "&objRS3("VaccPertussisDose2")&" "&objRS3("VaccPertussisDose3")
								If objRS3("VaccVaricella")="Yes" then note = note &"<br>Vaccine for Varicella done "&objRS3("VaccVaricellaDose1")&" "&objRS3("VaccVaricellaDose2")
								If objRS3("VaccZoster")="Yes" then note = note &"<br>Vaccine for Zoster done "&objRS3("VaccZosterDose1")
								If objRS3("VaccOther")="Yes" then note = note &"<br>Vaccine for "&objRS3("VaccOther")&" done "&objRS3("VaccOtherDose1")&" "&objRS3("VaccOtherDose2")&" "&objRS3("VaccOtherDose3")
								
								End If

								objRS3.Close
								Set objRS3 = Nothing				

							note = note &"<p>PHYSICAL EXAM"
							note = note &"<br>Vital signs: "
							If len(objRS("BPLArm1"))>0 then note = note &"BP left arm "&objRS("BPLArm1")
							If len(objRS("BPLArm2"))>0 then note = note &", "&objRS("BPLArm2")
							If len(objRS("BPLArm3"))>0 then note = note &" and "&objRS("BPLArm3")&". "
							If len(objRS("BPRArm1"))>0 then note = note &"BP Right arm "&objRS("BPRArm1")
							If len(objRS("BPRArm2"))>0 then note = note &", "&objRS("BPRArm2")
							If len(objRS("BPRArm3"))>0 then note = note &" and "&objRS("BPRArm3")&". "
							If len(objRS("WeightLbs"))>0 or len(objRS("Weightkg"))>0 then note = note &"Weight "
							If len(objRS("WeightLbs"))>0 then note = note &""&objRS("WeightLbs")&" lb. "
							If len(objRS("Weightkg"))>0 then note = note &""&objRS("WeightKg")&" kg. "
							If len(objRS("HeightIn"))>0 then note = note &"Height "&objRS("HeightIn")&" inches. "
							If Len(objRS("WeightLbs"))>0 and Len(objRS("HeightIn"))>0 then note = note &"BMI "&Round(CDbl( objRS("WeightLbs") / (objRS("HeightIn") * objRS("HeightIn") ) * 703),2)&". "
							If len(objRS("Temperature"))>0 then note = note &"<br>Temperature is "&objRS("Temperature")&"degres Celcius. "
							If len(objRS("PulseL"))>0 or len(objRS("PulseR"))>0 then note = note &"<br>Pulse:L "&objRS("PulseL")&" /R "&objRS("PulseR")
							
							
							note = note &"<br>General: "&objRS("Appearance")&" "
							If objRS("NoDistress")="Yes" then note = note &", no apparent distress"
														
							note = note &"<br>HEENT: "
							If objRS("normocephalic")="Yes" then note = note &"normocephalic, "
							If objRS("atraumatic")="Yes" then note = note &"atraumatic, "
							If objRS("CardiacRub")="Yes" then note = note &"rub, "
							If len(objRS("Sclera"))>0 or len(objRS("ScleraDetail"))>0 then note = note &"Sclera "&objRS("Sclera")
							If len(objRS("ScleraDetail"))>0 then note = note &", "&objRS("ScleraDetail")&". " Else if len(objRS("Sclera"))>0 then note = note &". "
							If len(objRS("Oropharynx"))>0 or len(objRS("OropharynxDetail"))>0 then note = note &"Oropharynx "&objRS("Oropharynx")
							If len(objRS("OropharynxDetail"))>0 then note = note &", "&objRS("OropharynxDetail")&". " Else if len(objRS("Oropharynx"))>0 then note = note &". "
							If len(objRS("Dentition"))>0 or len(objRS("DentitionDetail"))>0 then note = note &"Dentition "&objRS("Dentition")
							If len(objRS("DentitionDetail"))>0 then note = note &", "&objRS("DentitionDetail")&". " Else if len(objRS("Dentition"))>0 then note = note &". "
							
							note = note &"<br>Lungs: "
							If len(objRS("LungsSound"))>0 then note = note &objRS("LungsSound")
							If objRS("LungsRales")="Yes" then note = note &" rales, "
							If objRS("LungsCrackles")="Yes" then note = note &" crackles, "
							If len(objRS("LungsDetail"))>0 then note = note &", "&objRS("LungsDetail")&". "
							
							note = note &"<br>Cardiovascular: "
							If len(objRS("CardiacS1"))>0 then note = note &"S1 "&objRS("CardiacS1")&", "
							If len(objRS("CardiacS2"))>0 then note = note &"S2 "&objRS("CardiacS1")&", "
							If objRS("CardiacRub")="Yes" then note = note &"rub, "
							If objRS("CardiacGallop")="Yes" then note = note &"gallop, "
							If objRS("CardiacMurmur")="Yes" then note = note &"murmur, "
							If len(objRS("CardiacDetail"))>0 then note = note &objRS("CardiacDetail")&". "
							
							note = note &"<br>Abdomen: "
							If len(objRS("Abdomen"))>0 then note = note &objRS("Abdomen")
							If len(objRS("Abdomendetail"))>0 then note = note &", "&objRS("Abdomendetail")&". " Else If len(objRS("Abdomen"))>0 then note = note &". "
							If len(objRS("Bowel"))>0 then note = note &"Bowel sounds "&objRS("Bowel")
							If len(objRS("Boweldetail"))>0 then note = note &", "&objRS("Boweldetail")&". " Else If len(objRS("Bowel"))>0 then note = note &". "
							If len(objRS("Aorta"))>0 then note = note &"Aorta "&objRS("Aorta")
							If len(objRS("Aortadetail"))>0 then note = note &", "&objRS("Aortadetail")&". " Else If len(objRS("Aorta"))>0 then  note = note &". "
							If len(objRS("Hernia"))>0 then note = note &"Hernia "&objRS("Hernia")
							If len(objRS("HerniaDetail"))>0 then note = note &", "&objRS("Herniadetail")&". " Else If len(objRS("Hernia"))>0 then  note = note &". "
							
							note = note &"<br>Extremities: "
							If len(objRS("Extremity"))>0 then note = note &objRS("Extremity")
							If objRS("FootUlcers")="Yes" then note = note &" foot ulcers"
							If len(objRS("Extremitydetail"))>0 then note = note &", "&objRS("Extremitydetail")&". " Else If len(objRS("Extremity"))>0 then  note = note &". "
							
							note = note &"<br>Dialysis: "
							If len(objRS("DialysisAccess"))>0 then note = note &"dialysis access: "&objRS("DialysisAccess")
							If len(objRS("DialysisDescript"))>0 then note = note &" with "&objRS("DialysisDescript")
							If len(objRS("DialysisCatheter"))>0 then note = note &" PD catheter "&objRS("DialysisCatheter")
							
							note = note &"<br>Neuro: "
							If len(objRS("Neuro"))>0 then note = note &"Cranial nerves "&objRS("Neuro")
							If objRS("NeuroAlert3X")="Yes" then note = note &", alert and oriented x3"
							If objRS("NormalSpeech")="Yes" then note = note &", normal speech"
							If len(objRS("NeuroDetail"))>0 then note = note &", "&objRS("NeuroDetail")&". " Else If len(objRS("Neuro"))>0 then  note = note &". "
							
							note = note &"<br>Skin: "
							If objRS("SkinNoRash")="Yes" then note = note &", no rashes"
							If objRS("SkinExcor")="Yes" then note = note &", excoriation"
							If objRS("SkinUlcer")="Yes" then note = note &", ulcers"
							If objRS("SkinNodule")="Yes" then note = note &", nodules"
							If len(objRS("NeuroDetail"))>0 then note = note &", "&objRS("NeuroDetail")&". "
							
							note = note &"<br>Pulses: "
							If len(objRS("PulsePopL"))>0 or len(objRS("PulsePopR"))>0  then note = note &"Pulses Popliteal: "
							If len(objRS("PulsePopL"))>0 then note = note &"L "&objRS("PulsePopL")&". "
							If len(objRS("PulsePopR"))>0 then note = note &"R "&objRS("PulsePopR")&". "
							If len(objRS("PulseDorsalL"))>0 or len(objRS("PulseDorsalR"))>0  then note = note &"Pulses Dorsalis Pedis: "
							If len(objRS("PulseDorsalL"))>0 then note = note &"L "&objRS("PulseDorsalL")&". "
							If len(objRS("PulseDorsalR"))>0 then note = note &"R "&objRS("PulseDorsalR")&". "
                            
							If len(objRS("ExamOther"))>0 then note = note &"<br>Other: "&objRS("ExamOther")&". "

							

							note = note &"<p>ASSESSMENT AND PLAN"

				            note = note &"<br>a. Chronic Kidney Disease: "
				          
				
	'to determine the greater lab date within the amalga table and the LabValue table
		maxdate= date()+1

		Set objRS1 = Server.CreateObject("ADODB.Recordset")
		adVarChar = 200
					adInteger = 3
					adDate = 7

					'Our PatientID field
       					 objRS1.Fields.Append "PatientID", adInteger, 20

					'Our LabValue or result field
        				objRS1.Fields.Append "LabValue", adVarChar, 2000

					'Our LabNum field
        				objRS1.Fields.Append "LabNum", adInteger, 15

					'Our LabDate field
        				objRS1.Fields.Append "LabDate", adDate, 50

					'Our EntryBy field
        				objRS1.Fields.Append "EntryBy", adVarChar, 50


					'Open the recordset
					objRS1.Open

		For iAdd=1 to 10

		maxOrigin= "None"
		MRN = "U" & Replace(objRS("HospitalNum"),"-","")

		sql = "SELECT max(lr.ObservationDtTm) as maxcollectdate " & _
		"FROM azAEID.dbo.AEID203 e3," & _
        "azAEID.dbo.AEID201 e1," & _
        "azLab.dbo.OBR601 lr," & _
        "azLab.dbo.OBX601 lx," & _
        "uwCSI.dbo.max_labs m " & _
        "WHERE e3.SOIDexternal = '" & MRN & "' " & _
        "AND e3.OID = e1.OID " & _
        "AND e1.EID = lr.EID " & _
		"AND lr.ObservationDtTm < '" & maxdate & "' " & _
        "AND lr.EID = lx.EID " & _
        "AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        "AND lr.UniversalServiceId = lx.UniversalServiceId " & _
		"AND lx.ObservationId in ('CRE','GFRA','GFRB', 'MALRA', 'PCRAT') " 
		Set amalgaRS = conn_amalga.Execute(sql)

		set objRS4 = Server.CreateObject("ADODB.Recordset")
		objRS4.Open "Select max(LabDate) as maxlabdate From LabValues Where LabNum in (7, 48, 176,108, 147) and LabDate < '"&maxdate&"' and PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3
		If not ISNULL(objRS4("maxlabdate")) and not ISNULL(amalgaRS("maxcollectdate") ) then
			If amalgaRS("maxcollectdate") > objRS4("maxlabdate") then
			maxdate = amalgaRS("maxcollectdate")
			maxOrigin = "amalga"
			Else
			maxdate = objRS4("maxlabdate")
			maxOrigin = "LabValue"
			End IF
		elseif not ISNULL(objRS4("maxlabdate")) then
		maxdate = objRS4("maxlabdate")
		maxOrigin = "LabValue"
		Elseif not ISNULL(amalgaRS("maxcollectdate") ) then
		maxdate =amalgaRS("maxcollectdate")
		maxOrigin = "amalga"
		End If
		objRS4.close
		Set objRS4 = Nothing
		amalgaRS.close
		Set amalgaRS = Nothing

		If Len(Request("txtStartDate")) = 0 Then
		  sqla = "AND lr.ObservationDtTm = '" & maxdate & "' "
		  sqlm = "AND LabDate = '" & maxdate & "' "
		Else
		  sqla = "AND lr.ObservationDtTm between '" & Request("txtStartDate") & "' and '" & Request("txtEndDate") & "' "
		  sqlm = "AND LabDate between '" & Request("txtStartDate") & "' and '" & Request("txtEndDate") & "' "
		End If

		if maxOrigin = "None" then

		Elseif maxOrigin = "LabValue" then
				set objRSMAX = Server.CreateObject("ADODB.Recordset")
				objRSMAX.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" "&sqlm&"and LabNum in (7, 48, 176,108, 147) order by LabDate Asc, LabNum Asc" , oConn, 1, 3
					'Loop through the recordset objRSMAX adding each record to the objRS1
					Do While Not objRSMAX.EOF
					'Create a new row in our recordset
     					  	 objRS1.AddNew
     					  	objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      		 objRS1("LabValue") = objRSMAX("LabValue")
						If objRSMAX("LabNum")=1 then
						objRS1("LabNum") = 2
						ElseIf objRSMAX("LabNum")=2 then
						objRS1("LabNum") = 1
						Else
						objRS1("LabNum") = objRSMAX("LabNum")
						End If

						objRS1("LabDate") = objRSMAX("LabDate")
						If Len(objRSMAX("EntryBy"))>0 then
							objRS1("EntryBy") = objRSMAX("EntryBy")
						End IF
        					objRS1.Update

					objRSMAX.MoveNext
					Loop

					objRSMAX.Close
					Set objRSMAX = Nothing

		Elseif maxOrigin = "amalga" then
					sql = "SELECT code=lx.ObservationId,result=lx.ObservationValue,collect_dttm=lr.ObservationDtTm " & _
					"FROM azAEID.dbo.AEID203 e3," & _
        			"azAEID.dbo.AEID201 e1," & _
        			"azLab.dbo.OBR601 lr," & _
        			"azLab.dbo.OBX601 lx," & _
        			"uwCSI.dbo.max_labs m " & _
        			"WHERE e3.SOIDexternal = '" & MRN & "' " & _
        			"AND e3.OID = e1.OID " & _
        			"AND e1.EID = lr.EID " & sqla & _
        			"AND lr.EID = lx.EID " & _
        			"AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        			"AND lr.UniversalServiceId = lx.UniversalServiceId " & _
					"AND lx.ObservationId in ('CRE','GFRA','GFRB', 'MALRA', 'PCRAT') " 
					Set amalgaRS = conn_amalga.Execute(sql)
					'Loop through the recordset amalgaRS adding each record to the objRS1
					Do While Not amalgaRS.EOF
					  If Len(amalgaRS("result")) >0 Then
						
						IF amalgaRS("code")="CRE" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 7
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="MALRA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 108
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="GFRA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 48
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="GFRB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 176
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="PCRAT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 147
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						
						
						
					  End If
					  amalgaRS.MoveNext
					Loop
					amalgaRS.Close
					Set amalgaRS = Nothing
	End IF

	Next
	
	
	
	If not objRS1.EOF  then
		objRS1.Sort = "LabDate Desc, LabNum Asc"

				objRS1.MoveFirst
				jDate = 0
				iDate = objRS1("LabDate")
				note = note &"<Table border=1 cellpadding=0 cellspacing=0 width=100>"
						note = note &"<tr>"
							note = note &"<td bgcolor=#dbdbdb><font size=-2>Date</font></td>"
							Do While not objRS1.EOF

								If not iDate = jDate then
								note = note &"<td align=center><font size=-2>"&objRS1("LabDate")&"</font></td>"
								End If
								iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop
						note = note &"</tr>"
						
					note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Cr</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 7
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<7 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End If
									if objRS1("LabNum")=7 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>7 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if
								Else

									if objRS1("LabNum")=7 and previousValue<>7 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>7 and previousValue<7 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop

						note = note &"</tr>"	
						note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>eGFR (European American)</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 48
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<48 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End If
									if objRS1("LabNum")=48 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>48 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if
								Else

									if objRS1("LabNum")=48 and previousValue<>48 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>48 and previousValue<48 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop

						note = note &"</tr>"	
						note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>eGFR (African American)</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 176
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<176 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End If
									if objRS1("LabNum")=176 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>176 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if
								Else

									if objRS1("LabNum")=176 and previousValue<>176 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>176 and previousValue<176 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop

						note = note &"</tr>"	
						note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Alb/Cr</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 108
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<108 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End If
									if objRS1("LabNum")=108 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>108 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if
								Else

									if objRS1("LabNum")=108 and previousValue<>108 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>108 and previousValue<108 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop

						note = note &"</tr>"
						note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Protein/Cr</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 147
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<147 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End If
									if objRS1("LabNum")=147 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>147 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if
								Else

									if objRS1("LabNum")=147 and previousValue<>147 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>147 and previousValue<147 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop

						note = note &"</tr>"	

						note = note &"</table>"
						
				objRS1.MoveFirst				
			End If
				
				 objRS1.Close
					Set objRS1 = Nothing
					
			
                        note = note &"The patient's renal function is "&objRS("RenalFunction")&"."
                        
                        Set objRS4= Server.CreateObject("ADODB.Recordset")
					    objRS4.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category in ('ACEI','Angiotensin II-Receptor Blocker','Diuretic','Renin Inhibitor','Calcium Channel Blocker') and (StopDate is Null or StopDate>='"&objRS("VisitDate")&"') and StartDate<='"&objRS("VisitDate")&"' order by StartDate" , oConn, 1, 3
								if not objRS4.EOF then note = note &"<br>The patient's antiproteinuric therapy consists of the following medications:"
								Do While Not objRS4.EOF
									note = note &"<br> "&objRS4("Category")&": "&objRS4("Medication")&" "&objRS4("Dose")&" "&objRS4("Comment")
								objRS4.MoveNext
								Loop


								objRS4.Close
								Set objRS4 = Nothing 
								
								
								
						note = note &"<br><br>b. Hypertension: "
							note = note &"<br>The patient's blood pressure is "&objRS("BPGoal")
							
							Set objRS4= Server.CreateObject("ADODB.Recordset")
					        objRS4.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category not in ('IRON','ESA','PO4 Binders','Central Alpha Agonist','Diuretic','Alpha Blocker','Beta Blocker','Alpha and Beta Blocker','Direct Vasodilator','Calcimimetic','Calcium Channel Blocker') and (StopDate is Null or StopDate>='"&objRS("VisitDate")&"') and StartDate<='"&objRS("VisitDate")&"' order by StartDate" , oConn, 1, 3
								if not objRS4.EOF then note = note &" on the current regimen of"
							
								Do While Not objRS4.EOF 
									note = note &" "&objRS4("Medication")&" "&objRS4("Dose")&"; "
								objRS4.MoveNext
								Loop


								objRS4.Close
								Set objRS4 = Nothing
								
							If len(objRS("BPPlan"))>0 then 	note = note &"<br>The hypertension management plan is :"&objRS("BPPlan")
						
						note = note &"<br><br>c. Anemia: "	
						
						
						'to determine the greater lab date within the amalga table and the LabValue table
		maxdate= date()+1

		Set objRS1 = Server.CreateObject("ADODB.Recordset")
		adVarChar = 200
					adInteger = 3
					adDate = 7

					'Our PatientID field
       					 objRS1.Fields.Append "PatientID", adInteger, 20

					'Our LabValue or result field
        				objRS1.Fields.Append "LabValue", adVarChar, 2000

					'Our LabNum field
        				objRS1.Fields.Append "LabNum", adInteger, 15

					'Our LabDate field
        				objRS1.Fields.Append "LabDate", adDate, 50

					'Our EntryBy field
        				objRS1.Fields.Append "EntryBy", adVarChar, 50


					'Open the recordset
					objRS1.Open

		For iAdd=1 to 10

		maxOrigin= "None"
		

		sql = "SELECT max(lr.ObservationDtTm) as maxcollectdate " & _
		"FROM azAEID.dbo.AEID203 e3," & _
        "azAEID.dbo.AEID201 e1," & _
        "azLab.dbo.OBR601 lr," & _
        "azLab.dbo.OBX601 lx," & _
        "uwCSI.dbo.max_labs m " & _
        "WHERE e3.SOIDexternal = '" & MRN & "' " & _
        "AND e3.OID = e1.OID " & _
        "AND e1.EID = lr.EID " & _
		"AND lr.ObservationDtTm < '" & maxdate & "' " & _
        "AND lr.EID = lx.EID " & _
        "AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        "AND lr.UniversalServiceId = lx.UniversalServiceId " & _
		"AND lx.ObservationId in ('HB','HCT','FER', 'FE', 'TRSATD', 'TRNSAT','VITB12','FOLAT') " 
		Set amalgaRS = conn_amalga.Execute(sql)

		set objRS4 = Server.CreateObject("ADODB.Recordset")
		objRS4.Open "Select max(LabDate) as maxlabdate From LabValues Where LabNum in (94, 16, 54, 50, 53, 177, 178) and LabDate < '"&maxdate&"' and PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3
		If not ISNULL(objRS4("maxlabdate")) and not ISNULL(amalgaRS("maxcollectdate") ) then
			If amalgaRS("maxcollectdate") > objRS4("maxlabdate") then
			maxdate = amalgaRS("maxcollectdate")
			maxOrigin = "amalga"
			Else
			maxdate = objRS4("maxlabdate")
			maxOrigin = "LabValue"
			End IF
		elseif not ISNULL(objRS4("maxlabdate")) then
		maxdate = objRS4("maxlabdate")
		maxOrigin = "LabValue"
		Elseif not ISNULL(amalgaRS("maxcollectdate") ) then
		maxdate =amalgaRS("maxcollectdate")
		maxOrigin = "amalga"
		End If
		objRS4.close
		Set objRS4 = Nothing
		amalgaRS.close
		Set amalgaRS = Nothing

		If Len(Request("txtStartDate")) = 0 Then
		  sqla = "AND lr.ObservationDtTm = '" & maxdate & "' "
		  sqlm = "AND LabDate = '" & maxdate & "' "
		Else
		  sqla = "AND lr.ObservationDtTm between '" & Request("txtStartDate") & "' and '" & Request("txtEndDate") & "' "
		  sqlm = "AND LabDate between '" & Request("txtStartDate") & "' and '" & Request("txtEndDate") & "' "
		End If

		if maxOrigin = "None" then

		Elseif maxOrigin = "LabValue" then
				set objRSMAX = Server.CreateObject("ADODB.Recordset")
				objRSMAX.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" "&sqlm&"and LabNum in (94, 16, 54, 50, 53, 177, 178) order by LabDate Asc, LabNum Asc" , oConn, 1, 3
					'Loop through the recordset objRSMAX adding each record to the objRS1
					Do While Not objRSMAX.EOF
					'Create a new row in our recordset
     					  	 objRS1.AddNew
     					  	objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      		 objRS1("LabValue") = objRSMAX("LabValue")
						If objRSMAX("LabNum")=1 then
						objRS1("LabNum") = 2
						ElseIf objRSMAX("LabNum")=2 then
						objRS1("LabNum") = 1
						Else
						objRS1("LabNum") = objRSMAX("LabNum")
						End If

						objRS1("LabDate") = objRSMAX("LabDate")
						If Len(objRSMAX("EntryBy"))>0 then
							objRS1("EntryBy") = objRSMAX("EntryBy")
						End IF
        					objRS1.Update

					objRSMAX.MoveNext
					Loop

					objRSMAX.Close
					Set objRSMAX = Nothing

		Elseif maxOrigin = "amalga" then
					sql = "SELECT code=lx.ObservationId,result=lx.ObservationValue,collect_dttm=lr.ObservationDtTm " & _
					"FROM azAEID.dbo.AEID203 e3," & _
        			"azAEID.dbo.AEID201 e1," & _
        			"azLab.dbo.OBR601 lr," & _
        			"azLab.dbo.OBX601 lx," & _
        			"uwCSI.dbo.max_labs m " & _
        			"WHERE e3.SOIDexternal = '" & MRN & "' " & _
        			"AND e3.OID = e1.OID " & _
        			"AND e1.EID = lr.EID " & sqla & _
        			"AND lr.EID = lx.EID " & _
        			"AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        			"AND lr.UniversalServiceId = lx.UniversalServiceId " & _
					"AND lx.ObservationId in ('HB','HCT','FER', 'FE', 'TRSATD', 'TRNSAT','VITB12','FOLAT') "
					Set amalgaRS = conn_amalga.Execute(sql)
					'Loop through the recordset amalgaRS adding each record to the objRS1
					Do While Not amalgaRS.EOF
					  If Len(amalgaRS("result")) >0 Then
									
						IF amalgaRS("code")="HB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 94
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="HCT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 16
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="FER" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 54
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="TRSATD" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 53
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="TRNSAT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 53
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="FE" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 50
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="VITB12" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 177
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="FOLAT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 178
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						
					  End If
					  amalgaRS.MoveNext
					Loop
					amalgaRS.Close
					Set amalgaRS = Nothing
	End IF

	Next
	
	If not objRS1.EOF  then
		objRS1.Sort = "LabDate Desc, LabNum Asc"
		
		
		objRS1.MoveFirst
				jDate = 0
				iDate = objRS1("LabDate")
				note = note &"<Table border=1 cellpadding=0 cellspacing=0 width=100>"
						note = note &"<tr>"
							note = note &"<td bgcolor=#dbdbdb><font size=-2>Date</font></td>"
							Do While not objRS1.EOF

								If not iDate = jDate then
								note = note &"<td align=center><font size=-2>"&objRS1("LabDate")&"</font></td>"
								End If
								iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop
						note = note &"</tr>"
						
					note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Hgb</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 94
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<94 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End If
									if objRS1("LabNum")=94 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>94 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if
								Else

									if objRS1("LabNum")=94 and previousValue<>94 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>94 and previousValue<94 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop

						note = note &"</tr>"	
						
						note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Hct</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 16
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<16 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End If
									if objRS1("LabNum")=16 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>16 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if
								Else

									if objRS1("LabNum")=16 and previousValue<>16 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>16 and previousValue<16 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop

						note = note &"</tr>"	
						
						note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Ferritin</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 54
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<54 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End If
									if objRS1("LabNum")=54 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>54 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if
								Else

									if objRS1("LabNum")=54 and previousValue<>54 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>54 and previousValue<54 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop

						note = note &"</tr>"
						note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Iron</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 50
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<50 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End If
									if objRS1("LabNum")=50 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>50 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if
								Else

									if objRS1("LabNum")=50 and previousValue<>50 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>50 and previousValue<50 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop

						note = note &"</tr>"
						
						note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Transferrin %Sat</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 53
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<53 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End If
									if objRS1("LabNum")=53 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>53 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if
								Else

									if objRS1("LabNum")=53 and previousValue<>53 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>53 and previousValue<53 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop

						note = note &"</tr>"	
						
						note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Vit B12</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 177
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<177 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End If
									if objRS1("LabNum")=177 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>177 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if
								Else

									if objRS1("LabNum")=177 and previousValue<>177 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>177 and previousValue<177 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop

						note = note &"</tr>"
						
						note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Folic Acid</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 178
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<178 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End If
									if objRS1("LabNum")=178 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>178 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if
								Else

									if objRS1("LabNum")=178 and previousValue<>178 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>178 and previousValue<178 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop

						note = note &"</tr>"
						note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Epo/Darbo Dose</font></td>"
							objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF

								If not iDate = jDate then
								    Set objRSIm = Server.CreateObject("ADODB.Recordset")
								    objRSIm.Open "Select * From medication Where PatientID="&Request.QueryString("ID")&" and Category='ESA'  and (StartDate between '"&FormatDateTime(DateAdd("d",-30,jDate),2)&"' and '"&FormatDateTime(jDate,2)&"' )  and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3

								    note = note &"<td align=center><font size=-2>"
								    if not objRSIm.EOF then note = note &objRSIm("Medication")&" "&objRSIm("Dose")
								    note = note &"&nbsp;</font></td>"
								    objRSIm.Close
								    Set objRSIm = Nothing
								End If
								iDate = objRS1("LabDate")
							    objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop

						note = note &"</tr>"	
						
						note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Iron Dose</font></td>"
							objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF

								If not iDate = jDate then
								    Set objRSIm = Server.CreateObject("ADODB.Recordset")
								    objRSIm.Open "Select * From medication Where PatientID="&Request.QueryString("ID")&" and Category='Iron' and StartDate < '"&FormatDateTime(jDate,2)&"'  and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3

								    note = note &"<td align=center><font size=-2>"
								    Do while not objRSIm.EOF
								     note = note &objRSIm("Medication")&" "&objRSIm("Dose")&"<br>"
								    objRSIm.MoveNext
								    Loop
								    note = note &"&nbsp;</font></td>"
								    objRSIm.Close
								    Set objRSIm = Nothing
								End If
								iDate = objRS1("LabDate")
							    objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop

						note = note &"</tr>"	
						
						note = note &"</table>"
						
				objRS1.MoveFirst				
			End If
				
				 objRS1.Close
					Set objRS1 = Nothing
					
					    note = note &"The patient's hemoglobin is "&objRS("HgTarget")
					    If len(objRS("HgPlan"))>0 then 	note = note &"<br>The hemoglobin management plan is :"&objRS("HgPlan")
					    
						note = note &"<br><br>d. Mineral Bone Metabolism: "
						
						'to determine the greater lab date within the amalga table and the LabValue table
		maxdate= date()+1

		Set objRS1 = Server.CreateObject("ADODB.Recordset")
		adVarChar = 200
					adInteger = 3
					adDate = 7

					'Our PatientID field
       					 objRS1.Fields.Append "PatientID", adInteger, 20

					'Our LabValue or result field
        				objRS1.Fields.Append "LabValue", adVarChar, 2000

					'Our LabNum field
        				objRS1.Fields.Append "LabNum", adInteger, 15

					'Our LabDate field
        				objRS1.Fields.Append "LabDate", adDate, 50

					'Our EntryBy field
        				objRS1.Fields.Append "EntryBy", adVarChar, 50


					'Open the recordset
					objRS1.Open

		For iAdd=1 to 10

		maxOrigin= "None"
		

		sql = "SELECT max(lr.ObservationDtTm) as maxcollectdate " & _
		"FROM azAEID.dbo.AEID203 e3," & _
        "azAEID.dbo.AEID201 e1," & _
        "azLab.dbo.OBR601 lr," & _
        "azLab.dbo.OBX601 lx," & _
        "uwCSI.dbo.max_labs m " & _
        "WHERE e3.SOIDexternal = '" & MRN & "' " & _
        "AND e3.OID = e1.OID " & _
        "AND e1.EID = lr.EID " & _
		"AND lr.ObservationDtTm < '" & maxdate & "' " & _
        "AND lr.EID = lx.EID " & _
        "AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        "AND lr.UniversalServiceId = lx.UniversalServiceId " & _
		"AND lx.ObservationId in ('CA','P','IPTH', 'VITDT') " 
		Set amalgaRS = conn_amalga.Execute(sql)

		set objRS4 = Server.CreateObject("ADODB.Recordset")
		objRS4.Open "Select max(LabDate) as maxlabdate From LabValues Where LabNum in (10,11, 74, 75) and LabDate < '"&maxdate&"' and PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3
		If not ISNULL(objRS4("maxlabdate")) and not ISNULL(amalgaRS("maxcollectdate") ) then
			If amalgaRS("maxcollectdate") > objRS4("maxlabdate") then
			maxdate = amalgaRS("maxcollectdate")
			maxOrigin = "amalga"
			Else
			maxdate = objRS4("maxlabdate")
			maxOrigin = "LabValue"
			End IF
		elseif not ISNULL(objRS4("maxlabdate")) then
		maxdate = objRS4("maxlabdate")
		maxOrigin = "LabValue"
		Elseif not ISNULL(amalgaRS("maxcollectdate") ) then
		maxdate =amalgaRS("maxcollectdate")
		maxOrigin = "amalga"
		End If
		objRS4.close
		Set objRS4 = Nothing
		amalgaRS.close
		Set amalgaRS = Nothing

		If Len(Request("txtStartDate")) = 0 Then
		  sqla = "AND lr.ObservationDtTm = '" & maxdate & "' "
		  sqlm = "AND LabDate = '" & maxdate & "' "
		Else
		  sqla = "AND lr.ObservationDtTm between '" & Request("txtStartDate") & "' and '" & Request("txtEndDate") & "' "
		  sqlm = "AND LabDate between '" & Request("txtStartDate") & "' and '" & Request("txtEndDate") & "' "
		End If

		if maxOrigin = "None" then

		Elseif maxOrigin = "LabValue" then
				set objRSMAX = Server.CreateObject("ADODB.Recordset")
				objRSMAX.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" "&sqlm&"and LabNum in (10,11, 74, 75) order by LabDate Asc, LabNum Asc" , oConn, 1, 3
					'Loop through the recordset objRSMAX adding each record to the objRS1
					Do While Not objRSMAX.EOF
					'Create a new row in our recordset
     					  	 objRS1.AddNew
     					  	objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      		 objRS1("LabValue") = objRSMAX("LabValue")
						If objRSMAX("LabNum")=1 then
						objRS1("LabNum") = 2
						ElseIf objRSMAX("LabNum")=2 then
						objRS1("LabNum") = 1
						Else
						objRS1("LabNum") = objRSMAX("LabNum")
						End If

						objRS1("LabDate") = objRSMAX("LabDate")
						If Len(objRSMAX("EntryBy"))>0 then
							objRS1("EntryBy") = objRSMAX("EntryBy")
						End IF
        					objRS1.Update

					objRSMAX.MoveNext
					Loop

					objRSMAX.Close
					Set objRSMAX = Nothing

		Elseif maxOrigin = "amalga" then
					sql = "SELECT code=lx.ObservationId,result=lx.ObservationValue,collect_dttm=lr.ObservationDtTm " & _
					"FROM azAEID.dbo.AEID203 e3," & _
        			"azAEID.dbo.AEID201 e1," & _
        			"azLab.dbo.OBR601 lr," & _
        			"azLab.dbo.OBX601 lx," & _
        			"uwCSI.dbo.max_labs m " & _
        			"WHERE e3.SOIDexternal = '" & MRN & "' " & _
        			"AND e3.OID = e1.OID " & _
        			"AND e1.EID = lr.EID " & sqla & _
        			"AND lr.EID = lx.EID " & _
        			"AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        			"AND lr.UniversalServiceId = lx.UniversalServiceId " & _
					"AND lx.ObservationId in ('CA','P','IPTH', 'VITDT') " 
					Set amalgaRS = conn_amalga.Execute(sql)
					'Loop through the recordset amalgaRS adding each record to the objRS1
					Do While Not amalgaRS.EOF
					  If Len(amalgaRS("result")) >0 Then
						
						
						IF amalgaRS("code")="CA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 10
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="P" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 11
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="IPTH" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 74
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="VITDT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 75
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						
					  End If
					  amalgaRS.MoveNext
					Loop
					amalgaRS.Close
					Set amalgaRS = Nothing
	End IF

	Next
	If not objRS1.EOF  then
		objRS1.Sort = "LabDate Desc, LabNum Asc"
		
		        objRS1.MoveFirst
				jDate = 0
				iDate = objRS1("LabDate")
				note = note &"<Table border=1 cellpadding=0 cellspacing=0 width=100>"
						note = note &"<tr>"
							note = note &"<td bgcolor=#dbdbdb><font size=-2>Date</font></td>"
							Do While not objRS1.EOF

								If not iDate = jDate then
								note = note &"<td align=center><font size=-2>"&objRS1("LabDate")&"</font></td>"
								End If
								iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop
						note = note &"</tr>"
						
					note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Ca</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 10
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<10 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End If
									if objRS1("LabNum")=10 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>10 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if
								Else

									if objRS1("LabNum")=10 and previousValue<>10 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>10 and previousValue<10 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop

						note = note &"</tr>"	
                        note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>P</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 11
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<11 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End If
									if objRS1("LabNum")=11 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>11 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if
								Else

									if objRS1("LabNum")=11 and previousValue<>11 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>11 and previousValue<11 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop

						note = note &"</tr>"	
						
						note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>PTH</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 74
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<74 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End If
									if objRS1("LabNum")=74 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>74 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if
								Else

									if objRS1("LabNum")=74 and previousValue<>74 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>74 and previousValue<74 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop

						note = note &"</tr>"	
						
						note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Vit D (25 Hydroxy)</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 75
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<75 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End If
									if objRS1("LabNum")=75 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>75 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if
								Else

									if objRS1("LabNum")=75 and previousValue<>75 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>75 and previousValue<75 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop

						note = note &"</tr>"	
						
						note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Phos binder Dose</font></td>"
							objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF

								If not iDate = jDate then
								    Set objRSIm = Server.CreateObject("ADODB.Recordset")
								    objRSIm.Open "Select * From medication Where PatientID="&Request.QueryString("ID")&" and Category='PO4 Binders' and StartDate< '"&FormatDateTime(jDate,2)&"'  and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3

								    note = note &"<td align=center><font size=-2>"
								    Do while not objRSIm.EOF
								     note = note &objRSIm("Medication")&" "&objRSIm("Dose")&"<br>"
								    objRSIm.MoveNext
								    Loop
								    note = note &"&nbsp;</font></td>"
								    objRSIm.Close
								    Set objRSIm = Nothing
								End If
								iDate = objRS1("LabDate")
							    objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop

						note = note &"</tr>"	
						
						note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Vitamin D Dose</font></td>"
							objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF

								If not iDate = jDate then
								    Set objRSIm = Server.CreateObject("ADODB.Recordset")
								    objRSIm.Open "Select * From medication Where PatientID="&Request.QueryString("ID")&" and Category='Vitamin D' and StartDate< '"&FormatDateTime(jDate,2)&"'  and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3

								    note = note &"<td align=center><font size=-2>"
								    Do while not objRSIm.EOF
								     note = note &objRSIm("Medication")&" "&objRSIm("Dose")&"<br>"
								    objRSIm.MoveNext
								    Loop
								    note = note &"&nbsp;</font></td>"
								    objRSIm.Close
								    Set objRSIm = Nothing
								End If
								iDate = objRS1("LabDate")
							    objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop

						note = note &"</tr>"	
						
						note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Calcimimetic Dose</font></td>"
							objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF

								If not iDate = jDate then
								    Set objRSIm = Server.CreateObject("ADODB.Recordset")
								    objRSIm.Open "Select * From medication Where PatientID="&Request.QueryString("ID")&" and Category='Calcimimetic' and StartDate< '"&FormatDateTime(jDate,2)&"'  and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3
								    note = note &"<td align=center><font size=-2>"
								    Do while not objRSIm.EOF
								     note = note &objRSIm("Medication")&" "&objRSIm("Dose")&"<br>"
								    objRSIm.MoveNext
								    Loop
								    note = note &"&nbsp;</font></td>"
								    objRSIm.Close
								    Set objRSIm = Nothing
								End If
								iDate = objRS1("LabDate")
							    objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop

						note = note &"</tr>"	
						
	            note = note &"</table>"
						
				objRS1.MoveFirst				
			End If
				
				 objRS1.Close
					Set objRS1 = Nothing
							
						note = note &"The patient's PTH target is "&objRS("PTHTarget")&"."
						note = note &" The mineral bone metabolism is "&objRS("MineralTarget")&"."			
						  If len(objRS("MineralPlan"))>0 then 	note = note &"<br>The mineral bone metabolism management plan is :"&objRS("MineralPlan")
						
						note = note &"<br><br>e. Nutrition: "	
						
				'to determine the greater lab date within the amalga table and the LabValue table
		maxdate= date()+1

		Set objRS1 = Server.CreateObject("ADODB.Recordset")
		adVarChar = 200
					adInteger = 3
					adDate = 7

					'Our PatientID field
       					 objRS1.Fields.Append "PatientID", adInteger, 20

					'Our LabValue or result field
        				objRS1.Fields.Append "LabValue", adVarChar, 2000

					'Our LabNum field
        				objRS1.Fields.Append "LabNum", adInteger, 15

					'Our LabDate field
        				objRS1.Fields.Append "LabDate", adDate, 50

					'Our EntryBy field
        				objRS1.Fields.Append "EntryBy", adVarChar, 50


					'Open the recordset
					objRS1.Open

		For iAdd=1 to 10

		maxOrigin= "None"
		

		sql = "SELECT max(lr.ObservationDtTm) as maxcollectdate " & _
		"FROM azAEID.dbo.AEID203 e3," & _
        "azAEID.dbo.AEID201 e1," & _
        "azLab.dbo.OBR601 lr," & _
        "azLab.dbo.OBX601 lx," & _
        "uwCSI.dbo.max_labs m " & _
        "WHERE e3.SOIDexternal = '" & MRN & "' " & _
        "AND e3.OID = e1.OID " & _
        "AND e1.EID = lr.EID " & _
		"AND lr.ObservationDtTm < '" & maxdate & "' " & _
        "AND lr.EID = lx.EID " & _
        "AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        "AND lr.UniversalServiceId = lx.UniversalServiceId " & _
		"AND lx.ObservationId in ('ALB', 'PCRAT') " 
		Set amalgaRS = conn_amalga.Execute(sql)

		set objRS4 = Server.CreateObject("ADODB.Recordset")
		objRS4.Open "Select max(LabDate) as maxlabdate From LabValues Where LabNum in (27, 147) and LabDate < '"&maxdate&"' and PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3
		If not ISNULL(objRS4("maxlabdate")) and not ISNULL(amalgaRS("maxcollectdate") ) then
			If amalgaRS("maxcollectdate") > objRS4("maxlabdate") then
			maxdate = amalgaRS("maxcollectdate")
			maxOrigin = "amalga"
			Else
			maxdate = objRS4("maxlabdate")
			maxOrigin = "LabValue"
			End IF
		elseif not ISNULL(objRS4("maxlabdate")) then
		maxdate = objRS4("maxlabdate")
		maxOrigin = "LabValue"
		Elseif not ISNULL(amalgaRS("maxcollectdate") ) then
		maxdate =amalgaRS("maxcollectdate")
		maxOrigin = "amalga"
		End If
		objRS4.close
		Set objRS4 = Nothing
		amalgaRS.close
		Set amalgaRS = Nothing

		If Len(Request("txtStartDate")) = 0 Then
		  sqla = "AND lr.ObservationDtTm = '" & maxdate & "' "
		  sqlm = "AND LabDate = '" & maxdate & "' "
		Else
		  sqla = "AND lr.ObservationDtTm between '" & Request("txtStartDate") & "' and '" & Request("txtEndDate") & "' "
		  sqlm = "AND LabDate between '" & Request("txtStartDate") & "' and '" & Request("txtEndDate") & "' "
		End If

		if maxOrigin = "None" then

		Elseif maxOrigin = "LabValue" then
				set objRSMAX = Server.CreateObject("ADODB.Recordset")
				objRSMAX.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" "&sqlm&"and LabNum in (27, 147) order by LabDate Asc, LabNum Asc" , oConn, 1, 3
					'Loop through the recordset objRSMAX adding each record to the objRS1
					Do While Not objRSMAX.EOF
					'Create a new row in our recordset
     					  	 objRS1.AddNew
     					  	objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      		 objRS1("LabValue") = objRSMAX("LabValue")
						If objRSMAX("LabNum")=1 then
						objRS1("LabNum") = 2
						ElseIf objRSMAX("LabNum")=2 then
						objRS1("LabNum") = 1
						Else
						objRS1("LabNum") = objRSMAX("LabNum")
						End If

						objRS1("LabDate") = objRSMAX("LabDate")
						If Len(objRSMAX("EntryBy"))>0 then
							objRS1("EntryBy") = objRSMAX("EntryBy")
						End IF
        					objRS1.Update

					objRSMAX.MoveNext
					Loop

					objRSMAX.Close
					Set objRSMAX = Nothing

		Elseif maxOrigin = "amalga" then
					sql = "SELECT code=lx.ObservationId,result=lx.ObservationValue,collect_dttm=lr.ObservationDtTm " & _
					"FROM azAEID.dbo.AEID203 e3," & _
        			"azAEID.dbo.AEID201 e1," & _
        			"azLab.dbo.OBR601 lr," & _
        			"azLab.dbo.OBX601 lx," & _
        			"uwCSI.dbo.max_labs m " & _
        			"WHERE e3.SOIDexternal = '" & MRN & "' " & _
        			"AND e3.OID = e1.OID " & _
        			"AND e1.EID = lr.EID " & sqla & _
        			"AND lr.EID = lx.EID " & _
        			"AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        			"AND lr.UniversalServiceId = lx.UniversalServiceId " & _
					"AND lx.ObservationId in ('ALB', 'PCRAT') "
					Set amalgaRS = conn_amalga.Execute(sql)
					'Loop through the recordset amalgaRS adding each record to the objRS1
					Do While Not amalgaRS.EOF
					  If Len(amalgaRS("result")) >0 Then
						
						
						IF amalgaRS("code")="ALB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 27
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="PCRAT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 147
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
					  End If
					  amalgaRS.MoveNext
					Loop
					amalgaRS.Close
					Set amalgaRS = Nothing
	End IF

	Next
	
	If not objRS1.EOF  then
		objRS1.Sort = "LabDate Desc, LabNum Asc"		
		
		 objRS1.MoveFirst
				jDate = 0
				iDate = objRS1("LabDate")
				note = note &"<Table border=1 cellpadding=0 cellspacing=0 width=100>"
						note = note &"<tr>"
							note = note &"<td bgcolor=#dbdbdb><font size=-2>Date</font></td>"
							Do While not objRS1.EOF

								If not iDate = jDate then
								note = note &"<td align=center><font size=-2>"&objRS1("LabDate")&"</font></td>"
								End If
								iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop
						note = note &"</tr>"
						
					note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>ALB</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 27
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<27 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End If
									if objRS1("LabNum")=27 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>27 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if
								Else

									if objRS1("LabNum")=27 and previousValue<>27 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>27 and previousValue<27 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop

						note = note &"</tr>"	
                       	
						note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Protein/Cr</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 147
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<147 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End If
									if objRS1("LabNum")=147 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>147 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if
								Else

									if objRS1("LabNum")=147 and previousValue<>147 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>147 and previousValue<147 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop

						note = note &"</tr>"	
						
						
												
						
	            note = note &"</table>"
						
				objRS1.MoveFirst				
			End If
				
				 objRS1.Close
					Set objRS1 = Nothing
							
						   If len(objRS("DairyDaily"))>0 then note = note &"The patient has "&objRS("DairyDaily")&" dairy servings per day; "
						   If len(objRS("ProteinIntake"))>0 then note = note &objRS("ProteinIntake")&" protein intake mg/kg/day; "
						   If len(objRS("SodiumIntake"))>0 then note = note &objRS("SodiumIntake")&" sodium mg per day; "
						   If len(objRS("FishWeekly"))>0 then note = note &objRS("FishWeekly")&" fish servings/week. "
						   note = note &"<br>The patient's nutritional status is "&objRS("NutritionTarget")&"."
						  If len(objRS("NutritionPlan"))>0 then note = note &"<br>The nutrition management plan is :"&objRS("NutritionPlan")
						
						note = note &"<br><br>f. Electrolytes/Acid Base Status: "
						
					'to determine the greater lab date within the amalga table and the LabValue table
		maxdate= date()+1

		Set objRS1 = Server.CreateObject("ADODB.Recordset")
		adVarChar = 200
					adInteger = 3
					adDate = 7

					'Our PatientID field
       					 objRS1.Fields.Append "PatientID", adInteger, 20

					'Our LabValue or result field
        				objRS1.Fields.Append "LabValue", adVarChar, 2000

					'Our LabNum field
        				objRS1.Fields.Append "LabNum", adInteger, 15

					'Our LabDate field
        				objRS1.Fields.Append "LabDate", adDate, 50

					'Our EntryBy field
        				objRS1.Fields.Append "EntryBy", adVarChar, 50


					'Open the recordset
					objRS1.Open

		For iAdd=1 to 10

		maxOrigin= "None"

		sql = "SELECT max(lr.ObservationDtTm) as maxcollectdate " & _
		"FROM azAEID.dbo.AEID203 e3," & _
        "azAEID.dbo.AEID201 e1," & _
        "azLab.dbo.OBR601 lr," & _
        "azLab.dbo.OBX601 lx," & _
        "uwCSI.dbo.max_labs m " & _
        "WHERE e3.SOIDexternal = '" & MRN & "' " & _
        "AND e3.OID = e1.OID " & _
        "AND e1.EID = lr.EID " & _
		"AND lr.ObservationDtTm < '" & maxdate & "' " & _
        "AND lr.EID = lx.EID " & _
        "AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        "AND lr.UniversalServiceId = lx.UniversalServiceId " & _
		"AND lx.ObservationId in ('K','CO2') " 
		Set amalgaRS = conn_amalga.Execute(sql)

		set objRS4 = Server.CreateObject("ADODB.Recordset")
		objRS4.Open "Select max(LabDate) as maxlabdate From LabValues Where LabNum in (1,4) and LabDate < '"&maxdate&"' and PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3
		If not ISNULL(objRS4("maxlabdate")) and not ISNULL(amalgaRS("maxcollectdate") ) then
			If amalgaRS("maxcollectdate") > objRS4("maxlabdate") then
			maxdate = amalgaRS("maxcollectdate")
			maxOrigin = "amalga"
			Else
			maxdate = objRS4("maxlabdate")
			maxOrigin = "LabValue"
			End IF
		elseif not ISNULL(objRS4("maxlabdate")) then
		maxdate = objRS4("maxlabdate")
		maxOrigin = "LabValue"
		Elseif not ISNULL(amalgaRS("maxcollectdate") ) then
		maxdate =amalgaRS("maxcollectdate")
		maxOrigin = "amalga"
		End If
		objRS4.close
		Set objRS4 = Nothing
		amalgaRS.close
		Set amalgaRS = Nothing

		If Len(Request("txtStartDate")) = 0 Then
		  sqla = "AND lr.ObservationDtTm = '" & maxdate & "' "
		  sqlm = "AND LabDate = '" & maxdate & "' "
		Else
		  sqla = "AND lr.ObservationDtTm between '" & Request("txtStartDate") & "' and '" & Request("txtEndDate") & "' "
		  sqlm = "AND LabDate between '" & Request("txtStartDate") & "' and '" & Request("txtEndDate") & "' "
		End If

		if maxOrigin = "None" then

		Elseif maxOrigin = "LabValue" then
				set objRSMAX = Server.CreateObject("ADODB.Recordset")
				objRSMAX.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" "&sqlm&"and LabNum in (1,4) order by LabDate Asc, LabNum Asc" , oConn, 1, 3
					'Loop through the recordset objRSMAX adding each record to the objRS1
					Do While Not objRSMAX.EOF
					'Create a new row in our recordset
     					  	 objRS1.AddNew
     					  	objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      		 objRS1("LabValue") = objRSMAX("LabValue")
						
						objRS1("LabNum") = objRSMAX("LabNum")
						
						objRS1("LabDate") = objRSMAX("LabDate")
						If Len(objRSMAX("EntryBy"))>0 then
							objRS1("EntryBy") = objRSMAX("EntryBy")
						End IF
        					objRS1.Update

					objRSMAX.MoveNext
					Loop

					objRSMAX.Close
					Set objRSMAX = Nothing

		Elseif maxOrigin = "amalga" then
					sql = "SELECT code=lx.ObservationId,result=lx.ObservationValue,collect_dttm=lr.ObservationDtTm " & _
					"FROM azAEID.dbo.AEID203 e3," & _
        			"azAEID.dbo.AEID201 e1," & _
        			"azLab.dbo.OBR601 lr," & _
        			"azLab.dbo.OBX601 lx," & _
        			"uwCSI.dbo.max_labs m " & _
        			"WHERE e3.SOIDexternal = '" & MRN & "' " & _
        			"AND e3.OID = e1.OID " & _
        			"AND e1.EID = lr.EID " & sqla & _
        			"AND lr.EID = lx.EID " & _
        			"AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        			"AND lr.UniversalServiceId = lx.UniversalServiceId " & _
					"AND lx.ObservationId in ('K','CO2') " 
					Set amalgaRS = conn_amalga.Execute(sql)
					'Loop through the recordset amalgaRS adding each record to the objRS1
					Do While Not amalgaRS.EOF
					  If Len(amalgaRS("result")) >0 Then
						
						
						IF amalgaRS("code")="K" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 1
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="CO2" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 4
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
					  End If
					  amalgaRS.MoveNext
					Loop
					amalgaRS.Close
					Set amalgaRS = Nothing
	End IF

	Next
	
	If not objRS1.EOF  then
		objRS1.Sort = "LabDate Desc, LabNum Asc"	
		
		objRS1.MoveFirst
				jDate = 0
				iDate = objRS1("LabDate")
				note = note &"<Table border=1 cellpadding=0 cellspacing=0 width=100>"
						note = note &"<tr>"
							note = note &"<td bgcolor=#dbdbdb><font size=-2>Date</font></td>"
							Do While not objRS1.EOF

								If not iDate = jDate then
								note = note &"<td align=center><font size=-2>"&objRS1("LabDate")&"</font></td>"
								End If
								iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop
						note = note &"</tr>"
						
					note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>K</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 1
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<1 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End If
									if objRS1("LabNum")=1 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>1 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if
								Else

									if objRS1("LabNum")=1 and previousValue<>1 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>1 and previousValue<1 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop

						note = note &"</tr>"	
                       	
						note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>CO2</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 4
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<4 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End If
									if objRS1("LabNum")=4 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>4 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if
								Else

									if objRS1("LabNum")=4 and previousValue<>4 then
									note = note &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then note = note &Round(objRS1("LabValue"),2) else note = note &objRS1("LabValue")
									note = note &"</font></td>"
									Elseif objRS1("LabNum")>4 and previousValue<4 then
									note = note &"<td align=center><font size=-2>&nbsp;</font></td>"
									End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop

						note = note &"</tr>"	
						
						note = note &"<tr>"
							note = note &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Sodium Bicarbonate Dose</font></td>"
							objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF

								If not iDate = jDate then
								    Set objRSIm = Server.CreateObject("ADODB.Recordset")
								    objRSIm.Open "Select * From medication Where PatientID="&Request.QueryString("ID")&" and Medication='Sodium Bicarbonate' and StartDate< '"&FormatDateTime(jDate,2)&"'  and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3
								    note = note &"<td align=center><font size=-2>"
								    Do while not objRSIm.EOF
								     note = note &objRSIm("Medication")&" "&objRSIm("Dose")&"<br>"
								    objRSIm.MoveNext
								    Loop
								    note = note &"&nbsp;</font></td>"
								    objRSIm.Close
								    Set objRSIm = Nothing
								End If
								iDate = objRS1("LabDate")
							    objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop

						note = note &"</tr>"	
												
						
	            note = note &"</table>"
						
				objRS1.MoveFirst				
			End If
				
				 objRS1.Close
					Set objRS1 = Nothing
						
						note = note &"The patient is "&objRS("Electrolyte")&"."
						if objRS("MetabolicAcidosis")="yes" then note = note &"<br>The patient has a metabolic acidosis."
						if objRS("MetabolicAcidosis")="no" then note = note &"<br>The patient does not have a metabolic acidosis."
						  If len(objRS("ElectrolytePlan"))>0 then 	note = note &"<br>The electrolytes/acid base  management plan is :"&objRS("ElectrolytePlan")
						
						note = note &"<br><br>g. Choice of Dialysis Modality: "	
						
						if len(objRS("KEEPClass"))>0 then note = note &"<br>The patient has attended KEEP class on "&objRS("KEEPClass")&"."
						if len(objRS("ChoicesPg"))>0 then note = note &"<br>The patient has attended the Choices Program on "&objRS("ChoicesPg")&"."
						if len(objRS("DialysisMode"))>0 then note = note &"<br>The patient has chosen the following modality "&objRS("DialysisMode")&"."
							
						note = note &"<br><br>h. Dialysis Access: "	
						if len(objRS("AccessType"))>0 then note = note &"<br>The type of access is "&objRS("AccessType")&"."
						if len(objRS("AccessSurgeon"))>0 then note = note &"<br>The surgeon placing access was "&objRS("AccessSurgeon")&"."
						if len(objRS("AccessPlcmt"))>0 then note = note &"<br>The date of access placement was "&objRS("AccessPlcmt")&"."
						if len(objRS("AccessIntervention"))>0 then note = note &"<br>Interventions: "&objRS("AccessIntervention")&"."
						
						note = note &"<br><br>i. Transplant Readiness: "	
						if len(objRS("TxEducation"))>0 then note = note &"<br>The patient was educated about transplant options on "&objRS("TxEducation")&"."
						if len(objRS("TxReferral"))>0 then note = note &"<br>The patient was referred for transplantation on "&objRS("TxReferral")&"."
						if len(objRS("TxTeam"))>0 then note = note &"<br>The patient was seen by the transplant team on "&objRS("TxTeam")&"."
						if len(objRS("TxWaitlist"))>0 then note = note &"<br>The patient was added to the waiting list for transplantation on "&objRS("TxWaitlist")&"."
						if len(objRS("TxLKD"))>0 then note = note &"<br>Potential living donors information: "&objRS("TxLKD")&"."
						
						note = note &"<br><br>j. General Health Maintenance: "	
						if len(objRS("Exercise"))>0 then note = note &"<br>Exercise: "&objRS("Exercise")&"."
						if len(objRS("ETOH"))>0 then note = note &"<br>ETOH: "&objRS("ETOH")&"."
						if len(objRS("Smoking"))>0 then note = note &"<br>Smoking: "&objRS("Smoking")&"."
						if len(objRS("SmokingCessation"))>0 then note = note &"<br>The patient's plan for smoking cessation is: "&objRS("SmokingCessation")&"."
						
                        If len(objRS("AssessPlan"))>0 then    
                        note = note &"<br><br>"&objRS("AssessPlan")
                        End If




							

							note = note &"<p>SIGNATURE LINE"
							
							
							note = note &"<br><br>Signed on: "&objRS("AuthenticatedDate")
							
							note = note &"<br> by: "&objRS("EmployLName")&", "& objRS("EmployFName")&", MD"
							note = note &"<br>Medicine/Nephrology, Box 358730"
							note = note &"<br>Seattle, WA 98195-8730"




							If len(Request.Form("txtAddendum"))>0 then
							note = note &"<p>ADDENDUM"
							note = note &"<br>"&Request.Form("txtAddendum")
							End If

							note = note &"<br>_________________________________________________________________"
							note = note &"<br><br>CC: "
							IF Request.Form("txtCCAttending")=1  then
							note = note &"<br>Dr. "&objRS("EmployLName")&", "& objRS("EmployFName")&", MD"
							note = note &"<br>University of Washington Medical Center"
							note = note &"<br>Nephrology/Box 358730"
							note = note &"<br>Seattle, WA 98195-8730"
							end IF

							
							IF Request.Form("txtCCResident")=1  then
							note = note &"<br><br>"&objRS("Resident")&", MD"
							note = note &"<br>Resident, UWMC"
							note = note &"<br>Box 354760"
							note = note &"<br>Seattle, WA"
							End IF

							Do While Not objRSbis.EOF
								If Request.Form("txtCC"&objRSbis("PhysicianID"))=1 Then
								note = note &"<br><br>"&objRSbis("FName")&" "&objRSbis("LName")&", "&objRSbis("Prefixe")
								if len(objRSbis("Address1"))>0 then note = note &"<br>"&objRSbis("Address1")
								if len(objRSbis("Address2"))>0 then note = note &"<br>"&objRSbis("Address2")
								note = note &"<br>"&objRSbis("City")&", "&objRSbis("State")&" "&objRSbis("Zip")

								End If
							objRSbis.MoveNext
							Loop
							note = note & "</html>"
							
	 %>
						
		<form action="previewNote.asp?ID=<%=Request.QueryString("ID")%>&VisitID=<%=Request.QueryString("VisitID")%>" method=post name=frmDisplay ID="Form1">
		<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>
		<input type=submit name=btnSubmit value="SEND" >
		<input type=hidden name="txtAddendum" value="<%=Request.Form("txtAddendum")%>" >
		<input type=hidden name="txtNote" value="<%=note%>" ></form>
		<br><br>
		<%response.write note%>
	<%End If
		
	
		
		
	

' *******************************************************************************************************
' * Step0: if save was hit from note.asp page
' *******************************************************************************************************

If Request.Form("btnSubmit") = "SEND" Then

                    'Start building the SQL string to update insurance table
					strSQL = "UPDATE CKDClinic SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", AuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
					strSQL = strSQL & ", AuthenticatedDate = '"&Date &" "&Time&"'"
					strSQL = strSQL & ", Status = 'Note Created'"

					If Len(Request.Form("txtAddendum"))>0 then
					strSQL = strSQL & ", Addendum = '"& Cstr(newstr(Request.Form("txtAddendum")))&"'"
					strSQL = strSQL & ", AddendumBy = '"& Cstr(UserRS("UserName"))&"'"
					strSQL = strSQL & ", AddendumDate =  '"&Date &" "&Time&"'"
					End If

					'Set the Where clause
					strSQL = strSQL & " Where (CKDID =" & Request.QueryString("VisitID")&") "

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


                           

							if not objRSbis.EOF then
								if Request.Form("txtCC"&objRSbis("PhysicianID"))=1 and Len(objRSbis("npi"))>0 then npi1=objRSbis("npi") 
								objRSbis.MoveNext
								if not objRSbis.EOF then
									if  Request.Form("txtCC"&objRSbis("PhysicianID"))=1 and Len(objRSbis("npi"))>0 then npi2=objRSbis("npi") 
									objRSbis.MoveNext
									if not objRSbis.EOF then
										if  Request.Form("txtCC"&objRSbis("PhysicianID"))=1 and Len(objRSbis("npi"))>0 then npi3=objRSbis("npi") 
										objRSbis.MoveNext
										if not objRSbis.EOF then
											if  Request.Form("txtCC"&objRSbis("PhysicianID"))=1 and Len(objRSbis("npi"))>0 then npi4=objRSbis("npi") 

										End If
									End If
								End If
							End If

							saveNote Mid(patno,1,8),request.form("txtNote"),"NEPHOUTPT^flex","Nephrology Clinic",objRS("VisitDate"),npi1,npi2,npi3,npi4,"",""
							'response.write patno
							
                            

End IF

                


	'Close and dereference database objects
	
	                	objRSbis.Close
						Set objRSbis = Nothing
						Set objParmbis = Nothing
						Set objCmdbis = Nothing
					
					objRS.Close
					Set objRS = Nothing
				
					UserRS.Close
					Set UserRS=Nothing
                    
                    conn_amalga.Close
					Set conn_amalga = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>