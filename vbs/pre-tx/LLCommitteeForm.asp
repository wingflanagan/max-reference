<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html>
	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
		<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
	</head>
	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >
					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS4
					Dim strSQL5
					Dim objRS5
					Dim objRS3
					DIm MindRS1
					DIm MindRS2
					Dim MindRS3
					Dim MindRS4
					Dim objRS2
					Dim resultDate
					Dim objCmd3
					Dim objCmd4
					Dim objCmd2
					Dim objCmd
					Dim strSQL3
					Dim objCmd1
					Dim conn_max
					Dim oRSA
					Dim sqltextA
					Dim oRSB
					Dim sqltextB
					Dim oRSBW
					Dim sqltextBW
					Dim oRSDR
					Dim sqltextDR
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim MindRS
					Dim objParm
					Dim item
					Dim sql
					Dim objParm1
					Dim objParm4
					Dim FSO
					Dim conn_mind,conn_mindh
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Dim adParamInput,rs,rs1,rs2,MRN,im,uag,pType,pTier,newTier,pCatg

					Set conn_max = Server.CreateObject("ADODB.connection")
					conn_max.open Session("conn_max")

                   
					
					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					'Set required variables
				    adCmdText = 1
					
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = conn_max.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					
					
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from IDClinical Where (PatientID =" & Request.QueryString("ID")&")", conn_max, 1, 3
					
					If objRS.EOF then
					
					'Insert new IDClinical for patient
					'Start building the SQL string
						strInsert = "Insert into IDClinical (PatientID"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & " "


						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = conn_max
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
					
					End If
					
					objRS.Close
					Set objRS = Nothing
					
					
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.LDLTCheckList Where (ReferralID =" & Request.QueryString("Referral")&")", conn_max, 1, 3
					
					If objRS.EOF then
					
					'Insert new IDClinical for patient
					'Start building the SQL string
						strInsert = "Insert into max_adm.LDLTCheckList (PatientID,ReferralID"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & "," &CStr(Request.QueryString("Referral")) & " "


						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = conn_max
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
					
					End If
					
					objRS.Close
					Set objRS = Nothing


		If Request.Form("Action") = "Update" Then

				'Set required variables
				adCmdText = 1
				
				'Start building the SQL string to update insurance table
					strSQL = "UPDATE DonorClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", ABO = '" & Cstr(Request.Form("txtABO")) & "'"
					strSQL = strSQL & ", Rh = '"& Cstr(Request.Form("txtRh")) & "'"
					
					If Len(Request.Form("txtCmHeight"))=0 Then
						strSQL = strSQL & ", inHeight = Null"
						strSQL = strSQL & ", ftHeight = Null"
						strSQL = strSQL & ", cmHeight = Null"
					Else
						strSQL = strSQL & ", cmHeight = "& CDbl(Request.Form("txtCmHeight"))
						strSQL = strSQL & ", ftHeight = " &CInt(Fix(Request.Form("txtCmHeight") / 30.48))
						strSQL = strSQL & ", inHeight = " &CInt(((Request.Form("txtCmHeight") /30.48)-Fix(Request.Form("txtCmHeight") / 30.48))*12)

					End If
					If Len(Request.Form("txtKgWeight"))=0 Then
						strSQL = strSQL & ", lbsWeight = Null"
						strSQL = strSQL & ", kgWeight = Null"
						strSQL = strSQL & ", BMI = Null"
					Else
						strSQL = strSQL & ", kgWeight = "& CDbl(Request.Form("txtKgWeight"))
						strSQL = strSQL & ", lbsWeight = " &CInt(Request.Form("txtKgWeight")*2.20462262185)
						If Len(Request.Form("txtCmHeight"))=0 Then
						strSQL = strSQL & ", BMI = Null"
						Else
							strSQL = strSQL & ", BMI = " &CDbl(Request.Form("txtKgWeight")/Request.Form("txtCmHeight")/Request.Form("txtCmHeight")*10000)
						End If
					End If
					strSQL = strSQL & ", HLAA1 = '" &Cstr(Request.Form("txtHLAA1"))& "' "
					strSQL = strSQL & ", HLAA2 = '" &Cstr(Request.Form("txtHLAA2")) & "' "
					strSQL = strSQL & ", HLAB1 = '"&Cstr(Request.Form("txtHLAB1")) & "' "
					strSQL = strSQL & ", HLAB2 = '" &Cstr(Request.Form("txtHLAB2")) & "' "
					strSQL = strSQL & ", HLADR1 = '"& Cstr(Request.Form("txtHLADR1")) & "' "
					strSQL = strSQL & ", HLADR2 = '" &Cstr(Request.Form("txtHLADR2")) & "' "
					strSQL = strSQL & ", HLADQ1 = '" &Cstr(Request.Form("txtHLADQ1")) & "' "
					strSQL = strSQL & ", HLADQ2 = '" &Cstr(Request.Form("txtHLADQ2")) & "' "
					strSQL = strSQL & ", HLACW1 = '" &Cstr(Request.Form("txtHLACW1")) & "' "
					strSQL = strSQL & ", HLACW2 = '" &Cstr(Request.Form("txtHLACW2")) & "' "
					strSQL = strSQL & ", HLABW4 = '" &Cstr(Request.Form("txtHLABW4")) & "' "
					strSQL = strSQL & ", HLABW6 = '" &Cstr(Request.Form("txtHLABW6")) & "' "
					strSQL = strSQL & ", HLADR345_1 = '"& Cstr(Request.Form("txtHLADR345_1")) & "' "
					strSQL = strSQL & ", HLADR345_2 = '"& Cstr(Request.Form("txtHLADR345_2")) & "' "
					
					strSQL = strSQL & ", HBcAb = '" &Cstr(Request.Form("txtHBcAb")) & "'"
					strSQL = strSQL & ", HCVRNA = '" &Cstr(Request.Form("txtHCVRNA")) & "'"
					strSQL = strSQL & ", HBsAg = '" &Cstr(Request.Form("txtHBsAg")) & "'"
					strSQL = strSQL & ", HBVNAT = '" &Cstr(Request.Form("txtHBVNAT")) & "'"
					strSQL = strSQL & ", HCAb = '" &Cstr(Request.Form("txtHCAb")) & "'"
					strSQL = strSQL & ", HCVNAT = '" &Cstr(Request.Form("txtHCVNAT")) & "'"
					strSQL = strSQL & ", HIVScreening = '" & Cstr(Request.Form("txtHIVScreening")) & "'"
					strSQL = strSQL & ", HIVNAT = '" &Cstr(Request.Form("txtHIVNAT")) & "'"
					strSQL = strSQL & ", HealthInsName = '"& Cstr(newstr(Request.Form("txtHealthInsName"))) & "'"
					strSQL = strSQL & ", FamMedHx = '" &Cstr(newstr(Request.Form("txtFamMedHx"))) & "'"
					strSQL = strSQL & ", PsySocial = '"& Cstr(newstr(Request.Form("txtPsySocial"))) & "'"
					strSQL = strSQL & ", PatientMedHx = '"& Cstr(newstr(Request.Form("txtPatientMedHx"))) & "'"
					strSQL = strSQL & ", Allergies = '"& Cstr(newstr(Request.Form("txtAllergies"))) & "'"
					strSQL = strSQL & ", Surgeries = '"& Cstr(newstr(Request.Form("txtSurgeries"))) & "'"
					strSQL = strSQL & ", Medications = '"& Cstr(newstr(Request.Form("txtMedications"))) & "'"
					If Len(Request.Form("txtRepeatCOVIDPCRDate"))=0 Then
						strSQL = strSQL & ", RepeatCOVIDPCRDate = Null"
					Else
						strSQL = strSQL & ", RepeatCOVIDPCRDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtRepeatCOVIDPCRDate")) & "'"
					End If
					strSQL = strSQL & ", RepeatCOVIDPCR = '" &Cstr(Request.Form("txtRepeatCOVIDPCR")) & "'"
					
					strSQL = strSQL & ", RepeatHBsAg = '" &Cstr(Request.Form("txtRepeatHBsAg")) & "'"
					If Len(Request.Form("txtRepeatHBsAgDate"))=0 Then
						strSQL = strSQL & ", RepeatHBsAgDate = Null"
					Else
						strSQL = strSQL & ", RepeatHBsAgDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtRepeatHBsAgDate")) & "'"
					End If
					
					strSQL = strSQL & ", RepeatHBcAb = '" &Cstr(Request.Form("txtRepeatHBcAb")) & "'"
					If Len(Request.Form("txtRepeatHBcAbDate"))=0 Then
						strSQL = strSQL & ", RepeatHBcAbDate = Null"
					Else
						strSQL = strSQL & ", RepeatHBcAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtRepeatHBcAbDate")) & "'"
					End If
					
					strSQL = strSQL & ", RepeatHBVNAT = '" &Cstr(Request.Form("txtRepeatHBVNAT")) & "'"
					If Len(Request.Form("txtRepeatHBVNATDate"))=0 Then
						strSQL = strSQL & ", RepeatHBVNATDate = Null"
					Else
						strSQL = strSQL & ", RepeatHBVNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtRepeatHBVNATDate")) & "'"
					End If
					
					strSQL = strSQL & ", RepeatHCVRNA = '" &Cstr(Request.Form("txtRepeatHCVRNA")) & "'"
					If Len(Request.Form("txtRepeatHCVRNADate"))=0 Then
						strSQL = strSQL & ", RepeatHCVRNADate = Null"
					Else
						strSQL = strSQL & ", RepeatHCVRNADate = '"
						strSQL = strSQL & Cstr(Request.Form("txtRepeatHCVRNADate")) & "'"
					End If
					
					strSQL = strSQL & ", RepeatHCAb = '" &Cstr(Request.Form("txtRepeatHCAb")) & "'"
					If Len(Request.Form("txtRepeatHCAbDate"))=0 Then
						strSQL = strSQL & ", RepeatHCAbDate = Null"
					Else
						strSQL = strSQL & ", RepeatHCAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtRepeatHCAbDate")) & "'"
					End If
					
										
					strSQL = strSQL & ", RepeatHCVNAT = '" &Cstr(Request.Form("txtRepeatHCVNAT")) & "'"
					If Len(Request.Form("txtRepeatHCVNATDate"))=0 Then
						strSQL = strSQL & ", RepeatHCVNATDate = Null"
					Else
						strSQL = strSQL & ", RepeatHCVNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtRepeatHCVNATDate")) & "'"
					End If
					
					strSQL = strSQL & ", RepeatHIVNAT = '" &Cstr(Request.Form("txtRepeatHIVNAT")) & "'"
					If Len(Request.Form("txtRepeatHIVNATDate"))=0 Then
						strSQL = strSQL & ", RepeatHIVNATDate = Null"
					Else
						strSQL = strSQL & ", RepeatHIVNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtRepeatHIVNATDate")) & "'"
					End If
					
					strSQL = strSQL & ", RepeatHIVScreening = '" &Cstr(Request.Form("txtRepeatHIVScreening")) & "'"
					If Len(Request.Form("txtRepeatHIVScreeningDate"))=0 Then
						strSQL = strSQL & ", RepeatHIVScreeningDate = Null"
					Else
						strSQL = strSQL & ", RepeatHIVScreeningDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtRepeatHIVScreeningDate")) & "'"
					End If
					
					strSQL = strSQL & ", RepeatWestNileNAT = '" &Cstr(Request.Form("txtRepeatWestNileNAT")) & "'"
					If Len(Request.Form("txtRepeatWestNileNATDate"))=0 Then
						strSQL = strSQL & ", RepeatWestNileNATDate = Null"
					Else
						strSQL = strSQL & ", RepeatWestNileNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtRepeatWestNileNATDate")) & "'"
					End If
					
					strSQL = strSQL & ", Alpha1Antitrypsin = '" &Cstr(Request.Form("txtAlpha1Antitrypsin")) & "'"
					If Len(Request.Form("txtAlpha1AntitrypsinDate"))=0 Then
						strSQL = strSQL & ", Alpha1AntitrypsinDate = Null"
					Else
						strSQL = strSQL & ", Alpha1AntitrypsinDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtAlpha1AntitrypsinDate")) & "'"
					End If
					
					strSQL = strSQL & ", FactorV = '" &Cstr(Request.Form("txtFactorV")) & "'"
					If Len(Request.Form("txtFactorVDate"))=0 Then
						strSQL = strSQL & ", FactorVDate = Null"
					Else
						strSQL = strSQL & ", FactorVDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtFactorVDate")) & "'"
					End If
					
					strSQL = strSQL & ", Prothrombin = '" &Cstr(Request.Form("txtProthrombin")) & "'"
					If Len(Request.Form("txtProthrombinDate"))=0 Then
						strSQL = strSQL & ", ProthrombinDate = Null"
					Else
						strSQL = strSQL & ", ProthrombinDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtProthrombinDate")) & "'"
					End If
					
					If Request.Form("txtPHSIncrRiskDonor")=1 Then
					strSQL = strSQL & ", PHSIncrRiskDonor = 1 "
					Else strSQL = strSQL & ", PHSIncrRiskDonor = 0 "
					End If


					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = conn_max
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing
					
					
					'Start building the SQL string to update insurance table
						strSQL = "UPDATE WorkupDonor SET "

						'Add the value to the SQL string
						strSQL = strSQL & " ReferralID = '"& Cstr(Request.QueryString ("Referral"))&"'"

						If Request.Form("txtConsentSignedNA")=1 Then
					    strSQL = strSQL & ", ConsentSignedNA = 1 "
					    Else strSQL = strSQL & ", ConsentSignedNA = 0 "
					    End If
					    
					    If Request.Form("txtSCSignedNA")=1 Then
					    strSQL = strSQL & ", SCSignedNA = 1 "
					    Else strSQL = strSQL & ", SCSignedNA = 0 "
					    End If
					    
					    If Request.Form("txtSurgeonVisitNA")=1 Then
					    strSQL = strSQL & ", SurgeonVisitNA = 1"
					    Else strSQL = strSQL & ", SurgeonVisitNA = 0"
					    End If
					    If Len(Request.Form("txtSurgeonAppointDate"))=0 Then
						    strSQL = strSQL & ", SurgeonAppointDate = Null"
					    Else
					    strSQL = strSQL & ", SurgeonAppointDate = '"& Cstr(Request.Form("txtSurgeonAppointDate")) & "'"
					    End If
						

						'Set the Where clause
						strSQL = strSQL & " Where (ReferralID =" &Request.QueryString("Referral")&") "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = conn_max
						objCmd3.CommandText = strSQL
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing
						
						
						
						'Start building the SQL string to update insurance table
						strSQL = "UPDATE max_adm.LDLTCheckList SET "

						'Add the value to the SQL string
						strSQL = strSQL & " LastUpdated = '"&UserRS("UserName")&" "&Cstr(Date) & "'"

						If Request.Form("txtBT_Q1")=1 Then
					    strSQL = strSQL & ", BT_Q1 = 1 "
					    Else strSQL = strSQL & ", BT_Q1 = 0 "
					    End If
					    
					    If Request.Form("txtBT_Q2")=1 Then
					    strSQL = strSQL & ", BT_Q2 = 1 "
					    Else strSQL = strSQL & ", BT_Q2 = 0 "
					    End If
					    
					    If Request.Form("txtBBC_Q1")=1 Then
					    strSQL = strSQL & ", BBC_Q1 = 1 "
					    Else strSQL = strSQL & ", BBC_Q1 = 0 "
					    End If
					    
					    If Request.Form("txtBCP_Q1")=1 Then
					    strSQL = strSQL & ", BCP_Q1 = 1 "
					    Else strSQL = strSQL & ", BCP_Q1 = 0 "
					    End If
					    
					    If Request.Form("txtBCP_Q2")=1 Then
					    strSQL = strSQL & ", BCP_Q2 = 1 "
					    Else strSQL = strSQL & ", BCP_Q2 = 0 "
					    End If
					    
					    If Request.Form("txtBCP_Q3")=1 Then
					    strSQL = strSQL & ", BCP_Q3 = 1 "
					    Else strSQL = strSQL & ", BCP_Q3 = 0 "
					    End If
					    
					    If Request.Form("txtBC_Q1")=1 Then
					    strSQL = strSQL & ", BC_Q1 = 1 "
					    Else strSQL = strSQL & ", BC_Q1 = 0 "
					    End If
					    
					    If Request.Form("txtBC_Q2")=1 Then
					    strSQL = strSQL & ", BC_Q2 = 1 "
					    Else strSQL = strSQL & ", BC_Q2 = 0 "
					    End If
					    
					    If Request.Form("txtBC_Q3")=1 Then
					    strSQL = strSQL & ", BC_Q3 = 1 "
					    Else strSQL = strSQL & ", BC_Q3 = 0 "
					    End If
					    
					    If Request.Form("txtBC_Q4")=1 Then
					    strSQL = strSQL & ", BC_Q4 = 1 "
					    Else strSQL = strSQL & ", BC_Q4 = 0 "
					    End If
					    
					    If Request.Form("txtBC_Q5")=1 Then
					    strSQL = strSQL & ", BC_Q5 = 1 "
					    Else strSQL = strSQL & ", BC_Q5 = 0 "
					    End If
					    
					    If Request.Form("txtHT_Q1")=1 Then
					    strSQL = strSQL & ", HT_Q1 = 1 "
					    Else strSQL = strSQL & ", HT_Q1 = 0 "
					    End If
					    
					    If Request.Form("txtHT_Q2")=1 Then
					    strSQL = strSQL & ", HT_Q2 = 1 "
					    Else strSQL = strSQL & ", HT_Q2 = 0 "
					    End If
					    
					    If Request.Form("txtHT_Q3")=1 Then
					    strSQL = strSQL & ", HT_Q3 = 1 "
					    Else strSQL = strSQL & ", HT_Q3 = 0 "
					    End If
					    
					    If Request.Form("txtHT_Q4")=1 Then
					    strSQL = strSQL & ", HT_Q4 = 1 "
					    Else strSQL = strSQL & ", HT_Q4 = 0 "
					    End If
					    
					    If Request.Form("txtHT_Q5")=1 Then
					    strSQL = strSQL & ", HT_Q5 = 1 "
					    Else strSQL = strSQL & ", HT_Q5 = 0 "
					    End If
					    
					    If Request.Form("txtHT_Q6")=1 Then
					    strSQL = strSQL & ", HT_Q6 = 1 "
					    Else strSQL = strSQL & ", HT_Q6 = 0 "
					    End If
					    
					    If Request.Form("txtAM_Q1")=1 Then
					    strSQL = strSQL & ", AM_Q1 = 1 "
					    Else strSQL = strSQL & ", AM_Q1 = 0 "
					    End If
					    
					    If Request.Form("txtAM_Q2")=1 Then
					    strSQL = strSQL & ", AM_Q2 = 1 "
					    Else strSQL = strSQL & ", AM_Q2 = 0 "
					    End If
					    
					    If Request.Form("txtAM_Q3")=1 Then
					    strSQL = strSQL & ", AM_Q3 = 1 "
					    Else strSQL = strSQL & ", AM_Q3 = 0 "
					    End If
					    
					    If Request.Form("txtAM_Q4")=1 Then
					    strSQL = strSQL & ", AM_Q4 = 1 "
					    Else strSQL = strSQL & ", AM_Q4 = 0 "
					    End If
					    
					    If Request.Form("txtAM_Q5")=1 Then
					    strSQL = strSQL & ", AM_Q5 = 1 "
					    Else strSQL = strSQL & ", AM_Q5 = 0 "
					    End If
					    
					    If Request.Form("txtMGT_Q1")=1 Then
					    strSQL = strSQL & ", MGT_Q1 = 1 "
					    Else strSQL = strSQL & ", MGT_Q1 = 0 "
					    End If
					    
					    If Request.Form("txtMGT_Q2")=1 Then
					    strSQL = strSQL & ", MGT_Q2 = 1 "
					    Else strSQL = strSQL & ", MGT_Q2 = 0 "
					    End If
					    
					     If Request.Form("txtMGT_Q3")=1 Then
					    strSQL = strSQL & ", MGT_Q3 = 1 "
					    Else strSQL = strSQL & ", MGT_Q3 = 0 "
					    End If
					    
					    If Request.Form("txtMGT_Q4")=1 Then
					    strSQL = strSQL & ", MGT_Q4 = 1 "
					    Else strSQL = strSQL & ", MGT_Q4 = 0 "
					    End If
					    
					    If Request.Form("txtMGT_Q5")=1 Then
					    strSQL = strSQL & ", MGT_Q5 = 1 "
					    Else strSQL = strSQL & ", MGT_Q5 = 0 "
					    End If
					    
					    If Request.Form("txtMGT_Q6")=1 Then
					    strSQL = strSQL & ", MGT_Q6 = 1 "
					    Else strSQL = strSQL & ", MGT_Q6 = 0 "
					    End If
					    
					    If Request.Form("txtMGT_Q7")=1 Then
					    strSQL = strSQL & ", MGT_Q7 = 1 "
					    Else strSQL = strSQL & ", MGT_Q7 = 0 "
					    End If
					    
					    If Request.Form("txtMGT_Q8")=1 Then
					    strSQL = strSQL & ", MGT_Q8 = 1 "
					    Else strSQL = strSQL & ", MGT_Q8 = 0 "
					    End If
					    
					    If Request.Form("txtMGT_Q9")=1 Then
					    strSQL = strSQL & ", MGT_Q9 = 1 "
					    Else strSQL = strSQL & ", MGT_Q9 = 0 "
					    End If
					    
					     If Request.Form("txtMGT_Q10")=1 Then
					    strSQL = strSQL & ", MGT_Q10 = 1 "
					    Else strSQL = strSQL & ", MGT_Q10 = 0 "
					    End If
					    
					    If Request.Form("txtMGT_Q11")=1 Then
					    strSQL = strSQL & ", MGT_Q11 = 1 "
					    Else strSQL = strSQL & ", MGT_Q11 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q1")=1 Then
					    strSQL = strSQL & ", ID_Q1 = 1 "
					    Else strSQL = strSQL & ", ID_Q1 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q2")=1 Then
					    strSQL = strSQL & ", ID_Q2 = 1 "
					    Else strSQL = strSQL & ", ID_Q2 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q3")=1 Then
					    strSQL = strSQL & ", ID_Q3 = 1 "
					    Else strSQL = strSQL & ", ID_Q3 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q4")=1 Then
					    strSQL = strSQL & ", ID_Q4 = 1 "
					    Else strSQL = strSQL & ", ID_Q4 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q5")=1 Then
					    strSQL = strSQL & ", ID_Q5 = 1 "
					    Else strSQL = strSQL & ", ID_Q5 = 0 "
					    End If
					    
					     If Request.Form("txtID_Q6")=1 Then
					    strSQL = strSQL & ", ID_Q6 = 1 "
					    Else strSQL = strSQL & ", ID_Q6 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q7")=1 Then
					    strSQL = strSQL & ", ID_Q7 = 1 "
					    Else strSQL = strSQL & ", ID_Q7 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q8")=1 Then
					    strSQL = strSQL & ", ID_Q8 = 1 "
					    Else strSQL = strSQL & ", ID_Q8 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q9")=1 Then
					    strSQL = strSQL & ", ID_Q9 = 1 "
					    Else strSQL = strSQL & ", ID_Q9 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q10")=1 Then
					    strSQL = strSQL & ", ID_Q10 = 1 "
					    Else strSQL = strSQL & ", ID_Q10 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q11")=1 Then
					    strSQL = strSQL & ", ID_Q11 = 1 "
					    Else strSQL = strSQL & ", ID_Q11 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q12")=1 Then
					    strSQL = strSQL & ", ID_Q12 = 1 "
					    Else strSQL = strSQL & ", ID_Q12 = 0 "
					    End If
					    
					     If Request.Form("txtID_Q13")=1 Then
					    strSQL = strSQL & ", ID_Q13 = 1 "
					    Else strSQL = strSQL & ", ID_Q13 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q14")=1 Then
					    strSQL = strSQL & ", ID_Q14 = 1 "
					    Else strSQL = strSQL & ", ID_Q14 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q15")=1 Then
					    strSQL = strSQL & ", ID_Q15 = 1 "
					    Else strSQL = strSQL & ", ID_Q15 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q16")=1 Then
					    strSQL = strSQL & ", ID_Q16 = 1 "
					    Else strSQL = strSQL & ", ID_Q16 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q17")=1 Then
					    strSQL = strSQL & ", ID_Q17 = 1 "
					    Else strSQL = strSQL & ", ID_Q17 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q18")=1 Then
					    strSQL = strSQL & ", ID_Q18 = 1 "
					    Else strSQL = strSQL & ", ID_Q18 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q19")=1 Then
					    strSQL = strSQL & ", ID_Q19 = 1 "
					    Else strSQL = strSQL & ", ID_Q19 = 0 "
					    End If
					    
					     If Request.Form("txtID_Q20")=1 Then
					    strSQL = strSQL & ", ID_Q20 = 1 "
					    Else strSQL = strSQL & ", ID_Q20 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q21")=1 Then
					    strSQL = strSQL & ", ID_Q21 = 1 "
					    Else strSQL = strSQL & ", ID_Q21 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q22")=1 Then
					    strSQL = strSQL & ", ID_Q22 = 1 "
					    Else strSQL = strSQL & ", ID_Q22 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q23")=1 Then
					    strSQL = strSQL & ", ID_Q23 = 1 "
					    Else strSQL = strSQL & ", ID_Q23 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q24")=1 Then
					    strSQL = strSQL & ", ID_Q24 = 1 "
					    Else strSQL = strSQL & ", ID_Q24 = 0 "
					    End If
					    
					    If Request.Form("txtID_Q25")=1 Then
					    strSQL = strSQL & ", ID_Q25 = 1 "
					    Else strSQL = strSQL & ", ID_Q25 = 0 "
					    End If
					    
					    If Request.Form("txtHW_Q1")=1 Then
					    strSQL = strSQL & ", HW_Q1 = 1 "
					    Else strSQL = strSQL & ", HW_Q1 = 0 "
					    End If
					    
					    If Request.Form("txtHW_Q2")=1 Then
					    strSQL = strSQL & ", HW_Q2 = 1 "
					    Else strSQL = strSQL & ", HW_Q2 = 0 "
					    End If
					    
					    If Request.Form("txtHW_Q3")=1 Then
					    strSQL = strSQL & ", HW_Q3 = 1 "
					    Else strSQL = strSQL & ", HW_Q3 = 0 "
					    End If
					    
					    If Request.Form("txtHW_Q4")=1 Then
					    strSQL = strSQL & ", HW_Q4 = 1 "
					    Else strSQL = strSQL & ", HW_Q4 = 0 "
					    End If
					    
					    If Request.Form("txtHW_Q5")=1 Then
					    strSQL = strSQL & ", HW_Q5 = 1 "
					    Else strSQL = strSQL & ", HW_Q5 = 0 "
					    End If
					    
					    If Request.Form("txtHW_Q6")=1 Then
					    strSQL = strSQL & ", HW_Q6 = 1 "
					    Else strSQL = strSQL & ", HW_Q6 = 0 "
					    End If
					    
					    If Request.Form("txtHW_Q7")=1 Then
					    strSQL = strSQL & ", HW_Q7 = 1 "
					    Else strSQL = strSQL & ", HW_Q7 = 0 "
					    End If
					    
					    If Request.Form("txtHW_Q8")=1 Then
					    strSQL = strSQL & ", HW_Q8 = 1 "
					    Else strSQL = strSQL & ", HW_Q8 = 0 "
					    End If
					    
					    If Request.Form("txtHW_Q9")=1 Then
					    strSQL = strSQL & ", HW_Q9 = 1 "
					    Else strSQL = strSQL & ", HW_Q9 = 0 "
					    End If
					    
					    If Request.Form("txtPT_Q1")=1 Then
					    strSQL = strSQL & ", PT_Q1 = 1 "
					    Else strSQL = strSQL & ", PT_Q1 = 0 "
					    End If
					    
					    If Request.Form("txtPT_Q2")=1 Then
					    strSQL = strSQL & ", PT_Q2 = 1 "
					    Else strSQL = strSQL & ", PT_Q2 = 0 "
					    End If
					    
					     If Request.Form("txtURS_Q1")=1 Then
					    strSQL = strSQL & ", URS_Q1 = 1 "
					    Else strSQL = strSQL & ", URS_Q1 = 0 "
					    End If
					    
					    If Request.Form("txtURS_Q2")=1 Then
					    strSQL = strSQL & ", URS_Q2 = 1 "
					    Else strSQL = strSQL & ", URS_Q2 = 0 "
					    End If
					    
					    If Request.Form("txtURS_Q3")=1 Then
					    strSQL = strSQL & ", URS_Q3 = 1 "
					    Else strSQL = strSQL & ", URS_Q3 = 0 "
					    End If
					    
					    
					    
					    If Request.Form("txtCAN_Q1")=1 Then
					    strSQL = strSQL & ", CAN_Q1 = 1 "
					    Else strSQL = strSQL & ", CAN_Q1 = 0 "
					    End If
					    
					    If Request.Form("txtCAN_Q2")=1 Then
					    strSQL = strSQL & ", CAN_Q2 = 1 "
					    Else strSQL = strSQL & ", CAN_Q2 = 0 "
					    End If
					    
					     If Request.Form("txtCAN_Q3")=1 Then
					    strSQL = strSQL & ", CAN_Q3 = 1 "
					    Else strSQL = strSQL & ", CAN_Q3 = 0 "
					    End If
					    
					    If Request.Form("txtCAN_Q4")=1 Then
					    strSQL = strSQL & ", CAN_Q4 = 1 "
					    Else strSQL = strSQL & ", CAN_Q4 = 0 "
					    End If
					    
					    If Request.Form("txtCAN_Q5")=1 Then
					    strSQL = strSQL & ", CAN_Q5 = 1 "
					    Else strSQL = strSQL & ", CAN_Q5 = 0 "
					    End If
					    
					    If Request.Form("txtCAN_Q6")=1 Then
					    strSQL = strSQL & ", CAN_Q6 = 1 "
					    Else strSQL = strSQL & ", CAN_Q6 = 0 "
					    End If
					    
					    If Request.Form("txtCAN_Q7")=1 Then
					    strSQL = strSQL & ", CAN_Q7 = 1 "
					    Else strSQL = strSQL & ", CAN_Q7 = 0 "
					    End If
					    
					    If Request.Form("txtCAN_Q8")=1 Then
					    strSQL = strSQL & ", CAN_Q8 = 1 "
					    Else strSQL = strSQL & ", CAN_Q8 = 0 "
					    End If
					    
					     If Request.Form("txtCAN_Q9")=1 Then
					    strSQL = strSQL & ", CAN_Q9 = 1 "
					    Else strSQL = strSQL & ", CAN_Q9 = 0 "
					    End If
					    
					    If Request.Form("txtCAN_Q10")=1 Then
					    strSQL = strSQL & ", CAN_Q10 = 1 "
					    Else strSQL = strSQL & ", CAN_Q10 = 0 "
					    End If
					    
					    If Request.Form("txtCAN_Q11")=1 Then
					    strSQL = strSQL & ", CAN_Q11 = 1 "
					    Else strSQL = strSQL & ", CAN_Q11 = 0 "
					    End If
					    
					    If Request.Form("txtCR_Q1")=1 Then
					    strSQL = strSQL & ", CR_Q1 = 1 "
					    Else strSQL = strSQL & ", CR_Q1 = 0 "
					    End If
					    
					    If Request.Form("txtCR_Q2")=1 Then
					    strSQL = strSQL & ", CR_Q2 = 1 "
					    Else strSQL = strSQL & ", CR_Q2 = 0 "
					    End If
					    
					    If Request.Form("txtCR_Q3")=1 Then
					    strSQL = strSQL & ", CR_Q3 = 1 "
					    Else strSQL = strSQL & ", CR_Q3 = 0 "
					    End If
					    
					     If Request.Form("txtPC_Q1")=1 Then
					    strSQL = strSQL & ", PC_Q1 = 1 "
					    Else strSQL = strSQL & ", PC_Q1 = 0 "
					    End If
					    
					    If Request.Form("txtPC_Q2")=1 Then
					    strSQL = strSQL & ", PC_Q2 = 1 "
					    Else strSQL = strSQL & ", PC_Q2 = 0 "
					    End If
					    
					    If Request.Form("txtLB_Q1")=1 Then
					    strSQL = strSQL & ", LB_Q1 = 1 "
					    Else strSQL = strSQL & ", LB_Q1 = 0 "
					    End If
					    
					     If Request.Form("txtHI_Q1")=1 Then
					    strSQL = strSQL & ", HI_Q1 = 1 "
					    Else strSQL = strSQL & ", HI_Q1 = 0 "
					    End If
					    
					    If Request.Form("txtHI_Q2")=1 Then
					    strSQL = strSQL & ", HI_Q2 = 1 "
					    Else strSQL = strSQL & ", HI_Q2 = 0 "
					    End If
					    
					    If Request.Form("txtCO_Q1")=1 Then
					    strSQL = strSQL & ", CO_Q1 = 1 "
					    Else strSQL = strSQL & ", CO_Q1 = 0 "
					    End If
					    
					     If Request.Form("txtCO_Q2")=1 Then
					    strSQL = strSQL & ", CO_Q2 = 1 "
					    Else strSQL = strSQL & ", CO_Q2 = 0 "
					    End If
					    
					    If Request.Form("txtCO_Q3")=1 Then
					    strSQL = strSQL & ", CO_Q3 = 1 "
					    Else strSQL = strSQL & ", CO_Q3 = 0 "
					    End If
					    
					    If Request.Form("txtCO_Q4")=1 Then
					    strSQL = strSQL & ", CO_Q4 = 1 "
					    Else strSQL = strSQL & ", CO_Q4 = 0 "
					    End If
					    
					     If Request.Form("txtCO_Q5")=1 Then
					    strSQL = strSQL & ", CO_Q5 = 1 "
					    Else strSQL = strSQL & ", CO_Q5 = 0 "
					    End If
					    
					    If Request.Form("txtCO_Q6")=1 Then
					    strSQL = strSQL & ", CO_Q6 = 1 "
					    Else strSQL = strSQL & ", CO_Q6 = 0 "
					    End If
					    
					    If Request.Form("txtCO_Q7")=1 Then
					    strSQL = strSQL & ", CO_Q7 = 1 "
					    Else strSQL = strSQL & ", CO_Q7 = 0 "
					    End If
					    
					     If Request.Form("txtCO_Q8")=1 Then
					    strSQL = strSQL & ", CO_Q8 = 1 "
					    Else strSQL = strSQL & ", CO_Q8 = 0 "
					    End If
					    
					    If Request.Form("txtCON_Q1")=1 Then
					    strSQL = strSQL & ", CON_Q1 = 1 "
					    Else strSQL = strSQL & ", CON_Q1 = 0 "
					    End If
					    
					    If Request.Form("txtCON_Q2")=1 Then
					    strSQL = strSQL & ", CON_Q2 = 1 "
					    Else strSQL = strSQL & ", CON_Q2 = 0 "
					    End If
					    
					     If Request.Form("txtCON_Q3")=1 Then
					    strSQL = strSQL & ", CON_Q3 = 1 "
					    Else strSQL = strSQL & ", CON_Q3 = 0 "
					    End If
					    
					    If Request.Form("txtCON_Q4")=1 Then
					    strSQL = strSQL & ", CON_Q4 = 1 "
					    Else strSQL = strSQL & ", CON_Q4 = 0 "
					    End If
					    
					   						

						'Set the Where clause
						strSQL = strSQL & " Where (ReferralID =" &Request.QueryString("Referral")&") "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = conn_max
						objCmd3.CommandText = strSQL
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing
					
					
					
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE IDClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", HBcAb = '" &Cstr(Request.Form("txtHBcAb")) & "'"
					strSQL = strSQL & ", HBsAg = '" &Cstr(Request.Form("txtHBsAg")) & "'"
					strSQL = strSQL & ", HBVNAT = '" &Cstr(Request.Form("txtHBVNAT")) & "'"
					strSQL = strSQL & ", HCAb = '" &Cstr(Request.Form("txtHCAb")) & "'"
					strSQL = strSQL & ", HCVRNA = '" &Cstr(Request.Form("txtHCVRNA")) & "'"
					
					strSQL = strSQL & ", HCVNAT = '" &Cstr(Request.Form("txtHCVNAT")) & "'"
					strSQL = strSQL & ", HIVScreening = '" & Cstr(Request.Form("txtHIVScreening")) & "'"
					strSQL = strSQL & ", HIVNAT = '" &Cstr(Request.Form("txtHIVNAT")) & "'"
					strSQL = strSQL & ", COVIDPCR = '" &Cstr(Request.Form("txtCOVIDPCR")) & "'"
					strSQL = strSQL & ", WestNileNAT = '" &Cstr(Request.Form("txtWestNileNAT")) & "'"
					If Len(Request.Form("txtHCVRNADate"))=0 Then
						strSQL = strSQL & ", HCVRNADate = Null"
					Else
						strSQL = strSQL & ", HCVRNADate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHCVRNADate")) & "'"
					End If
					If Len(Request.Form("txtHBcAbDate"))=0 Then
						strSQL = strSQL & ", HBcAbDate = Null"
					Else
						strSQL = strSQL & ", HBcAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBcAbDate")) & "'"
					End If
					If Len(Request.Form("txtHBsAgDate"))=0 Then
						strSQL = strSQL & ", HBsAgDate = Null"
					Else
						strSQL = strSQL & ", HBsAgDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBsAgDate")) & "'"
					End If
					If Len(Request.Form("txtHBVNATDate"))=0 Then
						strSQL = strSQL & ", HBVNATDate = Null"
					Else
						strSQL = strSQL & ", HBVNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBVNATDate")) & "'"
					End If
					If Len(Request.Form("txtHCAbDate"))=0 Then
						strSQL = strSQL & ", HCAbDate = Null"
					Else
						strSQL = strSQL & ", HCAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHCAbDate")) & "'"
					End If
					If Len(Request.Form("txtHCVNATDate"))=0 Then
						strSQL = strSQL & ", HCVNATDate = Null"
					Else
						strSQL = strSQL & ", HCVNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHCVNATDate")) & "'"
					End If
					If Len(Request.Form("txtHIVNATDate"))=0 Then
						strSQL = strSQL & ", HIVNATDate = Null"
					Else
						strSQL = strSQL & ", HIVNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHIVNATDate")) & "'"
					End If
					If Len(Request.Form("txtHIVScreeningDate"))=0 Then
						strSQL = strSQL & ", HIVScreeningDate = Null"
					Else
						strSQL = strSQL & ", HIVScreeningDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHIVScreeningDate")) & "'"
					End If
					If Len(Request.Form("txtWestNileNATDate"))=0 Then
						strSQL = strSQL & ", WestNileNATDate = Null"
					Else
						strSQL = strSQL & ", WestNileNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtWestNileNATDate")) & "'"
					End If
					If Len(Request.Form("txtCOVIDPCRDate"))=0 Then
						strSQL = strSQL & ", COVIDPCRDate = Null"
					Else
						strSQL = strSQL & ", COVIDPCRDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCOVIDPCRDate")) & "'"
					End If
					
					
					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = conn_max
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing
					
					
					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				    objRS1.Open "Select * from AdditionalStudies where  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        
				        Do While not objRS1.EOF
					
						'Start building the SQL string to update insurance table
						strSQL = "UPDATE AdditionalStudies SET "

						'Add the value to the SQL string
						strSQL = strSQL & " ReferralID = '"& Cstr(Request.QueryString ("Referral"))&"'"

						If Len(Request.Form("txtDate"&objRS1("StudyID")))=0 Then
							strSQL = strSQL & ", StudyDate = Null"
						Else
							strSQL = strSQL & ", StudyDate = '"& Cstr(Request.Form("txtDate"&objRS1("StudyID")))&"'"
						End If
						
						strSQL = strSQL & ", Findings = '"& Cstr(newstr(Request.Form("txtFindings"&objRS1("StudyID"))))&"'"
						strSQL = strSQL & ", MDReviews = '"& Cstr(newstr(Request.Form("txtMDReviews"&objRS1("StudyID"))))&"'"
						

						'Set the Where clause
						strSQL = strSQL & " Where (StudyID =" & objRS1("StudyID")&") "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = conn_max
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
					
					 Dim StudyList(12)
				    	  	                
				    	                    StudyList(0) = array("CXR")
											StudyList(1) = array("EKG")
											StudyList(2) = array("CT")
											StudyList(3) = array("CTAbdomen")
											StudyList(4) = array("ECHO")
											StudyList(5) = array("Colonoscopy")
											StudyList(6) = array("CTA")
											StudyList(7) = array("CTChest")
											StudyList(8) = array("MRI")
											StudyList(9) = array("PFT")
											StudyList(10) = array("Biopsy")
											StudyList(11) = array("Mammogram")
											StudyList(12) = array("PSA")
					FOR EACH item in StudyList
					If Len(Request.Form("txtNew"&item(0)&"Date"))>0 or Len(Request.Form("txtNew"&item(0)&"Findings"))>0 or Len(Request.Form("txtNew"&item(0)&"MDReviews"))>0 Then

					'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = conn_max
						If  Len(Request.Form("txtNew"&item(0)&"Date"))>0 then
						objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study, StudyDate,Findings, MDReviews) Values (" &CStr(Request.QueryString("Referral")) & ", '"&CSTR(item(0))&"','" & Cstr(Request.Form("txtNew"&item(0)&"Date"))&"', '" & Cstr(Request.Form("txtNew"&item(0)&"Findings"))&"','" & Cstr(Request.Form("txtNew"&item(0)&"MDReviews"))&"' )"
						Else
						objCmd.CommandText = "Insert into AdditionalStudies (ReferralID, Study, Findings, MDReviews) Values (" &CStr(Request.QueryString("Referral")) & ", '"&CSTR(item(0))&"','" & Cstr(Request.Form("txtNew"&item(0)&"Findings"))&"','" & Cstr(Request.Form("txtNew"&item(0)&"MDReviews"))&"' )"
						End if
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
						
                      End If
			        Next						
											
					
					If Len(Request.Form("txtNewPapSmearDate"))>0 or Len(Request.Form("txtNewPapSmearFindings"))>0 or Len(Request.Form("txtNewPapSmearMDReviews"))>0 Then

						'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", 'Pap Smear' "

						If Len(Request.Form("txtNewPapSmearDate"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewPapSmearDate"))&"' "
						End If

						strInsert = strInsert & ", Findings"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewPapSmearFindings")))&"' "
																				
                        strInsert = strInsert & ", MDReviews"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewPapSmearMDReviews")))&"' "
						

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = conn_max
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
						
				End if
				
				If Len(Request.Form("txtNewCardiacStressDate"))>0 or Len(Request.Form("txtNewCardiacStressFindings"))>0 or Len(Request.Form("txtNewCardiacStressMDReviews"))>0 Then

						'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", 'Cardiac Stress' "

						If Len(Request.Form("txtNewCardiacStressDate"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewCardiacStressDate"))&"' "
						End If

						strInsert = strInsert & ", Findings"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewCardiacStressFindings")))&"' "
																				
                        strInsert = strInsert & ", MDReviews"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewCardiacStressMDReviews")))&"' "
						

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = conn_max
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
						
				End if
				
				If  Len(Request.Form("txtNewOther"))>0 or Len(Request.Form("txtNewOtherDate"))>0 or Len(Request.Form("txtNewOtherFindings"))>0 or Len(Request.Form("txtNewOtherMDReviews"))>0 Then

						'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", 'Other' "
						
						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "

						If Len(Request.Form("txtNewOtherDate"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherDate"))&"' "
						End If

						strInsert = strInsert & ", Findings"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOtherFindings")))&"' "
																				
                        strInsert = strInsert & ", MDReviews"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOtherMDReviews")))&"' "
						

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = conn_max
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
						
				End if
				
				
				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				    objRS1.Open "Select * from CommitteeConf  where  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        
				        Do While not objRS1.EOF
				        
					    If Len(Request.Form("txtCommittee"&objRS1("ConfID")))>0 Then
					    
						'Start building the SQL string to update insurance table
						strSQL = "UPDATE CommitteeConf  SET "

						'Add the value to the SQL string
						strSQL = strSQL & " ReferralID = '"& Cstr(Request.QueryString ("Referral"))&"'"
                        strSQL = strSQL & ", Committee = '"& Cstr(Request.Form("txtCommittee"&objRS1("ConfID")))&"'"
						strSQL = strSQL & ", CommComments = '"& Cstr(newstr(Request.Form("txtCommComments"&objRS1("ConfID"))))&"'"
						
						'Set the Where clause
						strSQL = strSQL & " Where (ConfID =" & objRS1("ConfID")&") "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = conn_max
						objCmd3.CommandText = strSQL
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing
						End If 
						
						objRS1.MoveNext
					    Loop
				   
					objRS1.Close
					Set objRS1 = Nothing
					
				 If Len(Request.Form("txtNewCommittee"))>0 Then
				        'Start building the SQL string
						strInsert = "Insert into CommitteeConf (ReferralID, Committee"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", '" & Cstr(newstr(Request.Form("txtNewCommittee")))&"' "
						
						strInsert = strInsert & ", CommComments"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewCommComments")))&"' "
																				
                       
						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = conn_max
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
				 
				 
				 
				 End if
				
				
		End If		


' *******************************************************************************************************
' * Step1: Display the activation sheet for living liver donor
' *******************************************************************************************************

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qDonorPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", conn_max, 1, 3


					MRN = "U"&Replace(objRS("HospitalNum"),"-","")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
						conn_mind.Open Session("conn_mind")
						Set conn_mindh = Server.CreateObject("ADODB.Connection")
						conn_mindh.Open Session("conn_mindh")
					%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
					    <td><form target="report"  action="LLCommitteeFormPreview.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form3">
					<input type=submit name=btnSubmit value="Preview Living Donor Medical Workup"></form>
					</td> 
						<td align=center><p><font face="Arial Black" color="#191995" size=+1>UWMC Living Liver Donor Medical Workup</font></td>
                        <td>
					<form target="report"  action="LLChecklistPreview.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
					<input type=submit name=btnSubmit value="Preview Living Donor Checklist"></form></td>    
					</tr>

					</table>
						<hr color="#191995">
						<form action="LLCommitteeForm.asp?Referral=<%=objRS("ReferralID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><font size=+1 >Patient: <b><%=objRS("LastName")&", "& objRS("FirstName")&" "& objRS("MiddleName")%></b></font></td>
							<td align="right"><font size=-1><b>Living Donor Sex: </b><%If objRS("Gender")="M" then response.Write "Male"%><%If objRS("Gender")="F" then response.Write "Female"%></td>
						</tr>

						<tr>
							<td ><font size=+1>Hospital #: <b>U<%=objRS("HospitalNum")%></b></td>
							<td align="right"><font size=-1><b>Living Donor Race/Ethnicity: </b><%=objRS("Race")&", "&objRS("Ethnicity")%></td>
						</tr>
						<tr>
							<td ></td>
							<td align="right"><font size=-1><b>Living Donor Age: </b><%=objRS("RecipientAge")%> years, DOB: <%=objRS("DOB")%></td>
						</tr>
						
						<tr><td colspan="2" align="center"><font size=-1><b>Primary Diagnosis: </b>Living Liver Donor
						</td>
							</tr>
					</table>
					<hr>
					<%						
				Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				objRS2.Open "Select* from qPotentialRecipient where (DonorPatientID=" & Request.QueryString ("ID")&") order by ReferralID desc", conn_max, 1, 3

               
					if not objRS2.EOF then%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<%if objRS2("FirstName")="Recipient" then %>
						<tr>
							<td><font size=-1 ><i>Intended Recipient: <%=objRS2("ChildRecName")%> (Children's Hospital)</i></font></td>
							<td align="left"><font size=-1 ><i>Recipient Age: <%=objRS2("ChildRecAge")%></i></font></td>
							<td></td>
						</tr>
						<%else %>
						<tr>
							<td><font size=-1 ><i>Intended Recipient: <%=objRS2("LastName")&", "& objRS2("FirstName")&" "& objRS2("MiddleName")%></i></font></td>
							<td><font size=-1 ><i>Recipient Age: <%=Left(DateDiff("d",objRS2("DOB"),date())/365.25,2)%> years</i></font></td>
							<td><font size=-1 ><i>Recipient DOB: <%=objRS2("DOB")%></i></font></td>
						</tr>
						<%end if %>
					</table>
					<hr>	
					
					<%End if
					objRS2.Close
					Set objRS2 = Nothing	
					               
					%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
					<tr valign=top>
						<td align = "left"><font size=-1><b>ABO:</b> 
						<Select name=txtABO ID="Select3">
											<Option <% If objRS("ABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS("ABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("ABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("ABO")="AB" Then Response.Write "Selected"%>>AB
											<Option <% If objRS("ABO")="A1" Then Response.Write "Selected"%>>A1
											<Option <% If objRS("ABO")="A2" Then Response.Write "Selected"%>>A2
											<Option <% If objRS("ABO")="A1B" Then Response.Write "Selected"%>>A1B
											<Option <% If objRS("ABO")="A2B" Then Response.Write "Selected"%>>A2B
											</Select>
						<font size=-1><b>Rh:</b> 
							<input type=radio name=txtRh value=POS <% If objRS("Rh")="POS" Then Response.Write "CHECKED"%> ID="Radio1">POS
							<input type=radio name=txtRh value=NEG <% If objRS("Rh")="NEG" Then Response.Write "CHECKED"%> ID="Radio2">NEG
					
					
						<Table border=0 cellpadding="0" cellspacing="0" width="50%">
							<tr>
								<td width="5%"></td>
								<td width="10%">A</td>
								<td width="10%">A</td>
								<td width="10%">B</td>
								<td width="10%">B</td>
								<td width="10%">DRB1</td>
								<td width="10%">DRB1</td>
								<td width="5%">BW4</td>
								<td width="5%">BW6</td>
							</tr>
							<tr>
								<td><b>HLA: </b></td>
								<td><Select name=txtHLAA1 >
											<Option <% If objRS("HLAA1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLAA1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLAA1")="01:01" Then Response.Write "Selected"%>>01:01
											<Option <% If objRS("HLAA1")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLAA1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLAA1")="02:01" Then Response.Write "Selected"%>>02:01
											<Option <% If objRS("HLAA1")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLAA1")="02:03" Then Response.Write "Selected"%>>02:03
											<Option <% If objRS("HLAA1")="02:05" Then Response.Write "Selected"%>>02:05
											<Option <% If objRS("HLAA1")="02:06" Then Response.Write "Selected"%>>02:06
											<Option <% If objRS("HLAA1")="02:07" Then Response.Write "Selected"%>>02:07
											<Option <% If objRS("HLAA1")="02:10" Then Response.Write "Selected"%>>02:10
											<Option <% If objRS("HLAA1")="02:18" Then Response.Write "Selected"%>>02:18
											<Option <% If objRS("HLAA1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLAA1")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLAA1")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLAA1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLAA1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLAA1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLAA1")="11:01" Then Response.Write "Selected"%>>11:01
											<Option <% If objRS("HLAA1")="11:02" Then Response.Write "Selected"%>>11:02
											<Option <% If objRS("HLAA1")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("HLAA1")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("HLAA1")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("HLAA1")="24:02" Then Response.Write "Selected"%>>24:02
											<Option <% If objRS("HLAA1")="24:03" Then Response.Write "Selected"%>>24:03
											<Option <% If objRS("HLAA1")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("HLAA1")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("HLAA1")="26:01" Then Response.Write "Selected"%>>26:01
											<Option <% If objRS("HLAA1")="26:02" Then Response.Write "Selected"%>>26:02
											<Option <% If objRS("HLAA1")="26:03" Then Response.Write "Selected"%>>26:03
											<Option <% If objRS("HLAA1")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("HLAA1")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("HLAA1")="29:01" Then Response.Write "Selected"%>>29:01
											<Option <% If objRS("HLAA1")="29:02" Then Response.Write "Selected"%>>29:02
											<Option <% If objRS("HLAA1")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("HLAA1")="30:01" Then Response.Write "Selected"%>>30:01
											<Option <% If objRS("HLAA1")="30:02" Then Response.Write "Selected"%>>30:02
											<Option <% If objRS("HLAA1")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("HLAA1")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("HLAA1")="32:04" Then Response.Write "Selected"%>>32:04
											<Option <% If objRS("HLAA1")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("HLAA1")="33:01" Then Response.Write "Selected"%>>33:01
											<Option <% If objRS("HLAA1")="33:03" Then Response.Write "Selected"%>>33:03
											<Option <% If objRS("HLAA1")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("HLAA1")="34:01" Then Response.Write "Selected"%>>34:01
											<Option <% If objRS("HLAA1")="34:02" Then Response.Write "Selected"%>>34:02
											<Option <% If objRS("HLAA1")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("HLAA1")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("HLAA1")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("HLAA1")="66:01" Then Response.Write "Selected"%>>66:01
											<Option <% If objRS("HLAA1")="66:02" Then Response.Write "Selected"%>>66:02
											<Option <% If objRS("HLAA1")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("HLAA1")="68:01" Then Response.Write "Selected"%>>68:01
											<Option <% If objRS("HLAA1")="68:02" Then Response.Write "Selected"%>>68:02
											<Option <% If objRS("HLAA1")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("HLAA1")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("HLAA1")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("HLAA1")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("HLAA1")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("HLAA1")="2403" Then Response.Write "Selected"%>>2403
											<Option <% If objRS("HLAA1")="6601" Then Response.Write "Selected"%>>6601
											<Option <% If objRS("HLAA1")="6602" Then Response.Write "Selected"%>>6602
											</Select> </td>
								<td><Select name=txtHLAA2 >
											<Option <% If objRS("HLAA2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLAA2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLAA2")="01:01" Then Response.Write "Selected"%>>01:01
											<Option <% If objRS("HLAA2")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLAA2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLAA2")="02:01" Then Response.Write "Selected"%>>02:01
											<Option <% If objRS("HLAA2")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLAA2")="02:03" Then Response.Write "Selected"%>>02:03
											<Option <% If objRS("HLAA2")="02:05" Then Response.Write "Selected"%>>02:05
											<Option <% If objRS("HLAA2")="02:06" Then Response.Write "Selected"%>>02:06
											<Option <% If objRS("HLAA2")="02:07" Then Response.Write "Selected"%>>02:07
											<Option <% If objRS("HLAA2")="02:10" Then Response.Write "Selected"%>>02:10
											<Option <% If objRS("HLAA2")="02:18" Then Response.Write "Selected"%>>02:18
											<Option <% If objRS("HLAA2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLAA2")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLAA2")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLAA2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLAA2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLAA2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLAA2")="11:01" Then Response.Write "Selected"%>>11:01
											<Option <% If objRS("HLAA2")="11:02" Then Response.Write "Selected"%>>11:02
											<Option <% If objRS("HLAA2")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("HLAA2")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("HLAA2")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("HLAA2")="24:02" Then Response.Write "Selected"%>>24:02
											<Option <% If objRS("HLAA2")="24:03" Then Response.Write "Selected"%>>24:03
											<Option <% If objRS("HLAA2")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("HLAA2")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("HLAA2")="26:01" Then Response.Write "Selected"%>>26:01
											<Option <% If objRS("HLAA2")="26:02" Then Response.Write "Selected"%>>26:02
											<Option <% If objRS("HLAA2")="26:03" Then Response.Write "Selected"%>>26:03
											<Option <% If objRS("HLAA2")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("HLAA2")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("HLAA2")="29:01" Then Response.Write "Selected"%>>29:01
											<Option <% If objRS("HLAA2")="29:02" Then Response.Write "Selected"%>>29:02
											<Option <% If objRS("HLAA2")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("HLAA2")="30:01" Then Response.Write "Selected"%>>30:01
											<Option <% If objRS("HLAA2")="30:02" Then Response.Write "Selected"%>>30:02
											<Option <% If objRS("HLAA2")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("HLAA2")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("HLAA2")="32:04" Then Response.Write "Selected"%>>32:04
											<Option <% If objRS("HLAA2")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("HLAA2")="33:01" Then Response.Write "Selected"%>>33:01
											<Option <% If objRS("HLAA2")="33:03" Then Response.Write "Selected"%>>33:03
											<Option <% If objRS("HLAA2")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("HLAA2")="34:01" Then Response.Write "Selected"%>>34:01
											<Option <% If objRS("HLAA2")="34:02" Then Response.Write "Selected"%>>34:02
											<Option <% If objRS("HLAA2")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("HLAA2")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("HLAA2")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("HLAA2")="66:01" Then Response.Write "Selected"%>>66:01
											<Option <% If objRS("HLAA2")="66:02" Then Response.Write "Selected"%>>66:02
											<Option <% If objRS("HLAA2")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("HLAA2")="68:01" Then Response.Write "Selected"%>>68:01
											<Option <% If objRS("HLAA2")="68:02" Then Response.Write "Selected"%>>68:02
											<Option <% If objRS("HLAA2")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("HLAA2")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("HLAA2")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("HLAA2")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("HLAA2")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("HLAA2")="2403" Then Response.Write "Selected"%>>2403
											<Option <% If objRS("HLAA2")="6601" Then Response.Write "Selected"%>>6601
											<Option <% If objRS("HLAA2")="6602" Then Response.Write "Selected"%>>6602
											</Select> </td>
								<td><Select name=txtHLAB1 >
											<Option <% If objRS("HLAB1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLAB1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLAB1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLAB1")="07:02" Then Response.Write "Selected"%>>07:02
											<Option <% If objRS("HLAB1")="07:03" Then Response.Write "Selected"%>>07:03
											<Option <% If objRS("HLAB1")="07:14" Then Response.Write "Selected"%>>07:14
											<Option <% If objRS("HLAB1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLAB1")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLAB1")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLAB1")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLAB1")="08:04" Then Response.Write "Selected"%>>08:04
											<Option <% If objRS("HLAB1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLAB1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLAB1")="13:01" Then Response.Write "Selected"%>>13:01
											<Option <% If objRS("HLAB1")="13:02" Then Response.Write "Selected"%>>13:02
											<Option <% If objRS("HLAB1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLAB1")="14:01" Then Response.Write "Selected"%>>14:01
											<Option <% If objRS("HLAB1")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLAB1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLAB1")="15:01" Then Response.Write "Selected"%>>15:01
											<Option <% If objRS("HLAB1")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLAB1")="15:03" Then Response.Write "Selected"%>>15:03
											<Option <% If objRS("HLAB1")="15:04" Then Response.Write "Selected"%>>15:04
											<Option <% If objRS("HLAB1")="15:06" Then Response.Write "Selected"%>>15:06
											<Option <% If objRS("HLAB1")="15:07" Then Response.Write "Selected"%>>15:07
											<Option <% If objRS("HLAB1")="15:10" Then Response.Write "Selected"%>>15:10
											<Option <% If objRS("HLAB1")="15:11" Then Response.Write "Selected"%>>15:11
											<Option <% If objRS("HLAB1")="15:12" Then Response.Write "Selected"%>>15:12
											<Option <% If objRS("HLAB1")="15:13" Then Response.Write "Selected"%>>15:13
											<Option <% If objRS("HLAB1")="15:16" Then Response.Write "Selected"%>>15:16
											<Option <% If objRS("HLAB1")="15:17" Then Response.Write "Selected"%>>15:17
											<Option <% If objRS("HLAB1")="15:18" Then Response.Write "Selected"%>>15:18
											<Option <% If objRS("HLAB1")="15:20" Then Response.Write "Selected"%>>15:20
											<Option <% If objRS("HLAB1")="15:21" Then Response.Write "Selected"%>>15:21
											<Option <% If objRS("HLAB1")="15:24" Then Response.Write "Selected"%>>15:24
											<Option <% If objRS("HLAB1")="15:27" Then Response.Write "Selected"%>>15:27
											<Option <% If objRS("HLAB1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLAB1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLAB1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLAB1")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("HLAB1")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("HLAB1")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("HLAB1")="27:03" Then Response.Write "Selected"%>>27:03
											<Option <% If objRS("HLAB1")="27:04" Then Response.Write "Selected"%>>27:04
											<Option <% If objRS("HLAB1")="27:05" Then Response.Write "Selected"%>>27:05
											<Option <% If objRS("HLAB1")="27:06" Then Response.Write "Selected"%>>27:06
											<Option <% If objRS("HLAB1")="27:08" Then Response.Write "Selected"%>>27:08
											<Option <% If objRS("HLAB1")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("HLAB1")="35:01" Then Response.Write "Selected"%>>35:01
											<Option <% If objRS("HLAB1")="35:02" Then Response.Write "Selected"%>>35:02
											<Option <% If objRS("HLAB1")="35:03" Then Response.Write "Selected"%>>35:03
											<Option <% If objRS("HLAB1")="35:08" Then Response.Write "Selected"%>>35:08
											<Option <% If objRS("HLAB1")="35:12" Then Response.Write "Selected"%>>35:12
											<Option <% If objRS("HLAB1")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("HLAB1")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("HLAB1")="38:01" Then Response.Write "Selected"%>>38:01
											<Option <% If objRS("HLAB1")="38:02" Then Response.Write "Selected"%>>38:02
											<Option <% If objRS("HLAB1")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("HLAB1")="39:01" Then Response.Write "Selected"%>>39:01
											<Option <% If objRS("HLAB1")="39:02" Then Response.Write "Selected"%>>39:02
											<Option <% If objRS("HLAB1")="39:04" Then Response.Write "Selected"%>>39:04
											<Option <% If objRS("HLAB1")="39:05" Then Response.Write "Selected"%>>39:05
											<Option <% If objRS("HLAB1")="39:06" Then Response.Write "Selected"%>>39:06
											<Option <% If objRS("HLAB1")="39:13" Then Response.Write "Selected"%>>39:13
											<Option <% If objRS("HLAB1")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("HLAB1")="40:01" Then Response.Write "Selected"%>>40:01
											<Option <% If objRS("HLAB1")="40:02" Then Response.Write "Selected"%>>40:02
											<Option <% If objRS("HLAB1")="40:03" Then Response.Write "Selected"%>>40:03
											<Option <% If objRS("HLAB1")="40:04" Then Response.Write "Selected"%>>40:04
											<Option <% If objRS("HLAB1")="40:05" Then Response.Write "Selected"%>>40:05
											<Option <% If objRS("HLAB1")="40:06" Then Response.Write "Selected"%>>40:06
											<Option <% If objRS("HLAB1")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("HLAB1")="41:01" Then Response.Write "Selected"%>>41:01
											<Option <% If objRS("HLAB1")="41:02" Then Response.Write "Selected"%>>41:02
											<Option <% If objRS("HLAB1")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("HLAB1")="42:01" Then Response.Write "Selected"%>>42:01
											<Option <% If objRS("HLAB1")="42:02" Then Response.Write "Selected"%>>42:02
											<Option <% If objRS("HLAB1")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("HLAB1")="44:02" Then Response.Write "Selected"%>>44:02
											<Option <% If objRS("HLAB1")="44:03" Then Response.Write "Selected"%>>44:03
											<Option <% If objRS("HLAB1")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("HLAB1")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("HLAB1")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("HLAB1")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("HLAB1")="48:01" Then Response.Write "Selected"%>>48:01
											<Option <% If objRS("HLAB1")="48:02" Then Response.Write "Selected"%>>48:02
											<Option <% If objRS("HLAB1")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("HLAB1")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("HLAB1")="50:01" Then Response.Write "Selected"%>>50:01
											<Option <% If objRS("HLAB1")="50:02" Then Response.Write "Selected"%>>50:02
											<Option <% If objRS("HLAB1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLAB1")="51:01" Then Response.Write "Selected"%>>51:01
											<Option <% If objRS("HLAB1")="51:02" Then Response.Write "Selected"%>>51:02
											<Option <% If objRS("HLAB1")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("HLAB1")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLAB1")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("HLAB1")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("HLAB1")="55:01" Then Response.Write "Selected"%>>55:01
											<Option <% If objRS("HLAB1")="55:02" Then Response.Write "Selected"%>>55:02
											<Option <% If objRS("HLAB1")="55:04" Then Response.Write "Selected"%>>55:04
											<Option <% If objRS("HLAB1")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("HLAB1")="56:01" Then Response.Write "Selected"%>>56:01
											<Option <% If objRS("HLAB1")="56:03" Then Response.Write "Selected"%>>56:03
											<Option <% If objRS("HLAB1")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("HLAB1")="57:01" Then Response.Write "Selected"%>>57:01
											<Option <% If objRS("HLAB1")="57:03" Then Response.Write "Selected"%>>57:03
											<Option <% If objRS("HLAB1")="58" Then Response.Write "Selected"%>>58
											<Option <% If objRS("HLAB1")="59" Then Response.Write "Selected"%>>59
											<Option <% If objRS("HLAB1")="60" Then Response.Write "Selected"%>>60
											<Option <% If objRS("HLAB1")="61" Then Response.Write "Selected"%>>61
											<Option <% If objRS("HLAB1")="62" Then Response.Write "Selected"%>>62
											<Option <% If objRS("HLAB1")="63" Then Response.Write "Selected"%>>63
											<Option <% If objRS("HLAB1")="64" Then Response.Write "Selected"%>>64
											<Option <% If objRS("HLAB1")="65" Then Response.Write "Selected"%>>65
											<Option <% If objRS("HLAB1")="67" Then Response.Write "Selected"%>>67
											<Option <% If objRS("HLAB1")="70" Then Response.Write "Selected"%>>70
											<Option <% If objRS("HLAB1")="71" Then Response.Write "Selected"%>>71
											<Option <% If objRS("HLAB1")="72" Then Response.Write "Selected"%>>72
											<Option <% If objRS("HLAB1")="73" Then Response.Write "Selected"%>>73
											<Option <% If objRS("HLAB1")="75" Then Response.Write "Selected"%>>75
											<Option <% If objRS("HLAB1")="76" Then Response.Write "Selected"%>>76
											<Option <% If objRS("HLAB1")="77" Then Response.Write "Selected"%>>77
											<Option <% If objRS("HLAB1")="78" Then Response.Write "Selected"%>>78
											<Option <% If objRS("HLAB1")="81" Then Response.Write "Selected"%>>81
											<Option <% If objRS("HLAB1")="82" Then Response.Write "Selected"%>>82
											<Option <% If objRS("HLAB1")="703" Then Response.Write "Selected"%>>703
											<Option <% If objRS("HLAB1")="804" Then Response.Write "Selected"%>>804
											<Option <% If objRS("HLAB1")="1304" Then Response.Write "Selected"%>>1304
											<Option <% If objRS("HLAB1")="2708" Then Response.Write "Selected"%>>2708
											<Option <% If objRS("HLAB1")="3901" Then Response.Write "Selected"%>>3901
											<Option <% If objRS("HLAB1")="3902" Then Response.Write "Selected"%>>3902
											<Option <% If objRS("HLAB1")="3905" Then Response.Write "Selected"%>>3905
											<Option <% If objRS("HLAB1")="4005" Then Response.Write "Selected"%>>4005
											<Option <% If objRS("HLAB1")="5102" Then Response.Write "Selected"%>>5102
											<Option <% If objRS("HLAB1")="5103" Then Response.Write "Selected"%>>5103
											<Option <% If objRS("HLAB1")="7801" Then Response.Write "Selected"%>>7801
											<Option <% If objRS("HLAB1")="8201" Then Response.Write "Selected"%>>8201
											</Select> </td>
								<td><Select name=txtHLAB2 >
											<Option <% If objRS("HLAB2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLAB2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLAB2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLAB2")="07:02" Then Response.Write "Selected"%>>07:02
											<Option <% If objRS("HLAB2")="07:03" Then Response.Write "Selected"%>>07:03
											<Option <% If objRS("HLAB2")="07:14" Then Response.Write "Selected"%>>07:14
											<Option <% If objRS("HLAB2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLAB2")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLAB2")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLAB2")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLAB2")="08:04" Then Response.Write "Selected"%>>08:04
											<Option <% If objRS("HLAB2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLAB2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLAB2")="13:01" Then Response.Write "Selected"%>>13:01
											<Option <% If objRS("HLAB2")="13:02" Then Response.Write "Selected"%>>13:02
											<Option <% If objRS("HLAB2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLAB2")="14:01" Then Response.Write "Selected"%>>14:01
											<Option <% If objRS("HLAB2")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLAB2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLAB2")="15:01" Then Response.Write "Selected"%>>15:01
											<Option <% If objRS("HLAB2")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLAB2")="15:03" Then Response.Write "Selected"%>>15:03
											<Option <% If objRS("HLAB2")="15:04" Then Response.Write "Selected"%>>15:04
											<Option <% If objRS("HLAB2")="15:06" Then Response.Write "Selected"%>>15:06
											<Option <% If objRS("HLAB2")="15:07" Then Response.Write "Selected"%>>15:07
											<Option <% If objRS("HLAB2")="15:10" Then Response.Write "Selected"%>>15:10
											<Option <% If objRS("HLAB2")="15:11" Then Response.Write "Selected"%>>15:11
											<Option <% If objRS("HLAB2")="15:12" Then Response.Write "Selected"%>>15:12
											<Option <% If objRS("HLAB2")="15:13" Then Response.Write "Selected"%>>15:13
											<Option <% If objRS("HLAB2")="15:16" Then Response.Write "Selected"%>>15:16
											<Option <% If objRS("HLAB2")="15:17" Then Response.Write "Selected"%>>15:17
											<Option <% If objRS("HLAB2")="15:18" Then Response.Write "Selected"%>>15:18
											<Option <% If objRS("HLAB2")="15:20" Then Response.Write "Selected"%>>15:20
											<Option <% If objRS("HLAB2")="15:21" Then Response.Write "Selected"%>>15:21
											<Option <% If objRS("HLAB2")="15:24" Then Response.Write "Selected"%>>15:24
											<Option <% If objRS("HLAB2")="15:27" Then Response.Write "Selected"%>>15:27
											<Option <% If objRS("HLAB2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLAB2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLAB2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLAB2")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("HLAB2")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("HLAB2")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("HLAB2")="27:03" Then Response.Write "Selected"%>>27:03
											<Option <% If objRS("HLAB2")="27:04" Then Response.Write "Selected"%>>27:04
											<Option <% If objRS("HLAB2")="27:05" Then Response.Write "Selected"%>>27:05
											<Option <% If objRS("HLAB2")="27:06" Then Response.Write "Selected"%>>27:06
											<Option <% If objRS("HLAB2")="27:08" Then Response.Write "Selected"%>>27:08
											<Option <% If objRS("HLAB2")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("HLAB2")="35:01" Then Response.Write "Selected"%>>35:01
											<Option <% If objRS("HLAB2")="35:02" Then Response.Write "Selected"%>>35:02
											<Option <% If objRS("HLAB2")="35:03" Then Response.Write "Selected"%>>35:03
											<Option <% If objRS("HLAB2")="35:08" Then Response.Write "Selected"%>>35:08
											<Option <% If objRS("HLAB2")="35:12" Then Response.Write "Selected"%>>35:12
											<Option <% If objRS("HLAB2")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("HLAB2")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("HLAB2")="38:01" Then Response.Write "Selected"%>>38:01
											<Option <% If objRS("HLAB2")="38:02" Then Response.Write "Selected"%>>38:02
											<Option <% If objRS("HLAB2")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("HLAB2")="39:01" Then Response.Write "Selected"%>>39:01
											<Option <% If objRS("HLAB2")="39:02" Then Response.Write "Selected"%>>39:02
											<Option <% If objRS("HLAB2")="39:04" Then Response.Write "Selected"%>>39:04
											<Option <% If objRS("HLAB2")="39:05" Then Response.Write "Selected"%>>39:05
											<Option <% If objRS("HLAB2")="39:06" Then Response.Write "Selected"%>>39:06
											<Option <% If objRS("HLAB2")="39:13" Then Response.Write "Selected"%>>39:13
											<Option <% If objRS("HLAB2")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("HLAB2")="40:01" Then Response.Write "Selected"%>>40:01
											<Option <% If objRS("HLAB2")="40:02" Then Response.Write "Selected"%>>40:02
											<Option <% If objRS("HLAB2")="40:03" Then Response.Write "Selected"%>>40:03
											<Option <% If objRS("HLAB2")="40:04" Then Response.Write "Selected"%>>40:04
											<Option <% If objRS("HLAB2")="40:05" Then Response.Write "Selected"%>>40:05
											<Option <% If objRS("HLAB2")="40:06" Then Response.Write "Selected"%>>40:06
											<Option <% If objRS("HLAB2")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("HLAB2")="41:01" Then Response.Write "Selected"%>>41:01
											<Option <% If objRS("HLAB2")="41:02" Then Response.Write "Selected"%>>41:02
											<Option <% If objRS("HLAB2")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("HLAB2")="42:01" Then Response.Write "Selected"%>>42:01
											<Option <% If objRS("HLAB2")="42:02" Then Response.Write "Selected"%>>42:02
											<Option <% If objRS("HLAB2")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("HLAB2")="44:02" Then Response.Write "Selected"%>>44:02
											<Option <% If objRS("HLAB2")="44:03" Then Response.Write "Selected"%>>44:03
											<Option <% If objRS("HLAB2")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("HLAB2")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("HLAB2")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("HLAB2")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("HLAB2")="48:01" Then Response.Write "Selected"%>>48:01
											<Option <% If objRS("HLAB2")="48:02" Then Response.Write "Selected"%>>48:02
											<Option <% If objRS("HLAB2")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("HLAB2")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("HLAB2")="50:01" Then Response.Write "Selected"%>>50:01
											<Option <% If objRS("HLAB2")="50:02" Then Response.Write "Selected"%>>50:02
											<Option <% If objRS("HLAB2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLAB2")="51:01" Then Response.Write "Selected"%>>51:01
											<Option <% If objRS("HLAB2")="51:02" Then Response.Write "Selected"%>>51:02
											<Option <% If objRS("HLAB2")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("HLAB2")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLAB2")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("HLAB2")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("HLAB2")="55:01" Then Response.Write "Selected"%>>55:01
											<Option <% If objRS("HLAB2")="55:02" Then Response.Write "Selected"%>>55:02
											<Option <% If objRS("HLAB2")="55:04" Then Response.Write "Selected"%>>55:04
											<Option <% If objRS("HLAB2")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("HLAB2")="56:01" Then Response.Write "Selected"%>>56:01
											<Option <% If objRS("HLAB2")="56:03" Then Response.Write "Selected"%>>56:03
											<Option <% If objRS("HLAB2")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("HLAB2")="57:01" Then Response.Write "Selected"%>>57:01
											<Option <% If objRS("HLAB2")="57:03" Then Response.Write "Selected"%>>57:03
											<Option <% If objRS("HLAB2")="58" Then Response.Write "Selected"%>>58
											<Option <% If objRS("HLAB2")="59" Then Response.Write "Selected"%>>59
											<Option <% If objRS("HLAB2")="60" Then Response.Write "Selected"%>>60
											<Option <% If objRS("HLAB2")="61" Then Response.Write "Selected"%>>61
											<Option <% If objRS("HLAB2")="62" Then Response.Write "Selected"%>>62
											<Option <% If objRS("HLAB2")="63" Then Response.Write "Selected"%>>63
											<Option <% If objRS("HLAB2")="64" Then Response.Write "Selected"%>>64
											<Option <% If objRS("HLAB2")="65" Then Response.Write "Selected"%>>65
											<Option <% If objRS("HLAB2")="67" Then Response.Write "Selected"%>>67
											<Option <% If objRS("HLAB2")="70" Then Response.Write "Selected"%>>70
											<Option <% If objRS("HLAB2")="71" Then Response.Write "Selected"%>>71
											<Option <% If objRS("HLAB2")="72" Then Response.Write "Selected"%>>72
											<Option <% If objRS("HLAB2")="73" Then Response.Write "Selected"%>>73
											<Option <% If objRS("HLAB2")="75" Then Response.Write "Selected"%>>75
											<Option <% If objRS("HLAB2")="76" Then Response.Write "Selected"%>>76
											<Option <% If objRS("HLAB2")="77" Then Response.Write "Selected"%>>77
											<Option <% If objRS("HLAB2")="78" Then Response.Write "Selected"%>>78
											<Option <% If objRS("HLAB2")="81" Then Response.Write "Selected"%>>81
											<Option <% If objRS("HLAB2")="82" Then Response.Write "Selected"%>>82
											<Option <% If objRS("HLAB2")="703" Then Response.Write "Selected"%>>703
											<Option <% If objRS("HLAB2")="804" Then Response.Write "Selected"%>>804
											<Option <% If objRS("HLAB2")="1304" Then Response.Write "Selected"%>>1304
											<Option <% If objRS("HLAB2")="2708" Then Response.Write "Selected"%>>2708
											<Option <% If objRS("HLAB2")="3901" Then Response.Write "Selected"%>>3901
											<Option <% If objRS("HLAB2")="3902" Then Response.Write "Selected"%>>3902
											<Option <% If objRS("HLAB2")="3905" Then Response.Write "Selected"%>>3905
											<Option <% If objRS("HLAB2")="4005" Then Response.Write "Selected"%>>4005
											<Option <% If objRS("HLAB2")="5102" Then Response.Write "Selected"%>>5102
											<Option <% If objRS("HLAB2")="5103" Then Response.Write "Selected"%>>5103
											<Option <% If objRS("HLAB2")="7801" Then Response.Write "Selected"%>>7801
											<Option <% If objRS("HLAB2")="8201" Then Response.Write "Selected"%>>8201
											</Select> 
								</td>
								<td><Select name=txtHLADR1 >
											<Option <% If objRS("HLADR1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR1")="01:01" Then Response.Write "Selected"%>>01:01
											<Option <% If objRS("HLADR1")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLADR1")="01:03" Then Response.Write "Selected"%>>01:03
											<Option <% If objRS("HLADR1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADR1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADR1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADR1")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLADR1")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLADR1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADR1")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLADR1")="04:02" Then Response.Write "Selected"%>>04:02
											<Option <% If objRS("HLADR1")="04:03" Then Response.Write "Selected"%>>04:03
											<Option <% If objRS("HLADR1")="04:04" Then Response.Write "Selected"%>>04:04
											<Option <% If objRS("HLADR1")="04:05" Then Response.Write "Selected"%>>04:05
											<Option <% If objRS("HLADR1")="04:06" Then Response.Write "Selected"%>>04:06
											<Option <% If objRS("HLADR1")="04:07" Then Response.Write "Selected"%>>04:07
											<Option <% If objRS("HLADR1")="04:10" Then Response.Write "Selected"%>>04:10
											<Option <% If objRS("HLADR1")="04:11" Then Response.Write "Selected"%>>04:11
											<Option <% If objRS("HLADR1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADR1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADR1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADR1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADR1")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLADR1")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLADR1")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLADR1")="08:07" Then Response.Write "Selected"%>>08:07
											<Option <% If objRS("HLADR1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLADR1")="09:01" Then Response.Write "Selected"%>>09:01
											<Option <% If objRS("HLADR1")="09:02" Then Response.Write "Selected"%>>09:02
											<Option <% If objRS("HLADR1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLADR1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLADR1")="11:01" Then Response.Write "Selected"%>>11:01
											<Option <% If objRS("HLADR1")="11:04" Then Response.Write "Selected"%>>11:04
											<Option <% If objRS("HLADR1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLADR1")="12:01" Then Response.Write "Selected"%>>12:01
											<Option <% If objRS("HLADR1")="12:02" Then Response.Write "Selected"%>>12:02
											<Option <% If objRS("HLADR1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLADR1")="13:01" Then Response.Write "Selected"%>>13:01
											<Option <% If objRS("HLADR1")="13:02" Then Response.Write "Selected"%>>13:02
											<Option <% If objRS("HLADR1")="13:03" Then Response.Write "Selected"%>>13:03
											<Option <% If objRS("HLADR1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLADR1")="14:01" Then Response.Write "Selected"%>>14:01
											<Option <% If objRS("HLADR1")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLADR1")="14:03" Then Response.Write "Selected"%>>14:03
											<Option <% If objRS("HLADR1")="14:04" Then Response.Write "Selected"%>>14:04
											<Option <% If objRS("HLADR1")="14:05" Then Response.Write "Selected"%>>14:05
											<Option <% If objRS("HLADR1")="14:06" Then Response.Write "Selected"%>>14:06
											<Option <% If objRS("HLADR1")="14:54" Then Response.Write "Selected"%>>14:54
											<Option <% If objRS("HLADR1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLADR1")="15:01" Then Response.Write "Selected"%>>15:01
											<Option <% If objRS("HLADR1")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLADR1")="15:03" Then Response.Write "Selected"%>>15:03
											<Option <% If objRS("HLADR1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLADR1")="16:01" Then Response.Write "Selected"%>>16:01
											<Option <% If objRS("HLADR1")="16:02" Then Response.Write "Selected"%>>16:02
											<Option <% If objRS("HLADR1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLADR1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLADR1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLADR1")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLADR1")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("HLADR1")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("HLADR1")="1404" Then Response.Write "Selected"%>>1404
											</Select> </td>
								<td><Select name=txtHLADR2 >
											<Option <% If objRS("HLADR2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR2")="01:01" Then Response.Write "Selected"%>>01:01
											<Option <% If objRS("HLADR2")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLADR2")="01:03" Then Response.Write "Selected"%>>01:03
											<Option <% If objRS("HLADR2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADR2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADR2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADR2")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLADR2")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLADR2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADR2")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLADR2")="04:02" Then Response.Write "Selected"%>>04:02
											<Option <% If objRS("HLADR2")="04:03" Then Response.Write "Selected"%>>04:03
											<Option <% If objRS("HLADR2")="04:04" Then Response.Write "Selected"%>>04:04
											<Option <% If objRS("HLADR2")="04:05" Then Response.Write "Selected"%>>04:05
											<Option <% If objRS("HLADR2")="04:06" Then Response.Write "Selected"%>>04:06
											<Option <% If objRS("HLADR2")="04:07" Then Response.Write "Selected"%>>04:07
											<Option <% If objRS("HLADR2")="04:10" Then Response.Write "Selected"%>>04:10
											<Option <% If objRS("HLADR2")="04:11" Then Response.Write "Selected"%>>04:11
											<Option <% If objRS("HLADR2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADR2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADR2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADR2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADR2")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLADR2")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLADR2")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLADR2")="08:07" Then Response.Write "Selected"%>>08:07
											<Option <% If objRS("HLADR2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLADR2")="09:01" Then Response.Write "Selected"%>>09:01
											<Option <% If objRS("HLADR2")="09:02" Then Response.Write "Selected"%>>09:02
											<Option <% If objRS("HLADR2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLADR2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLADR2")="11:01" Then Response.Write "Selected"%>>11:01
											<Option <% If objRS("HLADR2")="11:04" Then Response.Write "Selected"%>>11:04
											<Option <% If objRS("HLADR2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLADR2")="12:01" Then Response.Write "Selected"%>>12:01
											<Option <% If objRS("HLADR2")="12:02" Then Response.Write "Selected"%>>12:02
											<Option <% If objRS("HLADR2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLADR2")="13:01" Then Response.Write "Selected"%>>13:01
											<Option <% If objRS("HLADR2")="13:02" Then Response.Write "Selected"%>>13:02
											<Option <% If objRS("HLADR2")="13:03" Then Response.Write "Selected"%>>13:03
											<Option <% If objRS("HLADR2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLADR2")="14:01" Then Response.Write "Selected"%>>14:01
											<Option <% If objRS("HLADR2")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLADR2")="14:03" Then Response.Write "Selected"%>>14:03
											<Option <% If objRS("HLADR2")="14:04" Then Response.Write "Selected"%>>14:04
											<Option <% If objRS("HLADR2")="14:05" Then Response.Write "Selected"%>>14:05
											<Option <% If objRS("HLADR2")="14:06" Then Response.Write "Selected"%>>14:06
											<Option <% If objRS("HLADR2")="14:54" Then Response.Write "Selected"%>>14:54
											<Option <% If objRS("HLADR2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLADR2")="15:01" Then Response.Write "Selected"%>>15:01
											<Option <% If objRS("HLADR2")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLADR2")="15:03" Then Response.Write "Selected"%>>15:03
											<Option <% If objRS("HLADR2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLADR2")="16:01" Then Response.Write "Selected"%>>16:01
											<Option <% If objRS("HLADR2")="16:02" Then Response.Write "Selected"%>>16:02
											<Option <% If objRS("HLADR2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLADR2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLADR2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLADR2")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLADR2")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("HLADR2")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("HLADR2")="1404" Then Response.Write "Selected"%>>1404
											</Select>
								</td>
								<td><Select name=txtHLABW4 ID="Select12">
											<Option <% If objRS("HLABW4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLABW4")="P" Then Response.Write "Selected"%>>P
											<Option <% If objRS("HLABW4")="N" Then Response.Write "Selected"%>>N
											</Select>
								</td>
								<td><Select name=txtHLABW6 ID="Select13">
											<Option <% If objRS("HLABW6")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLABW6")="P" Then Response.Write "Selected"%>>P
											<Option <% If objRS("HLABW6")="N" Then Response.Write "Selected"%>>N
											</Select>
								</td>
							</tr>
							<tr>
								<td width="5%"></td>
								<td width="10%">DQB1</td>
								<td width="10%">DQB1</td>
								<td width="10%">CW</td>
								<td width="10%">CW</td>
								<td width="10%">DR53/4/5</td>
								<td width="10%">DR53/4/5</td>
								<td width="5%"></td>
								<td width="5%"></td>
							</tr>
							<tr>
								<td></td>
								<td><Select name=txtHLADQ1 >
											<Option <% If objRS("HLADQ1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADQ1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADQ1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADQ1")="02:01" Then Response.Write "Selected"%>>02:01
											<Option <% If objRS("HLADQ1")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLADQ1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADQ1")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLADQ1")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLADQ1")="03:03" Then Response.Write "Selected"%>>03:03
											<Option <% If objRS("HLADQ1")="03:19" Then Response.Write "Selected"%>>03:19
											<Option <% If objRS("HLADQ1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADQ1")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLADQ1")="04:02" Then Response.Write "Selected"%>>04:02
											<Option <% If objRS("HLADQ1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADQ1")="05:01" Then Response.Write "Selected"%>>05:01
											<Option <% If objRS("HLADQ1")="05:02" Then Response.Write "Selected"%>>05:02
											<Option <% If objRS("HLADQ1")="05:03" Then Response.Write "Selected"%>>05:03
											<Option <% If objRS("HLADQ1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADQ1")="06:01" Then Response.Write "Selected"%>>06:01
											<Option <% If objRS("HLADQ1")="06:02" Then Response.Write "Selected"%>>06:02
											<Option <% If objRS("HLADQ1")="06:03" Then Response.Write "Selected"%>>06:03
											<Option <% If objRS("HLADQ1")="06:04" Then Response.Write "Selected"%>>06:04
											<Option <% If objRS("HLADQ1")="06:09" Then Response.Write "Selected"%>>06:09
											<Option <% If objRS("HLADQ1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADQ1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADQ1")="9" Then Response.Write "Selected"%>>9
											</Select> </td>
								<td><Select name=txtHLADQ2 >
											<Option <% If objRS("HLADQ2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADQ2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADQ2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADQ2")="02:01" Then Response.Write "Selected"%>>02:01
											<Option <% If objRS("HLADQ2")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLADQ2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADQ2")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLADQ2")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLADQ2")="03:03" Then Response.Write "Selected"%>>03:03
											<Option <% If objRS("HLADQ2")="03:19" Then Response.Write "Selected"%>>03:19
											<Option <% If objRS("HLADQ2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADQ2")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLADQ2")="04:02" Then Response.Write "Selected"%>>04:02
											<Option <% If objRS("HLADQ2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADQ2")="05:01" Then Response.Write "Selected"%>>05:01
											<Option <% If objRS("HLADQ2")="05:02" Then Response.Write "Selected"%>>05:02
											<Option <% If objRS("HLADQ2")="05:03" Then Response.Write "Selected"%>>05:03
											<Option <% If objRS("HLADQ2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADQ2")="06:01" Then Response.Write "Selected"%>>06:01
											<Option <% If objRS("HLADQ2")="06:02" Then Response.Write "Selected"%>>06:02
											<Option <% If objRS("HLADQ2")="06:03" Then Response.Write "Selected"%>>06:03
											<Option <% If objRS("HLADQ2")="06:04" Then Response.Write "Selected"%>>06:04
											<Option <% If objRS("HLADQ2")="06:09" Then Response.Write "Selected"%>>06:09
											<Option <% If objRS("HLADQ2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADQ2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADQ2")="9" Then Response.Write "Selected"%>>9
											</Select> </td>
								<td><Select name=txtHLACW1 >
											<Option <% If objRS("HLACW1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLACW1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLACW1")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLACW1")="01:03" Then Response.Write "Selected"%>>01:03
											<Option <% If objRS("HLACW1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLACW1")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLACW1")="02:10" Then Response.Write "Selected"%>>02:10
											<Option <% If objRS("HLACW1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLACW1")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLACW1")="03:03" Then Response.Write "Selected"%>>03:03
											<Option <% If objRS("HLACW1")="03:04" Then Response.Write "Selected"%>>03:04
											<Option <% If objRS("HLACW1")="03:06" Then Response.Write "Selected"%>>03:06
											<Option <% If objRS("HLACW1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLACW1")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLACW1")="04:03" Then Response.Write "Selected"%>>04:03
											<Option <% If objRS("HLACW1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLACW1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLACW1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLACW1")="07:01" Then Response.Write "Selected"%>>07:01
											<Option <% If objRS("HLACW1")="07:02" Then Response.Write "Selected"%>>07:02
											<Option <% If objRS("HLACW1")="07:04" Then Response.Write "Selected"%>>07:04
											<Option <% If objRS("HLACW1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLACW1")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLACW1")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLACW1")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLACW1")="08:04" Then Response.Write "Selected"%>>08:04
											<Option <% If objRS("HLACW1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLACW1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLACW1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLACW1")="12:02" Then Response.Write "Selected"%>>12:02
											<Option <% If objRS("HLACW1")="12:03" Then Response.Write "Selected"%>>12:03
											<Option <% If objRS("HLACW1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLACW1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLACW1")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLACW1")="14:03" Then Response.Write "Selected"%>>14:03
											<Option <% If objRS("HLACW1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLACW1")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLACW1")="15:05" Then Response.Write "Selected"%>>15:05
											<Option <% If objRS("HLACW1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLACW1")="16:01" Then Response.Write "Selected"%>>16:01
											<Option <% If objRS("HLACW1")="16:02" Then Response.Write "Selected"%>>16:02
											<Option <% If objRS("HLACW1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLACW1")="17:01" Then Response.Write "Selected"%>>17:01
											<Option <% If objRS("HLACW1")="17:03" Then Response.Write "Selected"%>>17:03
											<Option <% If objRS("HLACW1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLACW1")="18:01" Then Response.Write "Selected"%>>18:01
											<Option <% If objRS("HLACW1")="18:02" Then Response.Write "Selected"%>>18:02
												</Select> </td>
								<td><Select name=txtHLACW2 >
											<Option <% If objRS("HLACW2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLACW2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLACW2")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLACW2")="01:03" Then Response.Write "Selected"%>>01:03
											<Option <% If objRS("HLACW2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLACW2")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLACW2")="02:10" Then Response.Write "Selected"%>>02:10
											<Option <% If objRS("HLACW2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLACW2")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLACW2")="03:03" Then Response.Write "Selected"%>>03:03
											<Option <% If objRS("HLACW2")="03:04" Then Response.Write "Selected"%>>03:04
											<Option <% If objRS("HLACW2")="03:06" Then Response.Write "Selected"%>>03:06
											<Option <% If objRS("HLACW2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLACW2")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLACW2")="04:03" Then Response.Write "Selected"%>>04:03
											<Option <% If objRS("HLACW2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLACW2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLACW2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLACW2")="07:01" Then Response.Write "Selected"%>>07:01
											<Option <% If objRS("HLACW2")="07:02" Then Response.Write "Selected"%>>07:02
											<Option <% If objRS("HLACW2")="07:04" Then Response.Write "Selected"%>>07:04
											<Option <% If objRS("HLACW2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLACW2")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLACW2")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLACW2")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLACW2")="08:04" Then Response.Write "Selected"%>>08:04
											<Option <% If objRS("HLACW2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLACW2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLACW2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLACW2")="12:02" Then Response.Write "Selected"%>>12:02
											<Option <% If objRS("HLACW2")="12:03" Then Response.Write "Selected"%>>12:03
											<Option <% If objRS("HLACW2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLACW2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLACW2")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLACW2")="14:03" Then Response.Write "Selected"%>>14:03
											<Option <% If objRS("HLACW2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLACW2")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLACW2")="15:05" Then Response.Write "Selected"%>>15:05
											<Option <% If objRS("HLACW2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLACW2")="16:01" Then Response.Write "Selected"%>>16:01
											<Option <% If objRS("HLACW2")="16:02" Then Response.Write "Selected"%>>16:02
											<Option <% If objRS("HLACW2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLACW2")="17:01" Then Response.Write "Selected"%>>17:01
											<Option <% If objRS("HLACW2")="17:03" Then Response.Write "Selected"%>>17:03
											<Option <% If objRS("HLACW2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLACW2")="18:01" Then Response.Write "Selected"%>>18:01
											<Option <% If objRS("HLACW2")="18:02" Then Response.Write "Selected"%>>18:02
												</Select> </td>
								
								<td><Select name=txtHLADR345_1 >
											<Option <% If objRS("HLADR345_1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR345_1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLADR345_1")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("HLADR345_1")="53" Then Response.Write "Selected"%>>53
											</Select>
								</td>
								<td><Select name=txtHLADR345_2 >
											<Option <% If objRS("HLADR345_2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR345_2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLADR345_2")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("HLADR345_2")="53" Then Response.Write "Selected"%>>53
											</Select>
								</td>
								<td></td>
								<td></td>
							</tr>
														
							
							
							</table>
						
						
						</td>
						<td><b><font size=-1>Ht:</b> <input type=text name=txtCmHeight maxlength=6 size=1 value="<%=objRS("cmHeight")%>">cm.
						<br><b>Wt:</b> <input type=text name=txtKgWeight maxlength=5 size=1 value="<%=objRS("kgWeight")%>" ID="Text25">kg.
						<br><b>BMI:</b> <% if objRS("BMI")>0 then response.Write Round(objRS("BMI"),2)%>
						</td>
						
						
					</tr>
					
					</table>
					<%					
				   
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					strSQL1 = "Select * from EmergencyContacts Where PatientID =" & Request.QueryString ("ID") &" order by PriorityNumber "
					objRS1.Open strSQL1, conn_max,1 , 3%>
					<hr><table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
					<tr>
						<td><font size=-1><b>Address: </b><%=objRS("Address")&", "&objRS("City")&", "& objRS("State")&" "& objRS("Zip")&" "& objRS("Zipext")%> </td>
						<td></td>
					<tr>
						<td><font size=-1><b>Home phone: </b><%=objRS("HomePhone")%> </td>
						<td></td>
					</tr>
					<tr>
						<td><font size=-1><b>Cell phone: </b><%=objRS("CellPhone")%></td>
						<td></td>
					</tr>
					<tr>
						<td><font size=-1><b>Work phone: </b><%=objRS("WorkPhone")%> </td>
						<td></td>
					</tr>
					<tr>
						<td><font size=-1><b><br >Emergency Contacts: </b></td>
						<td align="right"></td>
					</tr>
					<%Do While Not objRS1.EOF%>

					<tr>
						<td><%=objRS1("PriorityNumber")&". Relationship to Donor: "&objRS1("Relationship")%><br><%=objRS1("FirstName")&" "&objRS1("LastName")%>
						<br>Home Phone: <%=objRS1("HomePhone")&" Work Phone:"&objRS1("WorkPhone")&" Cell Phone:"&objRS1("OtherPhone")%></td>
						<td></td>
					</tr>

					<%objRS1.MoveNext

							Loop

					'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>


					</table>
					<hr>
					<%
					'Set the SQL2 string
					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objRS2 = Server.CreateObject("ADODB.recordset")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objCmd2.ActiveConnection = conn_max
					objCmd2.CommandText = "qProviders"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")

					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute

					%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<%Do While not objRS2.EOF%>
						<tr>
							<td><font size=-1><b><%If objRS2("Referring")="True" Then Response.Write "Referrer: "%>
							<%If objRS2("PCP")="True" Then Response.Write "Primary Provider: "%></b>
							<br><%=objRS2("LName")%>, <%=objRS2("FName")%>, <%=objRS2("Prefixe")%></td>
							<td><%=objRS2("Address1")&"<br>"&objRS2("Address2")&"<br>"&objRS2("City")&", "&objRS2("State")&" "&objRS2("Zip")%></td>
							<td>Phone: <%=objRS2("Phone")%>
							<br>Fax: <%=objRS2("Fax")%></td>
							
							
						</tr>
						<%
					objRS2.MoveNext
					Loop
					objRS2.Close
					Set objRS2 = Nothing

					Set objParm2 = Nothing
					Set objCmd2 = Nothing%>
					</table>
					
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr>
							<td><font size=-1><b>Insurance: </b> <input type=text name=txtHealthInsName maxlength=500 size=60 value="<%=objRS("HealthInsName")%>" >
							
						</tr>
						

					</table>
					<hr>
					<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
					<%end if %>										
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td align=center><p><font face="Arial Black" color="#191995" size=-1>Medical/Surgical History</font></td>

					</tr>
					</table>
					<hr color="#191995">
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="15%"><font size=-1><b>Social History:<br /><br /><br /><br /></b></td>
							<td width="85%"><textarea rows=5 cols=80 style="font:8pt Arial" name="txtPsySocial"><%=objRS("PsySocial")%></textarea></td>
																    
						</tr>
					<tr><td colspan="2"><hr /></td></tr>							
						<tr>
							
							<td ><font size=-1><b>Family History: <br /><br /><br /><br /></td>
							<td ><textarea rows=5 cols=80 style="font:8pt Arial" name="txtFamMedHx"><%=objRS("FamMedHx")%></textarea></td>
							
						</tr>
			
					<tr><td colspan="2"><hr /></td></tr>							
					
						<tr>
							<td width="15%"><font size=-1><b>Medical History:</b></td>
							<td width="85%"><textarea rows=5 cols=80 style="font:8pt Arial" name="txtPatientMedHx"><%=objRS("PatientMedHx")%></textarea></td>
							
						</tr>
						<tr>
						    <td colspan="2"><hr /></td>
						</tr>
						<tr>
							<td ><font size=-1><b>Surgical History:</b></td>
							<td align=left ><textarea rows=5 cols=80 style="font:8pt Arial" name="txtSurgeries"><%=objRS("Surgeries")%></textarea></td>
						</tr>
                        <tr>
						    <td colspan="2"><hr /></td>
						</tr>
						<tr>
							<td ><font size=-1><b>Medication:</b></td>
							<td align=left ><textarea rows=5 cols=80 style="font:8pt Arial" name="txtMedications"><%=objRS("Medications")%></textarea></td>
						</tr>
						<tr>
						    <td colspan="2"><hr /></td>
						</tr>
						<tr>
							<td ><font size=-1><b>Allergy:</b></td>
							<td align=left ><textarea rows=5 cols=80 style="font:8pt Arial" name="txtAllergies"><%=objRS("Allergies")%></textarea></td>
						</tr>
						
										
					</table></p>
					<hr>
					    <%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
					<%end if %>	  
					<p><font size=-1><b>Labs</b></font><br>
					<table border=1 cellpadding=2 width="100%" cellspacing=0 style='font:8pt Arial'>
                	<%=getLabs("Chemistry")%>
                	<%=getLabs("Hematology")%>
                	<%=getLabs("Liver Function")%>
                	<%=getLabs("Coagulation")%>
                	 <tr><td align=center bgcolor=#dbdbdb>Factor V Leiden Mutation</td>
					    <td align="center"><input type=text name=txtFactorV size=3  maxlength=50 value=<%=objRS("FactorV")%>></td>
						
							<td align="center"><input type=text name=txtFactorVDate size=11 onBlur="validate_date(this,'FactorV Date')" maxlength=10 value=<%=objRS("FactorVDate")%>></td>
					    </tr>
				       
				          <tr><td align=center bgcolor=#dbdbdb>Prothrombin Mutation</td>
					    <td align="center"><input type=text name=txtProthrombin size=3  maxlength=50 value=<%=objRS("Prothrombin")%>></td>
						
							<td align="center"><input type=text name=txtProthrombinDate size=11 onBlur="validate_date(this,'Prothrombin Date')" maxlength=10 value=<%=objRS("ProthrombinDate")%>></td>
					    </tr>
                	<%=getLabs("Other Labs")%>
                	 <tr><td align=center bgcolor=#dbdbdb>Alpha 1 Antitrypsin Phenotype</td>
					    <td align="center"><input type=text name=txtAlpha1Antitrypsin size=3  maxlength=50 value=<%=objRS("Alpha1Antitrypsin")%>></td>
						
							<td align="center"><input type=text name=txtAlpha1AntitrypsinDate size=11 onBlur="validate_date(this,'Alpha1AntitrypsinDate')" maxlength=10 value=<%=objRS("Alpha1AntitrypsinDate")%>></td>
					    </tr>
					  
                	<%=getLabs("Virology")%>
                	 <%=getLabs("Urine Analysis")%>     
                	<tr><td colspan="3"><font size=-1><b>Standard Drug Screen (Urine)</b></font></td></tr>
                	
                	<%
						 sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Wrong test%'" & _
            		" AND t.lab_result_txt not like '%Canceled%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('UAMTQL')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm desc" 
            		
            		Set MindRS = conn_mind.Execute(sql)
            		if not MindRS.EOF then
            		            resultDate = MindRS("collect_dttm")
            		            MindRS.Close
					            Set MindRS = Nothing
                        		
                        		
            		            sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,m.mcode_label,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		            " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		            " LEFT JOIN lab_result_txt t" & _
            		            " ON r.pat_no = t.pat_no" & _
            		            " AND r.lab_result_seq = t.lab_result_seq" & _
            		            " AND t.lab_result_txt_order = 0" & _
            		            " AND t.note_no = 0" & _
            		            " AND t.lab_result_txt not like '%Wrong test%'" & _
            		            " AND t.lab_result_txt not like '%Canceled%'" & _
            		            " AND t.lab_result_txt not like '%Data entry correction%'," & _
            		            " mcode m" & _
            		            " WHERE i1.id = '" & MRN & "'" & _
            		            " AND i1.ent_id = i2.ent_id" & _
            		            " AND i2.id = b.pat_no " & _
            		            " AND b.pat_no = r.pat_no" & _
            		            " AND b.collect_dttm = '"&resultDate&"'" & _
            		            " AND b.lab_batt_seq = r.lab_batt_seq" & _
            		            " AND m.mcode in ('UNICQL','UCOTQL','UBRBQL','UBNZQL','UCOCQL','UETOH','UMDNQL','UOPIQL','UPCPQL','UTHCQL','UTRIQL','UAMTQL','RPETHR','UTYLQL')"& _
            		            " AND r.test_mcode_seq = m.mcode_seq"& _
            		            " ORDER BY b.collect_dttm" 
                        		
            		            Set MindRS = conn_mind.Execute(sql)
            		                        		            
            		            Do While not MindRS.EOF%>
            		                <tr valign=top><td align=center bgcolor=#dbdbdb><%=MindRS("mcode_label")%></td>
							        <td align="center"><%= MindRS("result_txt")%>&nbsp;</td>
							        <td align="center"><%= MindRS("collect_dttm")%>&nbsp;</td>
					                 </tr>	
            		                        		            
            		            <%MindRS.MoveNext
				                Loop

					            MindRS.Close
					            Set MindRS = Nothing
            		End If
            		%>
                        	
                	<tr><td ><font size=-1><b>Bloodworks NAT Testing</td><td align="center">Result</td><td align="center">Date</b></font></td></tr>
                	<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				    objRS1.Open "Select * from IDClinical where PatientID =" & Request.QueryString ("ID") &"   ",conn_max, 1, 3
                       %>
                        <tr valign=top><td align=center bgcolor=#dbdbdb>HCV NAT</td>
							<td align="center"><Select name=txtHCVNAT ID="Select46">
											<Option <% If objRS1("HCVNAT")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HCVNAT")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HCVNAT")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HCVNAT")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select></td>
							<td align="center"><input type=text name=txtHCVNATDate size=11 onBlur="validate_date(this,'HCVNAT Date')" maxlength=10 value=<%=objRS1("HCVNATDate")%>></td>
					    </tr>	
					     <tr><td align=center bgcolor=#dbdbdb><i>Repeat, if prior testing > 14 days out from planned surgery</i><br>HCV NAT</td>
							<td align="center"><Select name=txtRepeatHCVNAT ID="Select11">
											<Option <% If objRS("RepeatHCVNAT")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("RepeatHCVNAT")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("RepeatHCVNAT")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("RepeatHCVNAT")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select></td>
							<td align="center"><input type=text name=txtRepeatHCVNATDate size=11 onBlur="validate_date(this,'Repeat HCVNAT Date')" maxlength=10 value=<%=objRS("RepeatHCVNATDate")%>></td>
					    </tr>	
					     <tr valign=top><td align=center bgcolor=#dbdbdb>HCV AB</td>
					            <td align="center"> <Select name=txtHCAb ID="Select2">
											<Option <% If objRS1("HCAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HCAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HCAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("HCAb")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS1("HCAb")="UNK/Cannot Disclose" or objRS1("HCAb")="Not Done" or objRS1("HCAb")="Pending"  or objRS1("HCAb")="Unknown" or objRS1("HCAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>	</td>
								<td align="center"><input type=text name=txtHCAbDate size=11 onBlur="validate_date(this,'HCVAb Date')" maxlength=10 value=<%=objRS1("HCAbDate")%>></td>
					    </tr>	
					     <tr><td align=center bgcolor=#dbdbdb><i>Repeat, if prior testing > 28 days out from planned surgery</i><br>HCV AB</td>
					            <td align="center"> <Select name=txtRepeatHCAb ID="Select14">
											<Option <% If objRS("RepeatHCAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("RepeatHCAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("RepeatHCAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("RepeatHCAb")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS("RepeatHCAb")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>	</td>
								<td align="center"><input type=text name=txtRepeatHCAbDate size=11 onBlur="validate_date(this,'Repeat HCVAb Date')" maxlength=10 value=<%=objRS("RepeatHCAbDate")%>></td>
					    </tr>		
					     <tr valign=top><td align=center bgcolor=#dbdbdb>HCV RNA</td>
					            <td align="center"> <Select name=txtHCVRNA ID="Select6">
											<Option <% If objRS1("HCVRNA")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HCVRNA")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HCVRNA")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("HCVRNA")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS1("HCVRNA")="UNK/Cannot Disclose" or objRS1("HCVRNA")="Not Done" or objRS1("HCVRNA")="Pending"  or objRS1("HCVRNA")="Unknown" or objRS1("HCVRNA")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>	</td>
								<td align="center"><input type=text name=txtHCVRNADate size=11 onBlur="validate_date(this,'HCVAb Date')" maxlength=10 value=<%=objRS1("HCVRNADate")%>></td>
					    </tr>		
					  <tr><td align=center bgcolor=#dbdbdb><i>Repeat, if prior testing > 28 days out from planned surgery</i><br>HCV RNA</td>
					            <td align="center"> <Select name=txtRepeatHCVRNA ID="Select15">
											<Option <% If objRS("RepeatHCVRNA")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("RepeatHCVRNA")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("RepeatHCVRNA")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("RepeatHCVRNA")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS("RepeatHCVRNA")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>	</td>
								<td align="center"><input type=text name=txtRepeatHCVRNADate size=11 onBlur="validate_date(this,'HCVAb Date')" maxlength=10 value=<%=objRS("RepeatHCVRNADate")%>></td>
					    </tr>
					    <tr valign=top><td align=center bgcolor=#dbdbdb>HBV NAT</td>
							<td align="center"><Select name=txtHBVNAT ID="Select43">
											<Option <% If objRS1("HBVNAT")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HBVNAT")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HBVNAT")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HBVNAT")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select></td>
							<td align="center"><input type=text name=txtHBVNATDate size=11 onBlur="validate_date(this,'HBVNAT Date')" maxlength=10 value=<%=objRS1("HBVNATDate")%>></td>
					    </tr>
					    <tr><td align=center bgcolor=#dbdbdb><i>Repeat, if prior testing > 14 days out from planned surgery</i><br>HBV NAT</td>
							<td align="center"><Select name=txtRepeatHBVNAT ID="Select16">
											<Option <% If objRS("RepeatHBVNAT")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("RepeatHBVNAT")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("RepeatHBVNAT")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("RepeatHBVNAT")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select></td>
							<td align="center"><input type=text name=txtRepeatHBVNATDate size=11 onBlur="validate_date(this,'Repeat HBVNAT Date')" maxlength=10 value=<%=objRS("RepeatHBVNATDate")%>></td>
					    </tr>
					    <tr valign=top><td align=center bgcolor=#dbdbdb>HBV sAG</td>		
						         <td align="center"><Select name=txtHBsAg ID="Select8">
											<Option <% If objRS1("HBsAg")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HBsAg")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HBsAg")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("HBsAg")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS1("HBsAg")="UNK/Cannot Disclose" or objRS1("HBsAg")="Pending" or objRS1("HBsAg")="Not Done" or objRS1("HBsAg")="Unknown" or objRS1("HBsAg")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
											</Select></td>
						    <td align="center"><input type=text name=txtHBsAgDate size=11 onBlur="validate_date(this,'HBsAg Date')" maxlength=10 value=<%=objRS1("HBsAgDate")%>></td>
					    </tr>
					   <tr><td align=center bgcolor=#dbdbdb><i>Repeat, if prior testing > 28 days out from planned surgery</i><br>HBV sAG</td>		
						         <td align="center"><Select name=txtRepeatHBsAg ID="Select17">
											<Option <% If objRS("RepeatHBsAg")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("RepeatHBsAg")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("RepeatHBsAg")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("RepeatHBsAg")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
											</Select></td>
						    <td align="center"><input type=text name=txtRepeatHBsAgDate size=11 onBlur="validate_date(this,'Repeat HBsAg Date')" maxlength=10 value=<%=objRS("RepeatHBsAgDate")%>></td>
					    </tr>
					     <tr valign=top><td align=center bgcolor=#dbdbdb>HBV cAB</td>	
						         <td align="center"><Select name=txtHBcAb ID="Select7">
											<Option <% If objRS1("HBcAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HBcAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HBcAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("HBcAb")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS1("HBcAb")="UNK/Cannot Disclose" or objRS1("HBcAb")="Pending" or objRS1("HBcAb")="Not Done" or objRS1("HBcAb")="Unknown" or objRS1("HBcAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
											</Select></td>
						         <td align="center"><input type=text name=txtHBcAbDate size=11 onBlur="validate_date(this,'HBcAb Date')" maxlength=10 value=<%=objRS1("HBcAbDate")%>></td>
					    </tr>
						<tr><td align=center bgcolor=#dbdbdb><i>Repeat, if prior testing > 28 days out from planned surgery</i><br>HBV cAB</td>	
						         <td align="center"><Select name=txtRepeatHBcAb ID="Select18">
											<Option <% If objRS("RepeatHBcAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("RepeatHBcAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("RepeatHBcAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("RepeatHBcAb")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
											</Select></td>
						         <td align="center"><input type=text name=txtRepeatHBcAbDate size=11 onBlur="validate_date(this,'Repeat HBcAb Date')" maxlength=10 value=<%=objRS("RepeatHBcAbDate")%>></td>
					    </tr>				    
					    <tr valign=top><td align=center bgcolor=#dbdbdb>HIV NAT</td>
							<td align="center"><Select name=txtHIVNAT ID="Select4">
											<Option <% If objRS1("HIVNAT")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HIVNAT")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HIVNAT")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HIVNAT")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select></td>
							<td align="center"><input type=text name=txtHIVNATDate size=11 onBlur="validate_date(this,'HIVNAT Date')" maxlength=10 value=<%=objRS1("HIVNATDate")%>></td>
					    </tr>
					     <tr><td align=center bgcolor=#dbdbdb><i>Repeat, if prior testing > 14 days out from planned surgery</i><br>HIV NAT</td>
							<td align="center"><Select name=txtRepeatHIVNAT ID="Select19">
											<Option <% If objRS("RepeatHIVNAT")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("RepeatHIVNAT")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("RepeatHIVNAT")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("RepeatHIVNAT")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select></td>
							<td align="center"><input type=text name=txtRepeatHIVNATDate size=11 onBlur="validate_date(this,'Repeat HIVNAT Date')" maxlength=10 value=<%=objRS("RepeatHIVNATDate")%>></td>
					    </tr>
					     <tr valign=top><td align=center bgcolor=#dbdbdb>HIV AB</td>
					              <td align="center"><Select name=txtHIVScreening ID="Select1">
											<Option <% If objRS1("HIVScreening")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HIVScreening")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HIVScreening")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("HIVScreening")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS1("HIVScreening")="UNK/Cannot Disclose" or objRS1("HIVScreening")="Not Done" or objRS1("HIVScreening")="Pending" or objRS1("HIVScreening")="Unknown" or objRS1("HIVScreening")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
											</Select></td>
						            <td align="center"><input type=text name=txtHIVScreeningDate size=11 onBlur="validate_date(this,'HIV Ab Date')" maxlength=10 value=<%=objRS1("HIVScreeningDate")%>></td>
					    </tr>
					    <tr><td align=center bgcolor=#dbdbdb><i>Repeat, if prior testing > 28 days out from planned surgery</i><br>HIV AB</td>
					              <td align="center"><Select name=txtRepeatHIVScreening ID="Select20">
											<Option <% If objRS("RepeatHIVScreening")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("RepeatHIVScreening")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("RepeatHIVScreening")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("RepeatHIVScreening")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS("RepeatHIVScreening")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
											</Select></td>
						            <td align="center"><input type=text name=txtRepeatHIVScreeningDate size=11 onBlur="validate_date(this,'Repeat HIV Ab Date')" maxlength=10 value=<%=objRS("RepeatHIVScreeningDate")%>></td>
					    </tr>
										    
					    <tr valign=top><td align=center bgcolor=#dbdbdb>WNV NAT</td>
					    <td align="center"><Select name=txtWestNileNAT ID="Select5">
											<Option <% If objRS1("WestNileNAT")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("WestNileNAT")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("WestNileNAT")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("WestNileNAT")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select></td>
						
							<td align="center"><input type=text name=txtWestNileNATDate size=11 onBlur="validate_date(this,'WestNileNAT Date')" maxlength=10 value=<%=objRS1("WestNileNATDate")%>></td>
					    </tr>
					      <tr><td align=center bgcolor=#dbdbdb><i>Repeat, if prior testing > 14 days out from planned surgery</i><br>WNV NAT</td>
					    <td align="center"><Select name=txtRepeatWestNileNAT ID="Select21">
											<Option <% If objRS("RepeatWestNileNAT")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("RepeatWestNileNAT")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("RepeatWestNileNAT")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("RepeatWestNileNAT")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select></td>
						
							<td align="center"><input type=text name=txtRepeatWestNileNATDate size=11 onBlur="validate_date(this,'WestNileNAT Date')" maxlength=10 value=<%=objRS("RepeatWestNileNATDate")%>></td>
					    </tr>
					     <tr valign=top><td align=center bgcolor=#dbdbdb>COVID ND PCR</td>
					    <td align="center"><Select name=txtCOVIDPCR ID="Select9">
											<Option <% If objRS1("COVIDPCR")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("COVIDPCR")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("COVIDPCR")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("COVIDPCR")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select></td>
						
							<td align="center"><input type=text name=txtCOVIDPCRDate size=11 onBlur="validate_date(this,'COVIDPCRDate')" maxlength=10 value=<%=objRS1("COVIDPCRDate")%>></td>
					    </tr>
					     <tr><td align=center bgcolor=#dbdbdb><i>Repeat, if prior testing > 72 hours from planned surgery</i><br>COVID ND PCR</td>
					    <td align="center"><Select name=txtRepeatCOVIDPCR ID="Select10">
											<Option <% If objRS("RepeatCOVIDPCR")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("RepeatCOVIDPCR")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("RepeatCOVIDPCR")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("RepeatCOVIDPCR")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select></td>
						
							<td align="center"><input type=text name=txtRepeatCOVIDPCRDate size=11 onBlur="validate_date(this,'RepeatCOVIDPCRDate')" maxlength=10 value=<%=objRS("RepeatCOVIDPCRDate")%>></td>
					    </tr>
					    
                        <%
                         objRS1.Close
				        Set objRS1 = Nothing
				         %> 
				        					   
				         
                	
					</table><p/>
					<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
					<%end if %>	
					<br /><font size=-1><b>Studies</b></font><br>
					<table border=1 CELLPADDING=2 width="100%" CELLSPACING=0 style='font:8pt Arial'>
						<tr>
						<td bgcolor=#dbdbdb><b>Study</td>
						<td bgcolor=#dbdbdb><b>Test Date</td>
						<td bgcolor=#dbdbdb><b>Findings</td>
						<td bgcolor=#dbdbdb><b>LDLT Team Comments</td>
						</tr>
						<%						
					    Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='CXR' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')"  maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
							<td ><textarea  cols=60  rows=14 name="txtFindings<%=objRS4("StudyID")%>"  ><%=objRS4("Findings")%></textarea></td>
                            <td ><textarea  rows=14 cols=30 name="txtMDReviews<%=objRS4("StudyID")%>"  ><%=objRS4("MDReviews")%></textarea></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>CXR</td>
							<td><input type=text name=txtNewCXRDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10></td>
							<td ><textarea rows=14 cols=60 name=txtNewCXRFindings ></textarea></td>
                            <td ><textarea rows=14 cols=30 name=txtNewCXRMDReviews ></textarea></td>	
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='EKG' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')"  maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
							<td ><textarea  cols=60  rows=14 name="txtFindings<%=objRS4("StudyID")%>"  ><%=objRS4("Findings")%></textarea></td>
                            <td ><textarea  rows=14 cols=30 name="txtMDReviews<%=objRS4("StudyID")%>"  ><%=objRS4("MDReviews")%></textarea></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>EKG</td>
							<td><input type=text name=txtNewEKGDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10></td>
							<td ><textarea rows=14 cols=60 name=txtNewEKGFindings ></textarea></td>
                            <td ><textarea rows=14 cols=30 name=txtNewEKGMDReviews ></textarea></td>	
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where (Study ='CT' or Study ='CTA' or Study ='CTAbdomen') and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')"  maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
							<td ><textarea  cols=60  rows=14 name="txtFindings<%=objRS4("StudyID")%>"  ><%=objRS4("Findings")%></textarea></td>
                            <td ><textarea  rows=14 cols=30 name="txtMDReviews<%=objRS4("StudyID")%>"  ><%=objRS4("MDReviews")%></textarea></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>CT</td>
							<td><input type=text name=txtNewCTDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10></td>
							<td ><textarea rows=14 cols=60 name=txtNewCTFindings ></textarea></td>
                            <td ><textarea rows=14 cols=30 name=txtNewCTMDReviews ></textarea></td>	
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='MRI' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')"  maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
							<td ><textarea  cols=60  rows=14 name="txtFindings<%=objRS4("StudyID")%>"  ><%=objRS4("Findings")%></textarea></td>
                            <td ><textarea  rows=14 cols=30 name="txtMDReviews<%=objRS4("StudyID")%>"  ><%=objRS4("MDReviews")%></textarea></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>MRI</td>
							<td><input type=text name=txtNewMRIDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10></td>
							<td ><textarea rows=14 cols=60 name=txtNewMRIFindings ></textarea></td>
                            <td ><textarea rows=14 cols=30 name=txtNewMRIMDReviews ></textarea></td>	
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='ECHO' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')"  maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
							<td ><textarea  cols=60  rows=14 name="txtFindings<%=objRS4("StudyID")%>"  ><%=objRS4("Findings")%></textarea></td>
                            <td ><textarea  rows=14 cols=30 name="txtMDReviews<%=objRS4("StudyID")%>"  ><%=objRS4("MDReviews")%></textarea></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>ECHO</td>
							<td><input type=text name=txtNewECHODate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10></td>
							<td ><textarea rows=14 cols=60 name=txtNewECHOFindings ></textarea></td>
                            <td ><textarea rows=14 cols=30 name=txtNewECHOMDReviews ></textarea></td>	
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='Cardiac Stress' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')"  maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
							<td ><textarea  cols=60  rows=14 name="txtFindings<%=objRS4("StudyID")%>"  ><%=objRS4("Findings")%></textarea></td>
                            <td ><textarea  rows=14 cols=30 name="txtMDReviews<%=objRS4("StudyID")%>"  ><%=objRS4("MDReviews")%></textarea></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>Cardiac Stress</td>
							<td><input type=text name=txtNewCardiacStressDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10></td>
							<td ><textarea rows=14 cols=60 name=txtNewCardiacStressFindings ></textarea></td>
                            <td ><textarea rows=14 cols=30 name=txtNewCardiacStressMDReviews ></textarea></td>	
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='PFT' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')"  maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
							<td ><textarea  cols=60  rows=14 name="txtFindings<%=objRS4("StudyID")%>"  ><%=objRS4("Findings")%></textarea></td>
                            <td ><textarea  rows=14 cols=30 name="txtMDReviews<%=objRS4("StudyID")%>"  ><%=objRS4("MDReviews")%></textarea></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>PFT</td>
							<td><input type=text name=txtNewPFTDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10></td>
							<td ><textarea rows=14 cols=60 name=txtNewPFTFindings ></textarea></td>
                            <td ><textarea rows=14 cols=30 name=txtNewPFTMDReviews ></textarea></td>	
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='Biopsy' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')"  maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
							<td ><textarea  cols=60  rows=14 name="txtFindings<%=objRS4("StudyID")%>"  ><%=objRS4("Findings")%></textarea></td>
                            <td ><textarea  rows=14 cols=30 name="txtMDReviews<%=objRS4("StudyID")%>"  ><%=objRS4("MDReviews")%></textarea></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>Biopsy</td>
							<td><input type=text name=txtNewBiopsyDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10></td>
							<td ><textarea rows=14 cols=60 name=txtNewBiopsyFindings ></textarea></td>
                            <td ><textarea rows=14 cols=30 name=txtNewBiopsyMDReviews ></textarea></td>	
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='Pap Smear' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')"  maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
							<td ><textarea  cols=60  rows=14 name="txtFindings<%=objRS4("StudyID")%>"  ><%=objRS4("Findings")%></textarea></td>
                            <td ><textarea  rows=14 cols=30 name="txtMDReviews<%=objRS4("StudyID")%>"  ><%=objRS4("MDReviews")%></textarea></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>Pap Smear</td>
							<td><input type=text name=txtNewPapSmearDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10></td>
							<td ><textarea rows=14 cols=60 name=txtNewPapSmearFindings ></textarea></td>
                            <td ><textarea rows=14 cols=30 name=txtNewPapSmearMDReviews ></textarea></td>	
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='Mammogram' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')"  maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
							<td ><textarea  cols=60  rows=14 name="txtFindings<%=objRS4("StudyID")%>"  ><%=objRS4("Findings")%></textarea></td>
                            <td ><textarea  rows=14 cols=30 name="txtMDReviews<%=objRS4("StudyID")%>"  ><%=objRS4("MDReviews")%></textarea></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>Mammogram</td>
							<td><input type=text name=txtNewMammogramDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10></td>
							<td ><textarea rows=14 cols=60 name=txtNewMammogramFindings ></textarea></td>
                            <td ><textarea rows=14 cols=30 name=txtNewMammogramMDReviews ></textarea></td>	
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='PSA' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')"  maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
							<td ><textarea  cols=60  rows=14 name="txtFindings<%=objRS4("StudyID")%>"  ><%=objRS4("Findings")%></textarea></td>
                            <td ><textarea  rows=14 cols=30 name="txtMDReviews<%=objRS4("StudyID")%>"  ><%=objRS4("MDReviews")%></textarea></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>PSA</td>
							<td><input type=text name=txtNewPSADate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10></td>
							<td ><textarea rows=14 cols=60 name=txtNewPSAFindings ></textarea></td>
                            <td ><textarea rows=14 cols=30 name=txtNewPSAMDReviews ></textarea></td>	
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='Colonoscopy' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')"  maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
							<td ><textarea  cols=60  rows=14 name="txtFindings<%=objRS4("StudyID")%>"  ><%=objRS4("Findings")%></textarea></td>
                            <td ><textarea  rows=14 cols=30 name="txtMDReviews<%=objRS4("StudyID")%>"  ><%=objRS4("MDReviews")%></textarea></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>Colonoscopy</td>
							<td><input type=text name=txtNewColonoscopyDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10></td>
							<td ><textarea rows=14 cols=60 name=txtNewColonoscopyFindings ></textarea></td>
                            <td ><textarea rows=14 cols=30 name=txtNewColonoscopyMDReviews ></textarea></td>	
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='CTChest' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')"  maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
							<td ><textarea  cols=60  rows=14 name="txtFindings<%=objRS4("StudyID")%>"  ><%=objRS4("Findings")%></textarea></td>
                            <td ><textarea  rows=14 cols=30 name="txtMDReviews<%=objRS4("StudyID")%>"  ><%=objRS4("MDReviews")%></textarea></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>CTChest</td>
							<td><input type=text name=txtNewCTChestDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10></td>
							<td ><textarea rows=14 cols=60 name=txtNewCTChestFindings ></textarea></td>
                            <td ><textarea rows=14 cols=30 name=txtNewCTChestMDReviews ></textarea></td>	
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where (Study <>'CTChest' and Study <>'Colonoscopy' and Study <>'PSA' and Study <>'Mammogram' and Study <>'Pap Smear' and Study <> 'Biopsy' and Study <>'Cardiac Stress' and Study <>'PFT' and Study <>'CTAbdomen' and Study <>'ECHO' and Study <>'MRI' and Study <>'CT' and Study <>'CTA' and Study <>'EKG' and Study <>'CXR') and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        
						    Do While not objRS4.EOF %>
						    <%if objRS4("Study")="Other" or objRS4("Study")="Other specify" then %>
							<tr valign=top><td>	<%=objRS4("Other")%></td>
							<%else %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<%end if%>
							<td><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')"  maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
							<td ><textarea  cols=60  rows=14 name="txtFindings<%=objRS4("StudyID")%>"  ><%=objRS4("Findings")%></textarea></td>
                            <td ><textarea  rows=14 cols=30 name="txtMDReviews<%=objRS4("StudyID")%>"  ><%=objRS4("MDReviews")%></textarea></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						
						
						objRS4.Close
						Set objRS4 = Nothing%>
						
						
							<tr valign=top><td>Other: <input type=text name=txtNewOther maxlength=250 size=20 ></td>
							<td><input type=text name=txtNewOtherDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10></td>
							<td ><textarea rows=14 cols=60 name=txtNewOtherFindings ></textarea></td>
                            <td ><textarea rows=14 cols=30 name=txtNewOtherMDReviews ></textarea></td>	
							</tr>
										
					</table>
										
					<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
					<%end if %>	
					
					
					 <p/><font size=-1><b>Consents/Scheduling</b></font>   
				    <br>  <input type=checkbox name="txtPHSIncrRiskDonor" value=1 <%if objRS("PHSIncrRiskDonor") then Response.Write "CHECKED"%>>PHS increased risk form signed by donor
				    <br>  <input type=checkbox name="txtConsentSignedNA" value=1 <%if objRS("ConsentSignedNA") then Response.Write "CHECKED"%>>Patient acknowledgement form signed by donor
				    <br>  <input type=checkbox name="txtSCSignedNA" value=1 <%if objRS("SCSignedNA") then Response.Write "CHECKED"%>>Donor Selection Criteria signed
				    <br>  <input type=checkbox name="txtSurgeonVisitNA" value=1 <%if objRS("SurgeonVisitNA") then Response.Write "CHECKED"%>>Surgery pre-op visit with box for the date: <input type=text name=txtSurgeonAppointDate onBlur="validate_date(this,'Pre-op Date')" maxlength=10 size=10 value="<%=objRS("SurgeonAppointDate")%>">
					
					<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				    objRS1.Open "Select * from CommitteeConf where ReferralID =" & Request.QueryString ("Referral") &" order by Committee ",conn_max, 1, 3
                      %>
                        <p/><font size=-1><b>Selection Committee Presentation</b></font><br>
					    <table border=1 cellpadding=2 width="60%" cellspacing=0 style='font:8pt Arial'>
                        <tr><td width="18%" bgcolor=#dbdbdb><font size=-1><b>Date<font color="Red">*</font></b></td>
							<td align=left width="82%" bgcolor=#dbdbdb><font size=-1><b>Discussion/Outcome</b></td>
                        </tr>
                        <%Do While not objRS1.EOF%>
                        
                        <tr valign=top><td><input type=text name="txtCommittee<%=objRS1("ConfID")%>" size=10 onBlur="validate_date(this,'Committee Date')"  maxlength=10 value="<%=objRS1("Committee")%>"></td>
						<td ><textarea  rows=5 cols=70 name="txtCommComments<%=objRS1("ConfID")%>"  ><%=objRS1("CommComments")%></textarea></td>
						</tr>
                        
                          <%objRS1.MoveNext
			                Loop%>
			            <tr  valign=top>
			                <td><input type=text name="txtNewCommittee" size=10 onBlur="validate_date(this,'Committee Date')"  maxlength=10 ></td>
			                <td><textarea  rows=5 cols=70 name="txtNewCommComments"  ></textarea></td>
			            </tr>
			            </table><p/>
                            
                         <%
                            
				        objRS1.Close
				        Set objRS1 = Nothing
				         %>  
				         
				  
					
				   <%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
					<%end if %>
				<p style="page-break-before: always">
				<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				    objRS1.Open "Select * from max_adm.LDLTCheckList where ReferralID =" & Request.QueryString ("Referral") &"  ",conn_max, 1, 3
                      %>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td align=center><p><font face="Arial Black" color="#191995" size=-1>LDLT Testing Checklist</font></td>

					</tr>
					</table>
					<hr color="#191995">
					<p><u><b>BLOOD TYPING</b></u>
					<br><input type=checkbox name="txtBT_Q1" value=1 <%if objRS1("BT_Q1") then Response.Write "CHECKED"%>>ABO x2
					<br><input type=checkbox name="txtBT_Q2" value=1 <%if objRS1("BT_Q2") then Response.Write "CHECKED"%>>HLA
					<br>
					<br><u><b>BASIC BLOOD COUNTS</b></u>
					<br><input type=checkbox name="txtBBC_Q1" value=1 <%if objRS1("BBC_Q1") then Response.Write "CHECKED"%>>CBC with platelet count and differential
					<br>
					<br><u><b>BASIC COAGULATION PARAMETERS</b></u>
					<br><input type=checkbox name="txtBCP_Q1" value=1 <%if objRS1("BCP_Q1") then Response.Write "CHECKED"%>>PT
					<br><input type=checkbox name="txtBCP_Q2" value=1 <%if objRS1("BCP_Q2") then Response.Write "CHECKED"%>>INR
					<br><input type=checkbox name="txtBCP_Q3" value=1 <%if objRS1("BCP_Q3") then Response.Write "CHECKED"%>>PTT
					<br>
					<br><u><b>BASIC CHEMISTRIES</b></u>
					<br><input type=checkbox name="txtBC_Q1" value=1 <%if objRS1("BC_Q1") then Response.Write "CHECKED"%>>Cr
					<br><input type=checkbox name="txtBC_Q2" value=1 <%if objRS1("BC_Q2") then Response.Write "CHECKED"%>>BUN
					<br><input type=checkbox name="txtBC_Q3" value=1 <%if objRS1("BC_Q3") then Response.Write "CHECKED"%>>Electrolytes
					<br><input type=checkbox name="txtBC_Q4" value=1 <%if objRS1("BC_Q4") then Response.Write "CHECKED"%>>Phosphate
					<br><input type=checkbox name="txtBC_Q5" value=1 <%if objRS1("BC_Q5") then Response.Write "CHECKED"%>>Magnesium
					<br>
					<br><u><b>HEPATIC TESTS</b></u>
					<br><input type=checkbox name="txtHT_Q1" value=1 <%if objRS1("HT_Q1") then Response.Write "CHECKED"%> >AST
					<br><input type=checkbox name="txtHT_Q2" value=1 <%if objRS1("HT_Q2") then Response.Write "CHECKED"%>>ALT
					<br><input type=checkbox name="txtHT_Q3" value=1 <%if objRS1("HT_Q3") then Response.Write "CHECKED"%>>Alkaline Phosphatase
					<br><input type=checkbox name="txtHT_Q4" value=1 <%if objRS1("HT_Q4") then Response.Write "CHECKED"%>>Albumin
					<br><input type=checkbox name="txtHT_Q5" value=1 <%if objRS1("HT_Q5") then Response.Write "CHECKED"%>  >Total Bilirubin
					<br><input type=checkbox name="txtHT_Q6" value=1 <%if objRS1("HT_Q6") then Response.Write "CHECKED"%>>Direct Bilirubin
					<br>
					<br><u><b>AUTOIMMUNE MARKERS</b></u>
					<br><input type=checkbox name="txtAM_Q1" value=1 <%if objRS1("AM_Q1") then Response.Write "CHECKED"%>>ANA
					<br><input type=checkbox name="txtAM_Q2" value=1 <%if objRS1("AM_Q2") then Response.Write "CHECKED"%> >ASMA
					<br><input type=checkbox name="txtAM_Q3" value=1 <%if objRS1("AM_Q3") then Response.Write "CHECKED"%>>AMA
					<br><input type=checkbox name="txtAM_Q4" value=1 <%if objRS1("AM_Q4") then Response.Write "CHECKED"%>>Anti LKM
					<br><input type=checkbox name="txtAM_Q5" value=1 <%if objRS1("AM_Q5") then Response.Write "CHECKED"%>>Total IgG level
					<br>
					<%If FullAccess then%>
					<input type=submit name=btnSubmit value="Save">
					<%end if %>
					<br><u><b>METABOLIC, GENETIC, AND TUMOR MARKERS</b></u>
					<br><input type=checkbox name="txtMGT_Q1" value=1 <%if objRS1("MGT_Q1") then Response.Write "CHECKED"%>>Hgb A1c
					<br><input type=checkbox name="txtMGT_Q2" value=1 <%if objRS1("MGT_Q2") then Response.Write "CHECKED"%>>TSH
					<br><input type=checkbox name="txtMGT_Q3" value=1 <%if objRS1("MGT_Q3") then Response.Write "CHECKED"%>>Free T4 <i>(if needed)</i>
					<br><input type=checkbox name="txtMGT_Q4" value=1 <%if objRS1("MGT_Q4") then Response.Write "CHECKED"%>>Fasting lipid profile (cholesterol, triglycerides, HDL, LDL)
					<br><input type=checkbox name="txtMGT_Q5" value=1 <%if objRS1("MGT_Q5") then Response.Write "CHECKED"%>>Ceruloplasmin
					<br><input type=checkbox name="txtMGT_Q6" value=1 <%if objRS1("MGT_Q6") then Response.Write "CHECKED"%>>AFP
					<br><input type=checkbox name="txtMGT_Q7" value=1 <%if objRS1("MGT_Q7") then Response.Write "CHECKED"%>>Alpha-1-antitrypsin phenotype
					<br><input type=checkbox name="txtMGT_Q8" value=1 <%if objRS1("MGT_Q8") then Response.Write "CHECKED"%>>Alpha-1-antitrypsin level
					<br><input type=checkbox name="txtMGT_Q9" value=1 <%if objRS1("MGT_Q9") then Response.Write "CHECKED"%>>Iron, TIBC and ferritin
					<br><input type=checkbox name="txtMGT_Q10" value=1 <%if objRS1("MGT_Q10") then Response.Write "CHECKED"%>>Hemoglobin electrophoresis <i>(if needed - for those at risk for sickle cell, &alpha;-and&beta;-thalassemia traits)</i>
					<br><input type=checkbox name="txtMGT_Q11" value=1 <%if objRS1("MGT_Q11") then Response.Write "CHECKED"%>>Reticulocyte count and peripheral blood morphology <i>(if needed, for anemic patients only)</i>
					<br>
					<br><u><b>INFECTIOUS DISEASE SCREENING</b></u>
					<br><input type=checkbox name="txtID_Q1" value=1 <%if objRS1("ID_Q1") then Response.Write "CHECKED"%>>CMV IgG
					<br><input type=checkbox name="txtID_Q2" value=1 <%if objRS1("ID_Q2") then Response.Write "CHECKED"%>>CMV IgM
					<br><input type=checkbox name="txtID_Q3" value=1 <%if objRS1("ID_Q3") then Response.Write "CHECKED"%>>EBV IgG
					<br><input type=checkbox name="txtID_Q4" value=1 <%if objRS1("ID_Q4") then Response.Write "CHECKED"%>>EBV IgM
					<br><input type=checkbox name="txtID_Q5" value=1 <%if objRS1("ID_Q5") then Response.Write "CHECKED"%>>Hepatitis A IgG
					<br><input type=checkbox name="txtID_Q6" value=1 <%if objRS1("ID_Q6") then Response.Write "CHECKED"%>>Hepatitis B surface antigen (HBsAg)
					<br><input type=checkbox name="txtID_Q7" value=1 <%if objRS1("ID_Q7") then Response.Write "CHECKED"%>>Hepatitis B core antibody total (anti-HBc total)
					<br><input type=checkbox name="txtID_Q8" value=1 <%if objRS1("ID_Q8") then Response.Write "CHECKED"%>>Hepatitis B core antibody IgM
					<br><input type=checkbox name="txtID_Q9" value=1 <%if objRS1("ID_Q9") then Response.Write "CHECKED"%>>Hepatitis B DNA (HBV NAT) testing
					<br><input type=checkbox name="txtID_Q10" value=1 <%if objRS1("ID_Q10") then Response.Write "CHECKED"%>>Hepatitis C antibody (HCV Ab)
					<br><input type=checkbox name="txtID_Q11" value=1 <%if objRS1("ID_Q11") then Response.Write "CHECKED"%>>HCV ribonucleic acid (RNA) by nucleic acid test (NAT)
					<br><input type=checkbox name="txtID_Q12" value=1 <%if objRS1("ID_Q12") then Response.Write "CHECKED"%>>HIV 1/2 antibody and HIV Antigen
					<br><input type=checkbox name="txtID_Q13" value=1 <%if objRS1("ID_Q13") then Response.Write "CHECKED"%>>HIV RNA (HIV NAT) testing <i>(done within 14 days of surgery, if proceeding with donation)</i>
					<br><input type=checkbox name="txtID_Q14" value=1 <%if objRS1("ID_Q14") then Response.Write "CHECKED"%>>SARS-CoV-2 nasopharyngeal PCR
					<br><input type=checkbox name="txtID_Q15" value=1 <%if objRS1("ID_Q15") then Response.Write "CHECKED"%>>Syphilis screen 
					<br><input type=checkbox name="txtID_Q16" value=1 <%if objRS1("ID_Q16") then Response.Write "CHECKED"%>>Human T-lymphocyte virus 1/2 (HTLV-1/2) antibody
					<br><input type=checkbox name="txtID_Q17" value=1 <%if objRS1("ID_Q17") then Response.Write "CHECKED"%>>Herpes simplex virus 1/2 (HSV 1/2) IgG
					<br><input type=checkbox name="txtID_Q18" value=1 <%if objRS1("ID_Q18") then Response.Write "CHECKED"%>>Varicella zoster virus (VZV) IgG
					<br><input type=checkbox name="txtID_Q19" value=1 <%if objRS1("ID_Q19") then Response.Write "CHECKED"%>>Quantiferon Gold testing (TB screening)
					<br><input type=checkbox name="txtID_Q20" value=1 <%if objRS1("ID_Q20") then Response.Write "CHECKED"%>>TB T spot test <i>(if needed, for indeterminate Quantiferon Gold Test)</i>
					<br><input type=checkbox name="txtID_Q21" value=1 <%if objRS1("ID_Q21") then Response.Write "CHECKED"%>>Toxoplasma gondii IgG
					<br><input type=checkbox name="txtID_Q22" value=1 <%if objRS1("ID_Q22") then Response.Write "CHECKED"%>>West Nile Virus NAT
					<br><input type=checkbox name="txtID_Q23" value=1 <%if objRS1("ID_Q23") then Response.Write "CHECKED"%>>Measles (Rubeola) Ab
					<br><input type=checkbox name="txtID_Q24" value=1 <%if objRS1("ID_Q24") then Response.Write "CHECKED"%>>Mumps Ab
					<br><input type=checkbox name="txtID_Q25" value=1 <%if objRS1("ID_Q25") then Response.Write "CHECKED"%>>Rubella Ab
					<br>
					<%If FullAccess then%>
					<input type=submit name=btnSubmit value="Save">
					<%end if %>
					<br><u><b>HYPERCOAGULABLE WORKUP</b></u>
					<br><input type=checkbox name="txtHW_Q1" value=1 <%if objRS1("HW_Q1") then Response.Write "CHECKED"%>>Protein C deficiency
					<br><input type=checkbox name="txtHW_Q2" value=1 <%if objRS1("HW_Q2") then Response.Write "CHECKED"%>>Protein S deficiency
					<br><input type=checkbox name="txtHW_Q3" value=1 <%if objRS1("HW_Q3") then Response.Write "CHECKED"%>>Anti-thrombin III level
					<br><input type=checkbox name="txtHW_Q4" value=1 <%if objRS1("HW_Q4") then Response.Write "CHECKED"%>>Factor VIII level
					<br><input type=checkbox name="txtHW_Q5" value=1 <%if objRS1("HW_Q5") then Response.Write "CHECKED"%>>Prothrombin gene mutation G20101A
					<br><input type=checkbox name="txtHW_Q6" value=1 <%if objRS1("HW_Q6") then Response.Write "CHECKED"%>>Factor V Leiden gene mutation
					<br><input type=checkbox name="txtHW_Q7" value=1 <%if objRS1("HW_Q7") then Response.Write "CHECKED"%>>Lupus anticoagulant panel
					<br><input type=checkbox name="txtHW_Q8" value=1 <%if objRS1("HW_Q8") then Response.Write "CHECKED"%>>Beta 2 glycoprotein antibodies
					<br><input type=checkbox name="txtHW_Q9" value=1 <%if objRS1("HW_Q9") then Response.Write "CHECKED"%>>Anticardiolipin antibodies
					<br>
					<br><u><b>PREGNANCY TESTING</b></u>
					<br><input type=checkbox name="txtPT_Q1" value=1 <%if objRS1("PT_Q1") then Response.Write "CHECKED"%>>Urine HCG for all females
					<br><input type=checkbox name="txtPT_Q2" value=1 <%if objRS1("PT_Q2") then Response.Write "CHECKED"%>>Serum HCG for all females
					<br>
					<br><u><b>URINE STUDIES</b></u>
					<br><input type=checkbox name="txtURS_Q1" value=1 <%if objRS1("URS_Q1") then Response.Write "CHECKED"%>>Urinalysis
					<br><input type=checkbox name="txtURS_Q2" value=1 <%if objRS1("URS_Q2") then Response.Write "CHECKED"%>>Urine toxicology screen
					<br><input type=checkbox name="txtURS_Q3" value=1 <%if objRS1("URS_Q3") then Response.Write "CHECKED"%>>24 hour urine for copper <i>(if needed)</i>
					<br>
					<br><u><b>AGE APPROPRIATE CANCER SCREENING</b></u>
					<br>&emsp;&emsp;<u>Cervical cancer screening</u>
					<br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q1" value=1 <%if objRS1("CAN_Q1") then Response.Write "CHECKED"%>>Females 21-29: Pap testing every 3 years. HPV is performed for any adnormal Pap result
					<br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q2" value=1 <%if objRS1("CAN_Q2") then Response.Write "CHECKED"%>>Females >=30 years-old: Pap test and HPV testing every 5 years
					<br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q3" value=1 <%if objRS1("CAN_Q3") then Response.Write "CHECKED"%>>Hysterectomized donor candidates will forego this testing if there was an absence of malignancy
					<br>
					<br>&emsp;&emsp;<u>Breast cancer screening</u>
					<br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q4" value=1 <%if objRS1("CAN_Q4") then Response.Write "CHECKED"%>>Females 40-45: Donors will be given a choice to undergo breast cancer screening with mammogram
					<br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q5" value=1 <%if objRS1("CAN_Q5") then Response.Write "CHECKED"%>>Females >=45 years-old: Mammogram annually
					<br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q6" value=1 <%if objRS1("CAN_Q6") then Response.Write "CHECKED"%>>If there is a strong family history or genetic tendency for breast cancer, we will discuss <br>&emsp;&emsp; the need for more thorough screening with their primary care physician
                    <br>
                    <br>&emsp;&emsp;<u>Prostate cancer screening</u>
					<br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q7" value=1 <%if objRS1("CAN_Q7") then Response.Write "CHECKED"%>>PSA for males >=55 years of age
					<br>
                    <br>&emsp;&emsp;<u>Colon cancer screening</u>
					<br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q8" value=1 <%if objRS1("CAN_Q8") then Response.Write "CHECKED"%>>Ideally, colonoscopy for all donor candidates >=45 years of age. However, if this requirement,<br>&emsp;&emsp;  places undue burden on the donor, this can be deferred until age 50 based on <i>US Preventive Services Task Force</i> recommendations
					<br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q9" value=1 <%if objRS1("CAN_Q9") then Response.Write "CHECKED"%>>If strong family history, screening may be considered at an earlier age
					<br>
                    <br>&emsp;&emsp;<u>Lung cancer screening</u>
                    <br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q10" value=1 <%if objRS1("CAN_Q10") then Response.Write "CHECKED"%>>Chest X-Ray for all donor candidates
                    <br>&emsp;&emsp;<input type=checkbox name="txtCAN_Q11" value=1 <%if objRS1("CAN_Q11") then Response.Write "CHECKED"%>>If >=55 years-old with a significant smoking history (>30 pack years): Low-dose CT chest for early <br>&emsp;&emsp; lung cancer screening is required. 
					<br>
					<%If FullAccess then%>
					<input type=submit name=btnSubmit value="Save">
					<%end if %>
					<br><u><b>CARDIAC RISK ASSESSMENT</b></u>
					<br><input type=checkbox name="txtCR_Q1" value=1 <%if objRS1("CR_Q1") then Response.Write "CHECKED"%>>EKG
					<br><input type=checkbox name="txtCR_Q2" value=1 <%if objRS1("CR_Q2") then Response.Write "CHECKED"%>>Transthoracic echocardiogram
					<br><input type=checkbox name="txtCR_Q3" value=1 <%if objRS1("CR_Q3") then Response.Write "CHECKED"%>>Cardiac stress test if >=50 years old
					<br>
					<br><u><b>PULMONARY/CHEST ASSESSMENT</b></u>
					<br><input type=checkbox name="txtPC_Q1" value=1 <%if objRS1("PC_Q1") then Response.Write "CHECKED"%>>Chest X-ray
					<br><input type=checkbox name="txtPC_Q2" value=1 <%if objRS1("PC_Q2") then Response.Write "CHECKED"%>>Pulmonary function tests for smokers (current and past)
					<br>
					<br><u><b>LIVER BIOPSY (if indicated)</b></u>
					<br><input type=checkbox name="txtLB_Q1" value=1 <%if objRS1("LB_Q1") then Response.Write "CHECKED"%>>Liver biopsy will be strongly considered in the following clinical situations:
					<br>&emsp;&emsp; - Hepatic steatosis based on MRI
					<br>&emsp;&emsp; - Age >=50 years-old
					<br>&emsp;&emsp; - Presence of metabolic risk factors associated with fatty liver disease
					<br>&emsp;&emsp; - Abnormalities in,
					<br>&emsp;&emsp;&emsp;&emsp;a. Liver tests
					<br>&emsp;&emsp;&emsp;&emsp;b. Autoimmune panel (ASMA, ANA, anti-LKM, ANA) 
					<br>&emsp;&emsp; - HB core Ab+ donors
					<br>&emsp;&emsp; - HCV Ab+/HCV RNA donors 
					<br>&emsp;&emsp; - If the intended recipient is a first-degree relative with the following liver disease: 
					<br>&emsp;&emsp;&emsp;&emsp;a. Autoimmune-based disease: PSC, PBC, AIH, Overlap
					<br>&emsp;&emsp;&emsp;&emsp;b. Alagille's syndrome
					<br>&emsp;&emsp;&emsp;&emsp;c. Wilson disease
					<br>&emsp;&emsp;&emsp;&emsp;d. Hereditary hemochromatosis
					<br>
					<br><u><b>HEPATIC IMAGING</b></u>
					<br><input type=checkbox name="txtHI_Q1" value=1 <%if objRS1("HI_Q1") then Response.Write "CHECKED"%>>CT Scan
					<br><input type=checkbox name="txtHI_Q2" value=1 <%if objRS1("HI_Q2") then Response.Write "CHECKED"%>>MRI/MRCP
					<br>
					<br><u><b>CONSULTATIONS</b></u>
					<br><input type=checkbox name="txtCO_Q1" value=1 <%if objRS1("CO_Q1") then Response.Write "CHECKED"%>>Transplant Surgery
					<br><input type=checkbox name="txtCO_Q2" value=1 <%if objRS1("CO_Q2") then Response.Write "CHECKED"%>>Hepatology
					<br><input type=checkbox name="txtCO_Q3" value=1 <%if objRS1("CO_Q3") then Response.Write "CHECKED"%>>IDA
					<br><input type=checkbox name="txtCO_Q4" value=1 <%if objRS1("CO_Q4") then Response.Write "CHECKED"%>>Social Work
					<br><input type=checkbox name="txtCO_Q5" value=1 <%if objRS1("CO_Q5") then Response.Write "CHECKED"%>>Dietitian
					<br><input type=checkbox name="txtCO_Q6" value=1 <%if objRS1("CO_Q6") then Response.Write "CHECKED"%> >Pharmacy
					<br><input type=checkbox name="txtCO_Q7" value=1 <%if objRS1("CO_Q7") then Response.Write "CHECKED"%>>Transplant ID
					<br><input type=checkbox name="txtCO_Q8" value=1 <%if objRS1("CO_Q8") then Response.Write "CHECKED"%>>Transplant Psychiatry (all non-directed donors)
					<br>
					<br><u><b>CONSENTS</b></u>
					<br><input type=checkbox name="txtCON_Q1" value=1 <%if objRS1("CON_Q1") then Response.Write "CHECKED"%>>Patient Acknowledgment Form for Medical/Surgical Evaluation as Living Liver Donor
					<br><input type=checkbox name="txtCON_Q2" value=1 <%if objRS1("CON_Q2") then Response.Write "CHECKED"%>>UWMC Selection Criteria for Living Liver Donors
					<br><input type=checkbox name="txtCON_Q3" value=1 <%if objRS1("CON_Q3") then Response.Write "CHECKED"%>>U.S. Public Health Service (PHS) Increased Risk Questionnaire/Consent
					<br><input type=checkbox name="txtCON_Q4" value=1 <%if objRS1("CON_Q4") then Response.Write "CHECKED"%>>Patient authorization to disclose, release, or obtain protected health information
					<br >
					<%If FullAccess then%>
					<input type=submit name=btnSubmit value="Save">
					<%end if %>
					<%
                            
				        objRS1.Close
				        Set objRS1 = Nothing
				         %> 
					
</form>
			
<%

					Function getLabs(labCat)
					  Dim labsFound,htm,sql,resultU,resultTxtU,labDtU,resultH,resultTxtH,labDtH,resultE,labDtE,result,resultTxt,labDt
					  labsFound = False

					  Set rs = conn_max.Execute("SELECT LabType,LabNum,mcode" & _
					  " FROM LabCode" & _
					  " WHERE LabCat = '" & labCat & "'" & _
					  " AND LabNum > 0" & _
					  " ORDER BY LabCatSeq")
					  Do While Not rs.EOF
            			labDtU = "1/1/1900"
            			labDtH = "1/1/1900"
            			labDtE = "1/1/1900"

            			' get UWMC lab
					    sql = "SELECT DISTINCT r.result,result_txt=trim(isnull(t.lab_result_txt,'')),r.abn_flag,b.collect_dttm" & _
					    " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
					    " LEFT JOIN lab_result_txt t" & _
					    " ON r.pat_no = t.pat_no" & _
            			" AND r.lab_result_seq = t.lab_result_seq" & _
           				" AND t.lab_result_txt_order = 0" & _
            			" AND t.note_no = 0" & _
            		    " AND t.lab_result_txt not like '%Wrong test%'" & _
            		    " AND t.lab_result_txt not like '%Canceled%'" & _
            		    " AND t.lab_result_txt not like '%Please see%'" & _
            		    " AND t.lab_result_txt not like '%Data entry correction%'," & _
            			" mcode m" & _
            			" WHERE i1.id = '" & MRN & "'" & _
            			" AND i1.ent_id = i2.ent_id" & _
            			" AND i2.id = b.pat_no" & _
            			" AND b.result_status not in ('P','X')" & _
            			" AND b.pat_no = r.pat_no" & _
            			" AND b.lab_batt_seq = r.lab_batt_seq" & _
            			" AND r.test_mcode_seq = m.mcode_seq" & _
            			" AND m.mcode in ('" & Replace(rs("mcode"),",","','") & "')" & _
            			" ORDER BY b.collect_dttm desc"
            			Set rs1 = conn_mind.Execute(sql)
            			If Not rs1.EOF Then
            			  resultU = rs1("result")&" <font color=red>"&rs1("abn_flag")&"</font>"
            			  resultTxtU = rs1("result_txt")
            			  labDtU = rs1("collect_dttm")
            			End If
					    rs1.Close
					    Set rs1 = Nothing

            			' get HMC lab
            			Set rs1 = conn_mindh.Execute(sql)
            			If Not rs1.EOF Then
            			  resultH = rs1("result")&" <font color=red>"&rs1("abn_flag")&"</font>"
            			  resultTxtH = rs1("result_txt")
            			  labDtH = rs1("collect_dttm")
            			End If
					    rs1.Close
					    Set rs1 = Nothing

            			' get External lab
					    Set rs1 = conn_max.Execute("SELECT LabValue,LabDate" & _
					    " FROM LabValues" & _
					    " WHERE PatientID = " & Request.QueryString("ID") & _
					    " AND LabNum = " & rs("LabNum") & _
					    " ORDER BY LabDate desc")
					    If Not rs1.EOF Then
            			  resultE = rs1("LabValue")
            			  labDtE = rs1("LabDate")
            			End If
					    rs1.Close
					    Set rs1 = Nothing

					    If CDate(labDtU) > CDate(labDtH) And CDate(labDtU) > CDate(labDtE) Then
					      result = resultU
					      resultTxt = resultTxtU
					      labDt = labDtU
					    ElseIf CDate(labDtH) > CDate(labDtU) And CDate(labDtH) > CDate(labDtE) Then
					      result = resultH
					      resultTxt = resultTxtH
					      labDt = labDtH
					    ElseIf CDate(labDtE) > CDate("1/1/1900") Then
					      result = resultE
					      resultTxt = ""
					      labDt = labDtE
					    Else
					      result = ""
					      resultTxt = ""
					      labDt = ""
					    End If

					    If Len(result) > 0 Then
					      If Len(resultTxt) > 0 Then
					        result = result & "<br>" & resultTxt
					      End If
					    ElseIf Len(resultTxt) > 0 Then
					      result = resultTxt
					    Else
					      result = ""
					    End If
					    If Len(result) > 0 Then
					      htm = htm & "<tr><td align=center bgcolor=#dbdbdb>" & rs("LabType") & "</td><td align=center width=150>" & result & "</td><td align=center>" & labDt & "</td></tr>"
					      labsFound = True
					    End If
					    rs.MoveNext
					  Loop
					  rs.Close
					  Set rs = Nothing
					  If labsFound Then getLabs = "<tr><td colspan=3><b>" + labCat + "</td></tr>" & htm
					End Function

				

					objRS.Close
					Set objRS = Nothing
					
					 UserRS.Close
					Set UserRS=Nothing
					
					conn_max.Close
					Set conn_max = Nothing
					conn_mind.Close
					Set conn_mind = Nothing
					conn_mindh.Close
					Set conn_mindh = Nothing
					%>
					</p>
	</body>
</html>