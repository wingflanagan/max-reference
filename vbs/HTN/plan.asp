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
					Dim adParamInput
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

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
								<b><%If objRS2("RenalPatient")=True then response.Write "Hypertension Patient"%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
				
			<%


' *******************************************************************************************************
' * Step1: Display the Plan data of a selected patient
' *******************************************************************************************************
			
			If Request.Form("Action") = "Update" Then
				'Set required variables
					adCmdText = 1
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * from HTNClinic Where (PatientID =" & Request.QueryString("ID")&") ", oConn, 1, 3
				
				Do While not objRS1.EOF	
				If ISNULL(objRS1("AuthenticatedBy")) then 	
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE HTNClinic SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", AssessPlan = '"& Cstr(newstr(Replace(Request.form("txtAssessPlan"&objRS1("HTNID")),vbCrLf,"<BR>")))&"'"
					strSQL = strSQL & ", CheckLabs = '"& Cstr(newstr(Request.Form("txtCheckLabs"&objRS1("HTNID"))))&"'"
					strSQL = strSQL & ", CheckLabsWM = '"& Cstr(newstr(Request.Form("txtCheckLabsWM"&objRS1("HTNID"))))&"'"
					strSQL = strSQL & ", BackClinic = '"& Cstr(newstr(Request.Form("txtBackClinic"&objRS1("HTNID"))))&"'"
					strSQL = strSQL & ", BackClinicWM = '"& Cstr(newstr(Request.Form("txtBackClinicWM"&objRS1("HTNID"))))&"'"
					strSQL = strSQL & ", PrimDx = '"& Cstr(newstr(Request.Form("txtPrimDx"&objRS1("HTNID"))))&"'"
					strSQL = strSQL & ", SecDx = '"& Cstr(newstr(Request.Form("txtSecDx"&objRS1("HTNID"))))&"'"
					strSQL = strSQL & ", OtherDx = '"& Cstr(newstr(Request.Form("txtOtherDx"&objRS1("HTNID"))))&"'"
					
					'Set the Where clause
					strSQL = strSQL & " Where (HTNID =" & objRS1("HTNID")&") "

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
				End If
				objRS1.MoveNext
				Loop
				objRS1.Close
				Set objRS1 = Nothing

				

				'Start building the SQL string to update insurance table
					strSQL = "UPDATE HTNInitial SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					If Request.Form("txtOutsideRecords") = 1 Then
					strSQL = strSQL & ", OutsideRecords = 1 "
					Else
					strSQL = strSQL & ", OutsideRecords = 0 "
					End If
					If Request.Form("txtAldReninLab") = 1 Then
					strSQL = strSQL & ", AldReninLab = 1 "
					Else
					strSQL = strSQL & ", AldReninLab = 0 "
					End If
					If Request.Form("txtRenalLab") = 1 Then
					strSQL = strSQL & ", RenalLab = 1 "
					Else
					strSQL = strSQL & ", RenalLab = 0 "
					End If
					If Request.Form("txtCBCLab") = 1 Then
					strSQL = strSQL & ", CBCLab = 1 "
					Else
					strSQL = strSQL & ", CBCLab = 0 "
					End If
					If Request.Form("txtPTHLab") = 1 Then
					strSQL = strSQL & ", PTHLab = 1 "
					Else
					strSQL = strSQL & ", PTHLab = 0 "
					End If
					If Request.Form("txtLipidLab") = 1 Then
					strSQL = strSQL & ", LipidLab = 1 "
					Else
					strSQL = strSQL & ", LipidLab = 0 "
					End If
					If Request.Form("txtUricAcidLab") = 1 Then
					strSQL = strSQL & ", UricAcidLab = 1 "
					Else
					strSQL = strSQL & ", UricAcidLab = 0 "
					End If
					If Request.Form("txtSerumGlucLab") = 1 Then
					strSQL = strSQL & ", SerumGlucLab = 1 "
					Else
					strSQL = strSQL & ", SerumGlucLab = 0 "
					End If
					If Request.Form("txtHbA1cLab") = 1 Then
					strSQL = strSQL & ", HbA1cLab = 1 "
					Else
					strSQL = strSQL & ", HbA1cLab = 0 "
					End If
					
					strSQL = strSQL & ", BloodWorkLab = '"& Cstr(newstr(Request.Form("txtBloodWorkLab"))) & "'"
					If Request.Form("txtUrineLab") = 1 Then
					strSQL = strSQL & ", UrineLab = 1 "
					Else
					strSQL = strSQL & ", UrineLab = 0 "
					End If
					If Request.Form("txtProteinLab") = 1 Then
					strSQL = strSQL & ", ProteinLab = 1 "
					Else
					strSQL = strSQL & ", ProteinLab = 0 "
					End If
					If Request.Form("txtCrClearLab") = 1 Then
					strSQL = strSQL & ", CrClearLab = 1 "
					Else
					strSQL = strSQL & ", CrClearLab = 0 "
					End If
					If Request.Form("txtCatecholLab") = 1 Then
					strSQL = strSQL & ", CatecholLab = 1 "
					Else
					strSQL = strSQL & ", CatecholLab = 0 "
					End If
					If Request.Form("txtVMALab") = 1 Then
					strSQL = strSQL & ", VMALab = 1 "
					Else
					strSQL = strSQL & ", VMALab = 0 "
					End If
					If Request.Form("txtUACRLab") = 1 Then
					strSQL = strSQL & ", UACRLab = 1 "
					Else
					strSQL = strSQL & ", UACRLab = 0 "
					End If
					
					If Request.Form("txtStoneFormLab") = 1 Then
					strSQL = strSQL & ", StoneFormLab = 1 "
					Else
					strSQL = strSQL & ", StoneFormLab = 0 "
					End If
					If Request.Form("txtNorcholScan") = 1 Then
					strSQL = strSQL & ", NorcholScan = 1 "
					Else
					strSQL = strSQL & ", NorcholScan = 0 "
					End If
					If Request.Form("txtMRIScan") = 1 Then
					strSQL = strSQL & ", MRIScan = 1 "
					Else
					strSQL = strSQL & ", MRIScan = 0 "
					End If
					If Request.Form("txtCTScan") = 1 Then
					strSQL = strSQL & ", CTScan = 1 "
					Else
					strSQL = strSQL & ", CTScan = 0 "
					End If
					If Request.Form("txtUSScan") = 1 Then
					strSQL = strSQL & ", USScan = 1 "
					Else
					strSQL = strSQL & ", USScan = 0 "
					End If
					
					strSQL = strSQL & ", Scan = '"& Cstr(newstr(Request.Form("txtScan"))) & "'"
					If Request.Form("txtMonitor24hBP") = 1 Then
					strSQL = strSQL & ", Monitor24hBP = 1 "
					Else
					strSQL = strSQL & ", Monitor24hBP = 0 "
					End If
					If Request.Form("txtEKG") = 1 Then
					strSQL = strSQL & ", EKG = 1 "
					Else
					strSQL = strSQL & ", EKG = 0 "
					End If
					If Request.Form("txtBioZ") = 1 Then
					strSQL = strSQL & ", BioZ = 1 "
					Else
					strSQL = strSQL & ", BioZ = 0 "
					End If
					If Request.Form("txtUltraCom") = 1 Then
					strSQL = strSQL & ", UltraCom = 1 "
					Else
					strSQL = strSQL & ", UltraCom = 0 "
					End If
					If Request.Form("txtArtCompliance") = 1 Then
					strSQL = strSQL & ", ArtCompliance = 1 "
					Else
					strSQL = strSQL & ", ArtCompliance = 0 "
					End If
					If Request.Form("txtNurseTeaching") = 1 Then
					strSQL = strSQL & ", NurseTeaching= 1 "
					Else
					strSQL = strSQL & ",  NurseTeaching = 0 "
					End If
					
					strSQL = strSQL & ", NurseTeachingDetail = '"& Cstr(newstr(Request.Form("txtNurseTeachingDetail"))) & "'"
					If Request.Form("txtHandoutsGiven") = 1 Then
					strSQL = strSQL & ", HandoutsGiven= 1 "
					Else
					strSQL = strSQL & ",  HandoutsGiven = 0 "
					End If
					If Request.Form("txtHandoutsReviewed") = 1 Then
					strSQL = strSQL & ", HandoutsReviewed = 1 "
					Else
					strSQL = strSQL & ", HandoutsReviewed = 0 "
					End If
					strSQL = strSQL & ", Handouts = '"& Cstr(newstr(Request.Form("txtHandouts"))) & "'"
					If Request.Form("txtPharmConsult") = 1 Then
					strSQL = strSQL & ", PharmConsult= 1 "
					Else
					strSQL = strSQL & ", PharmConsult = 0 "
					End If
					strSQL = strSQL & ", PharmConsultDetail = '"& Cstr(newstr(Request.Form("txtPharmConsultDetail"))) & "'"
					
					If Request.Form("txtDietaryConsult") = 1 Then
					strSQL = strSQL & ", DietaryConsult= 1 "
					Else
					strSQL = strSQL & ", DietaryConsult = 0 "
					End If
					strSQL = strSQL & ", DietaryConsultDetail = '"& Cstr(newstr(Request.Form("txtDietaryConsultDetail"))) & "'"
					If Request.Form("txtSWConsult") = 1 Then
					strSQL = strSQL & ", SWConsult= 1 "
					Else
					strSQL = strSQL & ", SWConsult = 0 "
					End If
					strSQL = strSQL & ", SWConsultDetail = '"& Cstr(newstr(Request.Form("txtSWConsultDetail"))) & "'"
					If Request.Form("txtRelaxConsult") = 1 Then
					strSQL = strSQL & ", RelaxConsult= 1 "
					Else
					strSQL = strSQL & ", RelaxConsult = 0 "
					End If
					strSQL = strSQL & ", RelaxConsultDetail = '"& Cstr(newstr(Request.Form("txtRelaxConsultDetail"))) & "'"
					If Request.Form("txtWeightLoss") = 1 Then
					strSQL = strSQL & ", WeightLoss= 1 "
					Else
					strSQL = strSQL & ", WeightLoss = 0 "
					End If
					strSQL = strSQL & ", WeightLossDetail = '"& Cstr(newstr(Request.Form("txtWeightLossDetail"))) & "'"
					If Request.Form("txtDietChange") = 1 Then
					strSQL = strSQL & ", DietChange= 1 "
					Else
					strSQL = strSQL & ", DietChange = 0 "
					End If
					strSQL = strSQL & ", DietChangeDetail = '"& Cstr(newstr(Request.Form("txtDietChangeDetail"))) & "'"
					If Request.Form("txtAlcoholLimit") = 1 Then
					strSQL = strSQL & ", AlcoholLimit= 1 "
					Else
					strSQL = strSQL & ", AlcoholLimit = 0 "
					End If
					strSQL = strSQL & ", AlcoholLimitDetail = '"& Cstr(newstr(Request.Form("txtAlcoholLimitDetail"))) & "'"
					If Request.Form("txtCaffeineLimit") = 1 Then
					strSQL = strSQL & ", CaffeineLimit= 1 "
					Else
					strSQL = strSQL & ", CaffeineLimit = 0 "
					End If
					strSQL = strSQL & ", CaffeineLimitDetail = '"& Cstr(newstr(Request.Form("txtCaffeineLimitDetail"))) & "'"
					If Request.Form("txtSmokingStop") = 1 Then
					strSQL = strSQL & ", SmokingStop= 1 "
					Else
					strSQL = strSQL & ", SmokingStop = 0 "
					End If
					strSQL = strSQL & ", SmokingStopDetail = '"& Cstr(newstr(Request.Form("txtSmokingStopDetail"))) & "'"
					If Request.Form("txtRelaxTech") = 1 Then
					strSQL = strSQL & ", RelaxTech= 1 "
					Else
					strSQL = strSQL & ", RelaxTech = 0 "
					End If
					strSQL = strSQL & ", RelaxTechDetail = '"& Cstr(newstr(Request.Form("txtRelaxTechDetail"))) & "'"
					
					If Request.Form("txtBPMonitorTalk") = 1 Then
					strSQL = strSQL & ", BPMonitorTalk= 1 "
					Else
					strSQL = strSQL & ", BPMonitorTalk = 0 "
					End If
					If Request.Form("txtBPTalk") = 1 Then
					strSQL = strSQL & ", BPTalk= 1 "
					Else
					strSQL = strSQL & ", BPTalk = 0 "
					End If
					If Request.Form("txtOverCounterMeds") = 1 Then
					strSQL = strSQL & ", OverCounterMeds= 1 "
					Else
					strSQL = strSQL & ", OverCounterMeds = 0 "
					End If


					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "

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

					
			End If


					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from HTNClinic Where (PatientID =" & Request.QueryString("ID")&") order by VisitDate desc", oConn, 1, 3
					%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>	<form action="plan.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
								
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								
						</tr>
					</table>
						<hr>
					<%Do While not objRS.EOF%>	
					<%If Len(objRS("AuthenticatedBy"))>0 then%>			
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>	<td  colspan="2"><p><font color="red">Visit Date: <%=objRS("VisitDate")%></font></p></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Primary Dx</font></p></td>
							<td ><%=objRS("PrimDx")%></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Secondary Dx</font></p></td>
							<td ><%=objRS("SecDx")%></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Other Dx</font></p></td>
							<td ><%=objRS("OtherDx")%></td>
						</tr>
						<tr><td width="25%" ><p><font face="Arial Black">Assessment and Plan</font></p></td>
							<td width="75%">
							<%If objRS("ClinicType")="Initial" then%>
							<%end if %>
							<%If Len(objRS("AssessPlan"))>0 then response.Write Replace(objRS("AssessPlan"),"<BR>",vbCrLf)%></td>
						</tr>
						

						</table>
											
						<hr>
					<%Else%>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>	<td  colspan="2"><p><font color="red">Visit Date: <%=objRS("VisitDate")%></font></p></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Primary Dx</font></p></td>
							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from max_adm.HTNDiagnosis order by Diagnosis", Oconn, 1, 3
								%>
							<td colspan="2"><select name="txtPrimDx<%=objRS("HTNID")%>" ID="Select1">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("Diagnosis")%>" <% If objRS("PrimDx")=objRS1("Diagnosis") Then Response.Write "Selected"%>>
							<%=objRS1("Diagnosis")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select>
							Add a <a href="addDiagnosis.asp?ID=<%=Request.QueryString ("ID")%>" target="">new diagnosis</a> to the pick list</td>
							
							
						</tr>
						<tr><td ><p><font face="Arial Black">Secondary Dx</font></p></td>
							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from max_adm.HTNDiagnosis order by Diagnosis", Oconn, 1, 3
								%>
							<td colspan="2"><select name="txtSecDx<%=objRS("HTNID")%>" ID="Select2">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("Diagnosis")%>" <% If objRS("SecDx")=objRS1("Diagnosis") Then Response.Write "Selected"%>>
							<%=objRS1("Diagnosis")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Other Dx</font></p></td>
							<td ><input type=text name="txtOtherDx<%=objRS("HTNID")%>" size=75 value="<%=objRS("OtherDx")%>" ID="Text1"></td>
						</tr>
						
						<tr>	<td width="25%" ><p><font face="Arial Black">Assessment and Plan</font></p></td>
							<td width="75%">
							<textarea rows=4 cols=55 name="txtAssessPlan<%=objRS("HTNID")%>" ><%If Len(objRS("AssessPlan"))>0 then response.Write Replace(objRS("AssessPlan"),"<BR>",vbCrLf)%></textarea></td>
						</tr>
					

						</table>
											
						<hr>
					<%end If%>							
					<%objRS.MoveNext
							Loop%>
					
				
				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing

				Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from HTNInitial Where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3
					
				%>

							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="3"><p><font face="Arial Black">Initial Visit Discussion:</font></p></td></tr>
						<tr><td></td>
							<td  colspan="2"></td>
						
						</tr>	
						<tr><td></td>	
							<td colspan="4">
							<input type=checkbox name="txtBPTalk" value=1 <%if objRS1("BPTalk") then Response.Write "CHECKED"%>>What is BP complications including stroke, heart attack, kidney failure, blood vessel disease.
							<br /><input type=checkbox name="txtBPMonitorTalk" value=1 <%if objRS1("BPMonitorTalk") then Response.Write "CHECKED"%>>How to measure BP accurately, keeping a record of readings and bring to every visit.
							
							</td>
						</tr>	
						<tr><td></td>
							<td  bgcolor="#dbdbdb">Life Style Changes:</td>
							<td ><input type=checkbox name="txtWeightLoss" value=1 <%if objRS1("WeightLoss") then Response.Write "CHECKED"%>>Weight Loss <input type=text name=txtWeightLossDetail maxlength=50 size=48 value="<%=objRS1("WeightLossDetail")%>">
							<br><input type=checkbox name="txtDietChange" value=1 <%if objRS1("DietChange") then Response.Write "CHECKED"%>>
							Dietary changes<Select name=txtDietChangeDetail>
									<Option <% If objRS1("DietChangeDetail")="" Then Response.Write "Selected"%>>
									<Option <% If objRS1("DietChangeDetail")="decrease sodium intake (<2.4 gm/day)" Then Response.Write "Selected"%>>decrease sodium intake (<2.4 gm/day)
									<Option <% If objRS1("DietChangeDetail")="decrease saturated fat and cholesterol" Then Response.Write "Selected"%>>decrease saturated fat and cholesterol
									<Option <% If objRS1("DietChangeDetail")="maintain adequate dietary potassium, calcium, magnesium" Then Response.Write "Selected"%>>maintain adequate dietary potassium, calcium, magnesium
								</Select>
							<br><input type=checkbox name="txtAlcoholLimit" value=1 <%if objRS1("AlcoholLimit") then Response.Write "CHECKED"%>>Limit Alcohol Intake <input type=text name=txtAlcoholLimitDetail maxlength=500 size=42 value="<%=objRS1("AlcoholLimitDetail")%>">
							<br><input type=checkbox name="txtCaffeineLimit" value=1 <%if objRS1("CaffeineLimit") then Response.Write "CHECKED"%>>Limit Caffeine Intake <input type=text name=txtCaffeineLimitDetail maxlength=500 size=42 value="<%=objRS1("CaffeineLimitDetail")%>">
							<br><input type=checkbox name="txtSmokingStop" value=1 <%if objRS1("SmokingStop") then Response.Write "CHECKED"%>>Cessation of Smoking <input type=text name=txtSmokingStopDetail maxlength=500 size=40 value="<%=objRS1("SmokingStopDetail")%>">
							<br><input type=checkbox name="txtRelaxTech" value=1 <%if objRS1("RelaxTech") then Response.Write "CHECKED"%>>Relaxation Techniques <input type=text name=txtRelaxTechDetail maxlength=500 size=40 value="<%=objRS1("RelaxTechDetail")%>">
							<br><input type=checkbox name="txtOverCounterMeds" value=1 <%if objRS1("OverCounterMeds") then Response.Write "CHECKED"%>>Over the counter medications
							</td>
						</tr>	
							
						<tr><td colspan="3"><p><font face="Arial Black">Initial Visit Plan:</font></p></td></tr>
						<tr><td></td>
							<td colspan="2"><input type=checkbox name="txtOutsideRecords" value=1 <%if objRS1("OutsideRecords") then Response.Write "CHECKED"%>>Obtain outside records and scans</td>
						
						</tr>
						<tr><td width="15%"></td>
							<td width="20%" bgcolor="#dbdbdb">Blood Work:</td>
							<td width="65%"><input type=checkbox name="txtAldReninLab" value=1 <%if objRS1("AldReninLab") then Response.Write "CHECKED"%>>Aldosterone Renin Ratio 
							<input type=checkbox name="txtRenalLab" value=1 <%if objRS1("RenalLab") then Response.Write "CHECKED"%>>Renal Panel
							<input type=checkbox name="txtCBCLab" value=1 <%if objRS1("CBCLab") then Response.Write "CHECKED"%>>CBC
							<input type=checkbox name="txtPTHLab" value=1 <%if objRS1("PTHLab") then Response.Write "CHECKED"%>>PTH Level
							<input type=checkbox name="txtLipidLab" value=1 <%if objRS1("LipidLab") then Response.Write "CHECKED"%>>Lipid Profile
							<input type=checkbox name="txtUricAcidLab" value=1 <%if objRS1("UricAcidLab") then Response.Write "CHECKED"%>>Uric Acid
							<input type=checkbox name="txtSerumGlucLab" value=1 <%if objRS1("SerumGlucLab") then Response.Write "CHECKED"%>>Serum Glucose
							<input type=checkbox name="txtHbA1cLab" value=1 <%if objRS1("HbA1cLab") then Response.Write "CHECKED"%>>HbA1c
							<br><input type=text name=txtBloodWorkLab maxlength=500 size=65 value="<%=objRS1("BloodWorkLab")%>"></td>

						</tr>
						<tr></tr>
						<tr><td ></td>
							<td bgcolor="#dbdbdb">Urine:</td>
							<td ><input type=checkbox name="txtUrineLab" value=1 <%if objRS1("UrineLab") then Response.Write "CHECKED"%>>Urine Analysis
							<input type=checkbox name="txtProteinLab" value=1 <%if objRS1("ProteinLab") then Response.Write "CHECKED"%>>24h Protein
							<input type=checkbox name="txtCrClearLab" value=1 <%if objRS1("CrClearLab") then Response.Write "CHECKED"%>>Cr Clearance
							<input type=checkbox name="txtCatecholLab" value=1 <%if objRS1("CatecholLab") then Response.Write "CHECKED"%>>Catecholamines
							<input type=checkbox name="txtVMALab" value=1 <%if objRS1("VMALab") then Response.Write "CHECKED"%>>VMA
							<input type=checkbox name="txtStoneFormLab" value=1 <%if objRS1("StoneFormLab") then Response.Write "CHECKED"%>>Stone Formers Panel
							<input type=checkbox name="txtUACRLab" value=1 <%if objRS1("UACRLab") then Response.Write "CHECKED"%>>UACR
							</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td  bgcolor="#dbdbdb">Scans:</td>
							<td ><input type=checkbox name="txtNorcholScan" value=1 <%if objRS1("NorcholScan") then Response.Write "CHECKED"%>>Norcholesterol
							<input type=checkbox name="txtMRIScan" value=1 <%if objRS1("MRIScan") then Response.Write "CHECKED"%>>MRI
							<input type=checkbox name="txtCTScan" value=1 <%if objRS1("CTScan") then Response.Write "CHECKED"%>>CT
							<input type=checkbox name="txtUSScan" value=1 <%if objRS1("USScan") then Response.Write "CHECKED"%>>Ultra Sound
							<br><input type=text name=txtScan maxlength=500 size=65 value="<%=objRS1("Scan")%>"></td>

						</tr>
						<tr><td></td>
							<td ><input type=checkbox name="txtEKG" value=1 <%if objRS1("EKG") then Response.Write "CHECKED"%>>EKG</td>
							<td ><input type=checkbox name="txtMonitor24hBP" value=1 <%if objRS1("Monitor24hBP") then Response.Write "CHECKED"%>>24hour Blood Pressure Monitoring</td>
							
						</tr>
						<tr><td></td>
							<td><input type=checkbox name="txtBioZ" value=1 <%if objRS1("BioZ") then Response.Write "CHECKED"%>>Bio-Z</td>
							<td>	<input type=checkbox name="txtUltraCom" value=1 <%if objRS1("UltraCom") then Response.Write "CHECKED"%>>Ultra-com
							<input type=checkbox name="txtArtCompliance" value=1 <%if objRS1("ArtCompliance") then Response.Write "CHECKED"%>>Arterial Compliance</td>
						</tr>
						<tr><td></td>
							<td  bgcolor="#dbdbdb">Team Consults:</td>
							<td ><input type=checkbox name="txtNurseTeaching" value=1 <%if objRS1("NurseTeaching") then Response.Write "CHECKED"%>>Nurse teaching <input type=text name=txtNurseTeachingDetail maxlength=500 size=46 value="<%=objRS1("NurseTeachingDetail")%>">
							<br>Handouts<input type=checkbox name="txtHandoutsGiven" value=1 <%if objRS1("HandoutsGiven") then Response.Write "CHECKED"%>>given <input type=checkbox name="txtHandoutsReviewed" value=1 <%if objRS1("HandoutsReviewed") then Response.Write "CHECKED"%>>reviewed <input type=text name=txtHandouts maxlength=500 size=35 value="<%=objRS1("Handouts")%>">
							<br><input type=checkbox name="txtPharmConsult" value=1 <%if objRS1("PharmConsult") then Response.Write "CHECKED"%>>Pharmacy Consult <input type=text name=txtPharmConsultDetail maxlength=500 size=42 value="<%=objRS1("PharmConsultDetail")%>">
							<br><input type=checkbox name="txtDietaryConsult" value=1 <%if objRS1("DietaryConsult") then Response.Write "CHECKED"%>>Dietary Consult <input type=text name=txtDietaryConsultDetail maxlength=500 size=45 value="<%=objRS1("DietaryConsultDetail")%>">
							<br><input type=checkbox name="txtSWConsult" value=1 <%if objRS1("SWConsult") then Response.Write "CHECKED"%>>Social Work Consult <input type=text name=txtSWConsultDetail maxlength=500 size=40 value="<%=objRS1("SWConsultDetail")%>">
							<br><input type=checkbox name="txtRelaxConsult" value=1 <%if objRS1("RelaxConsult") then Response.Write "CHECKED"%>>Relaxation-Yoga Consult <input type=text name=txtRelaxConsultDetail maxlength=500 size=35 value="<%=objRS1("RelaxConsultDetail")%>">
							</td>

						</tr>
						<tr></tr>
						
						</Table>
					
					</form>
					<hr>
				<%	'Close and dereference database objects

					objRS1.Close
					Set objRS1 = Nothing
				

	

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

