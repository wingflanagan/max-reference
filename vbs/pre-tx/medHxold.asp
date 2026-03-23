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
					objCmd2.CommandText = "qpagePatientInfoReferral"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("Referral")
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
					<hr>
			<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing


' *******************************************************************************************************
' * Step1: Display the Med History data of a selected Recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ", DialysisType = '"& Cstr(Request.Form("txtDialysis")) & "'"
					strSQL = strSQL & ", PepticUlcer = '" &Cstr(Request.Form("txtUlcer")) & "' "
					strSQL = strSQL & ", AnginaCAD = '" &Cstr(Request.Form("txtAngina")) & "'"
					strSQL = strSQL & ", SysHypertension = '" &Cstr(Request.Form("txtSysHTN")) & "'"
					strSQL = strSQL & ", CVD = '" &Cstr(Request.Form("txtCVD")) & "'"
					strSQL = strSQL & ", PVD = '" &Cstr(Request.Form("txtPVD")) & "'"
					strSQL = strSQL & ", COPD = '" &Cstr(Request.Form("txtCOPD")) & "'"
					strSQL = strSQL & ", Cachexia = '" &Cstr(Request.Form("txtCachexia")) & "'"
					strSQL = strSQL & ", PE6months = '" &Cstr(Request.Form("txtPE")) & "'"
					strSQL = strSQL & ", PRA10 = '" &Cstr(Request.Form("txtPRA")) & "'"
					strSQL = strSQL & ", PrevAbdSurg = '" &Cstr(Request.Form("txtPrevAbdSurg")) & "'"
					strSQL = strSQL & ", PrevAbdSurgDetail = '" &Cstr(newstr(Request.Form("txtPrevAbdSurgDetail"))) & "'"
					strSQL = strSQL & ", Allergies = '" &Cstr(newstr(Request.Form("txtAllergies"))) & "'"
					strSQL = strSQL & ", AlcoholHx = '" &Cstr(newstr(Request.Form("txtAlcohol"))) & "'"
					strSQL = strSQL & ", Smoked = '" &Cstr(Request.Form("txtSmoked")) & "'"
					strSQL = strSQL & ", SmokingHx = '" &Cstr(newstr(Request.Form("txtSmokingHx"))) & "'"
					strSQL = strSQL & ", OtherMedHx = '" &Cstr(newstr(Request.Form("txtOtherMed"))) & "'"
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
					
					If objRS2("Organ")="Liver" then
					Else

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxKPClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", Pregnancies = '"& Cstr(Request.Form("txtPregnancies"))& "'"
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
					End If
					
				End If


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					
					If objRS("Organ")="Intestine" then
					
					Else
					
					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="medHx.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<%If objRS("Organ")="Liver" then %>
						<tr>	<td bgcolor="#dbdbdb"><font color="Purple">Dialysis</td>
								<td><Select name=txtDialysis >
											<Option <% If objRS("DialysisType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DialysisType")="No Dialysis" Then Response.Write "Selected"%>>No Dialysis
											<Option <% If objRS("DialysisType")="Hemodialysis" Then Response.Write "Selected"%>>Hemodialysis
											<Option <% If objRS("DialysisType")="Peritoneal Dialysis" Then Response.Write "Selected"%>>Peritoneal Dialysis
											<Option value="CAVH: Continuous ArteriovenoHemofiltrationus" <% If objRS("DialysisType")="CAVH: Continuous ArteriovenoHemofiltrationus" Then Response.Write "Selected"%>>CAVH
											<Option value="CV VH: Continuous Venous/Venous Hemofiltration"<% If objRS("DialysisType")="CV VH: Continuous Venous/Venous Hemofiltration" Then Response.Write "Selected"%>>CV/VH
											<Option value="Dialysis-Unknown Type was performed"<% If objRS("DialysisType")="Dialysis-Unknown Type was performed" Then Response.Write "Selected"%>>Unknown Type was performed
											<Option <% If objRS("DialysisType")="Dialysis Status Unknown" or objRS("DialysisType")="Unknown" Then Response.Write "Selected"%>>Dialysis Status Unknown
											</Select></td>
						</tr>
						<%Else%>
						<tr>	<td bgcolor="#dbdbdb"><font color="Purple">Dialysis</td>
								<td><Select name=txtDialysis >
											<Option <% If objRS("DialysisType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DialysisType")="No Dialysis" Then Response.Write "Selected"%>>No Dialysis
											<Option <% If objRS("DialysisType")="Hemodialysis" Then Response.Write "Selected"%>>Hemodialysis
											<Option <% If objRS("DialysisType")="Peritoneal Dialysis" Then Response.Write "Selected"%>>Peritoneal Dialysis
											<Option value="Dialysis-Unknown Type was performed"<% If objRS("DialysisType")="Dialysis-Unknown Type was performed" Then Response.Write "Selected"%>>Unknown Type was performed
											<Option <% If objRS("DialysisType")="Dialysis Status Unknown" or objRS("DialysisType")="Unknown" Then Response.Write "Selected"%>>Dialysis Status Unknown
											</Select></td>
						</tr>
						<%End If%>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb" width="40%"><font color="Purple">Peptic Ulcer Disease</td>
									<td width="60%"><Select name=txtUlcer >
											<Option <% If objRS("PepticUlcer")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PepticUlcer")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("PepticUlcer")="Yes, active within the last year" Then Response.Write "Selected"%>>Yes, active within the last year
											<Option <% If objRS("PepticUlcer")="Yes, not active within the last year" Then Response.Write "Selected"%>>Yes, not active within the last year
											<Option <% If objRS("PepticUlcer")="Yes, Drug Treated" or objRS("PepticUlcer")="Yes, Not Drug Treated" or objRS("PepticUlcer")="Yes, Treatment Unknown" or objRS("PepticUlcer")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td bgcolor="#dbdbdb"><font color="Purple">Angina/Coronary Artery Disease</td>
									<td><Select name=txtAngina >
											<Option <% If objRS("AnginaCAD")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("AnginaCAD")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("AnginaCAD")="Yes, and documented Coronary Artery Disease" Then Response.Write "Selected"%>>Yes, and documented Coronary Artery Disease
											<Option <% If objRS("AnginaCAD")="Yes, and no documented Coronary Artery Disease" Then Response.Write "Selected"%>>Yes, and no documented Coronary Artery Disease
											<Option <% If objRS("AnginaCAD")="Yes, but Coronary Artery Disease unknown" or objRS("AnginaCAD")="Angina, Unstable" or objRS("AnginaCAD")="Angina, Stable" or objRS("AnginaCAD")="Angina, Stability Unknown" Then Response.Write "Selected"%>>Yes, but Coronary Artery Disease unknown
											<Option <% If objRS("AnginaCAD")="Status Unknown" or objRS("AnginaCAD")="Unknown" Then Response.Write "Selected"%>>Status Unknown
											</Select></td>
								</tr>
						</Table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td width="45%" bgcolor="#dbdbdb"><font color="Purple">Drug Treated Systemic Hypertension</td>
							<td width="55%"><input type=radio name=txtSysHTN value="Yes" <% If objRS("SysHypertension")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtSysHTN value="No" <% If objRS("SysHypertension")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtSysHTN value="Unk" <% If objRS("SysHypertension")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb"><font color="Purple">Symptomatic Cerebrovascular Disease</td>
							<td ><input type=radio name=txtCVD value="Yes" <% If objRS("CVD")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtCVD value="No" <% If objRS("CVD")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtCVD value="Unk" <% If objRS("CVD")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"><font color="Purple">Symptomatic Peripheral Vascular Disease</td>
							<td ><input type=radio name=txtPVD value="Yes" <% If objRS("PVD")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPVD value="No" <% If objRS("PVD")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtPVD value="Unk" <% If objRS("PVD")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"><font color="Purple">Drug Treated COPD</td>
							<td><input type=radio name=txtCOPD value="Yes" <% If objRS("COPD")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtCOPD value="No" <% If objRS("COPD")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtCOPD value="Unk" <% If objRS("COPD")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Cachexia</td>
							<td><input type=radio name=txtCachexia value="Yes" <% If objRS("Cachexia")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtCachexia value="No" <% If objRS("Cachexia")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtCachexia value="Unk" <% If objRS("Cachexia")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"><font color="Purple">Pulmonary Embolism</td>
							<td ><input type=radio name=txtPE value="Yes" <% If objRS("PE6months")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPE value="No" <% If objRS("PE6months")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtPE value="Unk" <% If objRS("PE6months")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">PRA > 10% (with DTT or DTE testing)</td>
							<td ><input type=radio name=txtPRA value="Yes" <% If objRS("PRA10")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPRA value="No" <% If objRS("PRA10")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtPRA value="Unk" <% If objRS("PRA10")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb"><font color="Purple">Previous Abdominal Surgery</td>
							<td ><input type=radio name=txtPrevAbdSurg value="Yes" <% If objRS("PrevAbdSurg")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPrevAbdSurg value="No" <% If objRS("PrevAbdSurg")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtPrevAbdSurg value="Unk" <% If objRS("PrevAbdSurg")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<%If objRS("Organ")="Liver" then
						Else%>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb"><font color="Purple">Previous Pregnancies</td>
							<td ><Select name=txtPregnancies >
											<Option <% If objRS("Pregnancies")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Pregnancies")="No Pregnancy" Then Response.Write "Selected"%>>No Pregnancy
											<Option <% If objRS("Pregnancies")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("Pregnancies")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("Pregnancies")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("Pregnancies")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("Pregnancies")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("Pregnancies")="More than 5" Then Response.Write "Selected"%>>More than 5
											<Option <% If objRS("Pregnancies")="N/A: Male" Then Response.Write "Selected"%>>N/A: Male
											<Option <% If objRS("Pregnancies")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
						</tr>

						<%End IF%>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="6%"></td>
							<td width="34%" bgcolor="#dbdbdb" align="right">If Yes, Abdominal Surgery Details:</td>
							<td width="60%"><input type=text name=txtPrevAbdSurgDetail maxlength=500 size=44 value="<%=objRS("PrevAbdSurgDetail")%>"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td width="17%" bgcolor="#dbdbdb">Allergies:</td>
							<td width="83%" ><input type=text name=txtAllergies maxlength=500 size=64 value="<%=objRS("Allergies")%>"></td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Alcohol History:</td>
							<td  ><input type=text name=txtAlcohol maxlength=200 size=64 value="<%=objRS("AlcoholHx")%>"></td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Smoking History:</td>
							<td></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>	<td width="6%"></td>
								<td width="34%" bgcolor="#dbdbdb" >Has Patient ever Smoked?</td>
								<td width="60%"><input type=radio name=txtSmoked value="Yes" <% If objRS("Smoked")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtSmoked value="No" <% If objRS("Smoked")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtSmoked value="Unk" <% If objRS("Smoked")="Unk" Then Response.Write "CHECKED"%>> Unk
								</td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">If Yes, Smoking History Details:</td>
							<td ><input type=text name=txtSmokingHx maxlength=200 size=44 value="<%=objRS("SmokingHx")%>"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td width="16%"  bgcolor="#dbdbdb">Other Medical History:</td>
							<td width="84%" ><textarea rows=2 cols=55 name=txtOtherMed><%=objRS("OtherMedHx")%></textarea></td>
						</tr>
					</table>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%End If%>
								</form></td>
						</tr>
					</table>

				<%	'Close and dereference database objects
				End If
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step2: Display the Med History data of a selected Donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" Then
			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE DonorClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", Allergies = '"& Cstr(Request.Form("txtAllergies")) & "'"
					strSQL = strSQL & ", Surgeries = '"& Cstr(Request.Form("txtSurgeries")) & "'"
					strSQL = strSQL & ", Medications = '"& Cstr(Request.Form("txtMedications")) & "'"
					strSQL = strSQL & ", PsySocial = '"& Cstr(Request.Form("txtPsySocial")) & "'"
					strSQL = strSQL & ", BirthWeight = '"& Cstr(Request.Form("txtBirthWeight")) & "'"
					strSQL = strSQL & ", PastCancer = '"& Cstr(Request.Form("txtPastCancer")) & "'"
					strSQL = strSQL & ", PastCancerSpecify = '"& Cstr(Request.Form("txtPastCancerSpecify")) & "'"
					strSQL = strSQL & ", CancerFreeYears = '"& Cstr(Request.Form("txtCancerFreeYears")) & "'"

					strSQL = strSQL & ", Smoked = '" &Cstr(Request.Form("txtSmoked")) & "'"
					strSQL = strSQL & ", SmokingHx = '" &Cstr(newstr(Request.Form("txtSmokingHx"))) & "'"
					strSQL = strSQL & ", PackSmoked = '" &Cstr(Request.Form("txtPackSmoked")) & "'"
					strSQL = strSQL & ", Abstinence = '" &Cstr(Request.Form("txtAbstinence")) & "'"
					strSQL = strSQL & ", Tobacco = '" &Cstr(Request.Form("txtTobacco")) & "'"
					strSQL = strSQL & ", PastHypertension = '" &Cstr(Request.Form("txtPastHypertension")) & "'"
					If Request.Form("txtControlDiet") = 1 Then
					strSQL = strSQL & ", ControlDiet = 1 "
					Else
					strSQL = strSQL & ", ControlDiet = 0 "
					End If
					If Request.Form("txtControlDiuretics") = 1 Then
					strSQL = strSQL & ", ControlDiuretics = 1 "
					Else
					strSQL = strSQL & ", ControlDiuretics = 0 "
					End If
					If Request.Form("txtControlMed") = 1 Then
					strSQL = strSQL & ", ControlMed = 1 "
					Else
					strSQL = strSQL & ", ControlMed = 0 "
					End If


					If Request.Form("txtFDiabetes") = 1 Then
					strSQL = strSQL & ", FDiabetes = 1 "
					Else
					strSQL = strSQL & ", FDiabetes = 0 "
					End If
					If Request.Form("txtMDiabetes") = 1 Then
					strSQL = strSQL & ", MDiabetes = 1 "
					Else
					strSQL = strSQL & ", MDiabetes = 0 "
					End If
					If Request.Form("txtODiabetes") = 1 Then
					strSQL = strSQL & ", ODiabetes = 1 "
					Else
					strSQL = strSQL & ", ODiabetes = 0 "
					End If

					If Request.Form("txtFCancer") = 1 Then
					strSQL = strSQL & ", FCancer = 1 "
					Else
					strSQL = strSQL & ", FCancer = 0 "
					End If
					If Request.Form("txtMCancer") = 1 Then
					strSQL = strSQL & ", MCancer = 1 "
					Else
					strSQL = strSQL & ", MCancer = 0 "
					End If
					If Request.Form("txtOCancer") = 1 Then
					strSQL = strSQL & ", OCancer = 1 "
					Else
					strSQL = strSQL & ", OCancer = 0 "
					End If

					If Request.Form("txtFHypertension") = 1 Then
					strSQL = strSQL & ", FHypertension = 1 "
					Else
					strSQL = strSQL & ", FHypertension = 0 "
					End If
					If Request.Form("txtMHypertension") = 1 Then
					strSQL = strSQL & ", MHypertension = 1 "
					Else
					strSQL = strSQL & ", MHypertension = 0 "
					End If
					If Request.Form("txtOHypertension") = 1 Then
					strSQL = strSQL & ", OHypertension = 1 "
					Else
					strSQL = strSQL & ", OHypertension = 0 "
					End If
					If Request.Form("txtFRenal") = 1 Then
					strSQL = strSQL & ", FRenal = 1 "
					Else
					strSQL = strSQL & ", FRenal = 0 "
					End If
					If Request.Form("txtMRenal") = 1 Then
					strSQL = strSQL & ", MRenal = 1 "
					Else
					strSQL = strSQL & ", MRenal = 0 "
					End If
					If Request.Form("txtORenal") = 1 Then
					strSQL = strSQL & ", ORenal = 1 "
					Else
					strSQL = strSQL & ", ORenal = 0 "
					End If
					If Request.Form("txtOArthritis") = 1 Then
					strSQL = strSQL & ", OArthritis = 1 "
					Else
					strSQL = strSQL & ", OArthritis = 0 "
					End If

					If Request.Form("txtFArthritis") = 1 Then
					strSQL = strSQL & ", FArthritis = 1 "
					Else
					strSQL = strSQL & ", FArthritis = 0 "
					End If
					If Request.Form("txtMArthritis") = 1 Then
					strSQL = strSQL & ", MArthritis = 1 "
					Else
					strSQL = strSQL & ", MArthritis = 0 "
					End If

					If Request.Form("txtFCardiac") = 1 Then
					strSQL = strSQL & ", FCardiac = 1 "
					Else
					strSQL = strSQL & ", FCardiac = 0 "
					End If
					If Request.Form("txtMCardiac") = 1 Then
					strSQL = strSQL & ", MCardiac = 1 "
					Else
					strSQL = strSQL & ", MCardiac = 0 "
					End If
					If Request.Form("txtOCardiac") = 1 Then
					strSQL = strSQL & ", OCardiac = 1 "
					Else
					strSQL = strSQL & ", OCardiac = 0 "
					End If

					If Request.Form("txtOAutoimmune") = 1 Then
					strSQL = strSQL & ", OAutoimmune = 1 "
					Else
					strSQL = strSQL & ", OAutoimmune = 0 "
					End If

					If Request.Form("txtFAutoimmune") = 1 Then
					strSQL = strSQL & ", FAutoimmune = 1 "
					Else
					strSQL = strSQL & ", FAutoimmune = 0 "
					End If
					If Request.Form("txtMAutoimmune") = 1 Then
					strSQL = strSQL & ", MAutoimmune = 1 "
					Else
					strSQL = strSQL & ", MAutoimmune = 0 "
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
				End If


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qDonorPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="medHx.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Referred on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="17%" bgcolor="#dbdbdb">Smoking History:</td>
							<td width="83%"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>	<td width="6%"></td>
								<td width="34%" bgcolor="#dbdbdb" >Has Patient ever Smoked?</td>
								<td width="60%"><input type=radio name=txtSmoked value="Yes" <% If objRS("Smoked")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtSmoked value="No" <% If objRS("Smoked")="No" Then Response.Write "CHECKED"%>> No
								</td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">If Yes, Check # pack years:</td>
							<td ><Select name=txtPackSmoked >
									<Option <% If objRS("PackSmoked")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("PackSmoked")="0-10" Then Response.Write "Selected"%>>0-10
									<Option <% If objRS("PackSmoked")="11-20" Then Response.Write "Selected"%>>11-20
									<Option <% If objRS("PackSmoked")="21-30" Then Response.Write "Selected"%>>21-30
									<Option <% If objRS("PackSmoked")="31-40" Then Response.Write "Selected"%>>31-40
									<Option <% If objRS("PackSmoked")="41-50" Then Response.Write "Selected"%>>41-50
									<Option <% If objRS("PackSmoked")=">50" Then Response.Write "Selected"%>>>50
									<Option <% If objRS("PackSmoked")="Unknown pack years" Then Response.Write "Selected"%>>Unknown pack years
								</Select></td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Duration of Abstinence:</td>
							<td ><Select name=txtAbstinence >
									<Option <% If objRS("Abstinence")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Abstinence")="0-2 months" Then Response.Write "Selected"%>>0-2 months
									<Option <% If objRS("Abstinence")="3-12 months" Then Response.Write "Selected"%>>3-12 months
									<Option <% If objRS("Abstinence")="13-24 months" Then Response.Write "Selected"%>>13-24 months
									<Option <% If objRS("Abstinence")="25-36 months" Then Response.Write "Selected"%>>25-36 months
									<Option <% If objRS("Abstinence")="37-48 months" Then Response.Write "Selected"%>>37-48 months
									<Option <% If objRS("Abstinence")="49-60 months" Then Response.Write "Selected"%>>49-60 months
									<Option <% If objRS("Abstinence")=">60 months" Then Response.Write "Selected"%>>>60 months
									<Option <% If objRS("Abstinence")="Continues To Smoke" Then Response.Write "Selected"%>>Continues To Smoke
									<Option <% If objRS("Abstinence")="Unknown duration" Then Response.Write "Selected"%>>Unknown duration
								</Select></td>
						</tr>

						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Smoking History Details:</td>
							<td ><input type=text name=txtSmokingHx maxlength=200 size=44 value="<%=objRS("SmokingHx")%>"></td>
						</tr>
						<tr></tr>
						<tr>	<td></td>
								<td  bgcolor="#dbdbdb" >Other Tobacco Used:</td>
								<td ><input type=radio name=txtTobacco value="Yes" <% If objRS("Tobacco")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtTobacco value="No" <% If objRS("Tobacco")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtTobacco value="Unk" <% If objRS("Tobacco")="Unk" Then Response.Write "CHECKED"%>>Unk
								</td>
						</tr>

						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td width="30%" bgcolor="#dbdbdb">Family Medical History:</td>
							<td width="70%"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>	<td width="6%"></td>
								<td width="34%"></td>
								<td width="20%" align="center" bgcolor="#dbdbdb">Father's Family</td>
								<td width="20%" align="center" bgcolor="#dbdbdb">Mother's Family</td>
								<td width="20%" align="center" bgcolor="#dbdbdb">Other</td>
						</tr>
						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Diabetes</td>
								<td align="center"><input type=checkbox name="txtFDiabetes" value=1 <%if objRS("FDiabetes") then Response.Write "CHECKED"%>></td>
								<td align="center"><input type=checkbox name="txtMDiabetes" value=1 <%if objRS("MDiabetes") then Response.Write "CHECKED"%>></td>
								<td align="center"><input type=checkbox name="txtODiabetes" value=1 <%if objRS("ODiabetes") then Response.Write "CHECKED"%>></td>
								</tr>
						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Cancer</td>
								<td align="center"><input type=checkbox name="txtFCancer" value=1 <%if objRS("FCancer") then Response.Write "CHECKED"%>></td>
								<td align="center"><input type=checkbox name="txtMCancer" value=1 <%if objRS("MCancer") then Response.Write "CHECKED"%>></td>
								<td align="center"><input type=checkbox name="txtOCancer" value=1 <%if objRS("OCancer") then Response.Write "CHECKED"%>></td>
								</tr>
						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Hypertension</td>
								<td align="center"><input type=checkbox name="txtFHypertension" value=1 <%if objRS("FHypertension") then Response.Write "CHECKED"%>></td>
								<td align="center"><input type=checkbox name="txtMHypertension" value=1 <%if objRS("MHypertension") then Response.Write "CHECKED"%>></td>
								<td align="center"><input type=checkbox name="txtOHypertension" value=1 <%if objRS("OHypertension") then Response.Write "CHECKED"%>></td>
									</tr>
						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Renal Disease</td>
								<td align="center"><input type=checkbox name="txtFRenal" value=1 <%if objRS("FRenal") then Response.Write "CHECKED"%>></td>
								<td align="center"><input type=checkbox name="txtMRenal" value=1 <%if objRS("MRenal") then Response.Write "CHECKED"%>></td>
								<td align="center"><input type=checkbox name="txtORenal" value=1 <%if objRS("ORenal") then Response.Write "CHECKED"%>></td>
									</tr>
						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Rheumatoid Arthritis</td>
								<td align="center"><input type=checkbox name="txtFArthritis" value=1 <%if objRS("FArthritis") then Response.Write "CHECKED"%>></td>
								<td align="center"><input type=checkbox name="txtMArthritis" value=1 <%if objRS("MArthritis") then Response.Write "CHECKED"%>></td>
								<td align="center"><input type=checkbox name="txtOArthritis" value=1 <%if objRS("OArthritis") then Response.Write "CHECKED"%>></td>
								</tr>
						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Cardiac Disease</td>
								<td align="center"><input type=checkbox name="txtFCardiac" value=1 <%if objRS("FCardiac") then Response.Write "CHECKED"%>></td>
								<td align="center"><input type=checkbox name="txtMCardiac" value=1 <%if objRS("MCardiac") then Response.Write "CHECKED"%>></td>
								<td align="center"><input type=checkbox name="txtOCardiac" value=1 <%if objRS("OCardiac") then Response.Write "CHECKED"%>></td>
								</tr>

						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Autoimmune Disease</td>
								<td align="center"><input type=checkbox name="txtFAutoimmune" value=1 <%if objRS("FAutoimmune") then Response.Write "CHECKED"%>></td>
								<td align="center"><input type=checkbox name="txtMAutoimmune" value=1 <%if objRS("MAutoimmune") then Response.Write "CHECKED"%>></td>
								<td align="center"><input type=checkbox name="txtOAutoimmune" value=1 <%if objRS("OAutoimmune") then Response.Write "CHECKED"%>></td>
								</tr>

						</table>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr></tr>
						<tr>

							<td width="20%" bgcolor="#dbdbdb">Allergies:</td>
							<td width="80%"><input type=text name="txtAllergies" maxlength=250 size=70 value="<%=objRS("Allergies")%>">
							</td>
						</tr>
						<tr></tr>
						<tr>

							<td bgcolor="#dbdbdb">Surgerical History:</td>
							<td><input type=text name="txtSurgeries" maxlength=250 size=70 value="<%=objRS("Surgeries")%>">
							</td>
						</tr>
						<tr></tr>
						<tr>

							<td bgcolor="#dbdbdb">Psychosocial History:</td>
							<td><input type=text name="txtPsySocial" maxlength=250 size=70 value="<%=objRS("PsySocial")%>">
							</td>
						</tr>
						<tr></tr>
						<tr>

							<td bgcolor="#dbdbdb">History of Cancer:</td>
							<td><Select name=txtPastCancer >
									<Option <% If objRS("PastCancer")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("PastCancer")="No" Then Response.Write "Selected"%>>No
									<Option <% If objRS("PastCancer")="Skin - Squamous, Basal Cell" Then Response.Write "Selected"%>>Skin - Squamous, Basal Cell
									<Option <% If objRS("PastCancer")="Skin - Melanoma" Then Response.Write "Selected"%>>Skin - Melanoma
									<Option <% If objRS("PastCancer")="CNS Tumor - Astrocytoma" Then Response.Write "Selected"%>>CNS Tumor - Astrocytoma
									<Option <% If objRS("PastCancer")="CNS Tumor - Glioblastoma Multiforme" Then Response.Write "Selected"%>>CNS Tumor - Glioblastoma Multiforme
									<Option <% If objRS("PastCancer")="CNS Tumor - Medulloblastoma" Then Response.Write "Selected"%>>CNS Tumor - Medulloblastoma
									<Option <% If objRS("PastCancer")="CNS Tumor - Neuroblastoma" Then Response.Write "Selected"%>>CNS Tumor - Neuroblastoma
									<Option <% If objRS("PastCancer")="CNS Tumor - Angioblastoma" Then Response.Write "Selected"%>>CNS Tumor - Angioblastoma
									<Option <% If objRS("PastCancer")="CNS Tumor - Meningioma" Then Response.Write "Selected"%>>CNS Tumor - Meningioma
									<Option <% If objRS("PastCancer")="CNS Tumor - Other" Then Response.Write "Selected"%>>CNS Tumor - Other
									<Option <% If objRS("PastCancer")="Genitourinary - Bladder" Then Response.Write "Selected"%>>Genitourinary - Bladder
									<Option <% If objRS("PastCancer")="Genitourinary - Uterine Cervix" Then Response.Write "Selected"%>>Genitourinary - Uterine Cervix
									<Option <% If objRS("PastCancer")="Genitourinary - Uterine Body Endometrial" Then Response.Write "Selected"%>>Genitourinary - Uterine Body Endometrial
									<Option <% If objRS("PastCancer")="Genitourinary - Unterine Body Choriocarcinoma" Then Response.Write "Selected"%>>Genitourinary - Unterine Body Choriocarcinoma
									<Option <% If objRS("PastCancer")="Genitourinary - Vulva" Then Response.Write "Selected"%>>Genitourinary - Vulva
									<Option <% If objRS("PastCancer")="Genitourinary - Ovarian" Then Response.Write "Selected"%>>Genitourinary - Ovarian
									<Option <% If objRS("PastCancer")="Genitourinary - Penis, Testicular" Then Response.Write "Selected"%>>Genitourinary - Penis, Testicular
									<Option <% If objRS("PastCancer")="Genitourinary - Prostate" Then Response.Write "Selected"%>>Genitourinary - Prostate
									<Option <% If objRS("PastCancer")="Genitourinary - Kidney" Then Response.Write "Selected"%>>Genitourinary - Kidney
									<Option <% If objRS("PastCancer")="Genitourinary - Unknown" Then Response.Write "Selected"%>>Genitourinary - Unknown
									<Option <% If objRS("PastCancer")="Gastrointestinal - Esophageal" Then Response.Write "Selected"%>>Gastrointestinal - Esophageal
									<Option <% If objRS("PastCancer")="Gastrointestinal - Stomach" Then Response.Write "Selected"%>>Gastrointestinal - Stomach
									<Option <% If objRS("PastCancer")="Gastrointestinal - Samll Intestine" Then Response.Write "Selected"%>>Gastrointestinal - Samll Intestine
									<Option <% If objRS("PastCancer")="Gastrointestinal - Colo-Rectal" Then Response.Write "Selected"%>>Gastrointestinal - Colo-Rectal
									<Option <% If objRS("PastCancer")="Gastrointestinal - Liver & Biliary Tract" Then Response.Write "Selected"%>>Gastrointestinal - Liver & Biliary Tract
									<Option <% If objRS("PastCancer")="Gastrointestinal - Pancreas" Then Response.Write "Selected"%>>Gastrointestinal - Pancreas
									<Option <% If objRS("PastCancer")="Breast" Then Response.Write "Selected"%>>Breast
									<Option <% If objRS("PastCancer")="Thyroid" Then Response.Write "Selected"%>>Thyroid
									<Option <% If objRS("PastCancer")="Tongue/Throat" Then Response.Write "Selected"%>>Tongue/Throat
									<Option <% If objRS("PastCancer")="Larynx" Then Response.Write "Selected"%>>Larynx
									<Option <% If objRS("PastCancer")="Lung (include broncial)" Then Response.Write "Selected"%>>Lung (include broncial)
									<Option <% If objRS("PastCancer")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
									<Option <% If objRS("PastCancer")="Unknown" Then Response.Write "Selected"%>>Unknown
									<Option <% If objRS("PastCancer")="Other, Specify" Then Response.Write "Selected"%>>Other, Specify
									</Select></td>

						</tr>
						<tr></tr>
						<tr>

							<td></td>
							<td>Specify:<input type=text name="txtPastCancerSpecify" maxlength=250 size=60 value="<%=objRS("PastCancerSpecify")%>">
							</td>
						</tr>
						<tr></tr>
						<tr>

							<td></td>
							<td>Cancer Free Interval:<input type=text name="txtCancerFreeYears" maxlength=250 size=20 value="<%=objRS("CancerFreeYears")%>">years
							</td>
						</tr>

						<tr>

							<td bgcolor="#dbdbdb">History of Hypertension:</td>
							<td><Select name=txtPastHypertension>
									<Option <% If objRS("PastHypertension")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("PastHypertension")="No" Then Response.Write "Selected"%>>No
									<Option <% If objRS("PastHypertension")="Yes, 0-5 Years" Then Response.Write "Selected"%>>Yes, 0-5 Years
									<Option <% If objRS("PastHypertension")="Yes, 6-10 Years" Then Response.Write "Selected"%>>Yes, 6-10 Years
									<Option <% If objRS("PastHypertension")="Yes, >10 Years" Then Response.Write "Selected"%>>Yes, >10 Years
									<Option <% If objRS("PastHypertension")="Yes, Unknown Duration" Then Response.Write "Selected"%>>Yes, Unknown Duration
									<Option <% If objRS("PastHypertension")="Unknown" Then Response.Write "Selected"%>>Unknown
									</Select></td>

						</tr>
						<tr>

							<td></td>
							<td>If Yes, Method of Control: Diet<input type=checkbox name="txtControlDiet" value=1 <%if objRS("ControlDiet") then Response.Write "CHECKED"%>>
									Diuretics<input type=checkbox name="txtControlDiuretics" value=1 <%if objRS("ControlDiuretics") then Response.Write "CHECKED"%>>
							           Other Medication<input type=checkbox name="txtControlMed" value=1 <%if objRS("ControlMed") then Response.Write "CHECKED"%>></td>
						</tr>


						<tr>

							<td bgcolor="#dbdbdb">Medications:</td>
							<td><input type=text name="txtMedications" maxlength=250 size=70 value="<%=objRS("Medications")%>">
							</td>
						</tr>

							<tr></tr>

						<tr>

							<td bgcolor="#dbdbdb">Birth Weight:</td>
							<td><input type=text name="txtBirthWeight" maxlength=50 size=70 value="<%=objRS("BirthWeight")%>">
							</td>
						</tr>

					</Table>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%End If%>
								</form></td>
						</tr>
					</table>

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

		End If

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

