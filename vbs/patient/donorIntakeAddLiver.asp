<%Option Explicit%>
					<%
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim  NurseEmail
					Dim oRS1
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim maxnum2
					Dim MRN
					Dim allFeet
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Function newstrpound(str)
					newstrpound = Replace(Replace(str, "#", "''"), CHR(34), "&pound;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					'Verify user access rights
					Dim UserRS
					Dim UserRS1
					Dim FullAccess
					Dim FullUserName
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					FullUserName = UserRS("UserName")

					UserRS.Close
					Set UserRS=Nothing

					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")



					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					adCmdText = 1
					MRN = CStr(Request.Form("txtHospitalNum1"))&"-"&CStr(Request.Form("txtHospitalNum2"))&"-"&CStr(Request.Form("txtHospitalNum3"))&"-"&CStr(Request.Form("txtHospitalNum4"))

					Set objRS = oConn.Execute("SELECT PatientID FROM PatientDemographic" & _
					" WHERE LastName = '" & newstr(Request.Form("txtLName")) & "'" & _
					" AND FirstName = '" & newstr(Request.Form("txtFName")) & "'" & _
					" AND PatientType = '" & Request.Form("txtType") & "'" & _
					" AND HospitalNum = '" & MRN & "'")
					If Not objRS.EOF Then
						Response.Write "<p>There's a donor <a target=_top href=" & Session("max2Url") & "default.aspx?tab=demog&MRN=U" & Replace(Replace(MRN,"#",""),"-","") & "&page=vbs/patient/demographic.asp&ID=" & objRS("PatientID") & ">" & Request.Form("txtLName") & ", " & Request.Form("txtFName") & " (U" & Replace(MRN,"-","") & ")</a> already in MAX.</p>"
						Response.End
					End If
					objRS.Close
					Set objRS=Nothing

					'Start building the SQL string
					strInsert = "Insert into PatientDemographic (LastName, FirstName, PatientType, HospitalNum"
					strValues = "Values ('" &CStr(newstr(Request.Form("txtLName"))) & _
								"','" &CStr(newstr(Request.Form("txtFName")) )&_
								"','" &CStr(Request.Form("txtType") )&_
								"','" & MRN & "'"

					'Add the value if present
					If Len(Request.Form("txtMName"))>0 Then
					strInsert = strInsert & ", MiddleName"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtMName"))) & "'"
					End If

					strInsert = strInsert & ", KPLPatient"
					strValues = strValues &", '1'"

					If Len(Request.Form("txtPatientStatus"))>0 Then
					strInsert = strInsert & ", PatientStatus"
					strValues = strValues &", '"& Cstr(Request.Form("txtPatientStatus")) & "'"
					End If


					'Add the value if present
					If Len(Request.Form("txtDOBNum"))>0 Then
					strInsert = strInsert & ", DOB"
					strValues = strValues &", '"& Cstr(Request.Form("txtDOBNum")) & "'"
					End If


					'Add the value if present
					If Len(Request.Form("txtHPhone"))>0 Then
					strInsert = strInsert & ", HomePhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtHPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtemail"))>0 Then
					strInsert = strInsert & ", email"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtemail"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtWPhone"))>0 Then
					strInsert = strInsert & ", WorkPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtWPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCellPhone"))>0 Then
					strInsert = strInsert & ", CellPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtCellPhone")) & "'"
					End If

					If Len(Request.Form("txtAddress"))>0 Then
					strInsert = strInsert & ", Address"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtAddress"))) & "'"
					End If

					If Len(Request.Form("txtCity"))>0 Then
					strInsert = strInsert & ", City"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtCity"))) & "'"
					End If

					If Len(Request.Form("txtState"))>0 Then
					strInsert = strInsert & ", State"
					strValues = strValues &", '"& Cstr(Request.Form("txtState")) & "'"
					End If

					If Len(Request.Form("txtZip"))>0 Then
					strInsert = strInsert & ", Zip"
					strValues = strValues &", '"& Cstr(Request.Form("txtZip")) & "'"
					End If

					If Len(Request.Form("txtGender"))>0 Then
					strInsert = strInsert & ", Gender"
					strValues = strValues &", '"& Cstr(Request.Form("txtGender")) & "'"
					End If

					If Len(Request.Form("txtPrimLanguage"))>0 Then
					strInsert = strInsert & ", PrimLanguage"
					strValues = strValues &", '"& Cstr(Request.Form("txtPrimLanguage")) & "'"
					End If

					If Len(Request.Form("txtSSN#"))>0 Then
					strInsert = strInsert & ", SSN"
					strValues = strValues &", '"& Cstr(Request.Form("txtSSN#")) & "'"
					End If
					
					If Len(Request.Form("txtRace"))>0 Then
					strInsert = strInsert & ", Race"
					strValues = strValues &", '"& Cstr(Request.Form("txtRace")) & "'"
					End If
					
					If Len(Request.Form("txtEthnicity"))>0 Then
					strInsert = strInsert & ", Ethnicity"
					strValues = strValues &", '"& Cstr(Request.Form("txtEthnicity")) & "'"
					End If
					
					If Len(Request.Form("txtHomeCountry"))>0 Then
					strInsert = strInsert & ", HomeCountry"
					strValues = strValues &", '"& Cstr(Request.Form("txtHomeCountry")) & "'"
					End If
					
					If Len(Request.Form("txtMaritalStatus"))>0 Then
					strInsert = strInsert & ", MaritalStatus"
					strValues = strValues &", '"& Cstr(Request.Form("txtMaritalStatus")) & "'"
					End If
					
					If Len(Request.Form("txtEmplStatus"))>0 Then
					strInsert = strInsert & ", EmploymentStatus"
					strValues = strValues &", '"& Cstr(Request.Form("txtEmplStatus")) & "'"
					End If
					
					If Len(Request.Form("txtEmployHx"))>0 Then
					strInsert = strInsert & ", EmployHx"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtEmployHx"))) & "'"
					End If
					
					If Len(Request.Form("txtPreferredPronoun"))>0 Then
					strInsert = strInsert & ", PreferredPronoun"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtPreferredPronoun"))) & "'"
					End If
					
					

					'Add the value if present
					If Request.Form("chkInterpreter")=1 Then
					strInsert = strInsert & ", Interpreter"
					strValues = strValues &", 1"
					Else
					strInsert = strInsert & ", Interpreter"
					strValues = strValues &", 0"
					End If


					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					Dim maxnum
					'Get autonumber field value of record just inserted
					strSQL="SELECT Max(PatientID) AS maxnum FROM PatientDemographic"
					Set objRS1 = oConn.Execute(strSQL)
					maxnum = objRS1("maxnum").Value
					objRS1.Close
					Set objRS1 = Nothing


					'Close and dereference database objects
					Set objCmd = Nothing

					'Set required variables
					adCmdText = 1

					
					'Start building the SQL string


					strInsert = "Insert into Workup (PatientID, Status"
					strValues = "Values ("&maxnum&", 'In Workup'"


					'Add the value if present
					If Len(Request.Form("txtRefDate"))>0 Then
					strInsert = strInsert & ", ReferralDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtRefDate")) & "' "
					End If

					strInsert = strInsert & ", DonorAgree"
					strValues = strValues &",'"
					If Request.Form("txtDonorAgreeDirected")=1 Then
					strValues = strValues &"Directed "
					End If
					If Request.Form("txtDonorAgreeSCH")=1 Then
					strValues = strValues &"SCH "
					End If
					
					If Request.Form("txtDonorAgreeNonDirected")=1 Then
					strValues = strValues &"Non-directed "
					End If
					
                    strValues = strValues &"'"

					If Request.Form("txtWhoScreening")="Kay Zeiss" Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", 683"
					End If
					
					If Request.Form("txtWhoScreening")="Karisa Johnson" Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", 517"
					End If
					
					strInsert = strInsert & ", NurseCoordID"
					strValues = strValues &", 171 "


					'Add the value if present
					strInsert = strInsert & ", Organ"
					strValues = strValues &", 'Liver'"


					'Add the value if present
					If Len(Request.Form("txtRecipientNote"))>0 Then
					strInsert = strInsert & ", ReferralReason"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtRecipientNote"))) & "'"
					End If


					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute


					'Get autonumber field value of record just inserted
					strSQL="SELECT Max(ReferralID) AS maxnum FROM Workup"
					Set objRS3 = oConn.Execute(strSQL)
					maxnum2 = objRS3("maxnum").Value
					objRS3.Close
					Set objRS3 = Nothing

					'Close and dereference database objects
					Set objCmd = Nothing

				If Len(Request.Form("cboRecipientID"))>0 then

					'Start building the SQL string
					strInsert = "Insert into LivingDonors (PatientID, DonorPatientID, Organ, ReUnrelated, Specify, Creator, Updator) "&_
					"Values (" &CStr(Request.Form("cboRecipientID")) & "," &maxnum&",'Liver','" &CStr(Request.Form("txtRelated"))&"',"&_
					"'" &CStr(newstr(Request.Form("txtRelation")))&"','" &Session("user_id")& "' ,'" &Session("user_id")& "' )"


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing
				End If

					'Start building the SQL string
						strInsert = "Insert into DonorClinical (DonorPatientID, ReferralID) Values (" &maxnum & ", " &maxnum2 & ")"

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing


					'Start building the SQL string to update table
					strSQL = "UPDATE DonorClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					If Len(Request.Form("txtDateScreening"))=0 then
						strSQL = strSQL & ", DateScreening = Null"
					Else
						strSQL = strSQL & ", DateScreening = '"& Cstr(Request.Form("txtDateScreening")) & "'"
					End If
					strSQL = strSQL & ", WhoScreening = '"& Cstr(Request.Form("txtWhoScreening")) & "'"
					If Len(Request.Form("txtABO"))>0  then
						strSQL = strSQL & ", ABO = '" & Cstr(Request.Form("txtABO")) & "'"

					End If
					strSQL = strSQL & ", BloodTypeMatch = '" &Cstr(Request.Form("txtBloodTypeMatch")) & "'"
					

					If Len(Request.Form("txtInHeightInterview"))=0 Then
						strSQL = strSQL & ", inHeightInterview = Null"
					Else
						strSQL = strSQL & ", inHeightInterview = "& CInt(Request.Form("txtInHeightInterview"))
					End If
					If Len(Request.Form("txtFtHeightInterview"))=0 Then
						strSQL = strSQL & ", ftHeightInterview = Null"
						strSQL = strSQL & ", cmHeightInterview = Null"
					Else
						strSQL = strSQL & ", ftHeightInterview = "& CInt(Request.Form("txtFtHeightInterview"))
						If Len(Request.Form("txtInHeightInterview"))=0 Then
						strSQL = strSQL & ", cmHeightInterview = " &CLng((Request.Form("txtFtHeightInterview") * 12) * 2.54)
						Else
						strSQL = strSQL & ", cmHeightInterview = " &CLng((Request.Form("txtFtHeightInterview") * 12 + Request.Form("txtInHeightInterview")) * 2.54)
						End If
					End If
					If Len(Request.Form("txtLbsWeightInterview"))=0 Then
						strSQL = strSQL & ", lbsWeightInterview = Null"
						strSQL = strSQL & ", kgWeightInterview = Null"
						strSQL = strSQL & ", BMIInterview = Null"
					Else
						strSQL = strSQL & ", lbsWeightInterview = "& CDbl(Request.Form("txtLbsWeightInterview"))
						strSQL = strSQL & ", kgWeightInterview = " &CDbl(Request.Form("txtLbsWeightInterview")/2.20462262185)
						If Len(Request.Form("txtFtHeightInterview"))=0 Then
						strSQL = strSQL & ", BMIInterview = Null"
						Else
							If Len(Request.Form("txtInHeightInterview"))=0 Then
							strSQL = strSQL & ", BMIInterview = " &CDbl(CDbl(Request.Form("txtLbsWeightInterview")*4.88)/(CDbl(Request.Form("txtFtHeightInterview")) * CDbl(Request.Form("txtFtHeightInterview") )))
							Else
							allFeet=CDbl(Request.Form("txtFtHeightInterview")) + CDbl(Request.Form("txtInHeightInterview")/12)
							strSQL = strSQL & ", BMIInterview = " &CDbl(CDbl(Request.Form("txtLbsWeightInterview")*4.88)/( allFeet * allFeet ))
							End If
						End If
					End If
					strSQL = strSQL & ", PastHypertension = '" &Cstr(Request.Form("txtPastHypertension")) & "'"
                    
					
					strSQL = strSQL & ", PregnantDiabetes = '"& Cstr(Request.Form("txtPregnantDiabetes")) & "'"
					strSQL = strSQL & ", Diabetes = '"& Cstr(Request.Form("txtDiabetes")) & "'"
					strSQL = strSQL & ", DiabetesTreatmt = '"& Cstr(newstr(Request.Form("txtDiabetesTreatmt"))) & "'"
					strSQL = strSQL & ", DiabetesTreatmtDetail = '"& Cstr(newstr(Request.Form("txtDiabetesTreatmtDetail"))) & "'"  
					strSQL = strSQL & ", PastHypertensionDetail = '"& Cstr(newstr(Request.Form("txtPastHypertensionDetail"))) & "'"  
					strSQL = strSQL & ", DiabetesDetail = '"& Cstr(newstr(Request.Form("txtDiabetesDetail"))) & "'"  
					strSQL = strSQL & ", cholesterol = '"& Cstr(Request.Form("txtcholesterol")) & "'"
					strSQL = strSQL & ", LiverDisease = '"& Cstr(Request.Form("txtLiverDisease")) & "'"
					strSQL = strSQL & ", Jaundice = '"& Cstr(newstr(Request.Form("txtJaundice"))) & "'"
					strSQL = strSQL & ", Malignancy = '"& Cstr(Request.Form("txtMalignancy")) & "'"
					strSQL = strSQL & ", TypeMalignancy = '"& Cstr(Request.Form("txtTypeMalignancy")) & "'"
					strSQL = strSQL & ", WhenMalignancy = '"& Cstr(newstr(Request.Form("txtWhenMalignancy"))) & "'"
					strSQL = strSQL & ", BladderKInfect = '"& Cstr(Request.Form("txtBladderKInfect")) & "'"
					strSQL = strSQL & ", HeartDisease = '"& Cstr(Request.Form("txtHeartDisease")) & "'"
					
					strSQL = strSQL & ", BloodPrUrine = '"& Cstr(Request.Form("txtBloodPrUrine")) & "'"
					strSQL = strSQL & ", BloodClot = '"& Cstr(Request.Form("txtBloodClot")) & "'"
					strSQL = strSQL & ", ChronicInfect = '"& Cstr(Request.Form("txtChronicInfect")) & "'"
					strSQL = strSQL & ", JointDisease = '"& Cstr(Request.Form("txtJointDisease")) & "'"
					strSQL = strSQL & ", BreathingPb = '"& Cstr(Request.Form("txtBreathingPb")) & "'"
					strSQL = strSQL & ", TakePainMeds = '"& Cstr(Request.Form("txtTakePainMeds")) & "'"
					strSQL = strSQL & ", MentalHealthPb = '"& Cstr(Request.Form("txtMentalHealthPb")) & "'"
					strSQL = strSQL & ", AlcoholDrugPb = '"& Cstr(Request.Form("txtAlcoholDrugPb")) & "'"
					strSQL = strSQL & ", AlcoholDrinks = '"& Cstr(newstr(Request.Form("txtAlcoholDrinks"))) & "'"
					strSQL = strSQL & ", RequestHP = '"& Cstr(Request.Form("txtRequestHP")) & "'"
					strSQL = strSQL & ", Smoking = '"& Cstr(Request.Form("txtSmoking")) & "'"
					strSQL = strSQL & ", SpecConsider = '"& Cstr(newstr(Request.Form("txtSpecConsider"))) & "'"
					strSQL = strSQL & ", Surgeries = '"& Cstr(newstr(Request.Form("txtSurgeries"))) & "'"
					strSQL = strSQL & ", Medications = '"& Cstr(newstr(Request.Form("txtMedications"))) & "'"
					strSQL = strSQL & ", ChildRecName = '"& Cstr(Request.Form("txtChildRecName")) & "'"
					strSQL = strSQL & ", ChildRecAge = '"& Cstr(Request.Form("txtChildRecAge")) & "'"
					strSQL = strSQL & ", ChildRecDiagnosis = '"& Cstr(Request.Form("txtChildRecDiagnosis")) & "'"
					strSQL = strSQL & ", ChildRecABO = '"& Cstr(Request.Form("txtChildRecABO")) & "'"
					strSQL = strSQL & ", ScreeningComments = '"& Cstr(newstr(Request.Form("txtScreeningComments"))) & "'"
					strSQL = strSQL & ", WhenFirstAppoint = '"& Cstr(Request.Form("txtWhenFirstAppoint")) & "'"
					strSQL = strSQL & ", DoLocalTest = '"& Cstr(Request.Form("txtDoLocalTest")) & "'"
					strSQL = strSQL & ", NationalKRegistry = '"& Cstr(Request.Form("txtNationalKRegistry")) & "'"
					strSQL = strSQL & ", PolycysticKDisease = '"& Cstr(Request.Form("txtPolycysticKDisease")) & "'"
					strSQL = strSQL & ", HealthIns = '"& Cstr(Request.Form("txtHealthIns")) & "'"
                    strSQL = strSQL & ", HealthInsName = '"& Cstr(newstr(Request.Form("txtHealthInsName"))) & "'"
                    strSQL = strSQL & ", TimeOffToDonate = '"& Cstr(Request.Form("txtTimeOffToDonate")) & "'"
                    strSQL = strSQL & ", LiftingAtWork = '"& Cstr(Request.Form("txtLiftingAtWork")) & "'"
                    strSQL = strSQL & ", RadChemo = '"& Cstr(Request.Form("txtRadChemo")) & "'"
                    strSQL = strSQL & ", LungDisease = '"& Cstr(Request.Form("txtLungDisease")) & "'"
                    strSQL = strSQL & ", KidneyStones = '"& Cstr(Request.Form("txtKidneyStones")) & "'"
                    strSQL = strSQL & ", MentalHealthPbPsych = '"& Cstr(newstr(Request.Form("txtMentalHealthPbPsych"))) & "'"
                    strSQL = strSQL & ", DrugUsed = '"& Cstr(newstr(Request.Form("txtDrugUsed"))) & "'"
                    strSQL = strSQL & ", Marijuana = '"& Cstr(Request.Form("txtMarijuana")) & "'"
                    strSQL = strSQL & ", DrugInject = '"& Cstr(Request.Form("txtDrugInject")) & "'"
                    strSQL = strSQL & ", SmokingDetail = '"& Cstr(newstr(Request.Form("txtSmokingDetail"))) & "'"
                    strSQL = strSQL & ", MarijuanaDetail = '"& Cstr(newstr(Request.Form("txtMarijuanaDetail"))) & "'"
                    strSQL = strSQL & ", DrugInjectDetail = '"& Cstr(newstr(Request.Form("txtDrugInjectDetail"))) & "'"
                     strSQL = strSQL & ", UsePills = '"& Cstr(Request.Form("txtUsePills")) & "'"
                     strSQL = strSQL & ", UsePillsDetail = '"& Cstr(newstr(Request.Form("txtUsePillsDetail"))) & "'"
                     strSQL = strSQL & ", JointDiseaseDetail = '"& Cstr(newstr(Request.Form("txtJointDiseaseDetail"))) & "'"
                     strSQL = strSQL & ", HasHIV = '"& Cstr(newstr(Request.Form("txtHasHIV"))) & "'"
                     strSQL = strSQL & ", HasHIVDetail = '"& Cstr(newstr(Request.Form("txtHasHIVDetail"))) & "'"
                     strSQL = strSQL & ", HasHepatitis = '"& Cstr(newstr(Request.Form("txtHasHepatitis"))) & "'"
                     strSQL = strSQL & ", HasHepatitisDetail = '"& Cstr(newstr(Request.Form("txtHasHepatitisDetail"))) & "'"
					strSQL = strSQL & ", ChronicInfectDetail = '"& Cstr(newstr(Request.Form("txtChronicInfectDetail"))) & "'"
					strSQL = strSQL & ", JaundiceDetail = '"& Cstr(newstr(Request.Form("txtJaundiceDetail"))) & "'"
					strSQL = strSQL & ", LiverDiseaseDetail = '"& Cstr(newstr(Request.Form("txtLiverDiseaseDetail"))) & "'"
					strSQL = strSQL & ", DrugPbDetail = '"& Cstr(newstr(Request.Form("txtDrugPbDetail"))) & "'"  
					strSQL = strSQL & ", SmokingPerDay = '"& Cstr(newstr(Request.Form("txtSmokingPerDay"))) & "'"  
					strSQL = strSQL & ", TakePainMedsDetail = '"& Cstr(newstr(Request.Form("txtTakePainMedsDetail"))) & "'" 
					strSQL = strSQL & ", StrokeDetail = '"& Cstr(newstr(Request.Form("txtStrokeDetail"))) & "'"   
					strSQL = strSQL & ", BloodClotDetail = '"& Cstr(newstr(Request.Form("txtBloodClotDetail"))) & "'"   
					strSQL = strSQL & ", BleedingDisorderDetail = '"& Cstr(newstr(Request.Form("txtBleedingDisorderDetail"))) & "'"   
                    strSQL = strSQL & ", BleedingDisorder = '"& Cstr(Request.Form("txtBleedingDisorder")) & "'" 
                    strSQL = strSQL & ", Stroke = '"& Cstr(newstr(Request.Form("txtStroke"))) & "'"   
					
					
                    If Request.Form("txtInformDonorAdvocate") = 1 Then
					strSQL = strSQL & ", InformDonorAdvocate = 1 "
					End If
					If Request.Form("txtInformDonorProcess") = 1 Then
					strSQL = strSQL & ", InformDonorProcess = 1 "
					End If
					strSQL = strSQL & ", BloodProducts = '"& Cstr(Request.Form("txtBloodProducts")) & "'"
					  
					strSQL = strSQL & ", FoundUWProgVia = '"& Cstr(newstr(Request.Form("txtFoundUWProgVia"))) & "'"  



					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & maxnum2&") "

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


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qDonorPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = maxnum2

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If Request.Form("txtInformDonorAdvocate") = 1 Then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(maxnum ) &",'Informed of Donor Advocate role','"&Date&"', '"& Cstr(FullUserName)&"'  "

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strInsert &") "& strValues &")"
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing

					End If
					%>
					<script language=javascript>
					  top.location.href='<%=Session("max2Url")%>default.aspx?tab=demog&MRN=U<%=Replace(MRN,"#","")%>&page=vbs/patient/demographic.asp&ID=<%=maxnum%>';
					</script>