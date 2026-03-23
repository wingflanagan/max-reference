<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<!--#INCLUDE VIRTUAL="/vbs/common/wlr.asp"-->
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS4
					Dim strSQL5
					Dim objRS5
					Dim objRS3
					Dim objRS2
					Dim objCmd3
					Dim objCmd4
					Dim objCmd2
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
					Dim objParm
					Dim objParm1
					Dim objParm4
					Dim FSO
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim conn_mindu,conn_mindh
					Dim rs,rs1,rs2,sql,MRN,pCatg,htm
					Dim rptTable,risk,resultU,resultTxtU,labDtU,labRrU,resultH,resultTxtH,labDtH,labRrH,resultE,labDtE,result,resultTxt,labDt,labRr

					Set conn_max = Server.CreateObject("ADODB.connection")
					conn_max.open Session("conn_max")
					Set conn_mindu = Server.CreateObject("ADODB.Connection")
					conn_mindu.Open Session("conn_mind")
					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")
					Function sqlStr(str)
					  sqlStr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					wlr "s",Request.QueryString("ID"),Request.QueryString("Referral")
					Set rs = conn_max.Execute("SELECT risk FROM " & rptTable)
					If Not rs.EOF Then risk = rs(0)
					rs.Close
					Set rs = Nothing
					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

' *******************************************************************************************************
' * Step1: Display the activation sheet for heart recipient
' *******************************************************************************************************

					Set objRS = Server.CreateObject("ADODB.recordset")
					objRS.Open "EXEC qHeartPreTxClinical @IDReferral = "&Request.QueryString("Referral"),conn_max,1,3
					MRN = "U"&Replace(objRS("HospitalNum"),"-","")

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from HeartPRA Where ReferralID = "&Request.QueryString("Referral")&" order by PRADate desc", conn_max,1,3

					htm = "<html><head><title>Pre-Tx Medical Workup</title></head>"
					htm = htm & "<body bgcolor=white text=black link=blue vlink=red marginwidth=0 marginheight=0 leftmargin=0 topmargin=0 style='font:10pt Arial'>"
					htm = htm & "<table style='font:10pt Arial' border=0 cellpadding=0 cellspacing=0 width='100%'>"
					htm = htm & "<tr>"
					htm = htm & "<td align=center><p><font face='Arial Black' color='#191995'>UWMC Heart Pre-Transplant Medical Workup</td>"
					htm = htm & "</tr>"
					htm = htm & "</table>"
					htm = htm & "<hr color='#191995'>"
					htm = htm & "<table style='font:10pt Arial' border=0 cellpadding='0' cellspacing='0' width='100%'>"
					htm = htm & "<tr>"
					htm = htm & "<td>Patient: <b>" & objRS("LastName") & ", " & objRS("FirstName") & " " & objRS("MiddleName") & "</b></td>"
					htm = htm & "<td align='right'><b>"
					If objRS("Gender")="M" then htm = htm & "Male"
					If objRS("Gender")="F" then htm = htm & "Female"
					htm = htm & "</b></td></tr>"
					htm = htm & "<tr>"
					htm = htm & "<td >MRN:<b> " & MRN & "</td>"
					htm = htm & "<td align='right'><b>" & objRS("Race") & "</td>"
					htm = htm & "</tr>"
					htm = htm & "<tr>"
					htm = htm & "<td >SSN:<b> " & objRS("SSN") & "</b></td>"
					htm = htm & "<td align='right'>Age: <b>" & objRS("RecipientAge") & ", " & objRS("DOB") & "</b></td>"
					htm = htm & "</tr>"
					htm = htm & "<tr><td colspan='2'><hr></td></tr>"
					htm = htm & "<tr><td colspan='2'>Primary diagnosis: <b>" & objRS("PrimDx") & " " & objRS("PrimDxSpecify") & "</td>"
					htm = htm & "</tr>"
					htm = htm & "<tr><td colspan='2'>Cardiologist: <b>" & objRS("Name") & "</td>"
					htm = htm & "</tr>"
					If Len(risk) > 0 Then htm = htm & "<tr><td colspan='2'>Wait List Risk: <font color=red><b>" & Round(risk,11) & "</td></tr>"
					htm = htm & "</table>"
					htm = htm & "<hr>"

				htm = htm & "<table style='font:10pt Arial' border=0 cellpadding='0' cellspacing='0' width='100%' ID='Table1'>"
				htm = htm & "<tr>"
				htm = htm & "<td>ABO:<b> " & objRS("ABO")&" "&objRS("Rh") & "</td>"
				htm = htm & "<td>CPRA:<b> "
				If Not objRS1.EOF Then
					If Len(objRS1("C")) > 0 Then htm = htm & objRS1("C") & "%"
				End If
				htm = htm & "</td>"
				htm = htm & "<td >Height:<b> " & objRS("cmHeight") & "cm.</td>"
				htm = htm & "<td >Weight:<b> "
				If Len(objRS("kgWeight"))>0 then htm = htm & Round(objRS("kgWeight")) & "kg.</td>"
				htm = htm & "</tr>"
				htm = htm & "<tr>"
				htm = htm & "<td ></td>"
				htm = htm & "<td ></td>"
				htm = htm & "<td >BMI:<b> "
				If objRS("BMI")>0 then htm = htm & Round(objRS("BMI"),1) & "</td>"
				htm = htm & "</tr>"
				htm = htm & "<tr>"
				htm = htm & "<td>CMV:<b> " & getLabCMV(MRN,Request("ID"),conn_mindu,conn_mindh,conn_max) & "</td>"
				htm = htm & "<td>HBsAB:<b> " & getLab(MRN,Request("ID"),"BSAB","61",conn_mindu,conn_mindh,conn_max) & "</td>"
				htm = htm & "<td>EBVIgG:<b> " & getLab(MRN,Request("ID"),"EBVIGG","71",conn_mindu,conn_mindh,conn_max) & "</td>"
				htm = htm & "</tr></table>"

					objRS1.Close
					Set objRS1 = Nothing
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					strSQL1 = "Select * from EmergencyContacts Where PatientID =" & Request.QueryString ("ID") &" order by PriorityNumber"
					objRS1.Open strSQL1, conn_max,1 , 3

					htm = htm & "<hr><table style='font:10pt Arial' border=0 cellpadding='0' cellspacing='0' width='100%' ID='Table2'>"
					htm = htm & "<tr>"
					htm = htm & "<td><b>Address: </b>" & objRS("Address") & " " & objRS("Address2") & ", " & objRS("City") & ", " & objRS("State") & " " & objRS("Zip") & " " & objRS("Zipext") & "</td>"
					htm = htm & "<td><b>Travel time: </b>" & objRS("TravelTime") & "</td>"
					htm = htm & "<tr>"
					htm = htm & "<td><b>Home phone: </b>" & objRS("HomePhone") & "</td>"
					htm = htm & "<td><b>Work phone: </b>" & objRS("WorkPhone") & "</td>"
					htm = htm & "</tr>"
					htm = htm & "<tr>"
					htm = htm & "<td><b>Pager: </b>" & objRS("Pager") & "</td>"
					htm = htm & "<td><b>Cell phone: </b>" & objRS("CellPhone") & "</td>"
					htm = htm & "</tr>"
					htm = htm & "<tr>"
					htm = htm & "<td><b>Alt. Phone: </b>" & objRS("AltPhone") & "</td>"
					htm = htm & "<td></td>"
					htm = htm & "</tr>"
					htm = htm & "<tr>"
					htm = htm & "<td><b>Emergency Contacts: </b></td>"
					htm = htm & "<td align=right></td>"
					htm = htm & "</tr>"

					Do While Not objRS1.EOF
						htm = htm & "<tr><td><b>" & objRS1("PriorityNumber") & " " & objRS1("FirstName") & " " & objRS1("LastName") & "</b> (" & objRS1("Relationship") & ") Home: " & objRS1("HomePhone") & " Work: " & objRS1("WorkPhone") & " Other: " & objRS1("OtherPhone") & "<br>" & objRS1("Comments") & "</td><td></td></tr>"
						objRS1.MoveNext
					Loop
					objRS1.Close
					Set objRS1 = Nothing
					htm = htm & "</table><hr>"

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

					htm = htm & "<table style='font:10pt Arial' border=0 cellpadding='0' cellspacing='0' width='100%' ID='Table3'>"
					Do While not objRS2.EOF
						htm = htm & "<tr>"
						htm = htm & "<td><b>MD: "
						If objRS2("Referring")="True" Then htm = htm & "Referrer "
						If objRS2("PCP")="True" Then htm = htm & "PCP"
						htm = htm & "</td><td>" & objRS2("LName") & ", " & objRS2("FName") & ", " & objRS2("Prefixe") & "</td>"
						htm = htm & "<td>" & objRS2("Address1") & ", " & objRS2("Address2") & ", " & objRS2("City") & ", " & objRS2("State") & " " & objRS2("Zip") & "</td>"
						htm = htm & "<td>Phone:</td>"
						htm = htm & "<td>" & objRS2("Phone") & "</td>"
						htm = htm & "<td>NPI:</td>"
						htm = htm & "<td>" & objRS2("NPI") & "</td></tr>"
						objRS2.MoveNext
					Loop
					objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing

					Set objRS3 = Server.CreateObject("ADODB.Recordset")
					strSQL3 = "Select * from Insurance Where PatientID =" &Request.QueryString("ID")&" and Inactive=0 Order by OrderNum "
					objRS3.Open strSQL3, conn_max,1 , 3
					htm = htm & "</table><hr><table style='font:10pt Arial' border=0 cellpadding='0' cellspacing='0' width='100%' ID='Table4'>"
					htm = htm & "<tr>"
					htm = htm & "<td><b>Insurance: </b></td>"
					htm = htm & "<td>Primary Coverage: "
					if not objRS3.EOF then htm = htm & objRS3("Type")&" "&objRS3("GroupName") &" "&objRS3("MedicareNum")&" "&objRS3("MedicaidNum")&" "&objRS3("GroupID") & "</td>"
					if not objRS3.EOF then objRS3.MoveNext
					htm = htm & "<td>Secondary Coverage: "
					if not objRS3.EOF then htm = htm & objRS3("Type")&" "&objRS3("GroupName")&" "&objRS3("MedicareNum")&" "&objRS3("MedicaidNum")&" "&objRS3("GroupID") & "</td>"
					htm = htm & "</tr>"
					htm = htm & "<tr>"
					htm = htm & "<td></td>"
					if not objRS3.EOF then objRS3.MoveFirst
					htm = htm & "<td  >Contact: "
					if not objRS3.EOF then htm = htm & objRS3("Representative")&" "&objRS3("BenPhone") & "</td>"
					if not objRS3.EOF then objRS3.MoveNext
					htm = htm & "<td  >Contact: "
					if not objRS3.EOF then htm = htm & objRS3("Representative")&" "&objRS3("BenPhone") & "</td>"
					htm = htm & "</tr>"
					htm = htm & "</table>"
					objRS3.Close
					Set objRS3 = Nothing
					htm = htm & "<hr>"
					htm = htm & "<p>"
					htm = htm & "<table style='font:10pt Arial' border=0 cellpadding='0' cellspacing='0' width='100%'>"
					htm = htm & "<tr>"
					htm = htm & "<td align=center><p><font face='Arial Black' color='#191995'>Medical/Surgical History</td>"
					htm = htm & "</tr>"
					htm = htm & "</table>"
					htm = htm & "<hr color=#191995>"
					htm = htm & "<font face=arial><b>Allergies:</b> " & objRS("Allergies")
					htm = htm & "<hr>"
					htm = htm & "<table style='font:10pt Arial' border=0 cellpadding='0' cellspacing='0' width='100%' ID='Table5'>"
					htm = htm & "<tr valign=top>"
					htm = htm & "<td><b>Past Med History:</b></td>"
					htm = htm & "<td align=left>"
					If Len(objRS("DialysisType"))>0 Then htm = htm & objRS("DialysisType")
					If objRS("PepticUlcer")="Yes, active within the last year" or objRS("PepticUlcer")="Yes, not active within the last year" Then htm = htm & ", PUD: " & objRS("PepticUlcer")
					If objRS("AnginaCAD")="Yes, and documented Coronary Artery Disease" or objRS("AnginaCAD")="Yes, with no documented Coronary Artery Disease" or objRS("AnginaCAD")="Yes, but Coronary Artery Disease unknown" Then htm = htm & ", Angina/CAD: "&objRS("AnginaCAD")
					If objRS("SysHypertension")="Yes" Then htm = htm & ", Systemic Hypertension"
					If objRS("CVD")="Yes" then htm = htm & ", CVD"
					If objRS("PVD")="Yes" then htm = htm & ", PVD"
					If objRS("Malignancy")="Yes" then htm = htm & ", "&objRS("TypeMalignancy")&" malignancy"
					If objRS("Diabetes")="Type I" or objRS("Diabetes")="Type II" or objRS("Diabetes")="Type Other" or objRS("Diabetes")="Type Unknown" Then htm = htm & ", "&objRS("Diabetes")&" Diabetes"
					If objRS("Dyslipidemia")="Yes" Then htm = htm & ", Dyslipidemia"
					If objRS("PHTN")="Primary" or objRS("PHTN")="Secondary" or objRS("PHTN")="Eisenmengers" Then htm = htm & ", "&objRS("PHTN")&" PHTN"
					If objRS("SleepApnea")="Yes"  Then htm = htm & ", Sleep Apnea"
					If objRS("CAD")="Yes" Then htm = htm & ", CAD"
					If objRS("Depression")="Yes" Then htm = htm & ", Depression"
					If objRS("Arrhythmia")="Atrial fibrillation" or objRS("Arrhythmia")="Atrial flutter" or objRS("Arrhythmia")="PSVT" or objRS("Arrhythmia")="Ventricular" or objRS("Arrhythmia")="Heart block" or objRS("Arrhythmia")="Bradycardia" Then htm = htm & ", "&objRS("Arrhythmia")&" Arrhythmia"
					If objRS("PreventArrhythmia")="AICD" or objRS("PreventArrhythmia")="Pacemaker" Then htm = htm & " with "&objRS("PreventArrhythmia")&" in place to prevent arrhythmia"
					If objRS("MI")="Yes" Then htm = htm & ", MI"
					If objRS("Obesity")="Yes" Then htm = htm & ", Obesity"
					If len(objRS("OtherMedHx"))>0 then htm = htm & "<br>"&objRS("OtherMedHx")
					htm = htm & "</td></tr>"
					htm = htm & "<tr>"
					htm = htm & "<td nowrap><b>Prior Cardiac Surgery:</b></td>"
					htm = htm & "<td align=left>" & objRS("PrevCardiacSurg")
					If objRS("PrevCABG") then htm = htm & ", CABG"
					If objRS("PrevValveRep") then htm = htm & ", Valve Replacement/Repair"
					If objRS("PrevCongenital") then htm = htm & ", Congenital"
					If objRS("PrevLVentRemodel") then htm = htm & ", Left Ventricular Remodeling"
					htm = htm & " "&objRS("PrevCardiacSurgSpec")
					htm = htm & "</td></tr>"
					htm = htm & "<tr><td align=left><b>Sternotomies:</td><td>" & objRS("PrevSternotomies")
					htm = htm & "</td></tr>"
					htm = htm & "<tr valign=top><td align=left><b>Prior Transplants:</b>"
					htm = htm & "</td><td>"
					If objRS("PreviousTx") = "Yes" OR objRS("NumHeartTx") = "1" Then
						htm = htm & "Yes"
					ElseIf objRS("PreviousTx") = "No" And objRS("NumHeartTx") = "0" Then
						htm = htm & "No"
					End If
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From PreviousTX Where PatientID="&Request.QueryString("ID")&" order by TxDate" , conn_max, 1, 3
						Do While Not objRS1.EOF
							htm = htm & "<br>on " & objRS1("TxDate")&": "& objRS1("Organ")&" transplant "
							If Len(objRS1("GFailureDate"))>0 Then htm = htm & " failed on: "& objRS1("GFailureDate")
							If Len(objRS1("Comments"))>0 Then htm = htm & ", comments: "&objRS1("Comments")
							objRS1.MoveNext
						Loop
						objRS1.Close
						Set objRS1 = Nothing

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From HeartTransplants Where PatientID="&Request.QueryString("ID")&" order by TxDate" , conn_max, 1, 3

						Do While Not objRS1.EOF
							If Len(objRS1("HeartType"))>0 then htm = htm & "<br>on "& objRS1("TxDate")&": "& objRS1("HeartType")&" Heart transplant at UW"
							objRS1.MoveNext
						Loop
						objRS1.Close
						Set objRS1 = Nothing
						htm = htm & "</td></tr></table><hr>"
						htm = htm & "<table style='font:10pt Arial' border=0 cellpadding='0' cellspacing='0' width='100%' ID='Table6'>"
						htm = htm & "<tr>"
						htm = htm & "<td width='18%'><b>Alcohol History:</b></td>"
						htm = htm & "<td align=left width='82%'>"&objRS("AlcoholHx")&"</td>"
						htm = htm & "</tr>"
						htm = htm & "<tr>"
						htm = htm & "<td ><b>Tobacco History:</b></td>"
						htm = htm & "<td align=left>Smoked? "&objRS("Smoked")
						If objRS("Smoked")="Yes" then htm = htm & " "&objRS("SmokingPackYears")&" packs per year, duration of abstinence:"&objRS("SmokingQuit")&"</td>"
						htm = htm & "</tr>"
						htm = htm & "<tr>"
						htm = htm & "<td></td>"
						htm = htm & "<td align=left>Chewed? "&objRS("Chewed")
						If objRS("Chewed")="Yes" then htm = htm & " "&objRS("ChewingCanYears")&" cans per year, duration of abstinence:"&objRS("ChewingQuit")&"</td>"
						htm = htm & "</tr>"
						htm = htm & "<tr>"
						htm = htm & "<td ><b>Recreational Drugs History:</b></td>"
						htm = htm & "<td align=left>"&objRS("DrugsHx")&"</td>"
						htm = htm & "</tr>"
					htm = htm & "</table>"
					htm = htm & "<hr>"
					htm = htm & "<b>Labs</b>"
					htm = htm & "<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>"
					getLabs("Chemistry")
					getLabs("Hematology")
					getLabs("Coagulation")
					getLabs("Liver Function")
					getLabs("Other Labs")
					'getLabs("Immunosuppression")
					htm = htm & "</table><hr>"
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from LungPFTs Where PatientID ="&Request.QueryString ("ID")&" order by TestDate desc", conn_max,1,3
					htm = htm & "<b>Pulmonary Function Tests</b>"
					htm = htm & "<Table border=1 cellpadding='0' cellspacing='0' width='100%' style='font:8pt Arial'>"
					htm = htm & "<tr><td bgcolor=#dbdbdb align=center>Test Date</td>"
					htm = htm & "<td bgcolor=#dbdbdb colspan=2 align=center>FVC</td>"
					htm = htm & "<td bgcolor=#dbdbdb colspan=2 align=center>FeV 1</td>"
					htm = htm & "<td bgcolor=#dbdbdb colspan=2 align=center>FeV 1/FVC</td>"
					htm = htm & "<td bgcolor=#dbdbdb colspan=2 align=center>VC</td>"
					htm = htm & "<td bgcolor=#dbdbdb colspan=2 align=center>TLC</td>"
					htm = htm & "<td bgcolor=#dbdbdb colspan=2 align=center>RV</td>"
					htm = htm & "<td bgcolor=#dbdbdb colspan=2 align=center>DLCO</td>"
					htm = htm & "<td bgcolor=#dbdbdb colspan=2 align=center>DLCO/VA</td></tr>"
					Do While not objRS1.EOF
						htm = htm & "<tr><td align=center>"&objRS1("TestDate")&"</td>"
						htm = htm & "<td align=center>"&objRS1("FVCPre")&"</td>"
						htm = htm & "<td align=center>"&objRS1("FVCPrePercent")&"%</td>"
						htm = htm & "<td align=center>"&objRS1("FEV1Pre")&"</td>"
						htm = htm & "<td align=center>"&objRS1("FEV1PrePercent")&"%</td>"
						htm = htm & "<td align=center>"&objRS1("FEV1FVCPre")&"</td>"
						htm = htm & "<td align=center>"&objRS1("FEV1FVCPrePercent")&"%</td>"
						htm = htm & "<td align=center>"&objRS1("VC")&"</td>"
						htm = htm & "<td align=center>"&objRS1("VCPercent")&"%</td>"
						htm = htm & "<td align=center>"&objRS1("TLC")&"</td>"
						htm = htm & "<td align=center>"&objRS1("TLCPercent")&"%</td>"
						htm = htm & "<td align=center>"&objRS1("RV")&"</td>"
						htm = htm & "<td align=center>"&objRS1("RVPercent")&"%</td>"
						htm = htm & "<td align=center>"&objRS1("DLCO")&"</td>"
						htm = htm & "<td align=center>"&objRS1("DLCOPercent")&"%</td>"
						htm = htm & "<td align=center>"&objRS1("DLCOVA")&"</td>"
						htm = htm & "<td align=center>"&objRS1("DLCOVAPercent")&"%</td></tr>"
						objRS1.MoveNext
					Loop
					htm = htm & "</table>"
					objRS1.Close
					Set objRS1 = Nothing
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from HeartNYHAQ Where ReferralID ="&Request.QueryString ("Referral")&" order by EvalDate desc", conn_max,1,3
					htm = htm & "<br><b>Oxygen & Ventilation Support</b>"
					htm = htm & "<table style='font:10pt Arial' border=1 cellpadding='0' cellspacing='0' width='80%'>"
					htm = htm & "<tr><td width=15%  align=center><b>Eval Date</b></td>"
					htm = htm & "<td width=15% align=center><b>O2 used at rest</b></td>"
					htm = htm & "<td width=15% align=center><b>6 Minute Walk/Distance</b></td>"
					htm = htm & "<td width=15% align=center><b>6 Minute Walk/Start Saturation</b></td>"
					htm = htm & "<td width=15% align=center><b>6 Minute Walk/End Saturation</b></td>"
					htm = htm & "<td width=15% align=center><b>Max O2 needed during Walk</b></td>"
					htm = htm & "<td width=15% align=center><b>Liter FLow</b></td></tr>"
					Do While Not objRS1.EOF
						htm = htm & "<tr><td align=center>&nbsp;"&objRS1("EvalDate")&"</td>"
						htm = htm & "<td>&nbsp;"&objRS1("O2Used")&" L/min</td>"
						htm = htm & "<td>&nbsp;"&objRS1("Distance")&" feet</td>"
						htm = htm & "<td>&nbsp;"&objRS1("StartSaturation")&"</td>"
						htm = htm & "<td>&nbsp;"&objRS1("EndSaturation")&"</td>"
						htm = htm & "<td>&nbsp;"&objRS1("MaxO2")&" L/min</td>"
						htm = htm & "<td>&nbsp;"&objRS1("LiterFlow")&" L</td></tr>"
						objRS1.MoveNext
					Loop
					htm = htm & "</table>"
					objRS1.Close
					Set objRS1 = Nothing
					htm = htm & "<br><b>Studies</b><br><table border=1 CELLPADDING=2 CELLSPACING=0 style='font:8pt Arial'>"
						Set objRS4 = conn_max.Execute("SELECT catSeq=isnull(b.catSeq,999),mwSeq=isnull(b.mwSeq,999),Catg=isnull(b.Catg,'Other'),a.Study,a.Other,a.StudyDate,a.Findings" & _
						" FROM HeartAdditionalStudies a,HeartStudy b" & _
						" WHERE a.ReferralID = " & Request.QueryString("Referral") & _
						" AND (a.StudyDate is not null OR Len(a.Findings) > 0)" & _
						" AND isnull(a.OtherCatg,'') = ''" & _
						" AND a.Study = b.Study" & _
						" UNION SELECT catSeq=b.catSeq,mwSeq=999,b.Catg,a.Study,a.Other,a.StudyDate,a.Findings" & _
						" FROM HeartAdditionalStudies a,HeartStudy b" & _
						" WHERE a.ReferralID = " & Request.QueryString("Referral") & _
						" AND (a.StudyDate is not null OR Len(a.Findings) > 0)" & _
						" AND Len(a.Other) > 0" & _
						" AND Len(a.OtherCatg) > 0" & _
						" AND a.OtherCatg = b.Catg" & _
						" ORDER BY catSeq,mwSeq,a.Study,a.StudyDate desc")
						Do While not objRS4.EOF
							If pCatg <> objRS4("Catg") Then
								htm = htm & "<tr bgcolor=#dbdbdb><td colspan=3 align=center><b>" & objRS4("Catg") & "</td></tr>"
								If objRS4("Catg") = "Cardiac" Then
									htm = htm & "<tr><td colspan=3><table border=0 cellpadding=2 cellspacing=0 style='font:8pt Arial'>"
									htm = htm & "<tr><td colspan=4>Left Heart Cath</td></tr>"
									htm = htm & "<tr><td width=10% align=right>Date: </td>"
									htm = htm & "<td width=30% align=left>" & objRS("LCathDate") & "</td>"
									htm = htm & "<td width=8% align=right>LVEF: </td>"
									htm = htm & "<td width=35% align=left>" & objRS("LVEF") & "%</td></tr>"
									htm = htm & "<tr><td align=right>L Main: </td>"
									htm = htm & "<td>" & objRS("LMain")&"  "
									If Len(objRS("LMainPercent")) > 0 then htm = htm & objRS("LMainPercent")&"%</td>"
									htm = htm & "<td align=right>Circ: </td>"
									htm = htm & "<td>" & objRS("Circ")&"  "
									If Len(objRS("CircPercent")) > 0 then htm = htm & objRS("CircPercent")&"%</td></tr>"
									htm = htm & "<tr><td align=right>LAD: </td>"
									htm = htm & "<td>" & objRS("LAD")&"  "
									If Len(objRS("LADPercent"))>0 then htm = htm & objRS("LADPercent")&"%</td>"
									htm = htm & "<td align=right>RCA: </td>"
									htm = htm & "<td>" & objRS("RCA")&"  "
									If Len(objRS("RCAPercent"))>0 then htm = htm & objRS("RCAPercent")&"%</td></tr>"
									htm = htm & "<tr><td align=right>OM1: </td>"
									htm = htm & "<td >" & objRS("OM1")&"  "
									If Len(objRS("OM1Percent"))>0 then htm = htm & objRS("OM1Percent")&"%</td>"
									htm = htm & "<td align=right>OM2: </td>"
									htm = htm & "<td >" & objRS("OM2")&"  "
									If Len(objRS("OM2Percent"))>0 then htm = htm & objRS("OM2Percent")&"%</td></tr>"
									htm = htm & "<tr><td align=right>D1: </td>"
									htm = htm & "<td>" & objRS("D1")& "  "
									If Len(objRS("D1Percent"))>0 then htm = htm & objRS("D1Percent")&"%</td>"
									htm = htm & "<td align=right>D2: </td>"
									htm = htm & "<td>" & objRS("D2")& "  "
									If Len(objRS("D2Percent"))>0 then htm = htm & objRS("D2Percent")&"%</td></tr>"
									htm = htm & "<tr><td align=right>Ramus Intermedius: </td>"
									htm = htm & "<td>" & objRS("RI")& "  "
									If Len(objRS("RIPercent"))>0 then htm = htm & objRS("RIPercent")&"%</td></tr>"
									htm = htm & "<tr valign=top><td align=right>Findings: </td>"
									htm = htm & "<td colspan=3>" & Replace(objRS("LCathFinding"),vbCrlf,"<br>") & "</td></tr></table>"
									htm = htm & "<table border=0 cellpadding=2 cellspacing=0 style='font:8pt Arial'>"
									htm = htm & "<tr><td colspan=8><hr>Right Heart Cath</td></tr>"
									Set objRS1 = Server.CreateObject("ADODB.Recordset")
									objRS1.Open "Select * from HeartRCath Where ReferralID ="&Request.QueryString ("Referral")&" order by RCathDate desc", conn_max,1,3
									Do While not objRS1.EOF
										htm = htm & "<tr valign=top><td>Date: " & objRS1("RCathDate") & "</td>"
										htm = htm & "<td>RA: "
										if Len(objRS1("RA"))>0 then htm = htm & objRS1("RA")&" mm/Hg</td>"
										htm = htm & "<td>PA(sys): "
										If Len(objRS1("PASys"))>0 then htm = htm & objRS1("PASys")&" mm/Hg</td>"
										htm = htm & "<td>PA(dia): "
										If Len(objRS1("PADia"))>0 then htm = htm & objRS1("PADia")&" mm/Hg</td>"
										htm = htm & "<td>PA(mean): "
										If Len(objRS1("PAMean"))>0 then htm = htm & objRS1("PAMean")&" mm/Hg</td>"
										htm = htm & "<td>PCW(mean): "
										If Len(objRS1("PCWMean"))>0 then htm = htm & objRS1("PCWMean")&" mm/Hg</td>"
										htm = htm & "<td>CO: "
										If Len(objRS1("CO"))>0 then htm = htm & objRS1("CO")&" L/min</td>"
										htm = htm & "<td>&nbsp;&nbsp;&nbsp;&nbsp;CI: "
										If Len(objRS1("CI"))>0 then htm = htm & objRS1("CI")&" L/min/m2</td>"
										htm = htm & "</tr><tr valign=top>"
										htm = htm & "<td>Fick CO: "
										If Len(objRS1("CVP"))>0 then htm = htm & objRS1("CVP")&" mm/Hg</td>"
										htm = htm & "<td>Fick CI: "
										If Len(objRS1("MAP"))>0 then htm = htm & objRS1("MAP")&" mm/Hg</td>"
										htm = htm & "<td>SVR: " & objRS1("SVR") & "</td>"
										htm = htm & "<td>PVR: " & objRS1("PVR") & "</td>"
										htm = htm & "<td>TPG: " & objRS1("TPG") & "</td>"
										htm = htm & "<td>Inotropes/Vasodilators: " & objRS1("InotropVasodilYN") & " " & objRS1("InotropVasodil") & "</td>"
										htm = htm & "<td>Comments: " & Replace(objRS1("RCathComment"),vbCrlf,"<br>") & "</td></tr>"
										objRS1.MoveNext
									Loop
									objRS1.Close
									htm = htm & "</table></td></tr>"
								End If
							End If
							htm = htm & "<tr valign=top><td>"
							If objRS4("Study") = "Cardio" Then
								htm = htm & "Cardiology Consult"
							ElseIf objRS4("Study") = "Other" Then
								htm = htm & objRS4("Other")
							Else
								htm = htm & objRS4("Study")
							End If
							htm = htm & "</td><td>" & objRS4("StudyDate") & "&nbsp;</td>"
							htm = htm & "<td>" & Replace(objRS4("Findings"),vbCrlf,"<br>") & "</td></tr>"
							pCatg = objRS4("Catg")
							objRS4.MoveNext
						Loop
						objRS4.Close
					htm = htm & "</table></body></html>"
					objRS.Close
					Set objRS = Nothing
					conn_max.Close
					Set conn_max = Nothing
					conn_mindu.Close
					Set conn_mindu = Nothing
					conn_mindh.Close
					Set conn_mindh = Nothing

					If Request("action") = "Send to Orca" Then
						saveNote MRN,htm,"TRANO^flex","Transplant Services",Date,0,0,0,0,"",""
						Response.Write "<p align=center><font color=purple><b>NOTE SENT TO ORCA!</b></font></p>"
					Else
						htm = htm & "<p style='page-break-before: always'><form action=CommitteeForm.asp?Referral=" & Request.QueryString("Referral") & "&ID=" & Request.QueryString("ID") & " method=post>" & _
						"<input type=submit name=action value='Send to Orca'></form></p>"
						Response.Write htm
					End If

					Sub getLabs(labCat)
					  htm = htm & "<tr><td><b>" + labCat + "</td><td align=center>Result</td><td align=center>Range</td><td align=center>Date</td></tr>"

					  Set rs = conn_max.Execute("SELECT LabType,LabNum,mcode" & _
					  " FROM HeartLabCode" & _
					  " WHERE LabCat = '" & labCat & "'" & _
					  " AND LabNum > 0" & _
					  " ORDER BY LabCatSeq")
					  Do While Not rs.EOF
            			labDtU = "1/1/1900"
            			labDtH = "1/1/1900"
            			labDtE = "1/1/1900"
					    labRrU = ""
					    labRrH = ""

            			' get UWMC lab
					    sql = "SELECT DISTINCT r.result,r.ref_range,result_txt=trim(isnull(t.lab_result_txt,'')),b.collect_dttm" & _
					    " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
					    " LEFT JOIN lab_result_txt t" & _
					    " ON r.pat_no = t.pat_no" & _
            			" AND r.lab_result_seq = t.lab_result_seq" & _
           				" AND t.lab_result_txt_order = 0" & _
            			" AND t.note_no = 0," & _
            			" mcode m" & _
            			" WHERE i1.id = 'U" & Replace(objRS("HospitalNum"),"-","") & "'" & _
            			" AND i1.ent_id = i2.ent_id" & _
            			" AND i2.id = b.pat_no" & _
            			" AND b.result_status not in ('P','X')" & _
            			" AND b.pat_no = r.pat_no" & _
            			" AND b.lab_batt_seq = r.lab_batt_seq" & _
            			" AND r.test_mcode_seq = m.mcode_seq" & _
            			" AND m.mcode in ('" & Replace(rs("mcode"),",","','") & "')" & _
            			" ORDER BY b.collect_dttm desc"
            			Set rs1 = conn_mindu.Execute(sql)
            			If Not rs1.EOF Then
            			  resultU = rs1("result")
            			  resultTxtU = rs1("result_txt")
            			  labDtU = rs1("collect_dttm")
					      labRrU = rs1("ref_range")
            			End If
					    rs1.Close
					    Set rs1 = Nothing

            			' get HMC lab
            			Set rs1 = conn_mindh.Execute(sql)
            			If Not rs1.EOF Then
            			  resultH = rs1("result")
            			  resultTxtH = rs1("result_txt")
            			  labDtH = rs1("collect_dttm")
					      labRrH = rs1("ref_range")
            			End If
					    rs1.Close
					    Set rs1 = Nothing

            			' get External lab
					    Set rs1 = conn_max.Execute("SELECT LabValue,LabDate" & _
					    " FROM LabValues" & _
					    " WHERE PatientID = " & Request.QueryString("ID") & _
					    " AND LabNum = " & rs("LabNum") & _
					    " AND Len(LabValue) > 0" & _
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
					      labDt = FormatDateTime(labDtU,2)
					      labRr = labRrU
					    ElseIf CDate(labDtH) > CDate(labDtU) And CDate(labDtH) > CDate(labDtE) Then
					      result = resultH
					      resultTxt = resultTxtH
					      labDt = FormatDateTime(labDtH,2)
					      labRr = labRrH
					    ElseIf CDate(labDtE) > CDate("1/1/1900") Then
					      result = resultE
					      resultTxt = ""
					      labDt = FormatDateTime(labDtE,2)
					      labRr = "&nbsp"
					    Else
					      result = ""
					      resultTxt = ""
					      labDt = "&nbsp"
					      labRr = "&nbsp"
					    End If

					    If Len(result) > 0 Then
					      If Len(resultTxt) > 0 Then
					        result = result & "<br>" & resultTxt
					      End If
					    ElseIf Len(resultTxt) > 0 Then
					      result = resultTxt
					    Else
					      result = "&nbsp"
					    End If
					    htm = htm & "<tr><td align=center bgcolor=#dbdbdb>" & rs("LabType") & "</td><td align=center width=150>" & result & "</td><td align=center>" & labRr & "</td><td align=center>" & labDt & "</td></tr>"
					    rs.MoveNext
					  Loop
					  rs.Close
					  Set rs = Nothing
					End Sub
					%>
		</div>
	</body>
</html>