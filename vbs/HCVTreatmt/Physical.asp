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


					<%
					'Declare variables needed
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
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adVarChar
					Dim adDate
					Dim sql
					Dim MindRS
					Dim MaxRS
					Dim MRN
					Dim iDate
					Dim jDate
					Dim adParamInput
					Dim result
					Dim LabFirstDate
					Dim LabLastDate
					Dim LinesCount
					Dim conn_mind
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute




					%>
			<tr>

				<td valign="top" width="597">

					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>

			<%


' *******************************************************************************************************
' * Step1: Display the Med History data of a selected patient
' *******************************************************************************************************

			If Request.Form("Action") = "Update" Then
				'Set required variables
					adCmdText = 1

				    Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from max_adm.qHCVClinic Where (VisitID =" & Request.QueryString("VID")&") ", oConn, 1, 3


					'Start building the SQL string to update insurance table
					strSQL = "UPDATE max_adm.HCVClinic SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", Appearance = '"& Cstr(newstr(Request.Form("txtAppearance"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", MoodAlert = '"& Cstr(newstr(Request.Form("txtMoodAlert"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", MoodConfused = '"& Cstr(newstr(Request.Form("txtMoodConfused"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", MoodAnxious = '"& Cstr(newstr(Request.Form("txtMoodAnxious"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", MoodOriented = '"& Cstr(newstr(Request.Form("txtMoodOriented"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", MoodAcuteDistress = '"& Cstr(newstr(Request.Form("txtMoodAcuteDistress"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", MoodNoAcuteDistress = '"& Cstr(newstr(Request.Form("txtMoodNoAcuteDistress"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Respiration = '"& Cstr(newstr(Request.Form("txtRespiration"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", BPLArm1 = '"& Cstr(newstr(Request.Form("txtBPLArm1"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", BPRArm1 = '"& Cstr(newstr(Request.Form("txtBPRArm1"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", BPLArm2 = '"& Cstr(newstr(Request.Form("txtBPLArm2"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", BPRArm2 = '"& Cstr(newstr(Request.Form("txtBPRArm2"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", BPLArm3 = '"& Cstr(newstr(Request.Form("txtBPLArm3"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", BPRArm3 = '"& Cstr(newstr(Request.Form("txtBPRArm3"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", HR = '"& Cstr(newstr(Request.Form("txtHR"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", PulseR= '"& Cstr(newstr(Request.Form("txtPulseR"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", PulseL = '"& Cstr(newstr(Request.Form("txtPulseL"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Fundi = '"& Cstr(newstr(Request.Form("txtFundi"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", FundiNotSeen = '"& Cstr(newstr(Request.Form("txtFundiNotSeen"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", FundiPickList = '"& Cstr(newstr(Request.Form("txtFundiPickList"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Grade = '"& Cstr(newstr(Request.Form("txtGrade"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Sclera = '"& Cstr(newstr(Request.Form("txtSclera"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Conjunctiva = '"& Cstr(newstr(Request.Form("txtConjunctiva"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Oropharynx = '"& Cstr(newstr(Request.Form("txtOropharynx"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", ScleraDetail = '"& Cstr(newstr(Request.Form("txtScleraDetail"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", ConjunctivaDetail = '"& Cstr(newstr(Request.Form("txtConjunctivaDetail"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", OropharynxDetail = '"& Cstr(newstr(Request.Form("txtOropharynxDetail"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Neck = '"& Cstr(newstr(Request.Form("txtNeck"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", LymphNodes = '"& Cstr(newstr(Request.Form("txtLymphNodes"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", CarotidBruitL = '"& Cstr(newstr(Request.Form("txtCarotidBruitL"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", CarotidBruitR = '"& Cstr(newstr(Request.Form("txtCarotidBruitR"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", CarotidBruitLDetail = '"& Cstr(newstr(Request.Form("txtCarotidBruitLDetail"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", CarotidBruitRDetail = '"& Cstr(newstr(Request.Form("txtCarotidBruitRDetail"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Thyroid = '"& Cstr(newstr(Request.Form("txtThyroid"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", ThyroidDetail = '"& Cstr(newstr(Request.Form("txtThyroidDetail"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", JVP = '"& Cstr(newstr(Request.Form("txtJVP"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", JVPDetail = '"& Cstr(newstr(Request.Form("txtJVPDetail"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", CardiacS1 = '"& Cstr(newstr(Request.Form("txtCardiacS1"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", CardiacS2 = '"& Cstr(newstr(Request.Form("txtCardiacS2"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", CardiacRub = '"& Cstr(newstr(Request.Form("txtCardiacRub"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", CardiacGallop = '"& Cstr(newstr(Request.Form("txtCardiacGallop"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", CardiacMurmur = '"& Cstr(newstr(Request.Form("txtCardiacMurmur"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", CardiacDetail = '"& Cstr(newstr(Request.Form("txtCardiacDetail"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", LungsSound = '"& Cstr(newstr(Request.Form("txtLungsSound"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", LungsSoundDetail = '"& Cstr(newstr(Request.Form("txtLungsSoundDetail"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Lungs = '"& Cstr(newstr(Request.Form("txtLungs"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", LungsDetail = '"& Cstr(newstr(Request.Form("txtLungsDetail"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Abdomen = '"& Cstr(newstr(Request.Form("txtAbdomen"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Abdomendetail = '"& Cstr(newstr(Request.Form("txtAbdomendetail"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Liver = '"& Cstr(newstr(Request.Form("txtLiver"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", LiverDetail = '"& Cstr(newstr(Request.Form("txtLiverDetail"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Bowel = '"& Cstr(newstr(Request.Form("txtBowel"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", BowelDetail = '"& Cstr(newstr(Request.Form("txtBowelDetail"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Renal = '"& Cstr(newstr(Request.Form("txtRenal"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", RenalDetail = '"& Cstr(newstr(Request.Form("txtRenalDetail"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Neuro = '"& Cstr(newstr(Request.Form("txtNeuro"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", NeuroDetail = '"& Cstr(newstr(Request.Form("txtNeuroDetail"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Reflex = '"& Cstr(newstr(Request.Form("txtReflex"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", ReflexDetail = '"& Cstr(newstr(Request.Form("txtReflexDetail"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", SkinDetail = '"& Cstr(newstr(Request.Form("txtSkinDetail"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Skin = '"& Cstr(newstr(Request.Form("txtSkin"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Extremity = '"& Cstr(newstr(Request.Form("txtExtremity"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", ExtremityDetail = '"& Cstr(newstr(Request.Form("txtExtremityDetail"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", TreatPlan = '"& Cstr(newstr(Request.Form("txtTreatPlan"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", AssessPlan = '"& Cstr(newstr(Request.Form("txtAssessPlan"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Identification = '"& Cstr(newstr(Request.Form("txtIdentification"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", History = '"& Cstr(newstr(Request.Form("txtHistory"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Medications = '"& Cstr(newstr(Request.Form("txtMedications"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", Allergies = '"& Cstr(newstr(Request.Form("txtAllergies"&objRS1("VisitID"))))&"'"
					strSQL = strSQL & ", OtherIssues = '"& Cstr(newstr(Request.Form("txtOtherIssues"&objRS1("VisitID"))))&"'"

					If Len(Request.Form("txtWeightLbs"&objRS1("VisitID")))=0 Then
						If Len(Request.Form("txtWeightKg"&objRS1("VisitID")))>0 Then
						strSQL = strSQL & ", WeightLbs = " &CInt(Request.Form("txtWeightKg"&objRS1("VisitID"))*2.2)
						Else
						strSQL = strSQL & ", WeightLbs = Null"
						End IF
					Else
						strSQL = strSQL & ", WeightLbs = "& CDbl(Request.Form("txtWeightLbs"&objRS1("VisitID")))
					End If
					If Len(Request.Form("txtWeightKg"&objRS1("VisitID")))=0 Then
						If Len(Request.Form("txtWeightLbs"&objRS1("VisitID")))>0 Then
						strSQL = strSQL & ", WeightKg = " &CInt(Request.Form("txtWeightLbs"&objRS1("VisitID"))/2.2)
						Else
						strSQL = strSQL & ", WeightKg = Null"
						End IF
					Else
						strSQL = strSQL & ", WeightKg = "& CDbl(Request.Form("txtWeightKg"&objRS1("VisitID")))
					End If

					If Len(Request.Form("txtHeightIn"&objRS1("VisitID")))=0 Then
						strSQL = strSQL & ", HeightIn = Null"
					Else
						strSQL = strSQL & ", HeightIn = "& CDbl(Request.Form("txtHeightIn"&objRS1("VisitID")))
					End If


					'Set the Where clause
					strSQL = strSQL & " Where (VisitID =" & objRS1("VisitID")&") "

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

				     objRS1.Close
					Set objRS1 = Nothing


			End If


					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qHCVClinic Where (VisitID =" & Request.QueryString("VID")&") ", oConn, 1, 3


					'Labs to insert in Note


					    Set objRS1 = Server.CreateObject("ADODB.Recordset")
					    LabFirstDate = DateAdd("d",-1,objRS("VisitDate"))
					    LabLastDate = DateAdd("d",1,objRS("VisitDate"))
					    adVarChar = 200
					    adInteger = 3
					    adDate = 7
					    Set objRS1 = Server.CreateObject("ADODB.Recordset")
					    objRS1.Fields.Append "PatientID", adInteger, 20
					    objRS1.Fields.Append "LabValue", adVarChar, 2000
					    objRS1.Fields.Append "LabLabel", adVarChar, 2000
					    objRS1.Fields.Append "LabDate", adDate, 50
					    objRS1.Fields.Append "LabFlag", adVarChar, 20
					    objRS1.Open

					    MRN = "U" & Replace(objRS2("HospitalNum"),"-","")

					    ' get mind labs
					sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,r.abn_flag,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no" & _
            		" AND m.mcode in ('NA','K','CL','CO2','CA','P','MG','CRE','BUN','GLU','WBC','HB','HCT','PLT','PROPAT','PROINR','PTTPAT','BIL','AST','ALT','ALK','GGT','ALB','BILD','VITDT','RVITDO','FER','TRSF','FE','TIBCD','TRSATD','SIROL','CSA','CSPR','TACRO','FK506','MPA')" & _
		       		" AND b.collect_dttm between '" & LabFirstDate & "' and '" & LabLastDate& "'" & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND r.test_mcode_seq = m.mcode_seq"

                	    Set MindRS = conn_mind.Execute(sql)

					    ' loop through MindRS adding each record to objRS1
					  Do While Not MindRS.EOF
					   result = ""
					   If MindRS("result") > -1 Then
					     result = Cstr(Round(MindRS("result"),2)) & " " & MindRS("abn_flag")
					     If Len(MindRS("result_txt")) > 0 Then
					       result = result & "<br>" & MindRS("result_txt")
					     End If
					   ElseIf Len(MindRS("result_txt")) > 0 Then
					     result = MindRS("result_txt")
					     If IsNumeric(result) Then
					       result = Round(result,2)
					     End If
					   End If
					   If Len(result) > 0 Then
						IF MindRS("code")="NA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      		objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="K" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      		objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update

						End If
						IF MindRS("code")="CL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 objRS1("LabFlag") = ""
							objRS1("LabValue") = result
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CO2" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabFlag") = ""
							objRS1("LabValue") = result
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="CA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="MG" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="P" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="CRE" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="BUN" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="GLU" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="WBC" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="HCT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="PLT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="PROPAT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="PROINR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="PTTPAT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="BIL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="BILD" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="AST" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="ALT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="ALK" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="GGT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TP" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="ALB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="VITDT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="RVITDO" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="FER" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TRSF" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="FE" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TIBCD" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TRSATD" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="SIROL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CSA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CSPR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TACRO" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="FK506" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="MPA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

					   End If
					   MindRS.MoveNext
					  Loop
					  MindRS.Close
					  Set MindRS = Nothing




						set MaxRS = Server.CreateObject("ADODB.Recordset")
						MaxRS.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabDate between '"&LabFirstDate&"' and '"&LabLastDate&"'  " , oConn, 1, 3


					'Loop through the recordset objRS adding each record to the objRS1
					Do While Not MaxRS.EOF
					'Create a new row in our recordset
     					  	 objRS1.AddNew
     					  	  objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 objRS1("LabValue") = MaxRS("LabValue")
        			      	 objRS1("LabFlag") = ""
						objRS1("LabLabel") = MaxRS("test_mcode")
						objRS1("LabDate") = MaxRS("LabDate")

						objRS1.Update

					MaxRS.MoveNext
					Loop
					MaxRS.Close
					Set MaxRS = Nothing

			objRS1.Sort = "LabDate asc"


					%>
					<form action="physical.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay>
				    <input type="hidden" name="Action" value="Update">

					 <Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td ><p><font color="red"><%=objRS("ClinicType")%> Visit Date: <%=objRS("VisitDate")%></font></p></td>
						</tr>
					</table>
						<hr>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">


						<tr><td colspan="2" ><p><font face="Arial Black">IDENTIFICATION</font></p></td></tr>
						<tr>
							<td  colspan="2"><textarea rows=3 cols=75 name="txtIdentification<%=objRS("VisitID")%>" ><%=objRS("Identification")%></textarea></td>
						</tr>
			            <tr><td colspan="2" ><p><font face="Arial Black">INTERVAL HISTORY</font></p></td></tr>
                        <tr>
							<td  colspan="2"><textarea rows=10 cols=75 name="txtHistory<%=objRS("VisitID")%>" ><%=objRS("History")%></textarea></td>
						</tr>
						<tr><td colspan="2" ><p><font face="Arial Black">ALLERGIES</font></p></td></tr>
						<tr>
							<td  colspan="2"><textarea rows=2 cols=75 name="txtAllergies<%=objRS("VisitID")%>" ><%=objRS("Allergies")%></textarea></td>
						</tr>
						<tr><td colspan="2" ><p><font face="Arial Black">MEDICATIONS</font></p></td></tr>
						<tr>
							<td  colspan="2"><textarea rows=10 cols=40 name="txtMedications<%=objRS("VisitID")%>" ><%=objRS("Medications")%></textarea></td>
						</tr>
						<tr><td colspan="2" ><p><font face="Arial Black">PHYSICAL EXAMINATION</font></p></td></tr>
						<tr>	<td  ><p><font face="Arial Black">General</font></p></td>
							<td>Appearance:<Select name="txtAppearance<%=objRS("VisitID")%>" >
									<Option <% If objRS("Appearance")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Appearance")="Thin" Then Response.Write "Selected"%>>Thin
									<Option <% If objRS("Appearance")="Well nourished" Then Response.Write "Selected"%>>Well nourished
									<Option <% If objRS("Appearance")="Mildly obese" Then Response.Write "Selected"%>>Mildly obese
									<Option <% If objRS("Appearance")="Obese" Then Response.Write "Selected"%>>Obese
									<Option <% If objRS("Appearance")="Morbidly obese" Then Response.Write "Selected"%>>Morbidly obese
									</Select>
								 Mood:
								 <input type=checkbox name="txtMoodAlert<%=objRS("VisitID")%>"  value="Yes" <% If objRS("MoodAlert")="Yes" Then Response.Write "CHECKED"%> >alert
								 <input type=checkbox name="txtMoodAnxious<%=objRS("VisitID")%>"  value="Yes" <% If objRS("MoodAnxious")="Yes" Then Response.Write "CHECKED"%> >anxious
								 <input type=checkbox name="txtMoodOriented<%=objRS("VisitID")%>"  value="Yes" <% If objRS("MoodOriented")="Yes" Then Response.Write "CHECKED"%> >oriented
								 <input type=checkbox name="txtMoodConfused<%=objRS("VisitID")%>"  value="Yes" <% If objRS("MoodConfused")="Yes" Then Response.Write "CHECKED"%> >confused
								 	</td>
						</tr>
						<tr><td></td>
							<td align=right><input type=checkbox name="txtMoodAcuteDistress<%=objRS("VisitID")%>"  value="Yes" <% If objRS("MoodAcuteDistress")="Yes" Then Response.Write "CHECKED"%> ID="Checkbox1">in acute distress
								 <input type=checkbox name="txtMoodNoAcuteDistress<%=objRS("VisitID")%>"  value="Yes" <% If objRS("MoodNoAcuteDistress")="Yes" Then Response.Write "CHECKED"%> ID="Checkbox2">no acute distress
								</td>
						</tr>
						</table>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td ><p><font face="Arial Black">Vital</font></p></td>
							<td  >Weight:<input type=text name="txtWeightLbs<%=objRS("VisitID")%>"  maxlength=50 size=5 value="<%=objRS("WeightLbs")%>">lbs,
								<input type=text name="txtWeightKg<%=objRS("VisitID")%>"  maxlength=50 size=5 value="<%=objRS("WeightKg")%>">kgs</td>
							<td >Height:<input type=text name="txtHeightIn<%=objRS("VisitID")%>"  maxlength=50 size=3 value="<%=objRS("HeightIn")%>">inches
							 BMI: <%If Len(objRS("WeightLbs"))>0 and Len(objRS("HeightIn"))>0 then response.Write Round(CDbl(objRS("WeightLbs") / (objRS("HeightIn") * objRS("HeightIn") ) * 703),2)%></td>


						</tr>

						<tr><td width="10%"><p><font face="Arial Black">Signs</font></p></td>
							<td width="45%" >Blood pressure:<br>L arm <input type=text name="txtBPLArm1<%=objRS("VisitID")%>"  maxlength=50 size=5 value="<%=objRS("BPLArm1")%>">
							<input type=text name="txtBPLArm2<%=objRS("VisitID")%>"  maxlength=50 size=5 value="<%=objRS("BPLArm2")%>" ID="Text1">
							<input type=text name="txtBPLArm3<%=objRS("VisitID")%>"  maxlength=50 size=5 value="<%=objRS("BPLArm3")%>" ID="Text2">
										</td>
							<td width="45%">R arm <input type=text name="txtBPRArm1<%=objRS("VisitID")%>"  maxlength=50 size=5 value="<%=objRS("BPRArm1")%>">
							<input type=text name="txtBPRArm2<%=objRS("VisitID")%>"  maxlength=50 size=5 value="<%=objRS("BPRArm2")%>" ID="Text3">
							<input type=text name="txtBPRArm3<%=objRS("VisitID")%>"  maxlength=50 size=5 value="<%=objRS("BPRArm3")%>" ID="Text4"></td>


						</tr>

						<tr><td width="10%"></td>
							<td >Respirations:<input type=text name="txtRespiration<%=objRS("VisitID")%>"  maxlength=50 size=20 value="<%=objRS("Respiration")%>"></td>
							<td >Pulse:L<input type=text name="txtPulseL<%=objRS("VisitID")%>"  maxlength=50 size=10 value="<%=objRS("PulseL")%>">
									/R<input type=text name="txtPulseR<%=objRS("VisitID")%>"  maxlength=50 size=10 value="<%=objRS("PulseR")%>"></td>

						</tr>

						<tr><td ><p><font face="Arial Black">HEENT</font></p></td>
							<td  colspan="2">Fundi:
							<input type=checkbox name="txtFundiNotSeen<%=objRS("VisitID")%>"  value="Yes" <% If objRS("FundiNotSeen")="Yes" Then Response.Write "CHECKED"%> >not seen clearly
							<Select name="txtFundiPickList<%=objRS("VisitID")%>" >
									<Option <% If objRS("FundiPickList")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("FundiPickList")="eye movement" Then Response.Write "Selected"%>>eye movement
									<Option <% If objRS("FundiPickList")="pupils not dilated" Then Response.Write "Selected"%>>pupils not dilated
									<Option <% If objRS("FundiPickList")="significant refractive error" Then Response.Write "Selected"%>>significant refractive error
									</Select>
							<input type=text name="txtFundi<%=objRS("VisitID")%>"  maxlength=50 size=60 value="<%=objRS("Fundi")%>">
								Grade:<Select name="txtGrade<%=objRS("VisitID")%>" >
									<Option <% If objRS("Grade")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Grade")="I" Then Response.Write "Selected"%>>I
									<Option <% If objRS("Grade")="II" Then Response.Write "Selected"%>>II
									<Option <% If objRS("Grade")="III" Then Response.Write "Selected"%>>III
									<Option <% If objRS("Grade")="IV" Then Response.Write "Selected"%>>IV
									</Select></td>
						</tr>
						<tr><td></td>
							<td >Sclera:<Select name="txtSclera<%=objRS("VisitID")%>" >
									<Option <% If objRS("Sclera")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Sclera")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("Sclera")="abnormal" Then Response.Write "Selected"%>>abnormal
									<Option <% If objRS("Sclera")="anicteric" Then Response.Write "Selected"%>>anicteric
									</Select><input type=text name="txtScleraDetail<%=objRS("VisitID")%>"  maxlength=50 size=23 value="<%=objRS("ScleraDetail")%>"></td>
							<td>	Conjunctiva:<Select name="txtConjunctiva<%=objRS("VisitID")%>" >
									<Option <% If objRS("Conjunctiva")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Conjunctiva")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("Conjunctiva")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select><input type=text name="txtConjunctivaDetail<%=objRS("VisitID")%>"  maxlength=50 size=23 value="<%=objRS("ConjunctivaDetail")%>"></td>

						</tr>
						<tr><td ></td>
							<td colspan="2" >Oropharynx:<Select name="txtOropharynx<%=objRS("VisitID")%>" >
									<Option <% If objRS("Oropharynx")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Oropharynx")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("Oropharynx")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select><input type=text name="txtOropharynxDetail<%=objRS("VisitID")%>"  maxlength=50 size=50 value="<%=objRS("OropharynxDetail")%>">
								</td>
						</tr>
						<tr><td></td>
							<td colspan="2">Neck:<Select name="txtNeck<%=objRS("VisitID")%>" >
									<Option <% If objRS("Neck")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Neck")="supple" Then Response.Write "Selected"%>>supple
									<Option <% If objRS("Neck")="rigid" Then Response.Write "Selected"%>>rigid
									</Select>
								Lymphadenopathy:<input type=text name="txtLymphNodes<%=objRS("VisitID")%>"  maxlength=50 size=40 value="<%=objRS("LymphNodes")%>"></td>

						</tr>
						<tr><td></td>
							<td >Carotid bruit: L:<Select name="txtCarotidBruitL<%=objRS("VisitID")%>" >
									<Option <% If objRS("CarotidBruitL")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("CarotidBruitL")="absent" Then Response.Write "Selected"%>>absent
									<Option <% If objRS("CarotidBruitL")="present" Then Response.Write "Selected"%>>present
									</Select>
									<input type=text name="txtCarotidBruitLDetail<%=objRS("VisitID")%>"  maxlength=50 size=15 value="<%=objRS("CarotidBruitLDetail")%>" ></td>
							<td>	R:<Select name="txtCarotidBruitR<%=objRS("VisitID")%>" >
									<Option <% If objRS("CarotidBruitR")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("CarotidBruitR")="absent" Then Response.Write "Selected"%>>absent
									<Option <% If objRS("CarotidBruitR")="present" Then Response.Write "Selected"%>>present
									</Select>
									<input type=text name="txtCarotidBruitRDetail<%=objRS("VisitID")%>"  maxlength=50 size=15 value="<%=objRS("CarotidBruitRDetail")%>"></td>
						</tr>
						<tr><td></td>
							<td colspan="2">Thyroid:<Select name="txtThyroid<%=objRS("VisitID")%>" >
									<Option <% If objRS("Thyroid")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Thyroid")="enlarged" Then Response.Write "Selected"%>>enlarged
									<Option <% If objRS("Thyroid")="not palpable" Then Response.Write "Selected"%>>not palpable
									</Select>
							<input type=text name="txtThyroidDetail<%=objRS("VisitID")%>"  maxlength=50 size=57 value="<%=objRS("ThyroidDetail")%>"></td>
						</tr>
						<tr><td></td>
							<td colspan="2">JVP:<Select name="txtJVP<%=objRS("VisitID")%>" >
									<Option <% If objRS("JVP")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("JVP")="elevated" Then Response.Write "Selected"%>>elevated
									<Option <% If objRS("JVP")="normal" Then Response.Write "Selected"%>>normal
									</Select>
							<input type=text name="txtJVPDetail<%=objRS("VisitID")%>"  maxlength=50 size=65 value="<%=objRS("JVPDetail")%>"></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Heart</font></p></td>
							<td  colspan="2">Cardiac: S1<Select name="txtCardiacS1<%=objRS("VisitID")%>" >
									<Option <% If objRS("CardiacS1")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("CardiacS1")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("CardiacS1")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select>
									S2<Select name="txtCardiacS2<%=objRS("VisitID")%>" >
									<Option <% If objRS("CardiacS2")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("CardiacS2")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("CardiacS2")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select>
									<input type=checkbox name="txtCardiacRub<%=objRS("VisitID")%>"  value="Yes" <% If objRS("CardiacRub")="Yes" Then Response.Write "CHECKED"%> >rub
									<input type=checkbox name="txtCardiacGallop<%=objRS("VisitID")%>"  value="Yes" <% If objRS("CardiacGallop")="Yes" Then Response.Write "CHECKED"%> >gallop
									<input type=checkbox name="txtCardiacMurmur<%=objRS("VisitID")%>"  value="Yes" <% If objRS("CardiacMurmur")="Yes" Then Response.Write "CHECKED"%>>murmur
									</td>
								</tr>
							<tr><td></td>
							<td  colspan="2"><input type=text name="txtCardiacDetail<%=objRS("VisitID")%>"  maxlength=50 size=57 value="<%=objRS("CardiacDetail")%>"></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Lungs</font></p></td>
							<td  colspan="2"><Select name="txtLungsSound<%=objRS("VisitID")%>" >
									<Option <% If objRS("LungsSound")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("LungsSound")="clear P&A" Then Response.Write "Selected"%>>clear P&A
									<Option <% If objRS("LungsSound")="decreased sounds" Then Response.Write "Selected"%>>decreased sounds
									</Select>
							<input type=text name="txtLungsSoundDetail<%=objRS("VisitID")%>"  maxlength=50 size=60 value="<%=objRS("LungsSoundDetail")%>"></td>
						</tr>

						<tr><td ></td>
							<td  colspan="2"><Select name="txtLungs<%=objRS("VisitID")%>" >
									<Option <% If objRS("Lungs")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Lungs")="crackles" Then Response.Write "Selected"%>>crackles
									<Option <% If objRS("Lungs")="rales" Then Response.Write "Selected"%>>rales
									</Select>
							<input type=text name="txtLungsDetail<%=objRS("VisitID")%>"  maxlength=50 size=68 value="<%=objRS("LungsDetail")%>"></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Abdomen</font></p></td>
							<td  colspan="2"><Select name="txtAbdomen<%=objRS("VisitID")%>" >
									<Option <% If objRS("Abdomen")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Abdomen")="non tender" Then Response.Write "Selected"%>>non tender
									<Option <% If objRS("Abdomen")="rigid" Then Response.Write "Selected"%>>rigid
									<Option <% If objRS("Abdomen")="soft" Then Response.Write "Selected"%>>soft
									<Option <% If objRS("Abdomen")="soft and non tender" Then Response.Write "Selected"%>>soft and non tender
									<Option <% If objRS("Abdomen")="tender" Then Response.Write "Selected"%>>tender
									<Option <% If objRS("Abdomen")="rigid and tender" Then Response.Write "Selected"%>>rigid and tender
									</Select>
							<input type=text name="txtAbdomenDetail<%=objRS("VisitID")%>"  maxlength=50 size=68 value="<%=objRS("AbdomenDetail")%>"></td>
						</tr>

						<tr><td ></td>
							<td  colspan="2">Liver<Select name="txtLiver<%=objRS("VisitID")%>" >
									<Option <% If objRS("Liver")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Liver")="not enlarged" Then Response.Write "Selected"%>>not enlarged
									<Option <% If objRS("Liver")="enlarged" Then Response.Write "Selected"%>>enlarged
									</Select>
							<input type=text name="txtLiverDetail<%=objRS("VisitID")%>"  maxlength=50 size=60 value="<%=objRS("LiverDetail")%>"></td>
						</tr>
						<tr><td ></td>
							<td  colspan="2">Bowel sounds<Select name="txtBowel<%=objRS("VisitID")%>" >
									<Option <% If objRS("Bowel")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Bowel")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("Bowel")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select>
							<input type=text name="txtBowelDetail<%=objRS("VisitID")%>"  maxlength=50 size=58 value="<%=objRS("BowelDetail")%>"></td>
						</tr>
						<tr><td ></td>
							<td  colspan="2">Renal bruit<Select name="txtRenal<%=objRS("VisitID")%>" >
									<Option <% If objRS("Renal")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Renal")="present" Then Response.Write "Selected"%>>present
									<Option <% If objRS("Renal")="absent" Then Response.Write "Selected"%>>absent
									</Select>
							<input type=text name="txtRenalDetail<%=objRS("VisitID")%>"  maxlength=50 size=58 value="<%=objRS("RenalDetail")%>"></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Neuro</font></p></td>
							<td  colspan="2">Cranial Nerves: <Select name="txtNeuro<%=objRS("VisitID")%>" >
									<Option <% If objRS("Neuro")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Neuro")="grossly normal" Then Response.Write "Selected"%>>grossly normal
									<Option <% If objRS("Neuro")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select>
							<input type=text name="txtNeuroDetail<%=objRS("VisitID")%>"  maxlength=50 size=50 value="<%=objRS("NeuroDetail")%>"></td>

						</tr>
						<tr><td></td>
							<td  colspan="2">Deep Tendon Reflexes:<Select name="txtReflex<%=objRS("VisitID")%>" >
									<Option <% If objRS("Reflex")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Reflex")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("Reflex")="equal bilaterally" Then Response.Write "Selected"%>>equal bilaterally
									<Option <% If objRS("Reflex")="normal and equal bilaterally" Then Response.Write "Selected"%>>normal and equal bilaterally
									</Select>
							<input type=text name="txtReflexDetail<%=objRS("VisitID")%>"  maxlength=50 size=35 value="<%=objRS("ReflexDetail")%>"></td>
						</tr>


						<tr><td ><p><font face="Arial Black">Extremities</font></td>
							<td colspan="2"><Select name="txtExtremity<%=objRS("VisitID")%>" >
									<Option <% If objRS("Extremity")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Extremity")="no edema" Then Response.Write "Selected"%>>no edema
									<Option <% If objRS("Extremity")="edema present" Then Response.Write "Selected"%>>edema present
									</Select>
							<input type=text name="txtExtremityDetail<%=objRS("VisitID")%>"  maxlength=50 size=60 value="<%=objRS("ExtremityDetail")%>"></td>

						</tr>
						<tr><td ><p><font face="Arial Black">Skin</font></td>
							<td colspan="2"><Select name="txtSkin<%=objRS("VisitID")%>" >
									<Option <% If objRS("Skin")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Skin")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("Skin")="warm and dry" Then Response.Write "Selected"%>>warm and dry
									<Option <% If objRS("Skin")="jaundiced" Then Response.Write "Selected"%>>jaundiced
									</Select>
							<input type=text name="txtSkinDetail<%=objRS("VisitID")%>"  maxlength=50 size=60 value="<%=objRS("SkinDetail")%>"></td>

						</tr>
						<tr><td colspan="3" ><p><font face="Arial Black">DIAGNOSTIC STUDIES</font></p></td></tr>
						<tr>
							<td  colspan="3"><textarea rows=3 cols=75 name="txtTreatPlan<%=objRS("VisitID")%>" ><%=objRS("TreatPlan")%></textarea></td>
						</tr>
                        <tr><td colspan="3" ><p><font face="Arial Black">LABORATORY DATA (last 24 hours labs)</font></p></td></tr>
						<tr>
							<td  colspan="3">
							<%Do While (not objRS1.EOF)%>
							<i>on <%=objRS1("LabDate")%></i>
							<%iDate = objRS1("LabDate")
							jDate = objRS1("LabDate")
							Do While (not objRS1.EOF) and (jDate = iDate)%>
							<%=objRS1("LabLabel")%>:
							<%if ISNumeric(objRS1("LabValue")) then
							response.write Round(objRS1("LabValue"),2)&"; "
							else
							response.write objRS1("LabValue")&"; "
							End If


							objRS1.MoveNext
							If not objRS1.EOF Then
							jDate = objRS1("LabDate")
							Else
							jDate = 0
							End If
							Loop%>
							<br>
						<%Loop%>

							</td>
						</tr>


                        <tr><td colspan="3" ><p><font face="Arial Black">ASSESSMENT AND PLAN</font></p></td></tr>
						 <tr>
							<td  colspan="3"><textarea rows=15 cols=75 name="txtAssessPlan<%=objRS("VisitID")%>" ><%=objRS("AssessPlan")%></textarea></td>
						</tr>
                        <tr><td colspan="3" ><p><font face="Arial Black">OTHER ISSUE</font></p></td></tr>
						 <tr>
							<td  colspan="3"><textarea rows=5 cols=75 name="txtOtherIssues<%=objRS("VisitID")%>" ><%=objRS("OtherIssues")%></textarea></td>
						</tr>

						</table>
						<%If Len(objRS("AuthenticatedBy"))>0 then%>
						    <%if objRS("AuthenticatedBy")=Session("user_id")   then%>
						        <input type=submit name=btnSubmit value="Change">

						    <%end If %>
						<%else %>
					    	<%if Session("user_id") = "mpeccoud" or Session("user_id") = "rossiter" or   Session("user_id")="mlyou720" or Session("user_id") = "mhawley"  or Session("user_id") = "hoti" or Session("user_id")="kelsey8" or Session("user_id")="amyl2813" then%>
					        	<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
						    <%end If %>
						<%end if %>
						</form>
						<%If Request.Form("btnSubmit") = "Change" then  %>
						<form target="report" action="clinicNote.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=objRS("VisitID")%>" method=post name=frmDisplay>
			            <input type=submit name=btnSubmit value="Clinic Note"></form>
						<%end if %>
						<hr>
		            	<table>
			            <tr>
			            <%If Len(objRS("AuthenticatedBy"))>0 then%>
			            <td>Authenticated by <%=objRS("AuthenticatedBy")&" on "&objRS("AuthenticatedDate")%> <a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a></td>
			            <%else %>
			            <td><form target="report" action="clinicNote.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=objRS("VisitID")%>" method=post name=frmDisplay>
			            <input type=submit name=btnSubmit value="Clinic Note"></form>
			            </td>
			            <%End IF%>
			            </tr>
			            </table>






				<%	'Close and dereference database objects
                    objRS1.Close
					Set objRS1 = Nothing

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing



		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		conn_mind.Close
	    Set conn_mind = Nothing

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

