<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>


	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">


		<% 'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS5
					Dim objRSTx
				
					DIm txtIsNKR
					Dim objRSDate
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRSLabs
					Dim strSQL5
					Dim objRS6
					Dim strSQL6
					Dim objRS7
					Dim strSQL7
					Dim objRS8
					Dim objRS9
					Dim objRS12
					Dim objRS10
					Dim strSQL12
					Dim objRS11
					Dim objRS15
					Dim strSQL9
					Dim strSQL17
					Dim strSQL18
					Dim strSQL19
					Dim strSQL10
					Dim strSQL8
					Dim objCmd
					Dim objRS13
					Dim objRS14
					Dim objRS16
					Dim objRS17
					Dim objRS18
					Dim objRS19
					Dim objRS20
					Dim objRS22
					Dim objRS23
					Dim objRS24
					Dim objRS25
					Dim objRS26
					Dim objRS27
					Dim objRS28
					Dim objParm
					Dim objRS21
					Dim strSQL21
					Dim strSQL14
					Dim strSQL16
					Dim objConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objRSHCC
					Dim strSQL2
					Dim strSQL3
					Dim donorStage
					Dim strSQL4
					Dim objRS3again
					Dim adCmdText
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim RecordPatientID
					Dim PatientIDFromVessel
					Dim HCVFlag
					Dim HBVFlag
                    Dim patno
                    Dim conn_mind
                    Dim conn_mindh
                    Dim valCre
                    Dim valBili
                    Dim valNa
                    Dim maxlabsdate
                	Dim maxOrigin
                	Dim maxlabdate
                    Dim valINR
                    Dim mindRSBil
                    Dim LastLabsDate
					Dim sql
					Dim MindRS
					Dim MindRS1
                    Dim valMELD
                    Dim valMELDDate
                    Dim labresult
                    Dim objRSBil
                    DIm mindRSBil1
                    Dim UMRN
                    Dim maxcollectdate
                    Dim maxcollectdate1
                    dim TxDates
					TxDates = ""
					Dim BoxNum


					'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")


					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")


					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")



' *******************************************************************************************************
' * Step0: Identify PatientID from action find a recipient from page research/vesselList.asp
' *******************************************************************************************************

			If Request.Form("Action")= "FindRecipientFromVesselRecovery" Then


				Set objRS5 = Server.CreateObject("ADODB.Recordset")
				objRS5.Open "Select * from qLTxVesselUNOSID Where UNOSID ='" & Request.Form("txtUNOSID")&"' ", objConn,1,3
					If objRS5.EOF then

					objRS5.Close
					Set objRS5 = Nothing

					Set objRS5 = Server.CreateObject("ADODB.Recordset")
					objRS5.Open "Select * from qKTxVesselUNOSID Where UNOSID ='" & Request.Form("txtUNOSID")&"' ", objConn,1,3

						If objRS5.EOF then

						objRS5.Close
						Set objRS5 = Nothing

						Set objRS5 = Server.CreateObject("ADODB.Recordset")
						objRS5.Open "Select * from qPTxVesselUNOSID Where UNOSID ='" & Request.Form("txtUNOSID")&"' ", objConn,1,3

							If objRS5.EOF then

							objRS5.Close
							Set objRS5 = Nothing
							Set objRS5 = Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select * from qKPTxVesselUNOSID Where UNOSID ='" & Request.Form("txtUNOSID")&"' ", objConn,1,3

							End If
						End If
					End If
				If objRS5.EOF then
				PatientIDFromVessel=Null
				Else
				PatientIDFromVessel=objRS5("PatientID")
				End IF

				objRS5.Close
				Set objRS5 = Nothing
			End IF
		If Len(PatientIDFromVessel)>0 then
			RecordPatientID=PatientIDFromVessel
			Else
			RecordPatientID=Request.QueryString ("ID")
		End If
' *******************************************************************************************************
' * Step1: Display the error message if recipient was not found for UNOSId entered in Tissue/Vessel Recovery screen
' *******************************************************************************************************
	If Request.Form("Action")= "FindRecipientFromVesselRecovery" and IsNull(PatientIDFromVessel) = True Then
	%>

		<tr>

			<td valign="top" width="800">

					<p>
<font color=red>NO ORGAN RECIPIENT FOUND</font>

		<%objConn.Close
		Set objConn = Nothing

	Else


		'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = objConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing

					Dim UserSSN
					Dim ViewSSN
					Set UserSSN=Server.CreateObject("ADODB.recordset")
					Set UserSSN = objConn.Execute("SELECT SSNAccess FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
					If UserSSN.EOF then
					ViewSSN=FALSE
					Else
						If UserSSN("SSNAccess")=TRUE then
						ViewSSN=TRUE
							Else
						ViewSSN=FALSE
						End If
					End IF
					UserSSN.Close
					Set UserSSN=Nothing




' *******************************************************************************************************
' * Step2: Display the summary of a selected patient from findPatientResponse.asp
' *******************************************************************************************************


					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL = "Select * from qSummary Where PatientID =" & RecordPatientID &" and Status<>'Inactive'   ORDER BY HepatologyOnly, NephrologyOnly, ReferralDate DESC "
					'Open the recordset getting the patient details
					objRS.Open strSQL, objConn,1 , 3

					If objRS.EOF then
					    objRS.Close
					    Set objRS=Nothing
					    Set objRS = Server.CreateObject("ADODB.Recordset")
					    'Set the SQL string
					    strSQL = "Select * from qSummary Where PatientID =" & RecordPatientID &" ORDER BY HepatologyOnly, NephrologyOnly, ReferralDate DESC "
					    'Open the recordset getting the patient details
					    objRS.Open strSQL, objConn,1 , 3
					 End If


					Set objRSHCC = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL = "Select PrimDx,  SecDx, HCCIncidental, ToxScreening, THCScreen, AlcoholScreen, NicoCotScreen, HepUPIN from Workup INNER JOIN PreTxLClinical ON Workup.ReferralID = PreTxLClinical.ReferralID Where PatientID =" & RecordPatientID &" and Status<>'Inactive' ORDER BY HepatologyOnly, ReferralDate DESC   "
					    'Open the recordset getting the patient details
					objRSHCC.Open strSQL, objConn,1 , 3%>
				<tr>

				<td valign="top" width="800">

					<p>

					<%


					patno = "U" & Replace(objRS("HospitalNum"),"-","")
                    Dim MRN
					MRN = Replace(objRS("HospitalNum"),"-","")
					MRN = Replace(MRN,"#","")


					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL1 = "Select * from EmergencyContacts Where PatientID =" & RecordPatientID &" and (Relationship<>'Guarantor' or Relationship is Null) order by PriorityNumber"
					'Open the recordset getting the patient details
					objRS1.Open strSQL1, objConn,1 , 3

					Set objRS2 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select * from qPhysicians Where PatientID =" & RecordPatientID &" order by UWPrimNeph desc, Referring desc, PCP desc"
					'Open the recordset getting the patient details
					objRS2.Open strSQL2, objConn,1 , 3

					Set objRS10 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL10 = "Select * from qPhysicians Where PatientID =" & RecordPatientID &" and  Referring = '1' and PhysicianID in ('818','2171','2908') "
					'Open the recordset getting the patient details
					objRS10.Open strSQL10, objConn,1 , 3

					Set objRS14 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL14 = "Select * from max_adm.qPreLiverMissingPolicies Where PatientID =" & RecordPatientID &" "
					'Open the recordset getting the patient details
					objRS14.Open strSQL14, objConn,1 , 3

					Set objRS16 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL16 = "Select * from max_adm.qPreKPMissingPolicies Where PatientID =" & RecordPatientID &" "
					'Open the recordset getting the patient details
					objRS16.Open strSQL16, objConn,1 , 3


                    Set objRS27 = Server.CreateObject("ADODB.Recordset")
                    objRS27.Open "Select * from max_adm.listPreLKaiser Where PatientID =" & RecordPatientID &" ", objConn,1 , 3
                    
                    Set objRS28 = Server.CreateObject("ADODB.Recordset")
                    objRS28.Open "Select * from PreTxClinical Where OneVisitorPoilcy = '1' AND PatientID =" & RecordPatientID &" ", objConn,1 , 3

					Set objRS17 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL17 = "Select * from IDClinical Where PatientID =" & RecordPatientID &" "
					'Open the recordset getting the patient details
					objRS17.Open strSQL17, objConn,1 , 3

					if not objRS17.EOF then

					if objRS17("HCVRNA")="Negative" then

					    Set objRSTx = Server.CreateObject("ADODB.Recordset")
					    strSQL = "Select  Transplants.TxDate, LHCV, LHCVNAT from Transplants INNER JOIN TxLClinical ON Transplants.TxID = dbo.TxLClinical.TxID  Where PatientID =" & RecordPatientID &" order by TxDate desc "
                   		objRSTx.Open strSQL, objConn,1 , 3
                         HCVFlag =""
                       

					    If not objRSTx.EOF then
					       If objRSTx("LHCV")="POS" and objRSTx("LHCVNAT")="POS" then HCVFlag = "Liver from HCV Ab+/NAT+ Donor"
					       If objRSTx("LHCV")="POS" and objRSTx("LHCVNAT")="NEG" then HCVFlag = "Liver from HCV Ab+/NAT- Donor"
					  
					    End If

					    objRSTx.Close
					   Set objRSTx = Nothing

					End If
					End If
					
					Set objRSTx = Server.CreateObject("ADODB.Recordset")
					    strSQL = "Select  Transplants.TxDate,  LHBcAbV  from Transplants INNER JOIN TxLClinical ON Transplants.TxID = dbo.TxLClinical.TxID  Where PatientID =" & RecordPatientID &" order by TxDate desc "
                   		objRSTx.Open strSQL, objConn,1 , 3
                     
                         HBVFlag =""

					    If not objRSTx.EOF then
					       If objRSTx("LHBcAbV")="POS" then HBVFlag = "Liver from HBV cAb+ Donor"
					    End If

					    objRSTx.Close
					   Set objRSTx = Nothing

					Set objRS18 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL18 = "Select * from FilingBox Where HospNum ='" &objRS("HospitalNum")&"' "
					'Open the recordset getting the patient details
					objRS18.Open strSQL18, objConn,1 , 3
					BoxNum=""
					 Do While not objRS18.EOF
					  BoxNum = objRS18("BoxNum")&" "&BoxNum
					 objRS18.MoveNext
					 Loop


					Set objRS19 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL19 = "Select * from max_adm.HCVTreatmt Where PatientID =" & RecordPatientID &" and  TreatmtStatus ='On treatment' "
					'Open the recordset getting the patient details
					objRS19.Open strSQL19, objConn,1 , 3

					Set objRS11 = Server.CreateObject("ADODB.recordset")
                    objRS11.Open "Select * from max_adm.qLKDFlow where PatientID = " & Request.QueryString("ID")&"  order by donorreferralID desc", objConn, 1, 3


					Set objRS20 = Server.CreateObject("ADODB.Recordset")
					objRS20.Open "Select NKRDate from PreTxClinical Where PatientID =" & RecordPatientID &" and  NKRStopDate is null and  not NKRDate is null ", objConn,1 , 3
					If not objRS20.EOF then
					txtIsNKR = "NKR Patient"
					else
					txtIsNKR = ""
					End if
					objRS20.Close
					Set objRS20 = Nothing

					If not objRS11.EOF then
					    If InStr(objRS11("DonorAgree"),"DE") Then
					    txtIsNKR = "Donor Exchange"
					    End If

					    If InStr(objRS11("DonorAgree"),"NKR") Then
					    txtIsNKR = "NKR Donor"
					    End If

					    If InStr(objRS11("DonorAgree"),"NKR") and InStr(objRS11("DonorAgree"),"DE") Then
					    txtIsNKR = "Donor Exchange & NKR"
					    End If
					 End If


				    LastLabsDate = ""

				    set objRSLabs = Server.CreateObject("ADODB.Recordset")
				    objRSLabs.Open "Select isnull(max(LabDate),'1/1/1900') as maxlabdate From LabValues Where PatientID="&RecordPatientID &"  and LabNum in ('61','62','65','113') " , objConn, 1, 3


					 sql = "SELECT maxDt=isnull(max(l.collect_dttm),'1/1/1900')" & _
		             " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
	            	" WHERE i1.id = '" & patno & "'" & _
	            	" AND i1.ent_id = i2.ent_id" & _
	            	" AND i2.id = l.pat_no" & _
	            	" AND l.test_mcode IN ('BCAB','BSAB','H12ER','HBVPQR')"

					Set MindRS = conn_mind.Execute(sql)
					    maxcollectdate = mindRS("maxDt")
					Set mindRS1 = conn_mindh.Execute(sql)
		                maxcollectdate1 = mindRS1("maxDt")

					If CDate(maxcollectdate) > CDate(maxcollectdate1) And CDate(maxcollectdate) > CDate(objRSLabs("maxlabdate")) Then
		                LastLabsDate = maxcollectdate
		            ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) And CDate(maxcollectdate1) > CDate(objRSLabs("maxlabdate")) Then
		                LastLabsDate = maxcollectdate1
		            Else
		                 LastLabsDate = objRSLabs("maxlabdate")
		            End If

                    objRSLabs.Close
					Set objRSLabs = Nothing

                    MindRS1.Close
					Set MindRS1 = Nothing
					MindRS.Close
					Set MindRS = Nothing


					Set objRS3 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL3 = "Select * from Insurance Where PatientID =" & RecordPatientID &" and Inactive=0 Order by OrderNum "
					'Open the recordset getting the patient details
					objRS3.Open strSQL3, objConn,1 , 3



					Set objRS5 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL5 = "Select * from Protocols Where PatientID =" & RecordPatientID &"  and (StopDate is null or StopDate>'"&Date()&"')  and ( Type= 'Belatacept Conversion' or  Type= 'CAPSIL'  or Type= 'KPD/Desensitization' or Type= 'Hep C Triple Drug Regimen' or Type= 'Angion BB3 DGF' or Type= 'PROTECT AL' or Type= 'LET vs VGCV for CMV KTx' or Type= 'Novartis CFZ533 Iscalimab' or Type= 'Vitaeris Clazakizumab for CABMR' or Type ='Natera Registry' or Type='CareDx Registry' or Type='Trulo Registry' ) "
					'Open the recordset getting the patient details
					objRS5.Open strSQL5, objConn,1 , 3

					Set objRS21 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL21 = "Select * from max_adm.BioSpecimenConsent Where PatientID =" & RecordPatientID &"  and WithdrewDate is null  "
					'Open the recordset getting the patient details
					objRS21.Open strSQL21, objConn,1 , 3

					Set objRS6 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL6 = "Select * from qDialysis Where PatientID =" & RecordPatientID &"  Order by ReferralDate Desc "
					'Open the recordset getting the patient details
					objRS6.Open strSQL6, objConn,1 , 3

					Set objRS7 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL7 = "Select * from listAnniversaryOutsideTx Where PatientID =" & RecordPatientID &"   "
					'Open the recordset getting the patient details
					objRS7.Open strSQL7, objConn,1 , 3

					if not objRSHCC.EOF then
					If Len(objRSHCC("HepUPIN"))>0 then
					Set objRS8 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL8 = "Select * from Physicians Where UPIN ='" &objRSHCC("HepUPIN") &"'  "
					'Open the recordset getting the patient details
					objRS8.Open strSQL8, objConn,1 , 3
					End If
					End If

					dim NCInitial
					NCInitial = ""
					dim SWInitial
					SWInitial = ""
					dim AllAttendings
					AllAttendings = ""
					dim DonorSurgeon
					DonorSurgeon=""


					Set objRS12 = Server.CreateObject("ADODB.Recordset")

					'Set the SQL string
					strSQL12 = "Select SWInitial, EmployFName, EmployLName,EmployMInitial,SurgeonUPIN, HepUPIN, FormerDeCastro  from qNurseEmail Where PatientID =" & RecordPatientID &" and Status<>'Inactive'  order by ReferralDate desc  "
					'Open the recordset getting the patient details
					objRS12.Open strSQL12, objConn,1 , 3



					If objRS12.RecordCount=1 then
					    NCInitial = Left(objRS12("EmployFName"),1)&""&objRS12("EmployMInitial")&""&Left(objRS12("EmployLName"),1)
					    SWInitial = objRS12("SWInitial")
					    DonorSurgeon = objRS12("HepUPIN")
					    If Len(objRS12("SurgeonUPIN"))>0 then
					      
					        'Set the SQL string
					        Set objRS4 = Server.CreateObject("ADODB.Recordset")
					        strSQL4 = "Select * from Physicians Where UPIN ='" &objRS12("SurgeonUPIN") &"'  "
					        'Open the recordset getting the patient details
					        objRS4.Open strSQL4, objConn,1 , 3
					        If objRS12("FormerDeCastro") then 
					            If Not objRS4.EOF Then AllAttendings = objRS4("LName")&" (Former De Castro)"
					        Else
					            If Not objRS4.EOF Then AllAttendings = objRS4("LName")
					        End if
					        objRS4.Close
					        Set objRS4 = Nothing
					     End If

					Else
					    Do While not objRS12.EOF
					        NCInitial = NCInitial & Left(objRS12("EmployFName"),1)&""&objRS12("EmployMInitial")&""&Left(objRS12("EmployLName"),1)&"/"
					        SWInitial = SWInitial & objRS12("SWInitial")&"/"
					        If Len(objRS12("SurgeonUPIN"))>0 then
    					            'Set the SQL string
					                Set objRS4 = Server.CreateObject("ADODB.Recordset")
					                strSQL4 = "Select * from Physicians Where UPIN ='" &objRS12("SurgeonUPIN") &"'  "
					                'Open the recordset getting the patient details
					                objRS4.Open strSQL4, objConn,1 , 3
					                If objRS12("FormerDeCastro") then
					                     AllAttendings = AllAttendings & objRS4("LName")&" (Former De Castro)/"
					                Else
					                    AllAttendings = AllAttendings & objRS4("LName")&"/"
					                End If
					                objRS4.Close
					                Set objRS4 = Nothing
					        End If
					    objRS12.MoveNext
					    loop
					End If
					objRS12.Close
					Set objRS12 = Nothing




					'Color Deferred wording
					Dim PatientStatusLabel
					Set objRS12 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL12 = "Select PatientStatus, DaysSinceDeferred from max_adm.qKPDeferredColorFlag Where PatientID =" & RecordPatientID &"    "
					'Open the recordset getting the patient details
					objRS12.Open strSQL12, objConn,1 , 3
					If objRS12.RecordCount=1 then
					    if objRS12("DaysSinceDeferred") <=60 then
					    PatientStatusLabel = "<font color=green>"&objRS12("PatientStatus")&"</font>"
					    ElseIf objRS12("DaysSinceDeferred") >120 then
					    PatientStatusLabel = "<font color=red>"&objRS12("PatientStatus")&"</font>"
					    Else
					    PatientStatusLabel = "<font color=yellow>"&objRS12("PatientStatus")&"</font>"
					    End If
					Else
					PatientStatusLabel = objRS("PatientStatus")
					End If
					objRS12.Close
					Set objRS12 = Nothing



				    Dim HRisk
				    HRisk = ""
				    Dim HRiskNote
				    HRiskNote = ""
				     Set objRS13 =  Server.CreateObject("ADODB.Recordset")
					 objRS13.Open "Select* from IDReviewHighRiskDonors where PatientID = " & RecordPatientID&" and Removed ='0' ", objConn, 1, 3
					If not objRS13.EOF then


					     Set objRS15 =  Server.CreateObject("ADODB.Recordset")
					    objRS15.Open "Select* from Reminder where PatientID = " & RecordPatientID&" and Reminder ='1-3 months high risk post-transplant labs due' ", objConn, 1, 3
					    If not objRS15.EOF then
					    if Datediff("m",objRS15("ReminderDate"), Date())<5 and  Datediff("d",objRS15("ReminderDate"), LastLabsDate)<-60 then
					    HRisk = "1-3 months high risk post-transplant labs due on "&objRS15("ReminderDate")&" <br>"
					    End IF
					    End IF
					    objRS15.Close
					    Set objRS15 = Nothing

					    Set objRS15 =  Server.CreateObject("ADODB.Recordset")
					    objRS15.Open "Select* from Reminder where PatientID = " & RecordPatientID&" and Reminder ='12 months high risk post-transplant labs due' ", objConn, 1, 3
					    If not objRS15.EOF then
					    if Datediff("m",objRS15("ReminderDate"), Date())>=-4 and  Datediff("d",objRS15("ReminderDate"), LastLabsDate)<-60 then
					    HRisk = HRisk&"12 months high risk post-transplant labs due on "&objRS15("ReminderDate")&" <br>"
					    End IF
						End If
					    objRS15.Close
					    Set objRS15 = Nothing


					    HRiskNote = "Recipient of organ from PHS increased risk donor"
					End If
					objRS13.Close
					Set objRS13 = Nothing

					If objRS("PatientType")="Donor" then
					Set objRS9 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL9 = " SELECT PatientID, OpDate FROM  dbo.LDonorProc Where PatientID =" & RecordPatientID &"  UNION SELECT   PatientID, OpDate FROM   dbo.KDonorProc  Where PatientID =" & RecordPatientID &" order by OpDate desc "

					'Open the recordset getting the patient details
					objRS9.Open strSQL9, objConn,1 , 3

    	            DonorStage = ""
    	            If Not objRS11.EOF Then
    	                    If len(objRS11("OpDate"))>0 Then
    	                    	DonorStage = "Donated"
    	                    ElseIf len(objRS11("PreOpDate"))>0 Then
    	                    	DonorStage = "Pre-op"
    	                    ElseIf len(objRS11("CommitteeDate"))>0 Then
    	                    	DonorStage = "Selection"
    	                    ElseIf len(objRS11("DonorAppointDate"))>0 Then
    	                    	DonorStage = "Evaluation"
    	                    ElseIf len(objRS11("StartWorkupDate"))>0 Then
    	                    	DonorStage = "Work-up"
    	                    ElseIf len(objRS11("MDReviewDate"))>0 Then
    	                    	DonorStage="Records Reviewed"
    	                    ElseIf len(objRS11("RecReceivedDate"))>0 Then
    	                    	DonorStage="Records Received"
    	                    ElseIf len(objRS11("RoiReceivedDate"))>0 Then
    	                    	DonorStage="ROI Received"
    	                    ElseIf len(objRS11("IDAScreenDate"))>0 Then
    	                    	DonorStage="Screening Completed"
    	                    Else
    	                    	DonorStage = "New Referral"
    	                    End If
    	            End If

					End If
					%>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
							<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")&" "&objRS("MiddleName")%><%if len(objRS("AKA"))>0 then response.write " ("&objRS("AKA")&")" %></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientType")%><%If objRS("SeenSpokane") then Response.write " <br><i><font size=-1> Seen in Spokane</font></i>"%><%If objRS("PatientType")="Donor" then if not objRS11.EOF then Response.write " "&objRS11("DonorAgree")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=Replace(Replace(objRS("HospitalNum"),"-",""),"#","")%>  DOB: <%=objRS("DOB")%></b></Font></td>
							</tr>
			</table>
		<%	Set objRSTx = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL = "Select Attendings.Name, Transplants.TxDate  from Transplants LEFT OUTER JOIN Attendings ON Transplants.Surgeon1ID = dbo.Attendings.UPIN Where PatientID =" & RecordPatientID &" order by TxDate desc "

					'Open the recordset getting the patient details
					objRSTx.Open strSQL, objConn,1 , 3


					Do While not objRSTx.EOF
					       TxDates = TxDates &objRSTx("TxDate")&" "

					objRSTx.MoveNext
					loop
					objRSTx.Requery
					
					

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRSDate = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = objConn
					objCmd.CommandText = "qLastContactDate"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = RecordPatientID
					objCmd.Parameters.Append objParm

					Set objRSDate = objCmd.Execute


					%>
			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
							<td align="left" >
							<Font color="#191995"  size=2>
								<%If not objRSDate.EOF then
								Response.Write("Last contact: ")
									If ISNull(objRSDate("ComDate")) and ISNull(objRSDate("LabDate")) and ISNull(objRSDate("EventDate")) then
										Response.Write objRSDate("EventDate")
									ElseIf ISNull(objRSDate("ComDate")) and Len(objRSDate("LabDate"))>0 and ISNull(objRSDate("EventDate")) then
										Response.Write objRSDate("LabDate")
									ElseIf Len(objRSDate("ComDate"))>0 and ISNull(objRSDate("LabDate")) and ISNull(objRSDate("EventDate")) then
										Response.Write objRSDate("ComDate")
									ElseIf Len(objRSDate("ComDate"))>0 and Len(objRSDate("LabDate"))>0 and ISNull(objRSDate("EventDate")) then
										If objRSDate("ComDate")>=objRSDate("LabDate") then
										Response.Write objRSDate("ComDate")
										Else
										Response.Write objRSDate("LabDate")
										End If
									ElseIf ISNull(objRSDate("ComDate")) and Len(objRSDate("LabDate"))>0 and Len(objRSDate("EventDate"))>0 then
										If objRSDate("EventDate")>=objRSDate("LabDate") then
										Response.Write objRSDate("EventDate")
										Else
										Response.Write objRSDate("LabDate")
										End If
									ElseIf Len(objRSDate("ComDate"))>0 and ISNull(objRSDate("LabDate")) and Len(objRSDate("EventDate"))>0 then
										If objRSDate("EventDate")>=objRSDate("ComDate") then
										Response.Write objRSDate("EventDate")
										Else
										Response.Write objRSDate("ComDate")
										End If
									ElseIf objRSDate("ComDate")>=objRSDate("LabDate") then
										If objRSDate("ComDate")<=objRSDate("EventDate") and objRSDate("EventDate")>=objRSDate("LabDate") then
										Response.Write objRSDate("EventDate")
										Else
										Response.Write objRSDate("ComDate")
										End If
									ElseIf objRSDate("ComDate")<objRSDate("LabDate") then
										If objRSDate("ComDate")<=objRSDate("EventDate") and objRSDate("EventDate")>=objRSDate("LabDate") then
										Response.Write objRSDate("EventDate")
										Else
										Response.Write objRSDate("LabDate")
										End If
									Else
									Response.Write objRS("ReferralDate")
									End If

								End If%>
								</Font></td>

							<td align="left" >

							<Font color="#191995"  size=3>
								<b><%If not objRSTx.EOF then Response.write "Tx Date: "&TxDates%>
								
								<%If objRS("PatientType")="Outside Tx" and not objRS7.EOF then Response.write "Tx Date: "&objRS7("TxDate")%>
								<%If objRS("PatientType")="Donor" then if not objRS9.EOF then Response.write "Donation Date: "&objRS9("OpDate")%>
								</b></Font>
								<%if not objRSHCC.EOF then %>
								<font  color="orange" size=4><b><%if Left(objRSHCC("PrimDx"),4)= "4400" or  Left(objRSHCC("PrimDx"),4)="4401"  or Left(objRSHCC("SecDx"),4)= "4400" or  Left(objRSHCC("SecDx"),4)="4401" or objRSHCC("HCCIncidental") then response.Write "HCC"%><%if objRSHCC("HCCIncidental") then response.Write " Incidental" %></b></font>
								<%end If %>
								<%if not objRSHCC.EOF then %>
								<font  color="green" size=4><b><%if Left(objRSHCC("PrimDx"),4)= "4403" or Left(objRSHCC("SecDx"),4)="4403"  then response.Write "CCA"%></b></font>
								<font  color="green" size=3><br /><%if objRSHCC("ToxScreening") then response.Write " Undergoing Tox Screens" %>
								<%if objRSHCC("THCScreen")or objRSHCC("AlcoholScreen") or objRSHCC("NicoCotScreen") then response.Write " for" %>
								<%if objRSHCC("THCScreen") then response.Write " THC" %>
								<%if objRSHCC("AlcoholScreen") then response.Write " Alcohol" %>
								<%if objRSHCC("NicoCotScreen") then response.Write " Nicotine/Cotinine" %>
								</font>
								<%end If %>
								<font  color="orange" size=4><b><%if (objRS("Organ")="Kidney" or objRS("Organ")="Kidney&Pancreas") and objRS("Status")="Activated" and objRS("CMVAb")= "Negative"  then response.Write "CMV Ab Negative/Discuss with Nephrology/Notify ID "%><%if (objRS("Organ")="Kidney" or objRS("Organ")="Kidney&Pancreas") and objRS("Status")="Activated" and objRS("EBVIgG")= "Negative"  then response.Write "<br>EBVIgG Negative/Discuss with Nephrology/Notify ID"%><%if (objRS("Organ")="Kidney" or objRS("Organ")="Kidney&Pancreas") and objRS("Status")="Activated" and objRS("HBcAb")= "Positive"  then response.Write "<br>HBcAb Positive/Discuss with Nephrology/Notify ID"%></b></font>
                                <%if not objRS10.EOF then %>
								<font  color="orange" size=3><b>Cardiac Workup to be done locally</b></font>
								<%end If %>
								<%if not objRS27.EOF then %>
								<font  color="orange" size=3><b>Pre Liver Kaiser Provider</b></font>
								<%end If %>
								<%if not objRS14.EOF then %>
								<br /><font  color="orange" size=3>Needs liver transplant policies</font>
								<%end If %>
								<%if not objRS16.EOF then %>
								<br /><font  color="orange" size=3>Needs KP transplant policies</font>
								<%end If %>
								<%if objRS("NotifyABOIncompatible") then %>
								<br /><font  color="orange" size=3>Eligible to receive ABOi liver</font>
								<%end if %>
								<%if not objRS17.EOF then %>
								<%if objRS17("TBPostTxTreat")="Yes" then %>
								<br /><font  color="orange" size=3>Needs TB treatment post-tx</font>
								<%end if %>

								<%if objRS17("EBVPostTxTreat")="Yes" then %>
								<br /><font  color="orange" size=3>Needs EBV monitoring post-tx</font>
								<%end if %>
								<%end If %>
								<%if objRS("CoumadinManagedACC") then %>
								<br /><font  color="orange" size=3>COUMADIN managed by UW ACC</font>
								<%end if %>
								<%if objRS("WoundVac") then %>
								<br /><font  color="orange" size=3>Wound Vac</font>
								<%end if %>
								</td>

							<td align="right">
							<Font color="#191995"  size=3>
								<b><%=DonorStage&" "&PatientStatusLabel%></b></Font>
								<%if len(NCInitial)>0 then response.write "<br>NC: "&NCInitial%><%if len(SWInitial)>0 then response.write "<br>SW: "&SWInitial%>
							    <%if len(BoxNum)>0 then response.write "<br>Offsite Box#: "&BoxNum %></td>
							</tr>
							<tr><td align="left">
							    <%if len(objRS("SWFlagFromSW"))>0 then %>
							    <a target=_top href="<%=Session("max2Url")%>default.aspx?tab=swfup&MRN=U<%=MRN%>&page=vbs/patient/SWFollowup.asp&ID=<%=Request.QueryString("ID")%>"><img src="red_flag_small.png" width="15" border="0" /></a>
								<%end if %>
								 <%if len(objRS("SWFlagFromNC"))>0 then %>
							    <a target=_top href="<%=Session("max2Url")%>default.aspx?tab=swfup&MRN=U<%=MRN%>&page=vbs/patient/SWFollowup.asp&ID=<%=Request.QueryString("ID")%>"><img src="red_flag_small.png" width="15" border="0"  /></a>
								<%end if %>
								 <%if len(objRS("SWFlagFromMD"))>0 then %>
							    <a target=_top href="<%=Session("max2Url")%>default.aspx?tab=swfup&MRN=U<%=MRN%>&page=vbs/patient/SWFollowup.asp&ID=<%=Request.QueryString("ID")%>"><img src="red_flag_small.png" width="15" border="0"  /></a>
								<%end if %>
								 <%if len(objRS("SWFlagFromPsych"))>0 then %>
							    <a target=_top href="<%=Session("max2Url")%>default.aspx?tab=swfup&MRN=U<%=MRN%>&page=vbs/patient/SWFollowup.asp&ID=<%=Request.QueryString("ID")%>"><img src="red_flag_small.png" width="15" border="0"  /></a>
								<%end if %>
								 <%if len(objRS("SWFlagFromNutrition"))>0 then %>
							    <a target=_top href="<%=Session("max2Url")%>default.aspx?tab=swfup&MRN=U<%=MRN%>&page=vbs/patient/SWFollowup.asp&ID=<%=Request.QueryString("ID")%>"><img src="red_flag_small.png" width="15" border="0"  /></a>
								<%end if %>
								<%if objRS("PatientID")="54285" then %>
								<a href="../patient/U6918757_behavior_expectation.pdf" target="_blank">Behavior_Expectation_Letter</a>
								<%end if %>
								<%If objRS("FlagStartDate")<=Now() and objRS("FlagEndDate")>=Now() then%>
								<Font color="red"  size=3><%=objRS("Flag")%></Font>
								<%End IF%>
								
								<br ><Font color="red"  size=3><%=objRS("Alert")%></Font>
								<Font color="purple"  size=3><%if objRS("EPICUpdate") then response.write " EPIC Demographics Updated"%></Font>
								
								<%if len(HCVFlag)>0 then%>
								<br /><Font color="red"  size=3><%=HCVFlag%></Font>
								<%end if %>
								<%if len(HBVFlag)>0 then%>
								<br /><Font color="red"  size=3><%=HBVFlag%></Font>
								<%end if %>
								<%if objRS("PreemtiveWeekCMV") then%>
								<br /><Font color="red"  size=3>On Post Liver CMV Preemptive Therapy D+/R-</Font>
								<%end if %>
								<%if len(HRisk)>0 then%>
								<br /><Font color="orange"  size=3><b><%=HRisk%></b></Font>
								<%end if %>
								<%if len(HRiskNote)>0 then%>
								<br /><Font color="red"  size=3><%=HRiskNote%></Font>
								<%end if %>
								<%if len(txtIsNKR)>0 then%>
								<br /><Font color="red"  size=3><%=txtIsNKR%></Font>
								<%end if %>
								</td>
								<td colspan="2" align="right">
								<%if not objRS28.EOF then%>
								<br /><Font color="green"  size=3><i>Patient aware of One Visitor Policy</i></Font>
								<%end if %>
								<%Do while not objRS5.EOF %>
								    <%if objRS5("Type")="Natera Registry" then %>
									<Font color="red"  size=3>In Natera Registry - order Prospera only</Font>
									<br>
									<%elseif objRS5("Type")="CareDx Registry" then %>
									<Font color="red"  size=3>In CareDx Registry - order AlloSure only</Font>
									<br>
									<%elseif objRS5("Type")="Trulo Registry" then %>
									<Font color="red"  size=3>In Trulo Registry - do not order cfDNA</Font>
									<br>
									<%else %>
									<Font color="red"  size=3>On <%=objRS5("Type")%><%If len(objRS5("OtherType"))>0 then response.write " ("&objRS5("OtherType")&")"%> Study </Font>
									<br>
									<%end if %>
								<%objRS5.MoveNext
								loop%>
								<%if not objRS21.EOF and (objRS("Organ")="Liver" or objRS("Organ")="Intestine" or IsNull(objRS("Organ"))) then response.write "<br><Font color=red  size=3>In Limaye Transplant Biospecimen Repository</font>"%>
								<%if not objRS19.EOF then response.write "<br><Font color=orange  size=3>On HCV Treatment</font>"%>
								</td>
							</tr>
			</table>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
			<tr valign=top>
			<td><form target=_top action="<%=Session("max2Url")%>default.aspx?tab=ce&MRN=U<%=MRN%>&page=vbs/patient/medicalEvent.asp&ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="Events">
					</form></td>
			<td><form target=_top action="<%=Session("max2Url")%>default.aspx?tab=labs&page=labs.aspx&ID=<%=Request.QueryString("ID")%>&MRN=U<%=MRN%>&app=" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="Labs">
					</form></td>
			<td><form target=_top action="<%=Session("max2Url")%>default.aspx?tab=med&MRN=U<%=MRN%>&page=vbs/patient/medication.asp&ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="Meds">
					</form></td>
			<td><form target=_top action="<%=Session("max2Url")%>default.aspx?tab=com&MRN=U<%=MRN%>&page=vbs/patient/communicationLog.asp&ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="Communications">
					</form></td>
			<td><form target="_blank" action="../reports/correspondenceCoverSheet.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="Outside Corr. Cover">
					</form></td>
			<td><form target="_blank" action="../reports/outsideLabsCoverSheet.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="Labs Cover">
					</form></td>
			<%if len(objRS("ReferralID"))>0 then %>
			<td><form target=_top action="<%=Session("max2Url")%>default.aspx?tab=pretx&MRN=U<%=MRN%>&page=vbs/pre-tx/studies.asp&Referral=<%=objRS("ReferralID")%>&ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="WU Studies">
					</form></td>
		    <%end if %>
			<td><input onclick = "window.print();" value="Print" type="button"/></td>
			</tr>



			<%Set objRS12 = Server.CreateObject("ADODB.Recordset")
						strSQL12 = "Select * from max_adm.qLiverSummaryWorkup  Where PatientID =" & RecordPatientID &"  ORDER BY HepatologyOnly, ReferralDate DESC   "
					    objRS12.Open strSQL12, objConn,1 , 3 %>
					    <%if not objRS12.EOF then

					if objRS12("Status")="Activated" then
					    'get lab Meld score if activated on liver waitlist
						valCre=""
                        valBili=""
                        valNa=""
                        valINR=""
                        valMELD=""

                        valMELDDate=""


                    UMRN = "U" & Replace(objRS("HospitalNum"),"-","")

                    maxlabsdate=""
                	maxOrigin = ""
                	maxlabdate=""

                    Set objRS13 = Server.CreateObject("ADODB.Recordset")
					objRS13.Open "Select labdate From LabValues Where PatientID="&RecordPatientID&"  and LabNum =20 order by LabDate desc " , objConn, 1, 3
					maxlabdate="1/1/1900"
					Do While not objRS13.EOF
					set objRSBil = Server.CreateObject("ADODB.Recordset")
					objRSBil.Open "Select labdate From LabValues Where PatientID="&RecordPatientID&"  and LabNum =22 and LabDate='"&objRS13("LabDate")&"' " , objConn, 1, 3
					if not objRSBil.EOF then
					    maxlabdate=objRS13("LabDate")
					    objRSBil.Close
		                Set objRSBil = Nothing
		                Exit Do
					else
					    objRS13.MoveNext
					    objRSBil.Close
		                Set objRSBil = Nothing

					End If
					Loop



		sql = "SELECT l.collect_dttm " & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.test_mcode ='PROINR' " & _
		" ORDER BY l.collect_dttm  desc"
		Set mindRS = conn_mind.Execute(sql)
		maxcollectdate = "1/1/1900"
		Do While not mindRS.EOF

		        sql = "SELECT l.collect_dttm" & _
		        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		        " WHERE i1.id = '" & UMRN & "'" & _
		        " AND i1.ent_id = i2.ent_id" & _
		        " AND i2.id = l.pat_no" & _
		        " AND l.collect_dttm = '" &mindRS("collect_dttm")& "'" & _
		        " AND l.test_mcode ='BIL' "
		        Set mindRSBil = conn_mind.Execute(sql)
		        if not mindRSBil.EOF then
					    maxcollectdate=mindRS("collect_dttm")
					    mindRSBil.Close
		                Set mindRSBil = Nothing
		                Exit Do
					else
					    mindRS.MoveNext
					    mindRSBil.Close
		                Set mindRSBil = Nothing

					End If
		Loop


		sql = "SELECT l.collect_dttm " & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.test_mcode ='PROINR' " & _
		" ORDER BY l.collect_dttm  desc"
		Set mindRS1 = conn_mindh.Execute(sql)
		maxcollectdate1 = "1/1/1900"
		Do While not mindRS1.EOF

		        sql = "SELECT l.collect_dttm" & _
		        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		        " WHERE i1.id = '" & UMRN & "'" & _
		        " AND i1.ent_id = i2.ent_id" & _
		        " AND i2.id = l.pat_no" & _
		        " AND l.collect_dttm = '" &mindRS1("collect_dttm")& "'" & _
		        " AND l.test_mcode ='BIL' "
		        Set mindRSBil1 = conn_mindh.Execute(sql)
		        if not mindRSBil1.EOF then
					    maxcollectdate1=mindRS1("collect_dttm")
					    mindRSBil1.Close
		                Set mindRSBil1 = Nothing
		                Exit Do
					else
					    mindRS1.MoveNext
					    mindRSBil1.Close
		                Set mindRSBil1 = Nothing

					End If
		Loop


If CDate(maxcollectdate)="1/1/1900" and  CDate(maxcollectdate1)="1/1/1900" and CDate(maxlabdate)="1/1/1900" Then
    maxlabsdate = "1/1/1900"
Else

		If CDate(maxcollectdate) > CDate(maxcollectdate1) And CDate(maxcollectdate) > CDate(maxlabdate) Then
		  maxlabsdate = maxcollectdate
		  maxOrigin = "UW"
		ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) And CDate(maxcollectdate1) > CDate(maxlabdate) Then
		 maxlabsdate = maxcollectdate1
		 maxOrigin = "H"
		Else
		  maxlabsdate = maxlabdate
		  maxOrigin = "Ext"
		End If

End If
					objRS13.Close
					Set objRS13 = Nothing
					mindRS.Close
					Set mindRS = Nothing
					mindRS1.Close
					Set mindRS1 = Nothing

			labresult = ""

If maxlabsdate="" or maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='PROINR' "
		Set mindRS = conn_mind.Execute(sql)
		labresult = mindRS("result")
		mindRS.Close
		Set mindRS = Nothing

        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='PROINR' "
		Set mindRS1 = conn_mindh.Execute(sql)
		labresult = mindRS1("result")
		mindRS1.Close
		Set mindRS1 = Nothing

        elseif maxOrigin = "Ext" then
            set objRS13 = Server.CreateObject("ADODB.Recordset")
		    objRS13.Open "Select * From LabValues Where PatientID="&RecordPatientID&" and LabDate = '"&maxlabsdate&"' and LabNum =20 " , objConn, 1, 3
			labresult = objRS13("LabValue")
			objRS13.Close
			Set objRS13 = Nothing

        End If

End If

                    If Len(labresult)>0 and IsNumeric(labresult) then
                         If labresult<1 then
                            valINR = 1
                         Else
                            valINR= labresult
                         End If
                        End If


			labresult = ""

If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='NA' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If

		mindRS.Close
		Set mindRS = Nothing

        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='NA' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If

		mindRS1.Close
		Set mindRS1 = Nothing

        elseif maxOrigin = "Ext" then
            set objRS13 = Server.CreateObject("ADODB.Recordset")
		    objRS13.Open "Select * From LabValues Where PatientID="&RecordPatientID&" and LabDate = '"&maxlabsdate&"' and LabNum =2 " , objConn, 1, 3
			If not objRS13.EOF then
			labresult = objRS13("LabValue")
			End If
			objRS13.Close
			Set objRS13 = Nothing

        End If

End If



                  If Len(labresult)>0 and IsNumeric(labresult)  then
                     If labresult<125 then
                        valNa = 125
                     Elseif labresult>137 then
                        valNa = 137
                     Else
                        valNa= labresult
                     End If
                    End If



  labresult = ""

If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='BIL' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If

		mindRS.Close
		Set mindRS = Nothing

        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='BIL' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If

		mindRS1.Close
		Set mindRS1 = Nothing

        elseif maxOrigin = "Ext" then
            set objRS13 = Server.CreateObject("ADODB.Recordset")
		    objRS13.Open "Select * From LabValues Where PatientID="&RecordPatientID&" and LabDate = '"&maxlabsdate&"' and LabNum =22 " , objConn, 1, 3
			If not objRS13.EOF then
			labresult = objRS13("LabValue")
			End If
			objRS13.Close
			Set objRS13 = Nothing

        End If

End If

                If Len(labresult)>0 and IsNumeric(labresult)  then
                     If labresult<1 then
                        valBili = 1
                     Else
                        valBili= labresult
                     End If
                    End If






  labresult = ""




If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='CRE' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		mindRS.Close
		Set mindRS = Nothing

        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='CRE' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		mindRS1.Close
		Set mindRS1 = Nothing

        elseif maxOrigin = "Ext" then
            set objRS13 = Server.CreateObject("ADODB.Recordset")
		    objRS13.Open "Select * From LabValues Where PatientID="&RecordPatientID&" and LabDate = '"&maxlabsdate&"' and LabNum =7 " , objConn, 1, 3
			If not objRS13.EOF then
			labresult = objRS13("LabValue")
			End If
			objRS13.Close
			Set objRS13 = Nothing

        End If

End If


                    If Len(labresult)>0 and IsNumeric(labresult) then
                    If objRS12("DialysisType")= "Hemodialysis" or objRS12("DialysisType")= "Peritoneal Dialysis" then
                        valCre=4
                     ElseIf  labresult<1 then
                        valCre = 1
                     Elseif labresult>4 then
                        valCre = 4
                     Else
                        valCre= labresult
                     End If
                    End If





                        If len(valCRE)>0 and Len(valBili)>0 and Len(valINR)>0 then
                        valMELD = Round((0.957*Log(valCre)+0.378*Log(valBili)+1.120*Log(valINR)+0.643)*10,0)
                        valMELDDate =  FormatDateTime(maxlabsdate,2)

                         If valMELD>40 then
					             valMELD = 40
					        End If

					        If valMELD>11 and Len(valNa)>0 then
					        valMELD = CLng(valMELD + 1.32 * (137 - valNa) - (0.033 * valMELD *(137 - valNa)))

        					End If

                        End If

		End if



					    %>
					    <table border="0" cellpadding="0" cellspacing="0" width="100%">

					    <tr>
							<td colspan="6" bgcolor="#dbdbdb" >Liver Diagnosis</td>
						</tr>
						<tr>
							<td colspan="6"><%if Len(objRS12("PrimDx"))>0 then Response.Write objRS12("PrimDx")&","%>
											<%if Len(objRS12("PrimDxSpecify"))>0 then Response.Write objRS12("PrimDxSpecify")&","%>
											<%if Len(objRS12("SecDx"))>0 then Response.Write objRS12("SecDx")&","%>
											<%if Len(objRS12("SecDxSpecify"))>0 then Response.Write objRS12("SecDxSpecify")&","%>
											<%if Len(objRS12("OtherDx"))>0 then Response.Write objRS12("OtherDx")&","%>


							</td>
						</tr>
                        <tr>
							<td bgcolor="#dbdbdb" width="5%" >ABO: </td>
							<td width="5%"><%=objRS12("ABO") %></td>
							<%if objRS12("Status")="Activated" then %>
							<td bgcolor="#dbdbdb" width="10%">Listed on:</td>
							<td width="15%"><%=objRS12("FirstListed")%></td>
							<td bgcolor="#dbdbdb" width="15%">MELD List/Lab:</td>
							<td width="50%"><%=objRS12("MELDScore")%> / <%=valMELD%></td>
						    <%else %>
						    <td width="10%"></td>
						    <td width="15%"></td>
						    <td width="15%"></td>
						    <td width="50%"></td>
						    <%end if %>

						</tr>
						</table>
                        <%end if
                        objRS12.Close
					    Set objRS12 = Nothing%>

					     <%Set objRS12 = Server.CreateObject("ADODB.Recordset")
						strSQL12 = "Select * from max_adm.qKPSummaryWorkup  Where PatientID =" & RecordPatientID &"  ORDER BY  ReferralDate DESC   "
					    objRS12.Open strSQL12, objConn,1 , 3 %>
					    <%if not objRS12.EOF then

					    if objRS12("Status")="Activated" or objRS12("Status")="In Workup" then%>

					    <table border="0" cellpadding="0" cellspacing="0" width="100%">
                        <tr><td><br /></td></tr>
                        <tr>
							<td bgcolor="#dbdbdb" width="5%" >ABO: </td>
							<td width="5%"><%=objRS12("ABO") %></td>
							<%if objRS12("Status")="Activated" then %>
							<td bgcolor="#dbdbdb" width="10%">Listed on:</td>
							<td width="15%"><%=objRS12("FirstListed")%></td>
							<td bgcolor="#dbdbdb" width="15%">Dialysis started:</td>
							<td width="15%"><%=objRS12("FirstDialysis")%></td>
							<td bgcolor="#dbdbdb" width="5%">CPRA:</td>
							<td width="15%"><%=objRS12("CPRA")%></td>
							<td bgcolor="#dbdbdb" width="15%"><%if Len(objRS12("GFRQualDate"))>0 then response.write "GFR Qualifying: "%></td>
							<td width="5%"><%=objRS12("GFRQualDate") %></td>
						    <%else %>
						    <td width="10%"></td>
						    <td width="15%"></td>
						    <td bgcolor="#dbdbdb" width="15%">Dialysis started:</td>
							<td width="15%"><%=objRS12("FirstDialysis")%></td>
							<td bgcolor="#dbdbdb" width="5%">CPRA:</td>
							<td width="15%"><%=objRS12("CPRA")%></td>
							<td></td>
							<td></td>
						    <%end if %>

						</tr>
						</table>


					    <%End if

					    End If


					     objRS12.Close
					    Set objRS12 = Nothing%>



					    <%Set objRS12 = Server.CreateObject("ADODB.Recordset")
					    strSQL = "Select  Transplants.TxDate, LAge, LHighRiskDonorViral, LiverType, Asystole, BrainDeath from Transplants INNER JOIN TxLClinical ON Transplants.TxID = dbo.TxLClinical.TxID  Where PatientID =" & RecordPatientID &" order by TxDate desc "
                   		objRS12.Open strSQL, objConn,1 , 3


					    If not objRS12.EOF then%>
					    <table border="0" cellpadding="0" cellspacing="0" width="100%">
					    <tr><td><br /></td></tr>
					     <tr>
							<td colspan="6" bgcolor="#dbdbdb" >Liver Transplant Donor Information:</td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" width="10%" >Donor Age: </td>
							<td width="5%"><%=objRS12("LAge") %></td>
							<%if objRS12("LHighRiskDonorViral")="Yes" or objRS12("LHighRiskDonorViral")="No" then %>
							<td bgcolor="#dbdbdb" width="25%">PHS Increased Risk Donor:</td>
							<td width="5%"><%=objRS12("LHighRiskDonorViral")%></td>
							<%else %>
							<td></td>
							<td></td>
							<%end if %>
							<td bgcolor="#dbdbdb" width="15%">Donor Type:</td>
							<td width="40%"><%if objRS12("LiverType")="Orthotopic Living Partial" then response.write "Living Donor"%>
							<%if objRS12("Asystole") then response.write "DCD Donor"%>
							<%if objRS12("BrainDeath") then response.write "Brain-Dead Donor"%></td>
						</tr>
					    </table>
	                <%end if

					    objRS12.Close
					   Set objRS12 = Nothing%>


			<hr color="#191995">
				<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="8%" bgcolor="#dbdbdb">SSN#:</td>
							<td width="14%" ><%If ViewSSN then response.Write objRS("SSN") else response.Write "###-##-"&Right(objRS("SSN"),4)%>
							               <br /> <%If ViewSSN then response.Write objRS("AltSSN") else response.Write "###-##-"&Right(objRS("AltSSN"),4)%></td>
							<td width="10%" bgcolor="#dbdbdb">Gender:</td>
							<td width="14%"><% If objRS("Gender")="F" Then Response.Write "Female" Else if objRS("Gender")="M" then Response.Write "Male"%></td>
							<td width="6%" bgcolor="#dbdbdb">Age:</td>
							<td width="14%"><%=Int((Date()-objRS("DOB"))/365.25)%>yrs</td>
							<td width="14%" bgcolor="#dbdbdb">Organ type:</td>
							<td width="20%"><%=objRS("Organ")%></td>
						</tr>
						<%if objRS("PatientType")="Donor" then %>
						<tr>
						<td></td>
						<td></td>
						<td bgcolor="#dbdbdb">Pronoun:</td>
						<td><%=objRS("PreferredPronoun")%></td>
						</tr>
						<%end if %>
				</table>
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Address</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Home Phone</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Emergency Contact 1</td>
						</tr>
						<tr>
							<td   rowspan="6"><%=UCase(objRS("FirstName"))&" "& UCase(objRS("LastName"))%><br /><%=UCase(objRS("Address"))&" "&UCase(objRS("Address2"))%><br /><%=UCase(objRS("City")&", "&objRS("State")&" "&objRS("Zip"))%><%if len(objRS("LocalAddress"))>0 then response.write "<br><br>Local Address: <br>"&UCase(objRS("LocalAddress")) %></td>
							<td width="2%"></td>
							<td><%=objRS("HomePhone")%></td>
							<td width="2%"></td>
							<%If objRS1.EOF then%>
							<td rowspan="4"></td>
							<%Else%>
							<td rowspan="4"><%=objRS1("FirstName")&" "&objRS1("LastName")&" ("&objRS1("Relationship")&") <br>"&"Home:"&objRS1("HomePhone")&" Email:"&objRS1("Email")&"<br>"&"Work:"&objRS1("WorkPhone")&" Cell:"&objRS1("OtherPhone")&"<br>"&objRS1("Comments")%></td>
							<%ENd If%>
						</tr>
						<tr>

							<td></td>
							<td></td>
							<td></td>

						</tr>
						<tr>

							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Work Phone</td>
							<td width="2%"></td>
						</tr>
						<tr>

							<td width="2%"></td>
							<td ><%=objRS("WorkPhone")%></td>
							<td width="2%"></td>
						</tr>
						<tr>


							<td ></td>
							<td  bgcolor="#dbdbdb">Cell Phone</td>
							<td ></td>
							<td bgcolor="#dbdbdb">Emergency Contact 2</td>
						</tr>
						<tr>


							<td width="2%"></td>
							<td><%=objRS("CellPhone")%></td>
							<td></td>
							<%if not objRS1.EOF then objRS1.MoveNext
							If objRS1.EOF then%>
							<td ></td>
							<%Else%>
							<td ><%=objRS1("FirstName")&" "&objRS1("LastName")&" ("&objRS1("Relationship")&") <br>"&"Home:"&objRS1("HomePhone")&" Email:"&objRS1("Email")&"<br>"&"Work:"&objRS1("WorkPhone")&" Cell:"&objRS1("OtherPhone")&"<br>"&objRS1("Comments")%></td>
							<%ENd If%>
						</tr>
						<%if not objRS1.EOF then objRS1.MoveNext
						If not objRS1.EOF then%>
						<tr>
							<td ></td>
							<td></td>
							<td></td>
							<td ></td>
							<td bgcolor="#dbdbdb">Emergency Contact 3</td>
						</tr>
						<tr>
						<td></td>
						<td></td>
						<td></td>
						<td></td>
						<td ><%=objRS1("FirstName")&" "&objRS1("LastName")&" ("&objRS1("Relationship")&") <br>"&"Home:"&objRS1("HomePhone")&" Email:"&objRS1("Email")&"<br>"&"Work:"&objRS1("WorkPhone")&" Cell:"&objRS1("OtherPhone")&"<br>"&objRS1("Comments")%></td>

						</tr>

						<%end If%>
						<%if not objRS1.EOF then objRS1.MoveNext
						If not objRS1.EOF then%>
						<tr>
							<td ></td>
							<td></td>
							<td></td>
							<td ></td>
							<td bgcolor="#dbdbdb">Emergency Contact 4</td>
						</tr>
						<tr>
						<td></td>
						<td></td>
						<td></td>
						<td></td>
						<td ><%=objRS1("FirstName")&" "&objRS1("LastName")&" ("&objRS1("Relationship")&") <br>"&"Home:"&objRS1("HomePhone")&" Email:"&objRS1("Email")&"<br>"&"Work:"&objRS1("WorkPhone")&" Cell:"&objRS1("OtherPhone")&"<br>"&objRS1("Comments")%></td>

						</tr>

						<%end If%>
						<%if not objRS1.EOF then objRS1.MoveNext
						If not objRS1.EOF then%>
						<tr>
							<td ></td>
							<td></td>
							<td></td>
							<td ></td>
							<td bgcolor="#dbdbdb">Emergency Contact 5</td>
						</tr>
						<tr>
						<td></td>
						<td></td>
						<td></td>
						<td></td>
						<td ><%=objRS1("FirstName")&" "&objRS1("LastName")&" ("&objRS1("Relationship")&") <br>"&"Home:"&objRS1("HomePhone")&" Email:"&objRS1("Email")&"<br>"&"Work:"&objRS1("WorkPhone")&" Cell:"&objRS1("OtherPhone")&"<br>"&objRS1("Comments")%></td>

						</tr>

						<%end If%>
						<tr>
							<td width="40%" bgcolor="#dbdbdb" >Country</td>
							<td width="2%"></td>
							<td width="15%" bgcolor="#dbdbdb">Alt. Phone</td>
							<td width="2%"></td>
							<td width="40%" bgcolor="#dbdbdb">Email</td>

						</tr>
						<tr>
							<td ><%=objRS("Country")%></td>
							<td width="2%"></td>
							<td><%=objRS("AltPhone")%></td>
							<td width="2%"></td>
							<td><%=objRS("Email")%>
							<%if objRS("EmailConsent") then response.write "<br>Consent for use: Yes" else response.write "<br>Consent for use: No"%>
							<%if Len(objRS("ContactMethods"))>0 then response.write "<br>Prefers contact by: "&objRS("ContactMethods")%>
							<%if Len(objRS("TelemedCap"))>0 then response.write "<br><font color=Blue>Telemedicine Capability: "&objRS("TelemedCap")%>
							<%if Len(objRS("SignECare"))>0 then response.write "<br><font color=Blue>eCare signed up: "&objRS("SignECare")%>
							</td>
						</tr>
						<%If Len(objRS("TMP_ADDR_LINE_1")) > 0 And objRS("TMP_ADDR_START_DT") <= Date And objRS("TMP_ADDR_END_DT") >= Date Then
							Response.Write "<tr><td colspan=4 nowrap><hr><b><font color=red>Temporary Address from "&objRS("TMP_ADDR_START_DT")&" to "&objRS("TMP_ADDR_END_DT")&"</font><br>"&objRS("TMP_ADDR_LINE_1")
							If Len(objRS("TMP_ADDR_LINE_2")) > 0 Then Response.Write "<br>"&objRS("TMP_ADDR_LINE_2")
							If Len(objRS("TMP_ADDR_LINE_3")) > 0 Then Response.Write "<br>"&objRS("TMP_ADDR_LINE_3")
							Response.Write "<br>"&objRS("TMP_CITY")&", "&objRS("TMP_STATE")&" "&objRS("TMP_ZIP")&"<hr></td></tr>"
						End If%>
						<tr>
							<td bgcolor="#dbdbdb" >Language</td>
							<td width="2%"></td>
							<td colspan="3" bgcolor="#dbdbdb">Travel Time</td>

						</tr>

						<tr>
							<td ><%=objRS("PrimLanguage")%> Interpreter needed?<% If objRS("Interpreter")=True Then Response.Write  " Yes" Else Response.Write " No"%>
								</td>

							<td width="2%"></td>
							<td colspan="3"><%=objRS("TravelTime")%></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >1. Lab. Address/Phone:</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" colspan="3">2. Lab. Address/Phone:</td>

						</tr>

						<tr>
							<td ><%=objRS("Laboratory")%></td>
							<td width="2%"></td>
							<td colspan="3"><%=objRS("Laboratory2")%></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >1. Pharmacy Address/Phone:</td>
							<td width="2%"></td>
							<td  bgcolor="#dbdbdb" colspan="3">2. Pharmacy Address/Phone:</td>

						</tr>

						<tr>
							<td ><%=objRS("Pharmacy")%></td>
							<td width="2%"></td>
							<td colspan="3"><%=objRS("Pharmacy2")%></td>

						</tr>
                       <tr>
							<td bgcolor="#dbdbdb" >1. Other Medical Facility Address:</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" colspan="3">2. Other Medical Facility Address/Phone:</td>

						</tr>
						<tr>
								<td ><%=objRS("MedFacility")%></td>
								<td width="2%"></td>
								<td colspan="3" ><%=objRS("MedFacility2")%></td>

						</tr>
						<%if objRS("EPICLabOrders") or Len(objRS("EPICLabOrdersDate"))>0 then %>
						<tr>
								<td colspan="5"><font color=green>EPIC Standing Lab Orders end date: <%=objRS("EPICLabOrdersDate")&" "&objRS("EPICLabOrdersDetail")%></td>

						</tr>
						<%end if %>
                        <%if objRS("LocalLabOrders") or Len(objRS("LocalLabOrdersDate"))>0 then %>
						<tr>
								<td colspan="5"><font color=green>Local Standing Lab Orders start date: <%=objRS("LocalLabOrdersDate")&" "&objRS("LocalLabOrdersDetail")%>
								</td>

						</tr>
						<%end if %>
						<%if objRS("LocalLabOrdersEnd") or Len(objRS("LocalLabOrdersDateEnd"))>0 then %>
						<tr>
								<td colspan="5"><font color=green>Local Standing Lab Orders end date: <%=objRS("LocalLabOrdersDateEnd")&" "&objRS("LocalLabOrdersDetailEnd")%>
								</td>

						</tr>
						<%end if %>
						<%if Len(objRS("KPCheckoutInfo"))>0 then%>
						<tr>
								<td bgcolor="#dbdbdb">KP Checkout Information: </td>
								<td></td>
								<td colspan="3" ><%=objRS("KPCheckoutInfo")%></td>

						</tr>
						<%end if %>
					</table>

					<hr color="#191995">
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="17%" bgcolor="#dbdbdb">MD1:<%If not objRS2.EOF then if objRS2("UWPrimNeph") then Response.write "<br>UW Prim Neph"%><%If not objRS2.EOF then if objRS2("Referring") then Response.write "<br>referring"%><%If not objRS2.EOF then if objRS2("PCP") then Response.write "<br>PCP"%></td>
							<td width="33%" ><%If not objRS2.EOF then Response.write objRS2("FName")&" "&objRS2("LName")&", "&objRS2("Address1")&", "&objRS2("Address2")&", "&objRS2("City")&", "&objRS2("State")&", "&objRS2("Zip")&" FAX: "&objRS2("Fax")&"<br>"&objRS2("Note")%>
							                 <%If not objRS2.EOF then %>
							                 <%if objRS2("ImmunoRx") then response.write "<font color=red><br>Responsible for immuno Rx." %>
							                 <%if objRS2("PrimGI") then response.write "<font color=red><br>Primary GI" %>
							                 <%if objRS2("CharityRx") then response.write "<font color=red><br>Responsible for Charity Care Rx." %>
							                 <%if objRS2("UWMailorder") then response.write "<font color=red><br>UW Mailorder Pharmacy" %>
							                 <%if objRS2("CareEverywhere") then response.write "<font color=purple><br>Uses Care Everywhere" %>
							                 <%If objRS2("UWStudy") then Response.write "<font color=red><br>Study Patient"%>
							                 <%end If %>
							                    </td>
							<td width="17%" bgcolor="#dbdbdb">Contact# MD1:</td>
							<td width="33%"><%If not objRS2.EOF then Response.write objRS2("Email")&"<br>"&objRS2("Phone")&"<br>NPI:"&objRS2("NPI")&"<br>"&objRS2("Comments")%></td>
						</tr>
						<tr></tr>
						<tr><%If not objRS2.EOF then objRS2.MoveNext%>
							<td width="17%" bgcolor="#dbdbdb">MD2:<%If not objRS2.EOF then if objRS2("Referring") then Response.write "<br>referring"%><%If not objRS2.EOF then if objRS2("PCP") then Response.write "<br>PCP"%></td>
							<td width="33%" ><%If not objRS2.EOF then Response.write objRS2("FName")&" "&objRS2("LName")&", "&objRS2("Address1")&", "&objRS2("Address2")&", "&objRS2("City")&", "&objRS2("State")&", "&objRS2("Zip")&" FAX: "&objRS2("Fax")&"<br>"&objRS2("Note")%>
							                 <%If not objRS2.EOF then %>
							                 <%if objRS2("ImmunoRx") then response.write "<font color=red><br>Responsible for immuno Rx." %>
							                 <%if objRS2("PrimGI") then response.write "<font color=red><br>Primary GI" %>
							                 <%if objRS2("CharityRx") then response.write "<font color=red><br>Responsible for Charity Care Rx." %>
							                 <%if objRS2("UWMailorder") then response.write "<font color=red><br>UW Mailorder Pharmacy" %>
							                 <%if objRS2("CareEverywhere") then response.write "<font color=purple><br>Uses Care Everywhere" %>
							                 <%If objRS2("UWStudy") then Response.write "<font color=red><br>Study Patient"%>
							                 <%end If %>
							                    </td>
							 <td width="17%" bgcolor="#dbdbdb">Contact# MD2:</td>
							<td width="33%"><%If not objRS2.EOF then Response.write objRS2("Email")&"<br>"&objRS2("Phone")&"<br>NPI:"&objRS2("NPI")&"<br>"&objRS2("Comments")%></td>
						</tr>
						<tr></tr>
						<tr><%If not objRS2.EOF then objRS2.MoveNext%>
							<td bgcolor="#dbdbdb">MD3:<%If not objRS2.EOF then if objRS2("PCP") then Response.write "<br>PCP"%></td>
							<td width="33%" ><%If not objRS2.EOF then Response.write objRS2("FName")&" "&objRS2("LName")&", "&objRS2("Address1")&", "&objRS2("Address2")&", "&objRS2("City")&", "&objRS2("State")&", "&objRS2("Zip")&" FAX: "&objRS2("Fax")&"<br>"&objRS2("Note")%>
							                 <%If not objRS2.EOF then %>
							                 <%if objRS2("ImmunoRx") then response.write "<font color=red><br>Responsible for immuno Rx." %>
							                 <%if objRS2("PrimGI") then response.write "<font color=red><br>Primary GI" %>
							                 <%if objRS2("CharityRx") then response.write "<font color=red><br>Responsible for Charity Care Rx." %>
							                 <%if objRS2("UWMailorder") then response.write "<font color=red><br>UW Mailorder Pharmacy" %>
							                 <%if objRS2("CareEverywhere") then response.write "<font color=purple><br>Uses Care Everywhere" %>
							                 <%If objRS2("UWStudy") then Response.write "<font color=red><br>Study Patient"%>
							                 <%end If %>
							                    </td>
							<td  bgcolor="#dbdbdb">Contact# MD3:</td>
							<td width="33%"><%If not objRS2.EOF then Response.write objRS2("Email")&"<br>"&objRS2("Phone")&"<br>NPI:"&objRS2("NPI")&"<br>"&objRS2("Comments")%></td>

						</tr>
						<tr></tr>
						<tr><%If not objRS2.EOF then objRS2.MoveNext%>
							<td bgcolor="#dbdbdb">MD4:<%If not objRS2.EOF then if objRS2("PCP") then Response.write "<br>PCP"%><%If not objRS2.EOF then if objRS2("Referring") then Response.write "<br>referring"%></td>
							<td width="33%" ><%If not objRS2.EOF then Response.write objRS2("FName")&" "&objRS2("LName")&", "&objRS2("Address1")&", "&objRS2("Address2")&", "&objRS2("City")&", "&objRS2("State")&", "&objRS2("Zip")&" FAX: "&objRS2("Fax")&"<br>"&objRS2("Note")%>
							                 <%If not objRS2.EOF then %>
							                 <%if objRS2("ImmunoRx") then response.write "<font color=red><br>Responsible for immuno Rx." %>
							                 <%if objRS2("PrimGI") then response.write "<font color=red><br>Primary GI" %>
							                 <%if objRS2("CharityRx") then response.write "<font color=red><br>Responsible for Charity Care Rx." %>
							                 <%if objRS2("UWMailorder") then response.write "<font color=red><br>UW Mailorder Pharmacy" %>
							                 <%if objRS2("CareEverywhere") then response.write "<font color=purple><br>Uses Care Everywhere" %>
							                 <%If objRS2("UWStudy") then Response.write "<font color=red><br>Study Patient"%>
							                 <%end If %>
							                    </td>
							<td  bgcolor="#dbdbdb">Contact# MD4:</td>
							<td width="33%"><%If not objRS2.EOF then Response.write objRS2("Email")&"<br>"&objRS2("Phone")&"<br>NPI:"&objRS2("NPI")&"<br>"&objRS2("Comments")%></td>

						</tr>
						<tr></tr>
						<tr><%If not objRS2.EOF then objRS2.MoveNext%>
							<td bgcolor="#dbdbdb">MD5:<%If not objRS2.EOF then if objRS2("PCP") then Response.write "<br>PCP"%><%If not objRS2.EOF then if objRS2("Referring") then Response.write "<br>referring"%></td>
							<td width="33%" ><%If not objRS2.EOF then Response.write objRS2("FName")&" "&objRS2("LName")&", "&objRS2("Address1")&", "&objRS2("Address2")&", "&objRS2("City")&", "&objRS2("State")&", "&objRS2("Zip")&" FAX: "&objRS2("Fax")&"<br>"&objRS2("Note")%>
							                 <%If not objRS2.EOF then %>
							                 <%if objRS2("ImmunoRx") then response.write "<font color=red><br>Responsible for immuno Rx." %>
							                 <%if objRS2("PrimGI") then response.write "<font color=red><br>Primary GI" %>
							                 <%if objRS2("CharityRx") then response.write "<font color=red><br>Responsible for Charity Care Rx." %>
							                 <%if objRS2("UWMailorder") then response.write "<font color=red><br>UW Mailorder Pharmacy" %>
							                 <%if objRS2("CareEverywhere") then response.write "<font color=purple><br>Uses Care Everywhere" %>
							                 <%If objRS2("UWStudy") then Response.write "<font color=red><br>Study Patient"%>
							                 <%end If %>
							                    </td>
							<td  bgcolor="#dbdbdb">Contact# MD5:</td>
							<td width="33%"><%If not objRS2.EOF then Response.write objRS2("Email")&"<br>"&objRS2("Phone")&"<br>NPI:"&objRS2("NPI")&"<br>"&objRS2("Comments")%></td>

						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Dialysis Center:</td>
							<td  ><%If not objRS6.EOF then response.Write objRS6("ShortName")%></td>
							<td  bgcolor="#dbdbdb">Dialysis Phone:</td>
							<td ><%If not objRS6.EOF then response.Write  objRS6("Phone")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Dialysis Started:</td>
							<td  ><%If not objRS6.EOF then response.Write objRS6("FirstDialysis")%></td>
							<td  bgcolor="#dbdbdb">Dialysis Fax:</td>
							<td ><%If not objRS6.EOF then response.Write objRS6("Fax")%></td>
						</tr>
						<tr></tr>
						<%If Len(objRS("SurgeonUPIN"))>0 then%>
						<tr>
							<td bgcolor="#dbdbdb">Attending:</td>
							<td  ><%=AllAttendings%></td>
							<td  bgcolor="#dbdbdb">Dialysis Sched.:</td>
							<td ><%If not objRS6.EOF then response.Write objRS6("DialysisSchedule")%></td>
						</tr>
						<%else%>
						<tr>
							<td bgcolor="#dbdbdb">Attending:</td>
							<td  ></td>
							<td  bgcolor="#dbdbdb">Dialysis Sched.:</td>
							<td ><%If not objRS6.EOF then response.Write objRS6("DialysisSchedule")%></td>
						</tr>
						<%end if%>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Surgeon:</td>
							<%If objRS("PatientType")="Donor" and objRS("Organ")<>"Liver" and Len(DonorSurgeon)>0 then
							    Set objRS4 = Server.CreateObject("ADODB.Recordset")
					        strSQL4 = "Select * from Physicians Where UPIN ='" &DonorSurgeon &"'  "
					        'Open the recordset getting the patient details
					        objRS4.Open strSQL4, objConn,1 , 3  %>
							<td  ><%=objRS4("LName")%></td>
							<% objRS4.Close
					        Set objRS4 = Nothing %>
							<%else %>
							<td  ><%If not objRSTx.EOF then response.write objRSTx("Name")%></td>
							<%end if %>
							<td  bgcolor="#dbdbdb">Dialysis Comment:</td>
							<td ><%If not objRS6.EOF then response.Write objRS6("Comments")&" "&objRS6("DialysisComment") %></td>
						</tr>
						<tr></tr>
						<%If Len(objRS("WUSpecialistLName"))>0 or Len(objRS("FCLName"))>0 then%>
						<tr>
							<td bgcolor="#dbdbdb">Pgr. Coordinator:</td>
							<td  ><%=objRS("WUSpecialistFName")&" "&objRS("WUSpecialistLName")%></td>
							<td  bgcolor="#dbdbdb">FC:</td>
							<td  ><%=objRS("FCFName")&" "&objRS("FCLName")%></td>
						</tr>
						<%End If%>
						<%if not objRSHCC.EOF then
						If Len(objRSHCC("HepUPIN"))>0 then%>
						<tr>
							<td bgcolor="#dbdbdb">Primary  Hepatologist:</td>
							<td  ><%If not objRS8.EOF then response.write objRS8("FName")&" "&objRS8("LName")%></td>
							<td  bgcolor="#dbdbdb">Hepatologist Phone:</td>
							<td ><%If not objRS8.EOF then response.write objRS8("Phone")%></td>
						</tr>
						<%else%>
						<tr>
							<td bgcolor="#dbdbdb">Hep Advocate:</td>
							<td  ></td>
							<td  bgcolor="#dbdbdb">Hepatologist Phone:</td>
							<td ></td>
						</tr>
						<%end if
						End If%>
				</table>
				<hr color="#191995">
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" >Insurance 1</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Insurance 2</td>
						</tr>
						<tr>
							<td  ><%if not objRS3.EOF then Response.Write objRS3("Type")&": "&objRS3("GroupName") %></td>
							<td width="2%"></td>
							<%if not objRS3.EOF then objRS3.MoveNext%>
							<td  ><%if not objRS3.EOF then Response.Write objRS3("Type")&": "&objRS3("GroupName") %></td>

						</tr>
						 <%Set objRS12 = Server.CreateObject("ADODB.Recordset")
						strSQL12 = "Select KPrimDx, KPrimDxSpecify, PPrimDx, PPrimDxSpecify, OtherDx from Workup INNER JOIN PreTxKPClinical ON Workup.ReferralID = PreTxKPClinical.ReferralID Where PatientID =" & RecordPatientID &" and Status<>'Inactive' ORDER BY  NephrologyOnly, ReferralDate DESC   "
					    objRS12.Open strSQL12, objConn,1 , 3 %>
					    <%if not objRS12.EOF then
					         Set objRS3again = Server.CreateObject("ADODB.Recordset")
					         objRS3again.Open strSQL3, objConn,1 , 3%>
					    <tr>
							<td  ><%if not objRS3again.EOF then%>
							           Covers LRD WU: <%if objRS3again("LRDwu")="No" then response.write "<font color=red>"&objRS3again("LRDwu")&"</font>" else response.write objRS3again("LRDwu")%>;
							           Tx: <%if objRS3again("LRDproc")="No" then response.write "<font color=red>"&objRS3again("LRDproc")&"</font>" else response.write objRS3again("LRDproc")%>;
							           Post-tx: <%if objRS3again("LRDpost")="No" then response.write "<font color=red>"&objRS3again("LRDpost")&"</font>" else response.write objRS3again("LRDpost")%>;
							      <%end if%>
							      <%if not objRS3again.EOF then%>
							           <br />Covers LURD WU: <%if objRS3again("LURDwu")="No" then response.write "<font color=red>"&objRS3again("LURDwu")&"</font>" else response.write objRS3again("LURDwu")%>;
							           Tx: <%if objRS3again("LURDproc")="No" then response.write "<font color=red>"&objRS3again("LURDproc")&"</font>" else response.write objRS3again("LURDproc")%>;
							           Post-tx: <%if objRS3again("LURDpost")="No" then response.write "<font color=red>"&objRS3again("LURDpost")&"</font>" else response.write objRS3again("LURDpost")%>;
							      <%end if%>
							      </td>
							<td width="2%"></td>
							<%if not objRS3again.EOF then objRS3again.MoveNext%>
						    <td  >
						    <%if not objRS3again.EOF then%>
							           Covers LRD WU: <%if objRS3again("LRDwu")="No" then response.write "<font color=red>"&objRS3again("LRDwu")&"</font>" else response.write objRS3again("LRDwu")%>;
							           Tx: <%if objRS3again("LRDproc")="No" then response.write "<font color=red>"&objRS3again("LRDproc")&"</font>" else response.write objRS3again("LRDproc")%>;
							           Post-tx: <%if objRS3again("LRDpost")="No" then response.write "<font color=red>"&objRS3again("LRDpost")&"</font>" else response.write objRS3again("LRDpost")%>;
							      <%end if%>
							      <%if not objRS3again.EOF then%>
							           <br />Covers LURD WU: <%if objRS3again("LURDwu")="No" then response.write "<font color=red>"&objRS3again("LURDwu")&"</font>" else response.write objRS3again("LURDwu")%>;
							           Tx: <%if objRS3again("LURDproc")="No" then response.write "<font color=red>"&objRS3again("LURDproc")&"</font>" else response.write objRS3again("LURDproc")%>;
							           Post-tx: <%if objRS3again("LURDpost")="No" then response.write "<font color=red>"&objRS3again("LURDpost")&"</font>" else response.write objRS3again("LURDpost")%>;
							      <%end if%>
						    </td>

						</tr>

					    <%objRS3again.Close
					   Set objRS3again = Nothing

					    end If
					    objRS12.Close
					   Set objRS12 = Nothing%>
						<tr>
							<td bgcolor="#dbdbdb" >Allergies</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Risk Factors</td>
						</tr>
						<tr>
							<td  ><%=objRS("Allergies")%></td>
							<td width="2%"></td>
							<td><%If objRS("PsychoRisk")="Yes" Then Response.Write"Psychosocial, "%>
							<%If objRS("ExhVAccess")="Yes" Then Response.Write"Exhausted vascular access, "%>
							<%If objRS("ExhPAccess")="Yes" Then Response.Write"Exhausted peritoneal access, "%>
							<%If objRS("Nephropathy")="Yes" Then Response.Write"Nephropathy, "%>
							<%If objRS("Retinopathy")="Yes" Then Response.Write"Retinopathy, "%>
							<%If objRS("Blindness")="Yes" Then Response.Write"Blindness, "%>
							<%If objRS("Neuropathy")="Yes" Then Response.Write"Neuropathy, "%>
							<%If objRS("Amputation")="Yes" Then Response.Write"Amputation, "%>
							<%If objRS("Gastroparesis")="Yes" Then Response.Write"Gastroparesis, "%>
							<%If objRS("Encephalopathy")="Yes"  Then response.write"Grade III or IV Encephalopathy, "%>
							<%If objRS("Creatinine")="Yes"  Then response.write"Creatinine => 2.0 mg/dl, "%>
							<%If objRS("MarkMusWasting")="Yes"  Then response.write"Marked muscle wasting,"%>
							<%If objRS("Ascites")="Yes"  Then response.write"Ascites,"%>
							<%If objRS("PrevAbdSurg")="Yes"  Then response.write"Previous Upper Abdominal Surgery,"%>
							<%If objRS("BactPeritonitis")="Yes"  Then response.write"Spontaneous Bacterial Peritonitis,"%>
							<%If objRS("PortalVein")="Yes"  Then response.write"Portal Vein Thrombosis,"%>
							<%If objRS("TIPSS")="Yes"  Then response.write"TIPSS"%>
							<%=objRS("OtherFactors")%>
							</td>

						</tr>


                        <%Set objRS12 = Server.CreateObject("ADODB.Recordset")
						strSQL12 = "Select KPrimDx, KPrimDxSpecify, PPrimDx, PPrimDxSpecify, OtherDx from Workup INNER JOIN PreTxKPClinical ON Workup.ReferralID = PreTxKPClinical.ReferralID Where PatientID =" & RecordPatientID &" and Status<>'Inactive' ORDER BY  NephrologyOnly, ReferralDate DESC   "
					    objRS12.Open strSQL12, objConn,1 , 3 %>
					    <%if not objRS12.EOF then %>
					    <tr>
							<td colspan="3" bgcolor="#dbdbdb" >Kidney/Pancreas Diagnosis</td>
						</tr>
						<tr>
							<td colspan="3">
											<%if Len(objRS12("KPrimDx"))>0 then Response.Write objRS12("KPrimDx")&","%>
											<%if Len(objRS12("KPrimDxSpecify"))>0 then Response.Write objRS12("KPrimDxSpecify")&","%>
											<%if Len(objRS12("PPrimDx"))>0 then Response.Write objRS12("PPrimDx")&","%>
											<%if Len(objRS12("PPrimDxSpecify"))>0 then Response.Write objRS12("PPrimDxSpecify")&","%>
											<%if Len(objRS12("OtherDx"))>0 then Response.Write objRS12("OtherDx")&","%>
							</td>
						</tr>
						<tr><td colspan="3"><hr color="#191995"></td></tr>

						<%strSQL2 = "Select StudyDate from AdditionalStudies Where ReferralID =" &objRS("ReferralID")&" and study = 'Tx Nephrology Visit' order by StudyDate desc "
			            Set objRS22 = Server.CreateObject("ADODB.Recordset")
			            objRS22.Open strSQL2, objConn, 1, 3

			            strSQL3 = "Select StudyDate from AdditionalStudies Where ReferralID =" &objRS("ReferralID")&" and study = 'Tx Team Visit' order by StudyDate desc "
			            Set objRS23 = Server.CreateObject("ADODB.Recordset")
			            objRS23.Open strSQL3, objConn, 1, 3

			            strSQL4 = "Select * from Reminder Where PatientID =" &objRS("PatientID")&"  order by ReminderDate "
			            Set objRS24 = Server.CreateObject("ADODB.Recordset")
			            objRS24.Open strSQL4, objConn, 1, 3

			            strSQL5 = "Select * from AdditionalStudies Where ReferralID =" &objRS("ReferralID")&"  and (StudyDate is Null) "
			            Set objRS25 = Server.CreateObject("ADODB.Recordset")
			            objRS25.Open strSQL5, objConn, 1, 3

			             strSQL6 = "Select * from Communication Where PatientID =" &objRS("PatientID")&"  order by ComDate desc "
			            Set objRS26 = Server.CreateObject("ADODB.Recordset")
			            objRS26.Open strSQL6, objConn, 1, 3%>
						<tr valign="top">
						    <td >
						        <table border="0" cellpadding="0" cellspacing="0" width="100%">
						            <tr ><td bgcolor="#dbdbdb">UW Visits</td>
						                <td bgcolor="#dbdbdb">WU Pending</td>
						            </tr>
						            <tr>
						                <td>Referral Date:<%=objRS("ReferralDate") %>
						                <br />Neph. Visit:<%if not objRS22.EOF then response.write objRS22("StudyDate") %>
						                <br />Team Visit:<%if not objRS23.EOF then response.write objRS23("StudyDate") %>
						                </td>
						                <td><%Do while not objRS25.EOF
				                        If objRS25("Study")="Other specify" then%>
					                        <%=objRS25("Other")%><br>
				                        <%Else%>
				                         <%=objRS25("Study")&" "&objRS25("Other")%><br>
				                        <%End IF%>
				                        <%objRS25.MoveNext
					                        Loop

				                        objRS25.Close
				                        Set objRS25 = Nothing
				                        %></td>
						            </tr>
						        </table>

						    </td>
						    <td  ></td>
						    <td >
						        <table border="0" cellpadding="0" cellspacing="0" width="100%">
						            <tr ><td bgcolor="#dbdbdb">Reminders</td>
						                <td bgcolor="#dbdbdb">Last Communication</td>
						            </tr>
						            <tr>
						                <td><%Do while not objRS24.EOF%>
				                        <%if  objRS24("ReminderDate")<Date() then%>
				                         <font color="red"><%=objRS24("ReminderDate")&": "&objRS24("Reminder")%></font><br>
				                        <%else %>
				                         <%=objRS24("ReminderDate")&": "&objRS24("Reminder")%><br>
				                        <%end If %>
				                    <%objRS24.MoveNext
					                    Loop

					                    objRS24.Close
				                    Set objRS24 = Nothing%></td>
						                <td><%if not objRS26.EOF then response.write objRS26("ComDate")&": "&objRS26("Message") %></td>
						            </tr>
						        </table>
						    </td>
						</tr>
                        <%
                        objRS22.Close
					Set objRS22 = Nothing

					objRS23.Close
					Set objRS23 = Nothing

					objRS26.Close
					Set objRS26 = Nothing


                        end if
                        objRS12.Close
					   Set objRS12 = Nothing%>

					   <%Set objRS12 = Server.CreateObject("ADODB.Recordset")
						strSQL12 = "Select PrimDx, PrimDxSpecify, SecDx, SecDxSpecify, OtherDx from Workup INNER JOIN max_adm.PreTxIntestineClinical ON Workup.ReferralID = max_adm.PreTxIntestineClinical.ReferralID Where PatientID =" & RecordPatientID &" and Status<>'Inactive'    "
					    objRS12.Open strSQL12, objConn,1 , 3 %>
					    <%if not objRS12.EOF then %>
					    <tr>
							<td colspan="3" bgcolor="#dbdbdb" >Intestine Diagnosis</td>
						</tr>
						<tr>
							<td colspan="3">
											<%if Len(objRS12("PrimDx"))>0 then Response.Write objRS12("PrimDx")&","%>
											<%if Len(objRS12("PrimDxSpecify"))>0 then Response.Write objRS12("PrimDxSpecify")&","%>
											<%if Len(objRS12("SecDx"))>0 then Response.Write objRS12("SecDx")&","%>
											<%if Len(objRS12("SecDxSpecify"))>0 then Response.Write objRS12("SecDxSpecify")&","%>
											<%if Len(objRS12("OtherDx"))>0 then Response.Write objRS12("OtherDx")&","%>
							</td>
						</tr>
                        <%end if
                        objRS12.Close
					   Set objRS12 = Nothing%>
						<tr>
							<td colspan="3" ><%=objRS("ReferralReason")%></td>
						</tr>
                        <tr><td colspan="3"><hr color="#191995"></td></tr>
					</table>

					<%


					'Close and dereference database objects


					objRS1.Close
					Set objRS1 = Nothing
					objRS2.Close
					Set objRS2 = Nothing
					objRS3.Close
					Set objRS3 = Nothing


					if not objRSHCC.EOF then
					If Len(objRSHCC("HepUPIN"))>0 then
					objRS8.Close
					Set objRS8 = Nothing
					ENd IF
					End If

					objRS5.Close
					Set objRS5 = Nothing

					objRS21.Close
					Set objRS21 = Nothing


					objRS6.Close
					Set objRS6 = Nothing
					objRS7.Close
					Set objRS7 = Nothing

                    objRS10.Close
					Set objRS10 = Nothing

					objRS14.Close
					Set objRS14 = Nothing

					objRS16.Close
					Set objRS16 = Nothing

					objRS17.Close
					Set objRS17 = Nothing

					objRS27.Close
					Set objRS27 = Nothing
					
					objRS28.Close
					Set objRS28 = Nothing

					objRS18.Close
					Set objRS18 = Nothing

					objRS19.Close
					Set objRS19 = Nothing



					if objRS("PatientType")="Donor" then
					objRS9.Close
					Set objRS9 = Nothing
					objRS11.Close
					Set objRS11 = Nothing
					ENd IF

					objRS.Close
					Set objRS = Nothing

					objRSHCC.Close
					Set objRSHCC = Nothing

					objRSTx.Close
					Set objRSTx = Nothing
					
					objRSDate.Close
					Set objRSdate = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
					objConn.Close
					Set objConn = Nothing




			%>

			<form action="updateDemo.asp" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					<input type="hidden" name="ID" value='<%=RecordPatientID%>'>
					<%If FullAccess then%>
					<input type=submit name=btnSubmit value="Edit">
					<%End If%>
					</form>

<%End IF

conn_mind.Close
Set conn_mind = Nothing
conn_mindh.Close
Set conn_mindh = Nothing
%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

