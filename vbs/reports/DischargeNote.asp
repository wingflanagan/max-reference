<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objParmbis
					Dim iDate
					Dim jDate
					Dim objRS4bis
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objRS6
					Dim objCmd
					Dim objRSbis
					Dim objCmdbis
					Dim objCmd1
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim LinesCount
					Dim addBlank
					Dim FSO
					Dim conn_mind
					Dim MindRSmax
					Dim MindRS

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

		Set objRS4 =  Server.CreateObject("ADODB.Recordset")
		objRS4.Open "Select InPatientID, DischargeDate, AdmitSurgeonUPIN,  Program, Reason from InPatients where InPatientID=" &Request.Form("txtIPID")&" ", Oconn, 1, 3
		If Len(objRS4("DischargeDate"))>0 then

' *******************************************************************************************************
' * Step1: Display the Discharge Note of a Liver pre-tx patient from botton In Patient Data screen
' *******************************************************************************************************
		If objRS4("Reason")="Pre-transplant complication" and objRS4("Program")="Liver" Then
					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "reportLPrePostTxDischarge"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "InPID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtIPID")

					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute%>

						<p><font face="Arial Black" color="#191995" >Transplant Surgery Discharge Note</font></font></p>
						<p><hr color="#191995">
							Date of Discharge: <%=objRS("DischargeDate")%>,
							Date of Admission: <%=objRS("AdmitDate")%>,
							Number of days for this Admission: <%=DateDiff("d", objRS("AdmitDate"), objRS("DischargeDate"))%> days

						<p><font face="Arial Black">Clinical Indications</font>
							<br>Patient: <%=objRS("FirstName")&" "& objRS("LastName")%>,
											Age: <%=objRS("RecipientAge")%> years,
											Sex: <%=objRS("Gender")%>
							<br>Diagnosis:
							<br><%=objRS("PrimDx")&" "& objRS("PrimDxSpecify")%>
							<%If Len(objRS("SecDx"))>0  Then
							LinesCount = LinesCount+1
							Response.Write"<br>"&objRS("SecDx")&" "& objRS("SecDxSpecify")
							End If%>
								<%If Len(objRS("OtherDx"))>0  Then
								LinesCount = LinesCount+1%>
									<br> <%=objRS("OtherDx")%>
										<%End If%>

							<br>Reason of pre-transplant admission: <%=objRS("Indication")%>

						<p><font face="Arial Black">Previous Transplant(s) Performed</font>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From PreviousTX Where PatientID="&Request.QueryString("ID")&" order by TxDate" , oConn, 1, 3%>

							<% If Not objRS1.EOF Then Response.Write"<br>Past Transplant(s):"
							LinesCount = LinesCount+1%>

							<%Do While Not objRS1.EOF%>
							<br>on <%=objRS1("TxDate")&": "& objRS1("Organ")&" transplant "%>
							<%If Len(objRS1("GFailureDate"))>0 Then Response.Write" failed on: "& objRS1("GFailureDate")%>

							<%LinesCount = LinesCount+1
							objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Transplants Where PatientID="&Request.QueryString("ID")&" and TxDate<'"&objRS("AdmitDate")&"' order by TxDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then Response.Write"<br>Past UW Transplant(s):"
						LinesCount = LinesCount+1%>

						<%Do While Not objRS1.EOF%>
							<%If Len(objRS1("LiverType"))>0 then Response.Write"<br>on "& objRS1("TxDate")&": "& objRS1("LiverType")&" Liver transplant "%>
							<%If Len(objRS1("KidneyType"))>0 then Response.Write"<br>on "& objRS1("TxDate")&": "& objRS1("KidneyType")&" Kidney transplant "%>
							<%If Len(objRS1("PancreasType"))>0 then Response.Write"<br>on "& objRS1("TxDate")&": "& objRS1("PancreasType")&" Pancreas transplant "%>

						<%LinesCount = LinesCount+1
						objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<p><font face="Arial Black">Status of Patient</font>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Workup Where PatientID="&Request.QueryString("ID")&" and ReferralDate<'"&objRS("AdmitDate")&"' order by ReferralDate" , oConn, 1, 3%>

							<%Do While Not objRS1.EOF%>
							<br>on <%=objRS1("ReferralDate")&": Patient referred for "& objRS1("Organ")&" transplant. The status of this referral is: "& objRS1("Status")%>

							<%LinesCount = LinesCount+1
								objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

							<%If Len(objRS("ReferralID"))>0 then
							LinesCount = LinesCount+1
							Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select StartDate, UNOSStatus From WaitList Where ReferralID="&objRS("ReferralID")&" and StartDate<'"&objRS("DischargeDate")&"' order by StartDate DESC" , oConn, 1, 3%>
							<br>Patient Status at listing: <%If not objRS1.EOF then response.write objRS1("UNOSStatus")%>
							<%objRS1.Close
							Set objRS1 = Nothing
							End If%>
						</p>

						<p><font face="Arial Black">Allergies:</font>
							<font face="Arial Black"><%=objRS("Allergies")%></font>
						</p>


						<p><font face="Arial Black">Past medical History</font>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate<'"&objRS("AdmitDate")&"' order by ServiceDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then Response.Write"<br>Past Procedure(s):"
						LinesCount = LinesCount+1%>

						<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS5("CPT")%>
							<%objRS5.Close
							Set objRS5 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Other"))>0 Then%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS1("Other")%>
							<%LinesCount = LinesCount+1
							End If

						objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%If Len(objRS("Diabetes"))>0 and not objRS("Diabetes")="No" and not objRS("Diabetes")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRS("Diabetes")
						End If%>
						<%If Len(objRS("DialysisType"))>0 and not objRS("DialysisType")="No Dialysis" and not objRS("DialysisType")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRS("DialysisType")
						End If%>
						<%If Len(objRS("PepticUlcer"))>0 and not objRS("PepticUlcer")="No" and not objRS("PepticUlcer")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Peptic Ulcer Disease: "& objRS("PepticUlcer")
						End If%>
						<%If Len(objRS("AnginaCAD"))>0 and not objRS("AnginaCAD")="No" and not objRS("AnginaCAD")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRS("AnginaCAD")
						End If%>
						<%If objRS("SysHypertension")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Drug Treated Systemic Hypertension"
						End If%>
						<%If objRS("CVD")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Symptomatic Cerebrovascular Disease"
						End If%>
						<%If objRS("PVD")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Symptomatic Peripheral Vascular Disease"
						End If%>
						<%If objRS("COPD")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Drug Treated COPD"
						End If%>
						<%If objRS("Cachexia")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Cachexia"
						End If%>
						<%If objRS("PE6months")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Pulmonary Embolism"
						End IF%>
						<%If objRS("PRA10")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>PRA > 10% (with DTT or DTE testing)"
						End If%>
						<%If objRS("PrevAbdSurg")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Previous Abdominal Surgery: "& objRS("PrevAbdSurgDetail")
						End If%>
						<%If Len(objRS("AlcoholHx"))>0 Then
						LinesCount = LinesCount+1
						Response.Write"<br>Alcohol history: "& objRS("AlcoholHx")
						End If%>
						<%If objRS("Smoked")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Smoking history: "& objRS("SmokingHx")
						End If%>
						<%If Len(objRS("OtherMedHx"))>0 Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRS("OtherMedHx")
						End If%>
						</p>
						<%For addBlank=LinesCount to 21
							response.write "<br>"
							next%>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>University of Washington Academic Medical Center</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>Transplant Services Progress Note</b>
								<br>
								<br><font size=+2><center>*U0000*</center></font>
								<br><font size=-2><center>* U 0 0 0 0 *</center></font>
								<br></td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></td></tr>
								</table>
								</td>
								</tr>
								</table>
						<p><font face="Arial Black">Hospital Course</font>
						<%LinesCount = 0
							Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (EventDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' or ReportDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"')order by EventDate" , oConn, 1, 3%>

						<%Do While Not objRS1.EOF%>
						<br>on <%=objRS1("EventDate")&" for "&objRS1("Category")&": "& objRS1("Type")&" "& objRS1("OtherType")&" treated: "&objRS1("Treatment")&" "& objRS1("OtherTreatment")%>
						<%If Len(objRS1("ResolvedDate"))>0 Then Response.Write" resolved on: "& objRS1("ResolvedDate")%>
						<%If objRS1("LeadsToLoss")="True" Then Response.Write" and leaded to graft loss "%>

						<%LinesCount = LinesCount+1
						objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' order by ServiceDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then
						LinesCount = LinesCount+1
						Response.Write"<br>Procedure(s)during this admission:"
						End If%>
							<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS5("CPT")%>
							<%objRS5.Close
							Set objRS5 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Other"))>0 Then%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS1("Other")%>
							<%LinesCount = LinesCount+1
							End If

							objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
						</p>

						<p><font face="Arial Black">Laboratory at Discharge</font>

						<%

						Set FSO = CreateObject("Scripting.FileSystemObject")
						Set conn_mind = Server.CreateObject("ADODB.Connection")
						conn_mind.Open Session("conn_mind")


						Set objRS1 = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('K','NA','CL','CO2','GLU','BUN','CRE','AYT','URIC','CA','P','MG','CHOL','TRIG','WBC','HCT','MCV','PLT','PROPAT','PROINR','PTTPAT','BIL','AST','ALT','ALK','GGT','ALB','CLEAR','TP','RHAT','AIC','LPASE','CPEP','HDL','LDL','SIROL','CSPR','CSA', 'TACRO','FK506','MPA') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (dateadd(d,1,'"&objRS("DischargeDate")&"')) order by LabDate desc")

						'Set objRS1 = Server.CreateObject("ADODB.Recordset")
						'objRS1.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<= '"&objRS("DischargeDate")&"' order by LabDate desc" , oConn, 1, 3%>

						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
						Else%>
							<%iDate = objRS1("LabDate")%>
							<br>on <%=objRS1("LabDate")%>:
							<%jDate = objRS1("LabDate")
							Do While (not objRS1.EOF) and (jDate = iDate) %>
							<%=objRS1("code")&":"&objRS1("LabValue")&"; "%>


							<%objRS1.MoveNext
							If not objRS1.EOF Then
							jDate = objRS1("LabDate")
							Else
							jDate = 0
							End If
							Loop
							%>

						<%LinesCount = LinesCount+1
						End If
					objRS1.Close
					Set objRS1 = Nothing
					conn_mind.Close
					Set conn_mind = Nothing
					Set FSO = Nothing%>
						</p>

						<p><font face="Arial Black">Discharge Medications</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("DischargeDate")&"') and StartDate<='"&objRS("DischargeDate")&"' order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"<br>See pharmacy reconciliation list"
						LinesCount = LinesCount+1
							End IF%>
						<%Do While Not objRS1.EOF%>
						<br>start on <%=objRS1("StartDate")&": "& objRS1("Category")&", "&objRS1("Medication")&" at dose: "&objRS1("Dose")&", "&objRS1("Comment")%>

						<%LinesCount = LinesCount+1
						objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						</p>
						<p><font face="Arial Black">Protocols</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("DischargeDate")&"') and StartDate<='"&objRS("DischargeDate")&"' order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
							End IF%>
						<%Do While Not objRS1.EOF%>
						<br>start on <%=objRS1("StartDate")&" "& objRS1("Type")&" "&objRS1("OtherType")&": "&objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("OtherMed")%>

						<%LinesCount = LinesCount+1
						objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						</p>

						<p><font face="Arial Black">Discharge Dispositions</font>
						<br><%=objRS("Disposition")%>
						</p>



						<font face="Arial Black">Attendings signature</font>
						<br><%If Len(objRS4("AdmitSurgeonUPIN"))>0 Then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings where (UPIN='"&Cstr(objRS4("AdmitSurgeonUPIN"))&"') ", Oconn, 1, 3
									%>
								<%If not objRS3.EOF then response.write "Dr. "&objRS3("Name")%>
								<%'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								End If%>

						<br>Today's Date/Time: <%=Date&" "&Time%>

						<p><font face="Arial Black">Referring Physicians</font>

						<%Set objCmd1 = Server.CreateObject("ADODB.command")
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

							If objRS1.EOF then
							 response.write"<br>None"
							LinesCount = LinesCount+1
							ENd IF%>

							<%Do While Not objRS1.EOF%>

							<%if objRS1("Referring")="True" and objRS1("Inactive")="False" then%>
							<br>Referring physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("PCP")="True" and objRS1("Inactive")="False" then%>
							<br>Primary care physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("Referring")="False" and objRS1("PCP")="False" and objRS1("Inactive")="False" then%>
							<br>Other physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If

							LinesCount = LinesCount+1
							objRS1.MoveNext


							Loop%>



							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>

							</p>
						<hr color="#191995">
						For emergency, please call the hospital paging number 206-598-6190

						<%For addBlank=LinesCount to 22
							response.write "<br>"
							next%>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>University of Washington Academic Medical Center</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>Transplant Services Progress Note</b>
								<br>
								<br><font size=+2><center>*U0000*</center></font>
								<br><font size=-2><center>* U 0 0 0 0 *</center></font>
								<br></td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></td></tr>
								</table>
								</td>
								</tr>
								</table>
				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing

' *******************************************************************************************************
' * Step2: Display the Discharge Note of a KP pre-tx patient from botton In Patient Data screen
' *******************************************************************************************************
		ElseIf objRS4("Reason")="Pre-transplant complication" and objRS4("Program")="Kidney/Pancreas" Then

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "reportKPPrePostTxDischarge"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "InPID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtIPID")

					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute%>
						<%LinesCount = 0%>
						<p><font face="Arial Black" color="#191995" >Transplant Surgery Discharge Note</font></font></p>
						<p><hr color="#191995">
							Date of Discharge: <%=objRS("DischargeDate")%>,
							Date of Admission: <%=objRS("AdmitDate")%>,
							Number of days for this Admission: <%=DateDiff("d", objRS("AdmitDate"), objRS("DischargeDate"))%> days

						<p><font face="Arial Black">Clinical Indications</font>
							<br>Patient: <%=objRS("FirstName")&" "& objRS("LastName")%>,
											Age: <%=objRS("RecipientAge")%> years,
											Sex: <%=objRS("Gender")%>
							<%If Len(objRS("KPrimDx"))>0 or Len(objRS("KPrimDxSpecify"))>0 Then%>
							<br>Kidney Diagnosis:
								<br><%=objRS("KPrimDx")&" "& objRS("KPrimDxSpecify")%></td>
								<%LinesCount = LinesCount+2%>
							<%End If%>

							<%If Len(objRS("PPrimDx"))>0 or Len(objRS("PPrimDxSpecify"))>0 Then%>
								<br>Pancreas Diagnosis:
									<br><%=objRS("PPrimDx")&" "& objRS("PPrimDxSpecify")%></td>
							<%LinesCount = LinesCount+2%>
							<%End If%>

							<%If Len(objRS("OtherDx"))>0  Then%>
											<br>Diagnosis: <%=objRS("OtherDx")%>
							<%LinesCount = LinesCount+1%>
							<%End If%>
							<br>Reason of pre-transplant admission: <%=objRS("Indication")%>

						<p><font face="Arial Black">Previous Transplant(s) Performed</font>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From PreviousTX Where PatientID="&Request.QueryString("ID")&" order by TxDate" , oConn%>

							<% If Not objRS1.EOF Then
							Response.Write"<br>Past Transplant(s):"
							LinesCount = LinesCount+1
							End If%>

							<%Do While Not objRS1.EOF%>
							<br>on <%=objRS1("TxDate")&": "& objRS1("Organ")&" transplant "%>
							<%If Len(objRS1("GFailureDate"))>0 Then Response.Write" failed on: "& objRS1("GFailureDate")%>

							<%LinesCount = LinesCount+1
							objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Transplants Where PatientID="&Request.QueryString("ID")&" and TxDate<'"&objRS("AdmitDate")&"' order by TxDate" , oConn%>

						<% If Not objRS1.EOF Then
						Response.Write"<br>Past UW Transplant(s):"
						LinesCount = LinesCount+1
						End If%>

						<%Do While Not objRS1.EOF%>
							<%If Len(objRS1("LiverType"))>0 then
							Response.Write"<br>on "& objRS1("TxDate")&": "& objRS1("LiverType")&" Liver transplant "
							LinesCount = LinesCount+1
							End IF %>
							<%If Len(objRS1("KidneyType"))>0 then
							Response.Write"<br>on "& objRS1("TxDate")&": "& objRS1("KidneyType")&" Kidney transplant "
							LinesCount = LinesCount+1
							End If%>
							<%If Len(objRS1("PancreasType"))>0 then
							Response.Write"<br>on "& objRS1("TxDate")&": "& objRS1("PancreasType")&" Pancreas transplant "
							LinesCount = LinesCount+1
							End If%>

						<%
						objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<p><font face="Arial Black">Status of Patient</font>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Workup Where PatientID="&Request.QueryString("ID")&" and ReferralDate<'"&objRS("AdmitDate")&"' order by ReferralDate" , oConn%>

							<%Do While Not objRS1.EOF%>
							<br>on <%=objRS1("ReferralDate")&": Patient referred for "& objRS1("Organ")&" transplant. The status of this referral is: "& objRS1("Status")%>

							<%objRS1.MoveNext
								LinesCount = LinesCount+1
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>


						</p>

						<p><font face="Arial Black">Allergies:</font>
							<font face="Arial Black"><%=objRS("Allergies")%></font>
						</p>


						<p><font face="Arial Black">Past medical History</font>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate<'"&objRS("AdmitDate")&"' order by ServiceDate" , oConn%>

						<% If Not objRS1.EOF Then
						Response.Write"<br>Past Procedure(s):"
						LinesCount = LinesCount+1
						End If%>

						<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS5("CPT")%>
							<%objRS5.Close
							LinesCount = LinesCount+1
							Set objRS5 = Nothing
							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Other"))>0 Then%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS1("Other")%>
							<%LinesCount = LinesCount+1
							End If

						objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						<%If Len(objRS("Diabetes"))>0 and not objRS("Diabetes")="No" and not objRS("Diabetes")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRS("Diabetes")
						End If%>
						<%If Len(objRS("DialysisType"))>0 and not objRS("DialysisType")="No Dialysis" and not objRS("DialysisType")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRS("DialysisType")
						End If%>
						<%If Len(objRS("PepticUlcer"))>0 and not objRS("PepticUlcer")="No" and not objRS("PepticUlcer")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Peptic Ulcer Disease: "& objRS("PepticUlcer")
						End If%>
						<%If Len(objRS("AnginaCAD"))>0 and not objRS("AnginaCAD")="No" and not objRS("AnginaCAD")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRS("AnginaCAD")
						End If%>
						<%If objRS("SysHypertension")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Drug Treated Systemic Hypertension"
						End If%>
						<%If objRS("CVD")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Symptomatic Cerebrovascular Disease"
						End If%>
						<%If objRS("PVD")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Symptomatic Peripheral Vascular Disease"
						End If%>
						<%If objRS("COPD")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Drug Treated COPD"
						End If%>
						<%If objRS("Cachexia")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Cachexia"
						End If%>
						<%If objRS("PE6months")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Pulmonary Embolism"
						End IF%>
						<%If objRS("PRA10")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>PRA > 10% (with DTT or DTE testing)"
						End If%>
						<%If objRS("PrevAbdSurg")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Previous Abdominal Surgery: "& objRS("PrevAbdSurgDetail")
						End If%>
						<%If Len(objRS("AlcoholHx"))>0 Then
						LinesCount = LinesCount+1
						Response.Write"<br>Alcohol history: "& objRS("AlcoholHx")
						End If%>
						<%If objRS("Smoked")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Smoking history: "& objRS("SmokingHx")
						End If%>
						<%If Len(objRS("OtherMedHx"))>0 Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRS("OtherMedHx")
						End If%>

						</p>
						<%For addBlank=LinesCount to 23
							response.write "<br>"
							next%>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>University of Washington Academic Medical Center</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>Transplant Services Progress Note</b>
								<br>
								<br><font size=+2><center>*U0000*</center></font>
								<br><font size=-2><center>* U 0 0 0 0 *</center></font>
								<br></td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></td></tr>
								</table>
								</td>
								</tr>
								</table>
							<%LinesCount =0%>
						<p><font face="Arial Black">Hospital Course</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (EventDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' or ReportDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"') order by EventDate" , oConn%>

						<%Do While Not objRS1.EOF%>
						<br>on <%=objRS1("EventDate")&" for "&objRS1("Category")&": "& objRS1("Type")&" "& objRS1("OtherType")&" treated: "&objRS1("Treatment")&" "& objRS1("OtherTreatment")%>
						<%If Len(objRS1("ResolvedDate"))>0 Then Response.Write" resolved on: "& objRS1("ResolvedDate")%>
						<%If objRS1("LeadsToLoss")="True" Then Response.Write" and leaded to graft loss "%>

						<%objRS1.MoveNext
							LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' order by ServiceDate" , oConn%>

						<% If Not objRS1.EOF Then
						Response.Write"<br>Procedure(s)during this admission:"
						LinesCount = LinesCount+1
						End If %>

							<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS5("CPT")%>
							<%objRS5.Close
							Set objRS5 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Other"))>0 Then%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS1("Other")%>
							<%LinesCount = LinesCount+1
							End If

							objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
						</p>

						<p><font face="Arial Black">Laboratory at Discharge</font>

						<%
						Set FSO = CreateObject("Scripting.FileSystemObject")
						Set conn_mind = Server.CreateObject("ADODB.Connection")
						conn_mind.Open Session("conn_mind")


						Set objRS1 = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('K','NA','CL','CO2','GLU','BUN','CRE','AYT','URIC','CA','P','MG','CHOL','TRIG','WBC','HCT','MCV','PLT','PROPAT','PROINR','PTTPAT','BIL','AST','ALT','ALK','GGT','ALB','CLEAR','TP','RHAT','AIC','LPASE','CPEP','HDL','LDL','SIROL','CSPR','FK506','MPA') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (dateadd(d,1,'"&objRS("DischargeDate")&"'))  order by LabDate desc")

						'Set objRS1 = Server.CreateObject("ADODB.Recordset")
						'objRS1.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<= '"&objRS("DischargeDate")&"' order by LabDate desc" , oConn, 1, 3%>

						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
						Else%>
							<%iDate = objRS1("LabDate")%>
							<br>on <%=objRS1("LabDate")%>:
							<%jDate = objRS1("LabDate")
							Do While (not objRS1.EOF) and (jDate = iDate) %>
							<%=objRS1("code")&":"&objRS1("LabValue")&"; "%>


							<%objRS1.MoveNext
							If not objRS1.EOF Then
							jDate = objRS1("LabDate")
							Else
							jDate = 0
							End If
							Loop
							%>

						<%LinesCount = LinesCount+1
						End If
					objRS1.Close
					Set objRS1 = Nothing
					conn_mind.Close
					Set conn_mind = Nothing
					Set FSO = Nothing%>
						</p>


						<p><font face="Arial Black">Discharge Medications</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("DischargeDate")&"') and StartDate<='"&objRS("DischargeDate")&"' order by StartDate" , oConn%>
						<%If objRS1.EOF then
						LinesCount = LinesCount+1
						response.write"<br>See pharmacy reconciliation list"
						End If%>

						<%Do While Not objRS1.EOF%>
						<br>start on <%=objRS1("StartDate")&": "& objRS1("Category")&", "&objRS1("Medication")&" at dose: "&objRS1("Dose")&", "&objRS1("Comment")%>

						<%objRS1.MoveNext
							LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						</p>
						<p><font face="Arial Black">Protocols</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("DischargeDate")&"') and StartDate<='"&objRS("DischargeDate")&"' order by StartDate" , oConn%>
						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
						End If%>
						<%Do While Not objRS1.EOF%>
						<br>start on <%=objRS1("StartDate")&" "& objRS1("Type")&" "&objRS1("OtherType")&": "&objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("OtherMed")%>

						<%objRS1.MoveNext
							LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						</p>

						<p><font face="Arial Black">Discharge Dispositions</font>
						<br><%=objRS("Disposition")%>
						</p>
						<font face="Arial Black">Attendings signature</font>
						<br><%If Len(objRS4("AdmitSurgeonUPIN"))>0 Then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings where (UPIN='"&Cstr(objRS4("AdmitSurgeonUPIN"))&"') ", Oconn, 1, 3
									%>
								<%If not objRS3.EOF then response.write "Dr. "&objRS3("Name")%>
								<%'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								End If%>

						<br>Today's Date/Time: <%=Date&" "&Time%>


						<p><font face="Arial Black">Referring Physicians</font>

						<%Set objCmd1 = Server.CreateObject("ADODB.command")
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

							If objRS1.EOF then
							 response.write"<br>None"
							LinesCount = LinesCount+1
							ENd IF%>

							<%Do While Not objRS1.EOF%>

							<%if objRS1("Referring")="True" and objRS1("Inactive")="False" then%>
							<br>Referring physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("PCP")="True" and objRS1("Inactive")="False" then%>
							<br>Primary care physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("Referring")="False" and objRS1("PCP")="False" and objRS1("Inactive")="False" then%>
							<br>Other physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If

							LinesCount = LinesCount+1
							objRS1.MoveNext


							Loop%>


							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>

							</p>

						<hr color="#191995">
						For emergency, please call the hospital paging number 206-598-6190




						<%For addBlank=LinesCount to 22
							response.write "<br>"
							next%>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>University of Washington Academic Medical Center</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>Transplant Services Progress Note</b>
								<br>
								<br><font size=+2><center>*U0000*</center></font>
								<br><font size=-2><center>* U 0 0 0 0 *</center></font>
								<br></td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></td></tr>
								</table>
								</td>
								</tr>
								</table>
				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
' *******************************************************************************************************
' * Step3: Display the Discharge Note of a Liver Recipient from botton In Patient Data screen
' *******************************************************************************************************
		ElseIf objRS4("Reason")="Transplant" and objRS4("Program")="Liver" Then

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "reportLDischarge"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "InPID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtIPID")

					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute

					Set objCmdbis = Server.CreateObject("ADODB.command")
					Set objParmbis = Server.CreateObject("ADODB.Parameter")
					Set objRSbis = Server.CreateObject("ADODB.recordset")

					Set objCmdbis.ActiveConnection = oConn
					objCmdbis.CommandText = "reportLDischargebis"
					objCmdbis.CommandType = adCmdStoredProc

					objParmbis.Name = "InPID"
					objParmbis.Type = adInteger
					objParmbis.Direction = adParamInput
					objParmbis.Value = Request.Form("txtIPID")

					objCmdbis.Parameters.Append objParmbis

					Set objRSbis = objCmdbis.Execute%>
						<%LinesCount=0%>
						<p><font face="Arial Black" color="#191995" >Transplant Surgery Discharge Note</font></font></p>
						<p><hr color="#191995">
							Date of Discharge: <%=objRS("DischargeDate")%>,
							Date of Admission: <%=objRS("AdmitDate")%>,
							Number of days for this Admission: <%=DateDiff("d", objRS("AdmitDate"), objRS("DischargeDate"))%> days

						<p><font face="Arial Black">Clinical Indications</font>
							<br>Recipient Indications: <%=objRS("FirstName")&" "& objRS("LastName")%>,
											Age: <%=objRS("RecipientAge")%> years,
											Sex: <%=objRS("Gender")%>

							<br><br>Cause of Endstage Liver Disease:
								<br><%=objRSbis("PrimDx")&" "& objRSbis("PrimDxSpecify")%>
								<%If Len(objRSbis("SecDx"))>0  Then
								Response.Write"<br>"&objRSbis("SecDx")&" "& objRSbis("SecDxSpecify")
								LinesCount = LinesCount+1
								ENd If%>
								<%If Len(objRSbis("OtherDx"))>0  Then%>
										<br> <%=objRSbis("OtherDx")%>
										<%LinesCount = LinesCount+1
										End If%>
							<br>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select StartDate, UNOSStatus From WaitList Where ReferralID="&objRSbis("ReferralID")&" and StartDate<'"&objRSbis("TxDate")&"' order by StartDate DESC" , oConn, 1, 3%>
							<br>Patient Status at listing: <%If not objRS1.EOF then response.write objRS1("UNOSStatus")%>
							<%objRS1.Close
							Set objRS1 = Nothing

							Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select ScoreDate, Score From MELDScore Where ReferralID="&objRSbis("ReferralID")&" and ScoreDate<'"&objRSbis("TxDate")&"' order by ScoreDate DESC" , oConn, 1, 3%>
							<br>MELD Score: <%If not objRS1.EOF then response.write objRS1("Score")%>
							<%objRS1.Close
							Set objRS1 = Nothing%>
							<br>Location at time of transplant: <%=objRSbis("MedCondition")%>
							<br>Co-morbid events:
										<%If objRSbis("Encephalopathy")="Yes"  Then response.write"Grade III or IV Encephalopathy, "%>
										<%If objRSbis("Creatinine")="Yes"  Then response.write"Creatinine => 2.0 mg/dl, "%>
										<%If objRSbis("UncontrolVB")="Yes"  Then response.write"Uncontrollable Variceal Bleeding,"%>
										<%If objRSbis("MarkMusWasting")="Yes"  Then response.write"Marked muscle wasting,"%>
										<%If objRSbis("Ascites")="Yes"  Then response.write"Ascites,"%>
										<%If objRSbis("Obesity")="Yes"  Then response.write"Obesity,"%>
										<%If objRSbis("Ventilator")="Yes"  Then response.write"On Ventilator,"%>
										<%If objRSbis("TumorFound")="Yes"  Then response.write"Incidental Tumor found at time of Tx,"%>
										<%If objRSbis("PrevAbdSurg")="Yes"  Then response.write"Previous Upper Abdominal Surgery,"%>
										<%If objRSbis("BactPeritonitis")="Yes"  Then response.write"Spontaneous Bacterial Peritonitis,"%>
										<%If objRSbis("Inotropes")="Yes"  Then response.write"Inotropes for Blood Pressure Support,"%>
										<%If objRSbis("Prothrombin")="Yes"  Then response.write"Prothrombin Time => 25 seconds,"%>
										<%If objRSbis("Dialysis")="Yes"  Then response.write"Dialysis,"%>
										<%If objRSbis("PrevNonFunct")="Yes"  Then response.write" Previous Primary Non-function post-tx,"%>
										<%If objRSbis("PortalVein")="Yes"  Then response.write"Portal Vein Thrombosis,"%>
										<%If objRSbis("TIPSS")="Yes"  Then response.write"TIPSS"%>
							<br>
							<p><font face="Arial Black">Transplant(s) Performed</font>
							<%Do While Not objRSbis.EOF%>
							<br>on <%=objRSbis("TxDate")&": "&objRSbis("LiverType")&" liver transplant"%>

							<%objRSbis.MoveNext
							LinesCount = LinesCount+1
							Loop%>
							<br>
							<p><font face="Arial Black">Other Operations/Procedures Performed (this admission)</font>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' order by ServiceDate" , oConn, 1, 3%>
							<%If objRS1.EOF then
							response.write"<br>None"
							LinesCount = LinesCount+1
							End If%>
							<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS5("CPT")%>
							<%objRS5.Close
							Set objRS5 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Other"))>0 Then%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS1("Other")%>
							<%LinesCount = LinesCount+1
							End If

							objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>


						</p>
						<p><font face="Arial Black">Donor Information</font>
						<%Set objRSbis = objCmdbis.Execute%>
						<%Do While Not objRSbis.EOF%>

						<% If objRSbis("LiverType")="Orthotopic Living Partial" or objRSbis("LiverType")="Heterotopic Living Partial" Then%>
						<br>Living Donor: <%=objRSbis("LGender")&" and "&objRSbis("LAge")%> years old
						<%Else%>
						<br>Cadaveric Donor: <%=objRSbis("LGender")&" and "&objRSbis("LAge")%> years old
						<%End If%>

						<%objRSbis.MoveNext

						Loop%>
						</p>

						<p><font face="Arial Black">Allergies:</font>
						<%Set objRSbis = objCmdbis.Execute%>
						<font face="Arial Black"><%=objRSbis("Allergies")%></font>
						</p>
						<p><font face="Arial Black">Hospital Course</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (EventDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' or ReportDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"') order by EventDate" , oConn, 1, 3%>
							<%If objRS1.EOF then
							response.write"<br>None"
							LinesCount = LinesCount+1
							End If%>
						<%Do While Not objRS1.EOF%>
						<br>on <%=objRS1("EventDate")&" for "&objRS1("Category")&": "& objRS1("Type")&" "& objRS1("OtherType")&" treated: "&objRS1("Treatment")&" "& objRS1("OtherTreatment")%>
						<%If Len(objRS1("ResolvedDate"))>0 Then Response.Write" resolved on: "& objRS1("ResolvedDate")%>
						<%If objRS1("LeadsToLoss")="True" Then Response.Write" and leaded to graft loss "%>

						<%objRS1.MoveNext
							LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						<br><%If objRS("DeathDate")>=objRS("AdmitDate") and objRS("DeathDate")<=objRS("DischargeDate") Then Response.Write"Patient died during hospitalization of "&objRS("CauseDeath")&": "&objRS("DeathSpec")%>

						</p>

						<%For addBlank=LinesCount to 11
							response.write "<br>"
							next%>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>University of Washington Academic Medical Center</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>Transplant Services Progress Note</b>
								<br>
								<br><font size=+2><center>*U0000*</center></font>
								<br><font size=-2><center>* U 0 0 0 0 *</center></font>
								<br></td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></td></tr>
								</table>
								</td>
								</tr>
								</table>
						<%LinesCount = 0%>
						<p><font face="Arial Black">Past medical History</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From PreviousTX Where PatientID="&Request.QueryString("ID")&" order by TxDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then
						Response.Write"<br>Past Transplant(s):"
						LinesCount = LinesCount + 1
						End If%>

						<%Do While Not objRS1.EOF%>
						<br>on <%=objRS1("TxDate")&": "& objRS1("Organ")&" transplant "%>
						<%If Len(objRS1("GFailureDate"))>0 Then Response.Write" failed on: "& objRS1("GFailureDate")%>

						<%objRS1.MoveNext
						LinesCount = LinesCount + 1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate<'"&objRS("AdmitDate")&"' order by ServiceDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then
						Response.Write"<br>Past Procedure(s):"
						LinesCount = LinesCount + 1
						End IF%>

						<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing
							LinesCount = LinesCount + 1
							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing
							LinesCount = LinesCount + 1
							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS5("CPT")%>
							<%objRS5.Close
							Set objRS5 = Nothing
							LinesCount = LinesCount + 1
							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing
							LinesCount = LinesCount + 1
							End If

							If Len(objRS1("Other"))>0 Then%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS1("Other")%>
							<%LinesCount = LinesCount + 1
							End If

						objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<br>Other Past Medical Condition(s):
						<%If Len(objRSbis("Diabetes"))>0 and not objRSbis("Diabetes")="No" and not objRSbis("Diabetes")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRSbis("Diabetes")
						End If%>
						<%If Len(objRSbis("DialysisType"))>0 and not objRSbis("DialysisType")="No Dialysis" and not objRSbis("DialysisType")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRSbis("DialysisType")
						End If%>
						<%If Len(objRSbis("PepticUlcer"))>0 and not objRSbis("PepticUlcer")="No" and not objRSbis("PepticUlcer")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Peptic Ulcer Disease: "& objRSbis("PepticUlcer")
						End If%>
						<%If Len(objRSbis("AnginaCAD"))>0 and not objRSbis("AnginaCAD")="No" and not objRSbis("AnginaCAD")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRSbis("AnginaCAD")
						End If%>
						<%If objRSbis("SysHypertension")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Drug Treated Systemic Hypertension"
						End If%>
						<%If objRSbis("CVD")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Symptomatic Cerebrovascular Disease"
						End If%>
						<%If objRSbis("PVD")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Symptomatic Peripheral Vascular Disease"
						End If%>
						<%If objRSbis("COPD")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Drug Treated COPD"
						End If%>
						<%If objRSbis("Cachexia")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Cachexia"
						End If%>
						<%If objRSbis("PE6months")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Pulmonary Embolism"
						End IF%>
						<%If objRSbis("PRA10")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>PRA > 10% (with DTT or DTE testing)"
						End If%>
						<%If objRSbis("PrevAbdSurg")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Previous Abdominal Surgery: "& objRSbis("PrevAbdSurgDetail")
						End If%>
						<%If Len(objRSbis("AlcoholHx"))>0 Then
						LinesCount = LinesCount+1
						Response.Write"<br>Alcohol history: "& objRSbis("AlcoholHx")
						End If%>
						<%If objRSbis("Smoked")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Smoking history: "& objRSbis("SmokingHx")
						End If%>
						<%If Len(objRSbis("OtherMedHx"))>0 Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRSbis("OtherMedHx")
						End If%>
						</p>

						<p><font face="Arial Black">Laboratory at Discharge</font>

						<%
						Set FSO = CreateObject("Scripting.FileSystemObject")
						Set conn_mind = Server.CreateObject("ADODB.Connection")
						conn_mind.Open Session("conn_mind")


						Set objRS1 = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('K','NA','CL','CO2','GLU','BUN','CRE','AYT','URIC','CA','P','MG','CHOL','TRIG','WBC','HCT','MCV','PLT','PROPAT','PROINR','PTTPAT','BIL','AST','ALT','ALK','GGT','ALB','CLEAR','TP','RHAT','AIC','LPASE','CPEP','HDL','LDL','SIROL','CSPR','CSA', 'TACRO','FK506','MPA') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (dateadd(d,1,'"&objRS("DischargeDate")&"'))  order by LabDate desc")

						'Set objRS1 = Server.CreateObject("ADODB.Recordset")
						'objRS1.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<= '"&objRS("DischargeDate")&"' order by LabDate desc" , oConn, 1, 3%>

						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
						Else%>
							<%iDate = objRS1("LabDate")%>
							<br>on <%=objRS1("LabDate")%>:
							<%jDate = objRS1("LabDate")
							Do While (not objRS1.EOF) and (jDate = iDate) %>
							<%=objRS1("code")&":"&objRS1("LabValue")&"; "%>


							<%objRS1.MoveNext
							If not objRS1.EOF Then
							jDate = objRS1("LabDate")
							Else
							jDate = 0
							End If
							Loop
							%>

						<%LinesCount = LinesCount+1
						End If
					objRS1.Close
					Set objRS1 = Nothing
					conn_mind.Close
					Set conn_mind = Nothing
					Set FSO = Nothing%>
						</p>


						<p><font face="Arial Black">Immunosuppression</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("DischargeDate")&"') and StartDate<='"&objRS("DischargeDate")&"' order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
						End If%>
						<%Do While Not objRS1.EOF%>
						<br>start on <%=objRS1("StartDate")&": "&objRS1("Immuno")&" at: "&objRS1("Dose")%>
						<%objRS1.MoveNext
							LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From qImmunoLevel Where PatientID="&Request.QueryString("ID")&" and LevelDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' order by LevelDate" , oConn, 1, 3%>

						<%Do While not objRS1.EOF%>
							<%iDate = objRS1("LevelDate")%>
							<br>Blood level on <%=objRS1("LevelDate")%>:
							<%jDate = objRS1("LevelDate")
							Do While (not objRS1.EOF) and (jDate = iDate) %>
							<% If Len(objRS1("CSA"))>0 then response.write"CSA Level: "&objRS1("CSA")&", "%>
							<% If Len(objRS1("Sirol"))>0 then response.write" Sirolimus Level: "&objRS1("Sirol")&", "%>
							<% If Len(objRS1("Tacro"))>0 then response.write" Tacrolimus Level: "&objRS1("Tacro")%>


							<%objRS1.MoveNext
							If not objRS1.EOF Then
							jDate = objRS1("LevelDate")
							Else
							jDate = 0
							End If
							Loop
							%>

						<%LinesCount = LinesCount+1
						Loop
					objRS1.Close
					Set objRS1 = Nothing%>
						</p>
						<p><font face="Arial Black">Discharge Medications</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("DischargeDate")&"') and StartDate<='"&objRS("DischargeDate")&"' order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"<br>See pharmacy reconciliation list"
						LinesCount = LinesCount+1
						End If%>
						<%Do While Not objRS1.EOF%>
						<br>start on <%=objRS1("StartDate")&": "& objRS1("Category")&", "&objRS1("Medication")&" at dose: "&objRS1("Dose")&", "&objRS1("Comment")%>

						<%objRS1.MoveNext
							LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


						</p>
						<p><font face="Arial Black">Protocols</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("DischargeDate")&"') and StartDate<='"&objRS("DischargeDate")&"' order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
						End If%>
						<%Do While Not objRS1.EOF%>
						<br>start on <%=objRS1("StartDate")&" "& objRS1("Type")&" "&objRS1("OtherType")&": "&objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("OtherMed")%>

						<%objRS1.MoveNext
							LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						</p>
						<p><font face="Arial Black">Discharge Dispositions</font>
						<br><%=objRS("Disposition")%>
						</p>
						<font face="Arial Black">Attendings signature</font>
						<br><%If Len(objRS4("AdmitSurgeonUPIN"))>0 Then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings where (UPIN='"&Cstr(objRS4("AdmitSurgeonUPIN"))&"') ", Oconn, 1, 3
									%>
								<%If not objRS3.EOF then response.write "Dr. "&objRS3("Name")%>
								<%'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								End If%>

						<br>Today's Date/Time: <%=Date&" "&Time%>


						<p><font face="Arial Black">Referring Physicians</font>

						<%Set objCmd1 = Server.CreateObject("ADODB.command")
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

							If objRS1.EOF then
							 response.write"<br>None"
							LinesCount = LinesCount+1
							ENd IF%>

							<%Do While Not objRS1.EOF%>

							<%if objRS1("Referring")="True" and objRS1("Inactive")="False" then%>
							<br>Referring physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("PCP")="True" and objRS1("Inactive")="False" then%>
							<br>Primary care physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("Referring")="False" and objRS1("PCP")="False" and objRS1("Inactive")="False" then%>
							<br>Other physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If

							LinesCount = LinesCount+1
							objRS1.MoveNext


							Loop%>


							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>

							</p>

						<%For addBlank=LinesCount to 19
							response.write "<br>"
							next%>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>University of Washington Academic Medical Center</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>Transplant Services Progress Note</b>
								<br>
								<br><font size=+2><center>*U0000*</center></font>
								<br><font size=-2><center>* U 0 0 0 0 *</center></font>
								<br></td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></td></tr>
								</table>
								</td>
								</tr>
								</table>
				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing

					objRSbis.Close
					Set objRSbis = Nothing
					Set objParmbis = Nothing
					Set objCmdbis = Nothing

' *******************************************************************************************************
' * Step4: Display the Discharge Note of a KP Recipient from botton In Patient Data screen
' *******************************************************************************************************
		ElseIf objRS4("Reason")="Transplant" and objRS4("Program")="Kidney/Pancreas" Then

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "reportKPDischarge"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "InPID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtIPID")

					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute

					Set objCmdbis = Server.CreateObject("ADODB.command")
					Set objParmbis = Server.CreateObject("ADODB.Parameter")
					Set objRSbis = Server.CreateObject("ADODB.recordset")

					Set objCmdbis.ActiveConnection = oConn
					objCmdbis.CommandText = "reportKPDischargebis"
					objCmdbis.CommandType = adCmdStoredProc

					objParmbis.Name = "InPID"
					objParmbis.Type = adInteger
					objParmbis.Direction = adParamInput
					objParmbis.Value = Request.Form("txtIPID")

					objCmdbis.Parameters.Append objParmbis

					Set objRSbis = objCmdbis.Execute%>
					<%LinesCount = 0%>
						<p><font face="Arial Black" color="#191995" >Transplant Surgery Discharge Note</font></font></p>
						<p><hr color="#191995">
							Date of Discharge: <%=objRS("DischargeDate")%>,
							Date of Admission: <%=objRS("AdmitDate")%>,
							Number of days for this Admission: <%=DateDiff("d", objRS("AdmitDate"), objRS("DischargeDate"))%> days

						<p><font face="Arial Black">Clinical Indications</font>
							<br>Recipient Indications: <%=objRS("FirstName")&" "& objRS("LastName")%>,
											Age: <%=objRS("RecipientAge")%> years,
											Sex: <%=objRS("Gender")%>

							<%If Len(objRSbis("KPrimDx"))>0 or Len(objRSbis("KPrimDxSpecify"))>0 Then
							LinesCount=LinesCount+4%>
							<br><br>Kidney Diagnosis:
								<br><%=objRSbis("KPrimDx")&" "& objRSbis("KPrimDxSpecify")%></td>

							<br>Type of Dialysis: <%=objRSbis("DialysisType")%>
							<%If Len(objRSbis("FirstDialysis"))>0 Then Response.Write", date first dialyzed: "& objRSbis("FirstDialysis")%>
							<%End If%>

							<%If Len(objRSbis("PPrimDx"))>0 or Len(objRSbis("PPrimDxSpecify"))>0 Then
							LinesCount=LinesCount+4%>
							<br>Pancreas Diagnosis:
								<br><%=objRSbis("PPrimDx")&" "& objRSbis("PPrimDxSpecify")%></td>

							<br>Diabetes: <%=objRSbis("Diabetes")%>
							<%If Len(objRSbis("AgeOnset"))>0 Then Response.Write", age of diabetes onset: "& objRSbis("AgeOnset")&" years"%>
							<%If Len(objRSbis("Insulin"))>0 Then Response.Write", Insulin requirements:: "& objRSbis("Insulin")&" average daily units"%>
							<%End If%>

							<%If Len(objRSbis("OtherDx"))>0  Then
							LinesCount=LinesCount+1%>
										<br>Diagnosis: <%=objRSbis("OtherDx")%>
							<%End If%>
							<br>Complications:
							<%If objRSbis("PsychoRisk")="Yes" Then Response.Write"Psychosocial, "%>
							<%If objRSbis("ExhVAccess")="Yes" Then Response.Write"Exhausted vascular access, "%>
							<%If objRSbis("ExhPAccess")="Yes" Then Response.Write"Exhausted peritoneal access, "%>
							<%If objRSbis("Nephropathy")="Yes" Then Response.Write"Nephropathy, "%>
							<%If objRSbis("Retinopathy")="Yes" Then Response.Write"Retinopathy, "%>
							<%If objRSbis("Blindness")="Yes" Then Response.Write"Blindness, "%>
							<%If objRSbis("Neuropathy")="Yes" Then Response.Write"Neuropathy, "%>
							<%If objRSbis("Amputation")="Yes" Then Response.Write"Amputation, "%>
							<%If objRSbis("Gastroparesis")="Yes" Then Response.Write"Gastroparesis, "%>
							<%=objRSbis("OtherFactors")%>

							<p><font face="Arial Black">Transplant(s) Performed</font>
							<%Do While Not objRSbis.EOF%>
							<%If Len(objRSbis("KidneyType"))>0 Then
							Response.Write"<br>on "&objRSbis("TxDate")&": "&objRSbis("KidneyType")&" kidney transplant"
							LinesCount=LinesCount+1
							End If%>
							<%If Len(objRSbis("PancreasType"))>0 Then
							Response.Write"<br>on "&objRSbis("TxDate")&": "&objRSbis("PancreasType")&" pancreas transplant"
							LinesCount=LinesCount+1
							End If%>
							<%objRSbis.MoveNext

							Loop%>
							<br>
							<p><font face="Arial Black">Other Operations/Procedures Performed (this admission)</font>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' order by ServiceDate" , oConn, 1, 3%>
							<%If objRS1.EOF then
							response.write"<br>None"
							LinesCount=LinesCount+1
							End If%>
							<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing
							LinesCount=LinesCount+1
							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing
							LinesCount=LinesCount+1
							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS5("CPT")%>
							<%objRS5.Close
							Set objRS5 = Nothing
							LinesCount=LinesCount+1
							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing
							LinesCount=LinesCount+1
							End If

							If Len(objRS1("Other"))>0 Then%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS1("Other")%>
							<%LinesCount=LinesCount+1
							End If

							objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>


						</p>
						<p><font face="Arial Black">Donor Information</font>
						<%Set objRSbis = objCmdbis.Execute%>
						<%Do While Not objRSbis.EOF%>

						<% If objRSbis("KidneyType")="Right Cadaveric" or objRSbis("KidneyType")="Left Cadaveric" or objRSbis("KidneyType")="Right&Left Cadaveric" Then%>
						<%LinesCount=LinesCount+1%>
						<br>Cadaveric Kidney Donor <%=objRSbis("KGender")&" and "&objRSbis("KAge")%> years old
						<%Elseif objRSbis("KidneyType")="Right Living Related" or objRSbis("KidneyType")="Left Living Related" then%>
						<%LinesCount=LinesCount+1%>
						<br>Living Related Kidney Donor <%=objRSbis("KGender")&" and "&objRSbis("KAge")%> years old
						<%Elseif objRSbis("KidneyType")="Right Living Unrelated" or objRSbis("KidneyType")="Left Living Unrelated" then%>
						<%LinesCount=LinesCount+1%>
						<br>Living Unrelated Kidney Donor <%=objRSbis("KGender")&" and "&objRSbis("KAge")%> years old
						<%End If%>

						<% If objRSbis("PancreasType")="Cadaveric" Then%>
						<%LinesCount=LinesCount+1%>
						<br>Cadaveric Pancreas Donor <%=objRSbis("PGender")&" and "&objRSbis("PAge")%> years old
						<%Elseif objRSbis("PancreasType")="Living Related" then%>
						<%LinesCount=LinesCount+1%>
						<br>Living Related Pancreas Donor <%=objRSbis("PGender")&" and "&objRSbis("PAge")%> years old
						<%Elseif objRSbis("PancreasType")="Living Unrelated" then%>
						<%LinesCount=LinesCount+1%>
						<br>Living Unrelated Pancreas Donor <%=objRSbis("PGender")&" and "&objRSbis("PAge")%> years old
						<%Elseif objRSbis("PancreasType")="Islet Cells" then%>
						<%LinesCount=LinesCount+1%>
						<br>Islet Cells
						<%End If%>

						<%objRSbis.MoveNext

						Loop%>
						</p>

						<p><font face="Arial Black">Allergies:</font>
						<%Set objRSbis = objCmdbis.Execute%>
						<font face="Arial Black"><%=objRSbis("Allergies")%></font>
						</p>

						<p><font face="Arial Black">Past medical History</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From PreviousTX Where PatientID="&Request.QueryString("ID")&" order by TxDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then
						Response.Write"<br>Past Transplant(s):"
						LinesCount=LinesCount+1
						End If
						%>

						<%Do While Not objRS1.EOF%>
						<br>on <%=objRS1("TxDate")&": "& objRS1("Organ")&" transplant "%>
						<%If Len(objRS1("GFailureDate"))>0 Then Response.Write" failed on: "& objRS1("GFailureDate")%>

						<%objRS1.MoveNext
						LinesCount=LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate<'"&objRS("AdmitDate")&"' order by ServiceDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then
						Response.Write"<br>Past Procedure(s):"
						LinesCount=LinesCount+1
						End If%>

						<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing
							LinesCount=LinesCount+1
							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing
							LinesCount=LinesCount+1
							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS5("CPT")%>
							<%objRS5.Close
							Set objRS5 = Nothing
							LinesCount=LinesCount+1
							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing
							LinesCount=LinesCount+1
							End If

							If Len(objRS1("Other"))>0 Then%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS1("Other")%>
							<%LinesCount=LinesCount+1
							End If

						objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<br>Past Medical Condition(s):
						<%If Len(objRSbis("Diabetes"))>0 and not objRSbis("Diabetes")="No" and not objRSbis("Diabetes")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRSbis("Diabetes")
						End If%>
						<%If Len(objRSbis("DialysisType"))>0 and not objRSbis("DialysisType")="No Dialysis" and not objRSbis("DialysisType")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRSbis("DialysisType")
						End If%>
						<%If Len(objRSbis("PepticUlcer"))>0 and not objRSbis("PepticUlcer")="No" and not objRSbis("PepticUlcer")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Peptic Ulcer Disease: "& objRSbis("PepticUlcer")
						End If%>
						<%If Len(objRSbis("AnginaCAD"))>0 and not objRSbis("AnginaCAD")="No" and not objRSbis("AnginaCAD")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRSbis("AnginaCAD")
						End If%>
						<%If objRSbis("SysHypertension")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Drug Treated Systemic Hypertension"
						End If%>
						<%If objRSbis("CVD")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Symptomatic Cerebrovascular Disease"
						End If%>
						<%If objRSbis("PVD")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Symptomatic Peripheral Vascular Disease"
						End If%>
						<%If objRSbis("COPD")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Drug Treated COPD"
						End If%>
						<%If objRSbis("Cachexia")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Cachexia"
						End If%>
						<%If objRSbis("PE6months")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Pulmonary Embolism"
						End IF%>
						<%If objRSbis("PRA10")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>PRA > 10% (with DTT or DTE testing)"
						End If%>
						<%If objRSbis("PrevAbdSurg")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Previous Abdominal Surgery: "& objRSbis("PrevAbdSurgDetail")
						End If%>
						<%If Len(objRSbis("AlcoholHx"))>0 Then
						LinesCount = LinesCount+1
						Response.Write"<br>Alcohol history: "& objRSbis("AlcoholHx")
						End If%>
						<%If objRSbis("Smoked")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Smoking history: "& objRSbis("SmokingHx")
						End If%>
						<%If Len(objRSbis("OtherMedHx"))>0 Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRSbis("OtherMedHx")
						End If%></p>
						<%For addBlank=LinesCount to 18
							response.write "<br>"
							next%>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>University of Washington Academic Medical Center</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>Transplant Services Progress Note</b>
								<br>
								<br><font size=+2><center>*U0000*</center></font>
								<br><font size=-2><center>* U 0 0 0 0 *</center></font>
								<br></td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></td></tr>
								</table>
								</td>
								</tr>
								</table>
						<%LinesCount =0%>
						<p><font face="Arial Black">Hospital Course</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (EventDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' or ReportDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"') order by EventDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
						End If%>
						<%Do While Not objRS1.EOF%>
						<br>on <%=objRS1("EventDate")&" for "&objRS1("Category")&": "& objRS1("Type")&" "& objRS1("OtherType")&" treated: "&objRS1("Treatment")&" "& objRS1("OtherTreatment")%>
						<%If Len(objRS1("ResolvedDate"))>0 Then Response.Write" resolved on: "& objRS1("ResolvedDate")%>
						<%If objRS1("LeadsToLoss")="True" Then Response.Write" and leaded to graft loss "%>

						<%objRS1.MoveNext
							LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						<br><%If objRS("DeathDate")>=objRS("AdmitDate") and objRS("DeathDate")<=objRS("DischargeDate") Then Response.Write"Patient died during hospitalization of "&objRS("CauseDeath")&": "&objRS("DeathSpec")%>

						</p>

						<p><font face="Arial Black">Laboratory at Discharge</font>

						<%
						Set FSO = CreateObject("Scripting.FileSystemObject")
						Set conn_mind = Server.CreateObject("ADODB.Connection")
						conn_mind.Open Session("conn_mind")


						Set objRS1 = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('K','NA','CL','CO2','GLU','BUN','CRE','AYT','URIC','CA','P','MG','CHOL','TRIG','WBC','HCT','MCV','PLT','PROPAT','PROINR','PTTPAT','BIL','AST','ALT','ALK','GGT','ALB','CLEAR','TP','RHAT','AIC','LPASE','CPEP','HDL','LDL','SIROL','CSPR','CSA','TACRO','FK506','MPA') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (dateadd(d,1,'"&objRS("DischargeDate")&"'))  order by LabDate desc")


						If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
						Else%>
							<%iDate = objRS1("LabDate")%>
							<br>on <%=objRS1("LabDate")%>:
							<%jDate = objRS1("LabDate")
							Do While (not objRS1.EOF) and (jDate = iDate) %>
							<%=objRS1("code")&":"&objRS1("LabValue")&"; "%>


							<%objRS1.MoveNext
							If not objRS1.EOF Then
							jDate = objRS1("LabDate")
							Else
							jDate = 0
							End If
							Loop
							%>

						<%LinesCount = LinesCount+1
						End If
					objRS1.Close
					Set objRS1 = Nothing
					conn_mind.Close
					Set conn_mind = Nothing
					Set FSO = Nothing%>
						</p>


						<p><font face="Arial Black">Immunosuppression</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("DischargeDate")&"') and StartDate<='"&objRS("DischargeDate")&"' order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
						End If%>
						<%Do While Not objRS1.EOF%>
						<%If not objRS1("Immuno")="CSA Level" and not objRS1("Immuno")="Sirol Level" and not objRS1("Immuno")="Tac Level" Then%>
						<br>start on <%=objRS1("StartDate")&": "&objRS1("Immuno")&" at: "&objRS1("Dose")%>
						<%End If%>
						<%objRS1.MoveNext
						LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From qImmunoLevel Where PatientID="&Request.QueryString("ID")&" and LevelDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' order by LevelDate" , oConn, 1, 3%>

						<%Do While not objRS1.EOF%>
							<%iDate = objRS1("LevelDate")%>
							<br>Blood level on <%=objRS1("LevelDate")%>:
							<%jDate = objRS1("LevelDate")
							Do While (not objRS1.EOF) and (jDate = iDate) %>
							<% If Len(objRS1("CSA"))>0 then response.write"CSA Level: "&objRS1("CSA")&", "%>
							<% If Len(objRS1("Sirol"))>0 then response.write" Sirolimus Level: "&objRS1("Sirol")&", "%>
							<% If Len(objRS1("Tacro"))>0 then response.write" Tacrolimus Level: "&objRS1("Tacro")%>


							<%objRS1.MoveNext
							If not objRS1.EOF Then
							jDate = objRS1("LevelDate")
							Else
							jDate = 0
							End If
							Loop
							%>

						<%LinesCount = LinesCount+1
						Loop
					objRS1.Close
					Set objRS1 = Nothing%>
						</p>
						<p><font face="Arial Black">Discharge Medications</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("DischargeDate")&"') and StartDate<='"&objRS("DischargeDate")&"' order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"<br>See pharmacy reconciliation list"
						LinesCount = LinesCount+1
						End If%>
						<%Do While Not objRS1.EOF%>
						<br>start on <%=objRS1("StartDate")&": "& objRS1("Category")&", "&objRS1("Medication")&" at dose: "&objRS1("Dose")&", "&objRS1("Comment")%>

						<%objRS1.MoveNext
						LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


						</p>
						<p><font face="Arial Black">Protocols</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("DischargeDate")&"') and StartDate<='"&objRS("DischargeDate")&"' order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
						End If%>
						<%Do While Not objRS1.EOF%>
						<br>start on <%=objRS1("StartDate")&" "& objRS1("Type")&" "&objRS1("OtherType")&": "&objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("OtherMed")%>

						<%objRS1.MoveNext
						LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						</p>
						<p><font face="Arial Black">Discharge Dispositions</font>
						<br><%=objRS("Disposition")%>
						</p>
						<font face="Arial Black">Attendings signature</font>
						<br><%If Len(objRS4("AdmitSurgeonUPIN"))>0 Then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings where (UPIN='"&Cstr(objRS4("AdmitSurgeonUPIN"))&"') ", Oconn, 1, 3
									%>
								<%If not objRS3.EOF then response.write "Dr. "&objRS3("Name")%>
								<%'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								End If%>

						<br>Today's Date/Time: <%=Date&" "&Time%>


						<p><font face="Arial Black">Referring Physicians</font>

						<%Set objCmd1 = Server.CreateObject("ADODB.command")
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

							If objRS1.EOF then
							 response.write"<br>None"
							LinesCount = LinesCount+1
							ENd IF%>

							<%Do While Not objRS1.EOF%>

							<%if objRS1("Referring")="True" and objRS1("Inactive")="False" then%>
							<br>Referring physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("PCP")="True" and objRS1("Inactive")="False" then%>
							<br>Primary care physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("Referring")="False" and objRS1("PCP")="False" and objRS1("Inactive")="False" then%>
							<br>Other physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If

							LinesCount = LinesCount+1
							objRS1.MoveNext


							Loop%>


							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>

							</p>

						<%For addBlank=LinesCount to 20
							response.write "<br>"
							next%>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>University of Washington Academic Medical Center</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>Transplant Services Progress Note</b>
								<br>
								<br><font size=+2><center>*U0000*</center></font>
								<br><font size=-2><center>* U 0 0 0 0 *</center></font>
								<br></td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></td></tr>
								</table>
								</td>
								</tr>
								</table>
				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing

					objRSbis.Close
					Set objRSbis = Nothing
					Set objParmbis = Nothing
					Set objCmdbis = Nothing

' *******************************************************************************************************
' * Step5: Display the Discharge Note of a Liver post-tx patient from botton In Patient Data screen
' *******************************************************************************************************
		ElseIf objRS4("Reason")="Post-transplant complication" and objRS4("Program")="Liver" Then

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "reportLPrePostTxDischarge"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "InPID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtIPID")

					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute%>
						<%LinesCount =0%>
						<p><font face="Arial Black" color="#191995" >Transplant Surgery Discharge Note</font></font></p>
						<p><hr color="#191995">
							Date of Discharge: <%=objRS("DischargeDate")%>,
							Date of Admission: <%=objRS("AdmitDate")%>,
							Number of days for this Admission: <%=DateDiff("d", objRS("AdmitDate"), objRS("DischargeDate"))%> days

						<p><font face="Arial Black">Clinical Indications</font>
							<br>Patient: <%=objRS("FirstName")&" "& objRS("LastName")%>,
											Age: <%=objRS("RecipientAge")%> years,
											Sex: <%=objRS("Gender")%>

							<br>Reason of post-transplant admission: <%=objRS("Indication")%>

						<p><font face="Arial Black">Previous Transplant(s) Performed</font>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From PreviousTX Where PatientID="&Request.QueryString("ID")&" order by TxDate" , oConn, 1, 3%>

							<% If Not objRS1.EOF Then
							Response.Write"<br>Past Transplant(s):"
							LinesCount = LinesCount + 1
							End If%>

							<%Do While Not objRS1.EOF%>
							<br>on <%=objRS1("TxDate")&": "& objRS1("Organ")&" transplant "%>
							<%If Len(objRS1("GFailureDate"))>0 Then Response.Write" failed on: "& objRS1("GFailureDate")%>

							<%objRS1.MoveNext
							LinesCount = LinesCount + 1
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Transplants Where PatientID="&Request.QueryString("ID")&" and TxDate<'"&objRS("AdmitDate")&"' order by TxDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then
						Response.Write"<br>Past UW Transplant(s):"
						LinesCount = LinesCount + 1
						End If%>

						<%Do While Not objRS1.EOF%>
							<%If Len(objRS1("LiverType"))>0 then
							Response.Write"<br>on "& objRS1("TxDate")&": "& objRS1("LiverType")&" Liver transplant "
							LinesCount = LinesCount + 1
							End If%>
							<%If Len(objRS1("KidneyType"))>0 then
							Response.Write"<br>on "& objRS1("TxDate")&": "& objRS1("KidneyType")&" Kidney transplant "
							LinesCount = LinesCount + 1
							End If%>
							<%If Len(objRS1("PancreasType"))>0 then
							Response.Write"<br>on "& objRS1("TxDate")&": "& objRS1("PancreasType")&" Pancreas transplant "
							LinesCount = LinesCount + 1
							End If%>
						<%objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<p><font face="Arial Black">Allergies:</font>
							<font face="Arial Black"><%=objRS("Allergies")%></font>
						</p>


						<p><font face="Arial Black">Past medical History</font>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate<'"&objRS("AdmitDate")&"' order by ServiceDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then
						Response.Write"<br>Past Procedure(s):"
						LinesCount = LinesCount + 1
						End If%>

						<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing
							LinesCount = LinesCount + 1
							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing
							LinesCount = LinesCount + 1
							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS5("CPT")%>
							<%objRS5.Close
							Set objRS5 = Nothing
							LinesCount = LinesCount + 1
							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing
							LinesCount = LinesCount + 1
							End If

							If Len(objRS1("Other"))>0 Then%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS1("Other")%>
							<%LinesCount = LinesCount + 1
							End If

						objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<br>Diagnosis:
							<br><%=objRS("PrimDx")&" "& objRS("PrimDxSpecify")%>
							<%If Len(objRS("SecDx"))>0  Then
							Response.Write"<br>"&objRS("SecDx")&" "& objRS("SecDxSpecify")
							LinesCount = LinesCount + 1
							End IF
							%>
							<%If Len(objRS("OtherDx"))>0  Then%>
									<br> <%=objRS("OtherDx")%>
										<%LinesCount = LinesCount + 1
									End If%>

						<%If Len(objRS("Diabetes"))>0 and not objRS("Diabetes")="No" and not objRS("Diabetes")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRS("Diabetes")
						End If%>
						<%If Len(objRS("DialysisType"))>0 and not objRS("DialysisType")="No Dialysis" and not objRS("DialysisType")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRS("DialysisType")
						End If%>
						<%If Len(objRS("PepticUlcer"))>0 and not objRS("PepticUlcer")="No" and not objRS("PepticUlcer")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Peptic Ulcer Disease: "& objRS("PepticUlcer")
						End If%>
						<%If Len(objRS("AnginaCAD"))>0 and not objRS("AnginaCAD")="No" and not objRS("AnginaCAD")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRS("AnginaCAD")
						End If%>
						<%If objRS("SysHypertension")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Drug Treated Systemic Hypertension"
						End If%>
						<%If objRS("CVD")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Symptomatic Cerebrovascular Disease"
						End If%>
						<%If objRS("PVD")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Symptomatic Peripheral Vascular Disease"
						End If%>
						<%If objRS("COPD")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Drug Treated COPD"
						End If%>
						<%If objRS("Cachexia")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Cachexia"
						End If%>
						<%If objRS("PE6months")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Pulmonary Embolism"
						End IF%>
						<%If objRS("PRA10")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>PRA > 10% (with DTT or DTE testing)"
						End If%>
						<%If objRS("PrevAbdSurg")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Previous Abdominal Surgery: "& objRS("PrevAbdSurgDetail")
						End If%>
						<%If Len(objRS("AlcoholHx"))>0 Then
						LinesCount = LinesCount+1
						Response.Write"<br>Alcohol history: "& objRS("AlcoholHx")
						End If%>
						<%If objRS("Smoked")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Smoking history: "& objRS("SmokingHx")
						End If%>
						<%If Len(objRS("OtherMedHx"))>0 Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRS("OtherMedHx")
						End If%>
						</p>
						<%For addBlank=LinesCount to 23
							response.write "<br>"
							next%>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>University of Washington Academic Medical Center</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>Transplant Services Progress Note</b>
								<br>
								<br><font size=+2><center>*U0000*</center></font>
								<br><font size=-2><center>* U 0 0 0 0 *</center></font>
								<br></td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></td></tr>
								</table>
								</td>
								</tr>
								</table>
								<br>
								<%LinesCount = 0%>

						<p><font face="Arial Black">Hospital Course</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (EventDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' or ReportDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"') order by EventDate" , oConn, 1, 3%>

						<%Do While Not objRS1.EOF%>
						<br>on <%=objRS1("EventDate")&" for"&objRS1("Category")&": "& objRS1("Type")&" "& objRS1("OtherType")&" treated: "&objRS1("Treatment")&" "& objRS1("OtherTreatment")%>
						<%If Len(objRS1("ResolvedDate"))>0 Then Response.Write" resolved on: "& objRS1("ResolvedDate")%>
						<%If objRS1("LeadsToLoss")="True" Then Response.Write" and leaded to graft loss "%>

						<%objRS1.MoveNext
							LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' order by ServiceDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then
						Response.Write"<br>Procedure(s)during this admission:"
						LinesCount = LinesCount+1
						End If%>

							<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing
							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS5("CPT")%>
							<%objRS5.Close
							Set objRS5 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Other"))>0 Then%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS1("Other")%>
							<%LinesCount = LinesCount+1
							End If

							objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
						</p>

						<p><font face="Arial Black">Laboratory at Discharge</font>

						<%
						Set FSO = CreateObject("Scripting.FileSystemObject")
						Set conn_mind = Server.CreateObject("ADODB.Connection")
						conn_mind.Open Session("conn_mind")


						Set objRS1 = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('K','NA','CL','CO2','GLU','BUN','CRE','AYT','URIC','CA','P','MG','CHOL','TRIG','WBC','HCT','MCV','PLT','PROPAT','PROINR','PTTPAT','BIL','AST','ALT','ALK','GGT','ALB','CLEAR','TP','RHAT','AIC','LPASE','CPEP','HDL','LDL','SIROL','CSPR','CSA','TACRO','FK506','MPA') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (dateadd(d,1,'"&objRS("DischargeDate")&"'))  order by LabDate desc")

						'Set objRS1 = Server.CreateObject("ADODB.Recordset")
						'objRS1.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<= '"&objRS("DischargeDate")&"' order by LabDate desc" , oConn, 1, 3%>

						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
						Else%>
							<%iDate = objRS1("LabDate")%>
							<br>on <%=objRS1("LabDate")%>:
							<%jDate = objRS1("LabDate")
							Do While (not objRS1.EOF) and (jDate = iDate) %>
							<%=objRS1("code")&":"&objRS1("LabValue")&"; "%>


							<%objRS1.MoveNext
							If not objRS1.EOF Then
							jDate = objRS1("LabDate")
							Else
							jDate = 0
							End If
							Loop
							%>

						<%LinesCount = LinesCount+1
						End If
					objRS1.Close
					Set objRS1 = Nothing
					conn_mind.Close
					Set conn_mind = Nothing
					Set FSO = Nothing%>
						</p>

						<p><font face="Arial Black">Immunosuppression</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("DischargeDate")&"') and StartDate<='"&objRS("DischargeDate")&"' order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
						End If%>
						<%Do While Not objRS1.EOF%>
						<%If not objRS1("Immuno")="CSA Level" and not objRS1("Immuno")="Sirol Level" and not objRS1("Immuno")="Tac Level" Then%>
						<br>start on <%=objRS1("StartDate")&": "&objRS1("Immuno")&" at: "&objRS1("Dose")%>
						<%End If%>
						<%objRS1.MoveNext
						LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From qImmunoLevel Where PatientID="&Request.QueryString("ID")&" and LevelDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' order by LevelDate" , oConn, 1, 3%>

						<%Do While not objRS1.EOF%>
							<%iDate = objRS1("LevelDate")%>
							<br>Blood level on <%=objRS1("LevelDate")%>:
							<%jDate = objRS1("LevelDate")
							Do While (not objRS1.EOF) and (jDate = iDate) %>
							<% If Len(objRS1("CSA"))>0 then response.write"CSA Level: "&objRS1("CSA")&", "%>
							<% If Len(objRS1("Sirol"))>0 then response.write" Sirolimus Level: "&objRS1("Sirol")&", "%>
							<% If Len(objRS1("Tacro"))>0 then response.write" Tacrolimus Level: "&objRS1("Tacro")%>


							<%objRS1.MoveNext
							If not objRS1.EOF Then
							jDate = objRS1("LevelDate")
							Else
							jDate = 0
							End If
							Loop
							%>

						<%LinesCount = LinesCount+1
						Loop
					objRS1.Close
					Set objRS1 = Nothing%>
						</p>
						<p><font face="Arial Black">Discharge Medications</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("DischargeDate")&"') and StartDate<='"&objRS("DischargeDate")&"' order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"<br>See pharmacy reconciliation list"
						LinesCount = LinesCount+1
						End IF%>
						<%Do While Not objRS1.EOF%>
						<br>start on <%=objRS1("StartDate")&": "& objRS1("Category")&", "&objRS1("Medication")&" at dose: "&objRS1("Dose")&", "&objRS1("Comment")%>

						<%objRS1.MoveNext
							LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						</p>
						<p><font face="Arial Black">Protocols</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("DischargeDate")&"') and StartDate<='"&objRS("DischargeDate")&"' order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
						End If%>
						<%Do While Not objRS1.EOF%>
						<br>start on <%=objRS1("StartDate")&" "& objRS1("Type")&" "&objRS1("OtherType")&": "&objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("OtherMed")%>

						<%objRS1.MoveNext
							LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						</p>

						<p><font face="Arial Black">Discharge Dispositions</font>
						<br><%=objRS("Disposition")%>
						</p>
						<font face="Arial Black">Attendings signature</font>
						<br><%If Len(objRS4("AdmitSurgeonUPIN"))>0 Then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings where (UPIN='"&Cstr(objRS4("AdmitSurgeonUPIN"))&"') ", Oconn, 1, 3
									%>
								<%If not objRS3.EOF then response.write "Dr. "&objRS3("Name")%>
								<%'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								End If%>

						<br>Today's Date/Time: <%=Date&" "&Time%>


						<p><font face="Arial Black">Referring Physicians</font>

						<%Set objCmd1 = Server.CreateObject("ADODB.command")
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

							If objRS1.EOF then
							 response.write"<br>None"
							LinesCount = LinesCount+1
							ENd IF%>

							<%Do While Not objRS1.EOF%>

							<%if objRS1("Referring")="True" and objRS1("Inactive")="False" then%>
							<br>Referring physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("PCP")="True" and objRS1("Inactive")="False" then%>
							<br>Primary care physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("Referring")="False" and objRS1("PCP")="False" and objRS1("Inactive")="False" then%>
							<br>Other physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If

							LinesCount = LinesCount+1
							objRS1.MoveNext


							Loop%>


							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>

							</p>

						<hr color="#191995">
						For emergency, please call the hospital paging number 206-598-6190

						<%For addBlank=LinesCount to 18
							response.write "<br>"
							next%>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>University of Washington Academic Medical Center</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>Transplant Services Progress Note</b>
								<br>
								<br><font size=+2><center>*U0000*</center></font>
								<br><font size=-2><center>* U 0 0 0 0 *</center></font>
								<br></td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></td></tr>
								</table>
								</td>
								</tr>
								</table>
				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing

' *******************************************************************************************************
' * Step6: Display the Discharge Note of a KP post-tx patient from botton In Patient Data screen
' *******************************************************************************************************
		ElseIf objRS4("Reason")="Post-transplant complication" and objRS4("Program")="Kidney/Pancreas" Then

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "reportKPPrePostTxDischarge"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "InPID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtIPID")

					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute%>
					<%LinesCount =0%>
						<p><font face="Arial Black" color="#191995" >Transplant Surgery Discharge Note</font></font></p>
						<p><hr color="#191995">
							Date of Discharge: <%=objRS("DischargeDate")%>,
							Date of Admission: <%=objRS("AdmitDate")%>,
							Number of days for this Admission: <%=DateDiff("d", objRS("AdmitDate"), objRS("DischargeDate"))%> days

						<p><font face="Arial Black">Clinical Indications</font>
							<br>Patient: <%=objRS("FirstName")&" "& objRS("LastName")%>,
											Age: <%=objRS("RecipientAge")%> years,
											Sex: <%=objRS("Gender")%>

							<br>Reason of post-transplant admission: <%=objRS("Indication")%>

						<p><font face="Arial Black">Previous Transplant(s) Performed</font>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From PreviousTX Where PatientID="&Request.QueryString("ID")&" order by TxDate" , oConn, 1, 3%>

							<% If Not objRS1.EOF Then
							Response.Write"<br>Past Transplant(s):"
							LinesCount = LinesCount +1
							ENd IF%>

							<%Do While Not objRS1.EOF%>
							<br>on <%=objRS1("TxDate")&": "& objRS1("Organ")&" transplant "%>
							<%If Len(objRS1("GFailureDate"))>0 Then Response.Write" failed on: "& objRS1("GFailureDate")%>

							<%objRS1.MoveNext
							LinesCount = LinesCount +1
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Transplants Where PatientID="&Request.QueryString("ID")&" and TxDate<'"&objRS("AdmitDate")&"' order by TxDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then
						Response.Write"<br>Past UW Transplant(s):"
						LinesCount = LinesCount +1
						End If%>

						<%Do While Not objRS1.EOF%>
							<%If Len(objRS1("LiverType"))>0 then
							Response.Write"<br>on "& objRS1("TxDate")&": "& objRS1("LiverType")&" Liver transplant "
							LinesCount = LinesCount + 1
							End If%>
							<%If Len(objRS1("KidneyType"))>0 then
							Response.Write"<br>on "& objRS1("TxDate")&": "& objRS1("KidneyType")&" Kidney transplant "
							LinesCount = LinesCount + 1
							End If%>
							<%If Len(objRS1("PancreasType"))>0 then
							Response.Write"<br>on "& objRS1("TxDate")&": "& objRS1("PancreasType")&" Pancreas transplant "
							LinesCount = LinesCount + 1
							End If%>
						<%objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<p><font face="Arial Black">Allergies:</font>
							<font face="Arial Black"><%=objRS("Allergies")%></font>
						</p>


						<p><font face="Arial Black">Past medical History</font>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate<'"&objRS("AdmitDate")&"' order by ServiceDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then
						Response.Write"<br>Past Procedure(s):"
						LinesCount = LinesCount + 1
						End If%>

						<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing
							LinesCount = LinesCount + 1
							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing
							LinesCount = LinesCount + 1
							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS5("CPT")%>
							<%objRS5.Close
							Set objRS5 = Nothing
							LinesCount = LinesCount + 1
							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing
							LinesCount = LinesCount + 1
							End If

							If Len(objRS1("Other"))>0 Then%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS1("Other")%>
							<%LinesCount = LinesCount + 1
							End If

						objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%If Len(objRS("KPrimDx"))>0 or Len(objRS("KPrimDxSpecify"))>0 Then
							LinesCount = LinesCount + 2%>
							<br>Kidney Diagnosis:
								<br><%=objRS("KPrimDx")&" "& objRS("KPrimDxSpecify")%></td>

						<%End If%>

						<%If Len(objRS("PPrimDx"))>0 or Len(objRS("PPrimDxSpecify"))>0 Then
						LinesCount = LinesCount + 2%>
							<br>Pancreas Diagnosis:
								<br><%=objRS("PPrimDx")&" "& objRS("PPrimDxSpecify")%></td>
						<%End If%>

						<%If Len(objRS("OtherDx"))>0  Then
						LinesCount = LinesCount + 1%>
										<br>Diagnosis: <%=objRS("OtherDx")%>
						<%End If%>


						<%If Len(objRS("Diabetes"))>0 and not objRS("Diabetes")="No" and not objRS("Diabetes")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRS("Diabetes")
						End If%>
						<%If Len(objRS("DialysisType"))>0 and not objRS("DialysisType")="No Dialysis" and not objRS("DialysisType")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRS("DialysisType")
						End If%>
						<%If Len(objRS("PepticUlcer"))>0 and not objRS("PepticUlcer")="No" and not objRS("PepticUlcer")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Peptic Ulcer Disease: "& objRS("PepticUlcer")
						End If%>
						<%If Len(objRS("AnginaCAD"))>0 and not objRS("AnginaCAD")="No" and not objRS("AnginaCAD")="Unknown" Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRS("AnginaCAD")
						End If%>
						<%If objRS("SysHypertension")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Drug Treated Systemic Hypertension"
						End If%>
						<%If objRS("CVD")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Symptomatic Cerebrovascular Disease"
						End If%>
						<%If objRS("PVD")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Symptomatic Peripheral Vascular Disease"
						End If%>
						<%If objRS("COPD")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Drug Treated COPD"
						End If%>
						<%If objRS("Cachexia")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Cachexia"
						End If%>
						<%If objRS("PE6months")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Pulmonary Embolism"
						End IF%>
						<%If objRS("PRA10")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>PRA > 10% (with DTT or DTE testing)"
						End If%>
						<%If objRS("PrevAbdSurg")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Previous Abdominal Surgery: "& objRS("PrevAbdSurgDetail")
						End If%>
						<%If Len(objRS("AlcoholHx"))>0 Then
						LinesCount = LinesCount+1
						Response.Write"<br>Alcohol history: "& objRS("AlcoholHx")
						End If%>
						<%If objRS("Smoked")="Yes" Then
						LinesCount = LinesCount+1
						Response.Write"<br>Smoking history: "& objRS("SmokingHx")
						End If%>
						<%If Len(objRS("OtherMedHx"))>0 Then
						LinesCount = LinesCount+1
						Response.Write"<br>"& objRS("OtherMedHx")
						End If%>
						</p>
						<%For addBlank=LinesCount to 25
							response.write "<br>"
							next%>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>University of Washington Academic Medical Center</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>Transplant Services Progress Note</b>
								<br>
								<br><font size=+2><center>*U0000*</center></font>
								<br><font size=-2><center>* U 0 0 0 0 *</center></font>
								<br></td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></td></tr>
								</table>
								</td>
								</tr>
								</table>
								<br>
								<%LinesCount =0%>
						<p><font face="Arial Black">Hospital Course</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (EventDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' or ReportDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"') order by EventDate" , oConn, 1, 3%>

						<%Do While Not objRS1.EOF%>
						<br>on <%=objRS1("EventDate")&" for "&objRS1("Category")&": "& objRS1("Type")&" "& objRS1("OtherType")&" treated: "&objRS1("Treatment")&" "& objRS1("OtherTreatment")%>
						<%If Len(objRS1("ResolvedDate"))>0 Then Response.Write" resolved on: "& objRS1("ResolvedDate")%>
						<%If objRS1("LeadsToLoss")="True" Then Response.Write" and leaded to graft loss "%>

						<%objRS1.MoveNext
							LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' order by ServiceDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then
						Response.Write"<br>Procedure(s)during this admission:"
						LinesCount = LinesCount+1
						ENd If%>

							<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS5("CPT")%>
							<%objRS5.Close
							Set objRS5 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Other"))>0 Then%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS1("Other")%>
							<%LinesCount = LinesCount+1
							End If

							objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
						</p>

						<p><font face="Arial Black">Laboratory at Discharge</font>

						<%
						Set FSO = CreateObject("Scripting.FileSystemObject")
						Set conn_mind = Server.CreateObject("ADODB.Connection")
						conn_mind.Open Session("conn_mind")


						Set objRS1 = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('K','NA','CL','CO2','GLU','BUN','CRE','AYT','URIC','CA','P','MG','CHOL','TRIG','WBC','HCT','MCV','PLT','PROPAT','PROINR','PTTPAT','BIL','AST','ALT','ALK','GGT','ALB','CLEAR','TP','RHAT','AIC','LPASE','CPEP','HDL','LDL','SIROL','CSPR','CSA','TACRO','FK506','MPA') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (dateadd(d,1,'"&objRS("DischargeDate")&"'))  order by LabDate desc")

						'Set objRS1 = Server.CreateObject("ADODB.Recordset")
						'objRS1.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<= '"&objRS("DischargeDate")&"' order by LabDate desc" , oConn, 1, 3%>

						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
						Else%>
							<%iDate = objRS1("LabDate")%>
							<br>on <%=objRS1("LabDate")%>:
							<%jDate = objRS1("LabDate")
							Do While (not objRS1.EOF) and (jDate = iDate) %>
							<%=objRS1("code")&":"&objRS1("LabValue")&"; "%>


							<%objRS1.MoveNext
							If not objRS1.EOF Then
							jDate = objRS1("LabDate")
							Else
							jDate = 0
							End If
							Loop
							%>

						<%LinesCount = LinesCount+1
						End If
					objRS1.Close
					Set objRS1 = Nothing
					conn_mind.Close
					Set conn_mind = Nothing
					Set FSO = Nothing%>
						</p>

						<p><font face="Arial Black">Immunosuppression</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("DischargeDate")&"') and StartDate<='"&objRS("DischargeDate")&"' order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
						End IF%>
						<%Do While Not objRS1.EOF%>
						<%If not objRS1("Immuno")="CSA Level" and not objRS1("Immuno")="Sirol Level" and not objRS1("Immuno")="Tac Level" Then%>
						<br>start on <%=objRS1("StartDate")&": "&objRS1("Immuno")&" at: "&objRS1("Dose")%>
						<%End If%>
						<%objRS1.MoveNext
						LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From qImmunoLevel Where PatientID="&Request.QueryString("ID")&" and LevelDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' order by LevelDate" , oConn, 1, 3%>

						<%Do While not objRS1.EOF%>
							<%iDate = objRS1("LevelDate")%>
							<br>Blood level on <%=objRS1("LevelDate")%>:
							<%jDate = objRS1("LevelDate")
							Do While (not objRS1.EOF) and (jDate = iDate) %>
							<% If Len(objRS1("CSA"))>0 then response.write"CSA Level: "&objRS1("CSA")&", "%>
							<% If Len(objRS1("Sirol"))>0 then response.write" Sirolimus Level: "&objRS1("Sirol")&", "%>
							<% If Len(objRS1("Tacro"))>0 then response.write" Tacrolimus Level: "&objRS1("Tacro")%>


							<%objRS1.MoveNext
							If not objRS1.EOF Then
							jDate = objRS1("LevelDate")
							Else
							jDate = 0
							End If
							Loop
							%>

						<%LinesCount = LinesCount+1
						Loop
					objRS1.Close
					Set objRS1 = Nothing%>
						</p>
						<p><font face="Arial Black">Discharge Medications</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("DischargeDate")&"') and StartDate<='"&objRS("DischargeDate")&"' order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"<br>See pharmacy reconciliation list"
						LinesCount = LinesCount+1
						End If%>
						<%Do While Not objRS1.EOF%>
						<br>start on <%=objRS1("StartDate")&": "& objRS1("Category")&", "&objRS1("Medication")&" at dose: "&objRS1("Dose")&", "&objRS1("Comment")%>

						<%objRS1.MoveNext
							LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						</p>
						<p><font face="Arial Black">Protocols</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("DischargeDate")&"') and StartDate<='"&objRS("DischargeDate")&"' order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
						End If%>
						<%Do While Not objRS1.EOF%>
						<br>start on <%=objRS1("StartDate")&" "& objRS1("Type")&" "&objRS1("OtherType")&": "&objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("OtherMed")%>

						<%objRS1.MoveNext
							LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						</p>

						<p><font face="Arial Black">Discharge Dispositions</font>
						<br><%=objRS("Disposition")%>
						</p>
						<font face="Arial Black">Attendings signature</font>
						<br><%If Len(objRS4("AdmitSurgeonUPIN"))>0 Then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings where (UPIN='"&Cstr(objRS4("AdmitSurgeonUPIN"))&"') ", Oconn, 1, 3
									%>
								<%If not objRS3.EOF then response.write "Dr. "&objRS3("Name")%>
								<%'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								End If%>

						<br>Today's Date/Time: <%=Date&" "&Time%>


						<p><font face="Arial Black">Referring Physicians</font>

						<%Set objCmd1 = Server.CreateObject("ADODB.command")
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

							If objRS1.EOF then
							 response.write"<br>None"
							LinesCount = LinesCount+1
							ENd IF%>

							<%Do While Not objRS1.EOF%>

							<%if objRS1("Referring")="True" and objRS1("Inactive")="False" then%>
							<br>Referring physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("PCP")="True" and objRS1("Inactive")="False" then%>
							<br>Primary care physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("Referring")="False" and objRS1("PCP")="False" and objRS1("Inactive")="False" then%>
							<br>Other physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If

							LinesCount = LinesCount+1
							objRS1.MoveNext


							Loop%>


							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>

							</p>

						<hr color="#191995">
						For emergency, please call the hospital paging number 206-598-6190

						<%For addBlank=LinesCount to 19
							response.write "<br>"
							next%>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>University of Washington Academic Medical Center</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>Transplant Services Progress Note</b>
								<br>
								<br><font size=+2><center>*U0000*</center></font>
								<br><font size=-2><center>* U 0 0 0 0 *</center></font>
								<br></td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></td></tr>
								</table>
								</td>
								</tr>
								</table>
				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing

' *******************************************************************************************************
' * Step7: Display the Discharge Note of a Liver Donor from botton In Patient Data screen
' *******************************************************************************************************
		ElseIf objRS4("Reason")="Donor" and objRS4("Program")="Liver" Then

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "reportLDonorDischarge"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "InPID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtIPID")

					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute%>
					<%LinesCount = 0%>
						<p><font face="Arial Black" color="#191995" >Transplant Surgery Discharge Note</font></font></p>
						<p><hr color="#191995">
							Date of Discharge: <%=objRS("DischargeDate")%>,
							Date of Admission: <%=objRS("AdmitDate")%>,
							Number of days for this Admission: <%=DateDiff("d", objRS("AdmitDate"), objRS("DischargeDate"))%> days

						<p><font face="Arial Black">Clinical Indications</font>
							<br>Patient: <%=objRS("FirstName")&" "& objRS("LastName")%>,
											Age: <%=objRS("DonorAge")%> years,
											Sex: <%=objRS("Gender")%>
							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select* from qDonorRecipient where DonorPatientID="&Request.QueryString("ID")&" and Organ='Liver' ", oConn, 1, 3%>
							<br>Living donor to: <%=objRS1("FirstName")&" "& objRS1("LastName")%>,
								Relationship: <%=objRS1("ReUnrelated")&", "& objRS1("Specify")%>
							<%objRS1.Close
							set objRS1 = Nothing%>

							<p><font face="Arial Black">Operations/Procedures Performed (this admission)</font>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' order by ServiceDate" , oConn, 1, 3%>
							<%If objRS1.EOF then
							response.write"<br>None"
							LinesCount = LinesCount +1
							End If%>
							<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing
							LinesCount = LinesCount +1
							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing
							LinesCount = LinesCount +1
							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS5("CPT")%>
							<%objRS5.Close
							Set objRS5 = Nothing
							LinesCount = LinesCount +1
							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing
							LinesCount = LinesCount +1
							End If

							If Len(objRS1("Other"))>0 Then%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS1("Other")%>
							<%LinesCount = LinesCount +1
							End If

							objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>


						</p>

						<p><font face="Arial Black">Allergies:</font>
							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select* from DonorClinical where DonorPatientID="&Request.QueryString("ID")&" order by LastChange desc", oConn, 1, 3%>

						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount +1
						End If%>
						<font face="Arial Black"><%=objRS1("Allergies")%></font>
						</p>
						<%objRS1.Close
						Set objRS1 = Nothing%>

						<p><font face="Arial Black">Past medical History</font>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate<'"&objRS("AdmitDate")&"' order by ServiceDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount +1
						End If%>
						<% If Not objRS1.EOF Then
						Response.Write"<br>Past Procedure(s):"
						LinesCount = LinesCount +1

							ENd If%>
						<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing
							LinesCount = LinesCount +1
							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing
							LinesCount = LinesCount +1
							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS5("CPT")%>
							<%objRS5.Close
							Set objRS5 = Nothing
							LinesCount = LinesCount +1
							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing
							LinesCount = LinesCount +1
							End If

							If Len(objRS1("Other"))>0 Then%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS1("Other")%>
							<%LinesCount = LinesCount +1
							End If

						objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						</p>

						<p><font face="Arial Black">Hospital Course</font>
						<%If objRS("BileLeak")="Yes" Then
						Response.Write"<br>Bile leak"
						LinesCount = LinesCount +1
							End IF%>
						<%If objRS("HepResection")="Yes" Then
						Response.Write"<br> Requiring more hepatic resection "
						LinesCount = LinesCount +1
							End IF%>
						<%If objRS("AbdAbscess")="Yes" Then
						Response.Write"<br>Abdominal abscess"
						LinesCount = LinesCount +1
							End IF%>
						<%If objRS("LFailure")="Yes" Then
						Response.Write"<br>Liver failure"
						LinesCount = LinesCount +1
							End IF%>
						<%If Len(objRS("Transfusion"))>0 and not objRS("Transfusion")="None" and not objRS("Transfusion")="Unknown" Then
						Response.Write"<br>Bleeding requiring transfusions of "& objRS("Transfusion")
						LinesCount = LinesCount +1
							End IF%>
						<%If objRS("Infection")="Yes" Then
						Response.Write"<br>Infection during hospitalization"
						LinesCount = LinesCount +1
							End IF%>
						<%If objRS("PulmEmbolism")="Yes" Then
						Response.Write"<br>Pulmonary embolism during hospitalization"
						LinesCount = LinesCount +1
							End IF%>
						<%If objRS("ReturnOR")="Yes" Then
						Response.Write"<br>Return to OR after recovery of donor organ"
						LinesCount = LinesCount +1
							End IF%>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (EventDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' or ReportDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"') order by EventDate" , oConn, 1, 3%>

						<%Do While Not objRS1.EOF%>
						<br>on <%=objRS1("EventDate")&" for "&objRS1("Category")&": "& objRS1("Type")&" "& objRS1("OtherType")&" treated: "&objRS1("Treatment")&" "& objRS1("OtherTreatment")%>
						<%If Len(objRS1("ResolvedDate"))>0 Then Response.Write" resolved on: "& objRS1("ResolvedDate")%>
						<%If objRS1("LeadsToLoss")="True" Then Response.Write" and leaded to graft loss "%>

						<%objRS1.MoveNext
						LinesCount = LinesCount +1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<br><%If objRS("DeathDate")>=objRS("AdmitDate") and objRS("DeathDate")<=objRS("DischargeDate") Then Response.Write"Patient died during hospitalization of "&objRS("CauseDeath")&": "&objRS("DeathSpec")%>
						</p>

						<p><font face="Arial Black">Laboratory at Discharge</font>

						<%
						Set FSO = CreateObject("Scripting.FileSystemObject")
						Set conn_mind = Server.CreateObject("ADODB.Connection")
						conn_mind.Open Session("conn_mind")


						Set objRS1 = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('K','NA','CL','CO2','GLU','BUN','CRE','AYT','URIC','CA','P','MG','CHOL','TRIG','WBC','HCT','MCV','PLT','PROPAT','PROINR','PTTPAT','BIL','AST','ALT','ALK','GGT','ALB','CLEAR','TP','RHAT','AIC','LPASE','CPEP','HDL','LDL','SIROL','CSPR','CSA','TACRO','FK506','MPA') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (dateadd(d,1,'"&objRS("DischargeDate")&"')) order by LabDate desc")


						If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
						Else%>
							<%iDate = objRS1("LabDate")%>
							<br>on <%=objRS1("LabDate")%>:
							<%jDate = objRS1("LabDate")
							Do While (not objRS1.EOF) and (jDate = iDate) %>
							<%=objRS1("code")&":"&objRS1("LabValue")&"; "%>


							<%objRS1.MoveNext
							If not objRS1.EOF Then
							jDate = objRS1("LabDate")
							Else
							jDate = 0
							End If
							Loop
							%>

						<%LinesCount = LinesCount+1
						End If
					objRS1.Close
					Set objRS1 = Nothing
					conn_mind.Close
					Set conn_mind = Nothing
					Set FSO = Nothing%>
						</p>

						<p><font face="Arial Black">Discharge Medications</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("DischargeDate")&"') and StartDate<='"&objRS("DischargeDate")&"' order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"<br>See pharmacy reconciliation list"
						LinesCount = LinesCount +1
						End If%>
						<%Do While Not objRS1.EOF%>
						<br>start on <%=objRS1("StartDate")&": "& objRS1("Category")&", "&objRS1("Medication")&" at dose: "&objRS1("Dose")&", "&objRS1("Comment")%>

						<%objRS1.MoveNext
							LinesCount = LinesCount +1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


						</p>

						<p><font face="Arial Black">Discharge Dispositions</font>
						<br><%=objRS("Disposition")%>
						</p>
						<font face="Arial Black">Attendings signature</font>
						<br><%If Len(objRS4("AdmitSurgeonUPIN"))>0 Then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings where (UPIN='"&Cstr(objRS4("AdmitSurgeonUPIN"))&"') ", Oconn, 1, 3
									%>
								<%If not objRS3.EOF then response.write "Dr. "&objRS3("Name")%>
								<%'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								End If%>

						<br>Today's Date/Time: <%=Date&" "&Time%>


						<p><font face="Arial Black">Referring Physicians</font>

						<%Set objCmd1 = Server.CreateObject("ADODB.command")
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

							If objRS1.EOF then
							 response.write"<br>None"
							LinesCount = LinesCount+1
							ENd IF%>

							<%Do While Not objRS1.EOF%>

							<%if objRS1("Referring")="True" and objRS1("Inactive")="False" then%>
							<br>Referring physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("PCP")="True" and objRS1("Inactive")="False" then%>
							<br>Primary care physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("Referring")="False" and objRS1("PCP")="False" and objRS1("Inactive")="False" then%>
							<br>Other physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If

							LinesCount = LinesCount+1
							objRS1.MoveNext


							Loop%>


							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>

							</p>

						<%For addBlank=LinesCount to 9
							response.write "<br>"
							next%>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>University of Washington Academic Medical Center</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>Transplant Services Progress Note</b>
								<br>
								<br><font size=+2><center>*U0000*</center></font>
								<br><font size=-2><center>* U 0 0 0 0 *</center></font>
								<br></td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></td></tr>
								</table>
								</td>
								</tr>
								</table>
				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing

' *******************************************************************************************************
' * Step8: Display the Discharge Note of a KP Donor from botton In Patient Data screen
' *******************************************************************************************************
		ElseIf objRS4("Reason")="Donor" and objRS4("Program")="Kidney/Pancreas" Then

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "reportKPDonorDischarge"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "InPID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtIPID")

					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute%>
						<%LinesCount = 0%>
						<p><font face="Arial Black" color="#191995" >Transplant Surgery Discharge Note</font></font></p>
						<p><hr color="#191995">
							Date of Discharge: <%=objRS("DischargeDate")%>,
							Date of Admission: <%=objRS("AdmitDate")%>,
							Number of days for this Admission: <%=DateDiff("d", objRS("AdmitDate"), objRS("DischargeDate"))%> days

						<p><font face="Arial Black">Clinical Indications</font>
							<br>Patient: <%=objRS("FirstName")&" "& objRS("LastName")%>,
											Age: <%=objRS("DonorAge")%> years,
											Sex: <%=objRS("Gender")%>
							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select* from qDonorRecipient where DonorPatientID="&Request.QueryString("ID")&" and Organ='Kidney' ", oConn, 1, 3%>
							<br>Living donor to: <%=objRS1("FirstName")&" "& objRS1("LastName")%>,
								Relationship: <%=objRS1("ReUnrelated")&", "& objRS1("Specify")%>
							<%objRS1.Close
							set objRS1 = Nothing%>

							<p><font face="Arial Black">Operations/Procedures Performed (this admission)</font>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' order by ServiceDate" , oConn, 1, 3%>
							<%If objRS1.EOF then
							response.write"<br>None"
							LinesCount = LinesCount+1
							End If%>

							<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS5("CPT")%>
							<%objRS5.Close
							Set objRS5 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Other"))>0 Then%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS1("Other")%>
							<%LinesCount = LinesCount+1
							End If

							objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>


						</p>

						<p><font face="Arial Black">Allergies:</font>
							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select* from DonorClinical where DonorPatientID="&Request.QueryString("ID")&" order by LastChange desc", oConn, 1, 3%>

						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
						End If%>
						<font face="Arial Black"><%=objRS1("Allergies")%></font>
						</p>
						<%objRS1.Close
						Set objRS1 = Nothing%>

						<p><font face="Arial Black">Past medical History</font>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate<'"&objRS("AdmitDate")&"' order by ServiceDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
							End If
							%>
						<% If Not objRS1.EOF Then
						Response.Write"<br>Past Procedure(s):"
						LinesCount = LinesCount+1
							End If%>
						<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")%>
							<%objRS4bis.Close
							LinesCount = LinesCount+1
							Set objRS4bis = Nothing
							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS5("CPT")%>
							<%objRS5.Close
							Set objRS5 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing
							LinesCount = LinesCount+1
							End If

							If Len(objRS1("Other"))>0 Then%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS1("Other")%>
							<%LinesCount = LinesCount+1
							End If

						objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						</p>

						<p><font face="Arial Black">Hospital Course</font>
						<%If Len(objRS("Transfusion"))>0 and not objRS("Transfusion")="None" and not objRS("Transfusion")="Unknown" Then
						Response.Write"<br>Bleeding requiring transfusions"& objRS("Transfusion")
						LinesCount = LinesCount+1
							End If
							%>
						<%If objRS("Infection")="Yes" Then
						Response.Write"<br>Infection during hospitalization"
						LinesCount = LinesCount+1
							End If%>
						<%If objRS("PulmEmbolism")="Yes" Then
						Response.Write"<br>Pulmonary embolism during hospitalization"
						LinesCount = LinesCount+1
							End If%>
						<%If objRS("ReturnOR")="Yes" Then
						Response.Write"<br>Return to OR after recovery of donor organ"
						LinesCount = LinesCount+1
							End If%>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (EventDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' or ReportDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"') order by EventDate" , oConn, 1, 3%>

						<%Do While Not objRS1.EOF%>
						<br>on <%=objRS1("EventDate")&" for "&objRS1("Category")&": "& objRS1("Type")&" "& objRS1("OtherType")&" treated: "&objRS1("Treatment")&" "& objRS1("OtherTreatment")%>
						<%If Len(objRS1("ResolvedDate"))>0 Then Response.Write" resolved on: "& objRS1("ResolvedDate")%>
						<%If objRS1("LeadsToLoss")="True" Then Response.Write" and leaded to graft loss "%>

						<%objRS1.MoveNext
							LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<br><%If objRS("DeathDate")>=objRS("AdmitDate") and objRS("DeathDate")<=objRS("DischargeDate") Then Response.Write"Patient died during hospitalization of "&objRS("CauseDeath")&": "&objRS("DeathSpec")%>
						</p>

						<p><font face="Arial Black">Laboratory at Discharge</font>

						<%
						Set FSO = CreateObject("Scripting.FileSystemObject")
						Set conn_mind = Server.CreateObject("ADODB.Connection")
						conn_mind.Open Session("conn_mind")


						Set objRS1 = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('K','NA','CL','CO2','GLU','BUN','CRE','AYT','URIC','CA','P','MG','CHOL','TRIG','WBC','HCT','MCV','PLT','PROPAT','PROINR','PTTPAT','BIL','AST','ALT','ALK','GGT','ALB','CLEAR','TP','RHAT','AIC','LPASE','CPEP','HDL','LDL','SIROL','CSPR','CSA','TACRO','FK506','MPA') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (dateadd(d,1,'"&objRS("DischargeDate")&"')) order by LabDate desc")

						'Set objRS1 = Server.CreateObject("ADODB.Recordset")
						'objRS1.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<= '"&objRS("DischargeDate")&"' order by LabDate desc" , oConn, 1, 3%>

						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
						Else%>
							<%iDate = objRS1("LabDate")%>
							<br>on <%=objRS1("LabDate")%>:
							<%jDate = objRS1("LabDate")
							Do While (not objRS1.EOF) and (jDate = iDate) %>
							<%=objRS1("code")&":"&objRS1("LabValue")&"; "%>


							<%objRS1.MoveNext
							If not objRS1.EOF Then
							jDate = objRS1("LabDate")
							Else
							jDate = 0
							End If
							Loop
							%>

						<%LinesCount = LinesCount+1
						End If
					objRS1.Close
					Set objRS1 = Nothing
					conn_mind.Close
					Set conn_mind = Nothing
					Set FSO = Nothing%>
						</p>


						<p><font face="Arial Black">Discharge Medications</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("DischargeDate")&"') and StartDate<='"&objRS("DischargeDate")&"' order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"<br>See pharmacy reconciliation list"
						LinesCount = LinesCount+1
							ENd If%>
						<%Do While Not objRS1.EOF%>
						<br>start on <%=objRS1("StartDate")&": "& objRS1("Category")&", "&objRS1("Medication")&" at dose: "&objRS1("Dose")&", "&objRS1("Comment")%>

						<%objRS1.MoveNext
							LinesCount = LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


						</p>

						<p><font face="Arial Black">Discharge Dispositions</font>
						<br><%=objRS("Disposition")%>
						</p>
						<font face="Arial Black">Attendings signature</font>
						<br><%If Len(objRS4("AdmitSurgeonUPIN"))>0 Then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings where (UPIN='"&Cstr(objRS4("AdmitSurgeonUPIN"))&"') ", Oconn, 1, 3
									%>
								<%If not objRS3.EOF then response.write "Dr. "&objRS3("Name")%>
								<%'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								End If%>

						<br>Today's Date/Time: <%=Date&" "&Time%>


						<p><font face="Arial Black">Referring Physicians</font>

						<%Set objCmd1 = Server.CreateObject("ADODB.command")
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

							If objRS1.EOF then
							 response.write"<br>None"
							LinesCount = LinesCount+1
							ENd IF%>

							<%Do While Not objRS1.EOF%>

							<%if objRS1("Referring")="True" and objRS1("Inactive")="False" then%>
							<br>Referring physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("PCP")="True" and objRS1("Inactive")="False" then%>
							<br>Primary care physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("Referring")="False" and objRS1("PCP")="False" and objRS1("Inactive")="False" then%>
							<br>Other physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If

							LinesCount = LinesCount+1
							objRS1.MoveNext


							Loop%>


							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>

							</p>

						<%For addBlank=LinesCount to 9
							response.write "<br>"
							next%>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>University of Washington Academic Medical Center</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>Transplant Services Progress Note</b>
								<br>
								<br><font size=+2><center>*U0000*</center></font>
								<br><font size=-2><center>* U 0 0 0 0 *</center></font>
								<br></td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></td></tr>
								</table>
								</td>
								</tr>
								</table>
				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing

' *******************************************************************************************************
' * Step9: Display the Discharge Note of a other patient from botton In Patient Data screen
' *******************************************************************************************************
			Else
					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "reportOtherDischarge"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "InPID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtIPID")

					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute%>
						<%LinesCount = 0%>
						<p><font face="Arial Black" color="#191995" >Transplant Surgery Discharge Note</font></font></p>
						<p><hr color="#191995">
							Date of Discharge: <%=objRS("DischargeDate")%>,
							Date of Admission: <%=objRS("AdmitDate")%>,
							Number of days for this Admission: <%=DateDiff("d", objRS("AdmitDate"), objRS("DischargeDate"))%> days

						<p><font face="Arial Black">Discharge Attending:</font>
							Dr.<%=objRS("Name")%>, phone number 206-598-6190
						</p>

						<p><font face="Arial Black">Clinical Indications</font>
							<br><%=objRS("Indication")%>
						</p>

						<p><font face="Arial Black">Allergies:</font>
							<font face="Arial Black"><%=objRS("Allergies")%></font>
						</p>


						<p><font face="Arial Black">Hospital Course</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' order by ServiceDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then
						Response.Write"<br>Procedure(s)during this admission:"
						LinesCount=LinesCount+1
						End If%>
							<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing
							LinesCount=LinesCount+1
							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing
							LinesCount=LinesCount+1
							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS5("CPT")%>
							<%objRS5.Close
							Set objRS5 = Nothing
							LinesCount=LinesCount+1
							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing
							LinesCount=LinesCount+1
							End If

							If Len(objRS1("Other"))>0 Then%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS1("Other")%>
							<%LinesCount=LinesCount+1
							End If

							objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (EventDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"' or ReportDate Between '"&objRS("AdmitDate")&"' AND '"&objRS("DischargeDate")&"') order by EventDate" , oConn, 1, 3%>

							<%Do While Not objRS1.EOF%>
							<br>on <%=objRS1("EventDate")&" for "&objRS1("Category")&": "& objRS1("Type")&" "& objRS1("OtherType")&" treated: "&objRS1("Treatment")&" "& objRS1("OtherTreatment")%>
							<%If Len(objRS1("ResolvedDate"))>0 Then Response.Write" resolved on: "& objRS1("ResolvedDate")%>
							<%If objRS1("LeadsToLoss")="True" Then Response.Write" and leaded to graft loss "%>

							<%objRS1.MoveNext
							LinesCount=LinesCount+1

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
						</p>

						<p><font face="Arial Black">Laboratory at Discharge</font>

						<%
						Set FSO = CreateObject("Scripting.FileSystemObject")
						Set conn_mind = Server.CreateObject("ADODB.Connection")
						conn_mind.Open Session("conn_mind")


						Set objRS1 = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('K','NA','CL','CO2','GLU','BUN','CRE','AYT','URIC','CA','P','MG','CHOL','TRIG','WBC','HCT','MCV','PLT','PROPAT','PROINR','PTTPAT','BIL','AST','ALT','ALK','GGT','ALB','CLEAR','TP','RHAT','AIC','LPASE','CPEP','HDL','LDL','SIROL','CSPR','CSA','TACRO','FK506','MPA') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (dateadd(d,1,'"&objRS("DischargeDate")&"')) order by LabDate desc")

						'Set objRS1 = Server.CreateObject("ADODB.Recordset")
						'objRS1.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<= '"&objRS("DischargeDate")&"' order by LabDate desc" , oConn, 1, 3%>

						<%If objRS1.EOF then
						response.write"<br>None"
						LinesCount = LinesCount+1
						Else%>
							<%iDate = objRS1("LabDate")%>
							<br>on <%=objRS1("LabDate")%>:
							<%jDate = objRS1("LabDate")
							Do While (not objRS1.EOF) and (jDate = iDate) %>
							<%=objRS1("code")&":"&objRS1("LabValue")&"; "%>


							<%objRS1.MoveNext
							If not objRS1.EOF Then
							jDate = objRS1("LabDate")
							Else
							jDate = 0
							End If
							Loop
							%>

						<%LinesCount = LinesCount+1
						End If
					objRS1.Close
					Set objRS1 = Nothing
					conn_mind.Close
					Set conn_mind = Nothing
					Set FSO = Nothing%>
						</p>


						<p><font face="Arial Black">Discharge Medications</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("DischargeDate")&"') and StartDate<='"&objRS("DischargeDate")&"' order by StartDate" , oConn, 1, 3%>
						<%If objRS1.EOF then
						response.write"<br>See pharmacy reconciliation list"
						LinesCount=LinesCount+1
							End If%>
						<%Do While Not objRS1.EOF%>
						<br>start on <%=objRS1("StartDate")&": "& objRS1("Category")&", "&objRS1("Medication")&" at dose: "&objRS1("Dose")&", "&objRS1("Comment")%>

						<%objRS1.MoveNext
							LinesCount=LinesCount+1
						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						</p>

						<p><font face="Arial Black">Discharge Dispositions</font>
						<br><%=objRS("Disposition")%>
						</p>
						<font face="Arial Black">Attendings signature</font>
						<br><%If Len(objRS4("AdmitSurgeonUPIN"))>0 Then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings where (UPIN='"&Cstr(objRS4("AdmitSurgeonUPIN"))&"') ", Oconn, 1, 3
									%>
								<%If not objRS3.EOF then response.write "Dr. "&objRS3("Name")%>
								<%'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								End If%>

						<br>Today's Date/Time: <%=Date&" "&Time%>


						<p><font face="Arial Black">Referring Physicians</font>

						<%Set objCmd1 = Server.CreateObject("ADODB.command")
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

							If objRS1.EOF then
							 response.write"<br>None"
							LinesCount = LinesCount+1
							ENd IF%>

							<%Do While Not objRS1.EOF%>

							<%if objRS1("Referring")="True" and objRS1("Inactive")="False" then%>
							<br>Referring physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("PCP")="True" and objRS1("Inactive")="False" then%>
							<br>Primary care physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("Referring")="False" and objRS1("PCP")="False" and objRS1("Inactive")="False" then%>
							<br>Other physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If

							LinesCount = LinesCount+1
							objRS1.MoveNext


							Loop%>


							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>

							</p>

						<%For addBlank=LinesCount to 10
							response.write "<br>"
							next%>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>University of Washington Academic Medical Center</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>Transplant Services Progress Note</b>
								<br>
								<br><font size=+2><center>*U0000*</center></font>
								<br><font size=-2><center>* U 0 0 0 0 *</center></font>
								<br></td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></td></tr>
								</table>
								</td>
								</tr>
								</table>

				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing


	End If

Else	%>
NO DISCHARGE NOTE AVAILABLE, PATIENT NOT DISCHARGED YET
<%End IF
					objRS4.Close
					Set objRS4 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
