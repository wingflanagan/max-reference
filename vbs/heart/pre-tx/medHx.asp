<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
<html>
	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="1">
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim oRS1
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
					Dim adParamInput,eventType,eventVal
					Dim cmHeight,ftHeight,inHeight,kgWeight,lbsWeight,msd,msdFound

					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Function nullInt(val)
					  If Len(val) = 0 Then
					    nullInt = "null"
					  Else
					    nullInt = val
					  End If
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
					<table border="0" cellpadding="0" cellspacing="1" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")&" "&Left(objRS2("MiddleName"),1)%></b></Font></td>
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

					FullAccess= UserRS("HeartFullAccess")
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
					strSQL = "UPDATE PreTxHeartClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"

					cmHeight = Request.Form("txtCmHeight")
					ftHeight = Request.Form("txtFtHeight")
					inHeight = Request.Form("txtInHeight")

					If Len(cmHeight) > 0 And cmHeight <> Request.Form("oldCmHeight") Then
					  ftHeight = Int((cmHeight*0.3937)/12)
                      inHeight = Cint(12*(((cmHeight*0.3937)/12)-Int((cmHeight*0.3937)/12)))
					  strSQL = strSQL & ", cmHeight = " & cmHeight
					  strSQL = strSQL & ", ftHeight = " & ftHeight
                      strSQL = strSQL & ", inHeight = " & inHeight
					ElseIf Len(ftHeight) > 0 And (ftHeight <> Request.Form("oldFtHeight") Or inHeight <> Request.Form("oldInHeight")) Then
					  If Len(inHeight) = 0 Then inHeight = 0
					  cmHeight = Cdbl(((ftHeight*12)+inHeight)*2.54)
					  strSQL = strSQL & ", cmHeight = " & cmHeight
					  strSQL = strSQL & ", ftHeight = " & ftHeight
                      strSQL = strSQL & ", inHeight = " & inHeight
					ElseIf Len(cmHeight) = 0 And Len(ftHeight) = 0 Then
					  strSQL = strSQL & ", cmHeight = Null"
					  strSQL = strSQL & ", ftHeight = Null"
					  strSQL = strSQL & ", inHeight = Null"
					End If

					kgWeight = Request.Form("txtKgWeight")
					lbsWeight = Request.Form("txtLbsWeight")

					If Len(kgWeight) > 0 And kgWeight <> Request.Form("oldKgWeight") Then
					  lbsWeight = CDbl(kgWeight*2.2)
					  strSQL = strSQL & ", KgWeight = " & kgWeight
					  strSQL = strSQL & ", LbsWeight = " & lbsWeight
					ElseIf Len(lbsWeight) > 0 And lbsWeight <> Request.Form("oldLbsWeight") Then
					  kgWeight = CDbl(lbsWeight/2.2)
					  strSQL = strSQL & ", KgWeight = " & kgWeight
					  strSQL = strSQL & ", LbsWeight = " & lbsWeight
					ElseIf Len(kgWeight) = 0 And Len(lbsWeight) = 0 Then
					  strSQL = strSQL & ", KgWeight = Null"
					  strSQL = strSQL & ", LbsWeight = Null"
					End If

					If Len(kgWeight) > 0 And Len(cmHeight) > 0 Then
					  strSQL = strSQL & ", BMI = " & CDbl(kgWeight/cmHeight/cmHeight*10000)
					ElseIf Len(lbsWeight) > 0 And Len(ftHeight) > 0 Then
					  strSQL = strSQL & ", BMI = " & CDbl((lbsWeight*703)/((ftHeight*12+inHeight)*(ftHeight*12+inHeight)))
					Else
					  strSQL = strSQL & ", BMI = Null"
					End If

					If Len(cmHeight)>0 then
					  strSQL = strSQL & ", maxAllowWeight = "& CDbl(30*cmHeight*cmHeight/10000)
					  strSQL = strSQL & ", minAllowWeight = "& CDbl(18*cmHeight*cmHeight/10000)
					  strSQL = strSQL & ", IdealBodyWeight = "& CDbl(24*cmHeight*cmHeight/10000)
					End If

					If Len(Request.Form("txtHeightWeightDate"))=0 Then
					  strSQL = strSQL & ", HeightWeightDate = Null"
					Else
					  strSQL = strSQL & ", HeightWeightDate = '"& Cstr(Request.Form("txtHeightWeightDate")) & "'"
					End If

					If Len(Request.Form("txtBSA")) = 0 Then
					  strSQL = strSQL & ", BSA = Null"
					Else
					  strSQL = strSQL & ", BSA = " &CDbl(Request.Form("txtBSA"))
					End If

					strSQL = strSQL & ", PrimDx = '" &Cstr(newstr(Request.Form("txtPrimDx"))) & "'"
					strSQL = strSQL & ", PrimDxSpecify = '" &Cstr(newstr(Request.Form("txtPrimDxSpecify"))) & "'"
					strSQL = strSQL & ", Diabetes = '"& Cstr(Request.Form("txtDiabetes")) & "'"
					strSQL = strSQL & ", PHTN = '" &Cstr(Request.Form("txtPHTN")) & "'"
					strSQL = strSQL & ", CAD = '" &Cstr(Request.Form("txtCAD")) & "'"
					strSQL = strSQL & ", Arrhythmia = '" &Cstr(Request.Form("txtArrhythmia")) & "'"
					strSQL = strSQL & ", PreventArrhythmia = '" &Cstr(Request.Form("txtPreventArrhythmia")) & "'"
					strSQL = strSQL & ", MI = '" &Cstr(Request.Form("txtMI")) & "'"
					strSQL = strSQL & ", Dyslipidemia = '" &Cstr(Request.Form("txtDyslipidemia")) & "'"
					strSQL = strSQL & ", SleepApnea = '" &Cstr(Request.Form("txtSleepApnea")) & "'"
					strSQL = strSQL & ", Depression = '" &Cstr(Request.Form("txtDepression")) & "'"
					strSQL = strSQL & ", Obesity = '" &Cstr(Request.Form("txtObesity")) & "'"
					strSQL = strSQL & ", Allergies = '" &Cstr(newstr(Request.Form("txtAllergies"))) & "'"
					strSQL = strSQL & ", AlcoholHx = '" &Cstr(newstr(Request.Form("txtAlcoholHx"))) & "'"
					strSQL = strSQL & ", Smoked = '" &Cstr(Request.Form("txtSmoked")) & "'"
					strSQL = strSQL & ", SmokingPackYears = '" &Cstr(newstr(Request.Form("txtSmokingPackYears"))) & "'"
					strSQL = strSQL & ", SmokingQuit = '" &Cstr(newstr(Request.Form("txtSmokingQuit"))) & "'"
					strSQL = strSQL & ", Chewed = '" &Cstr(Request.Form("txtChewed")) & "'"
					strSQL = strSQL & ", ChewingCanYears = '" &Cstr(newstr(Request.Form("txtChewingCanYears"))) & "'"
					strSQL = strSQL & ", ChewingQuit = '" &Cstr(newstr(Request.Form("txtChewingQuit"))) & "'"
					strSQL = strSQL & ", DrugsHx = '" &Cstr(newstr(Request.Form("txtDrugsHx"))) & "'"
					strSQL = strSQL & ", OtherMedHx = '" &Cstr(newstr(Request.Form("txtOtherMed"))) & "'"
					strSQL = strSQL & ", Malignancy = '" &Cstr(Request.Form("txtMalignancy")) & "'"
					strSQL = strSQL & ", TypeMalignancy = '" &Cstr(Request.Form("txtTypeMalignancy")) & "'"
					strSQL = strSQL & ", DialysisType = '"& Cstr(Request.Form("txtDialysis")) & "'"
					strSQL = strSQL & ", PepticUlcer = '" &Cstr(Request.Form("txtUlcer")) & "' "
					strSQL = strSQL & ", AnginaCAD = '" &Cstr(Request.Form("txtAngina")) & "'"
					strSQL = strSQL & ", SysHypertension = '" &Cstr(Request.Form("txtSysHTN")) & "'"
					strSQL = strSQL & ", CVD = '" &Cstr(Request.Form("txtCVD")) & "'"
					strSQL = strSQL & ", PVD = '" &Cstr(Request.Form("txtPVD")) & "'"
					strSQL = strSQL & ", SocialHx = '" &Cstr(newstr(Request.Form("txtSocialHx"))) & "'"
					strSQL = strSQL & ", FamilyHx = '" &Cstr(newstr(Request.Form("txtFamilyHx"))) & "'"
					strSQL = strSQL & ", EmployHx = '" &Cstr(newstr(Request.Form("txtEmployHx"))) & "'"
					strSQL = strSQL & ", Pregnancy = '" &Cstr(newstr(Request.Form("txtPregnancy"))) & "'"
					strSQL = strSQL & ", Transfusion = '" &Cstr(newstr(Request.Form("txtTransfusion"))) & "'"
					strSQL = strSQL & ", MechSptDevice = '" &Cstr(newstr(Request.Form("txtMechSptDevice"))) & "'"
					strSQL = strSQL & ", MedsHx = '" &newstr(Left(Request.Form("txtMedsHx"),3200)) & "'"
					strSQL = strSQL & ", AntibioRegimt = '" &Cstr(newstr(Request.Form("txtAntibioRegimt"))) & "'"
					strSQL = strSQL & ", NYHAClass = " &nullInt(Request.Form("txtNYHAClass"))
					strSQL = strSQL & ", ACE = '" &Cstr(Request.Form("txtACE")) & "'"
					'strSQL = strSQL & ", Devices = '" &Cstr(newstr(Request.Form("txtDevices"))) & "'"
					strSQL = strSQL & ", EchoDate = '" &Cstr(newstr(Request.Form("txtEchoDate"))) & "'"
					strSQL = strSQL & ", EchoEF = '" &Cstr(newstr(Request.Form("txtEchoEF"))) & "'"
					strSQL = strSQL & ", EchoRA = '" &Cstr(newstr(Request.Form("txtEchoRA"))) & "'"
					strSQL = strSQL & ", EchoPAP = '" &Cstr(newstr(Request.Form("txtEchoPAP"))) & "'"
					strSQL = strSQL & ", ImplantDate = '" &Cstr(newstr(Request.Form("txtImplantDate"))) & "'"
					strSQL = strSQL & ", InotropicSupport = '" &Cstr(newstr(Request.Form("txtInotropicSupport"))) & "'"
					strSQL = strSQL & ", INRGoalRange = '" &Cstr(newstr(Request.Form("txtINRGoalRange"))) & "'"
					strSQL = strSQL & ", ExpandTrail = '" & Request.Form("txtExpandTrail") & "'"
					strSQL = strSQL & ", HepConsent = '" & Request.Form("txtHepConsent") & "'"
					strSQL = strSQL & ", LavareCycle = '" & Request.Form("txtLavareCycle") & "'"
					strSQL = strSQL & " Where ReferralID =" & Request.QueryString("Referral")
					oConn.Execute(strSQL)
				End If
					Set objRS = oConn.Execute("SELECT PatientID FROM PreTxHeartClinical WHERE ReferralID = " & Request.QueryString("Referral"))
					If objRS.EOF Then
					  oConn.Execute("Insert into PreTxHeartClinical (PatientID, ReferralID) Values (" &CStr(Request.QueryString("ID")) & ", " &CStr(Request.QueryString("Referral")) & ")")
					End If
					objRS.Close
					Set objRS = Nothing
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "SELECT w.Organ,w.ReferralDate,p.*" & _
					" FROM WorkupHeart w,PreTxHeartClinical p" & _
					" WHERE w.PatientID = " & Request.QueryString("ID") & _
					" AND w.ReferralID = " & Request.QueryString("Referral") & _
					" AND w.ReferralID = p.ReferralID",oConn,1,3
					%>
					<table border=0 cellpadding="0" cellspacing="1" width="100%">
					<tr>
							<td><form action="medHx.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Referral Date: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="1" width="100%">
						<tr>
							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Diagnosis from HeartDiagnosis order by Diagnosis", Oconn, 1, 3
								%>
							<td bgcolor="#dbdbdb"><b>Diagnosis:</td>
							<td colspan="2"><select name=txtPrimDx>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("Diagnosis")%>" <% If objRS("PrimDx")=objRS1("Diagnosis") Then Response.Write "Selected"%>>
							<%=objRS1("Diagnosis")%></option>
							<%
							objRS1.MoveNext
							Loop
							objRS1.Close
							Set objRS1 = Nothing
							%>
							</select></td>
						</tr>

						<tr>		<td bgcolor="#dbdbdb">Specify:</td>
									<td colspan="2"><input type=text name=txtPrimDxSpecify maxlength=400 size=65 value="<%=objRS("PrimDxSpecify")%>"></td>
						</tr>

						<tr>		<td bgcolor="#dbdbdb" nowrap>Inotropic Support:</td>
									<td><Select name=txtInotropicSupport><Option>
									<Option <% If objRS("InotropicSupport")="Dopa" Then Response.Write "Selected"%> value=Dopa>Dopa
									<Option <% If objRS("InotropicSupport")="Dobutamine" Then Response.Write "Selected"%> value=Dobutamine>Dobutamine
									<Option <% If objRS("InotropicSupport")="Milrinone" Then Response.Write "Selected"%> value=Milrinone>Milrinone
									<Option <% If objRS("InotropicSupport")="Dobut and Milrinone" Then Response.Write "Selected"%> value="Dobut and Milrinone">Dobut and Milrinone
									<Option <% If objRS("InotropicSupport")="Dopa and Dobut" Then Response.Write "Selected"%> value="Dopa and Dobut">Dopa and Dobut
									<Option <% If objRS("InotropicSupport")="Dopa, Dobut and Milrinone" Then Response.Write "Selected"%> value="Dopa, Dobut and Milrinone">Dopa, Dobut and Milrinone
									</Select></td>
						</tr>
						<tr>		<td bgcolor="#dbdbdb" nowrap>Mechanical Support Device:</td>
									<%msd = Trim(objRS("MechSptDevice"))
									msdFound = False%>
									<td><select name=txtMechSptDevice><option>
									<option <%If msd = "Centr-mag" Then
										Response.Write "selected"
										msdFound = True
									End If%>>Centr-mag
									<option <%If msd = "ECMO" Then
										Response.Write "selected"
										msdFound = True
									End If%>>ECMO
									<option <%If msd = "IABP" Then
										Response.Write "selected"
										msdFound = True
									End If%>>IABP
									<option <%If msd = "Impella" Then
										Response.Write "selected"
										msdFound = True
									End If%>>Impella
									<option <%If msd = "HeartMate 3" Then
										Response.Write "selected"
										msdFound = True
									End If%>>HeartMate 3
									<option <%If msd = "HeartMate II" Then
										Response.Write "selected"
										msdFound = True
									End If%>>HeartMate II
									<option <%If msd = "HeartWare" Then
										Response.Write "selected"
										msdFound = True
									End If%>>HeartWare
									<option <%If msd = "ProTek Duo" Then
										Response.Write "selected"
										msdFound = True
									End If%>>ProTek Duo
									<option <%If msd = "TAH-70cc" Then
										Response.Write "selected"
										msdFound = True
									End If%>>TAH-70cc
									<option <%If msd = "TAH-50cc" Then
										Response.Write "selected"
										msdFound = True
									End If%>>TAH-50cc
									<option <%If msd = "TandemHeart" Then
										Response.Write "selected"
										msdFound = True
									End If%>>TandemHeart
									<%If Len(msd) > 0 And Not msdFound Then Response.Write "<option selected>" & msd%>
									</select></td>
						</tr>
						<tr>		<td bgcolor="#dbdbdb">Implant Date:</td>
									<td colspan="2"><input type=text name=txtImplantDate maxlength=10 size=10 value="<% If Len(objRS("ImplantDate")) > 0 Then Response.Write Replace(objRS("ImplantDate"),"1/1/1900","") %>" ID="Text1" onBlur="validate_date(this,'Implant Date')"></td>
						</tr>
						<tr>		<td bgcolor="#dbdbdb">Lavare Cycle:</td>
									<td colspan="2"><input type=radio name=txtLavareCycle value="Yes" <% If objRS("LavareCycle")="Yes" Then Response.Write "CHECKED"%>> Yes
									<input type=radio name=txtLavareCycle value="No" <% If objRS("LavareCycle")="No" Then Response.Write "CHECKED"%>> No
									<input type=radio name=txtLavareCycle value=""> Blank</td>
						</tr>
						<tr>		<td bgcolor="#dbdbdb">Consent to EXPAND Trial:</td>
									<td colspan="2"><input type=radio name=txtExpandTrail value="Yes" <% If objRS("ExpandTrail")="Yes" Then Response.Write "CHECKED"%>> Yes
									<input type=radio name=txtExpandTrail value="No" <% If objRS("ExpandTrail")="No" Then Response.Write "CHECKED"%>> No
									<input type=radio name=txtExpandTrail value="N/A" <% If objRS("ExpandTrail")="N/A" Then Response.Write "CHECKED"%>> N/A
									<input type=radio name=txtExpandTrail value=""> Blank</td>
						</tr>
						<tr>		<td bgcolor="#dbdbdb">First Hep C Consent:</td>
									<td colspan="2"><input type=radio name=txtHepConsent value="Yes" <% If objRS("HepConsent")="Yes" Then Response.Write "CHECKED"%>> Yes
									<input type=radio name=txtHepConsent value="No" <% If objRS("HepConsent")="No" Then Response.Write "CHECKED"%>> No
									<input type=radio name=txtHepConsent value="N/A" <% If objRS("HepConsent")="N/A" Then Response.Write "CHECKED"%>> N/A
									<input type=radio name=txtHepConsent value=""> Blank</td>
						</tr>
						</Table>
						<hr>
					<Table border=0 cellpadding="0" cellspacing="1" width="100%">
						<tr>
							<td width="20%"><p><font face="Arial Black">Body Habitus</font></p></td>
							<td width="10%" bgcolor="#dbdbdb">Height:</td>
							<td width="15%"><input type=text name=txtCmHeight maxlength=6 size=5 value="<%=objRS("cmHeight")%>" onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">cm</td>
							<td width="15%"><input type=text name=txtFtHeight maxlength=6 size=5 value="<%=objRS("ftHeight")%>" onkeyup="this.value=this.value.replace(/\D/g,'')">ft</td>
							<td width="15%"><input type=text name=txtInHeight maxlength=6 size=5 value="<%=objRS("inHeight")%>" onkeyup="this.value=this.value.replace(/\D/g,'')">in</td>
							<td width="25%"><input type=hidden name=oldCmHeight value="<%=objRS("cmHeight")%>">
							<input type=hidden name=oldFtHeight value="<%=objRS("ftHeight")%>">
							<input type=hidden name=oldInHeight value="<%=objRS("inHeight")%>"></td>
						</tr>

						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Weight:</td>
							<td><input type=text name=txtKgWeight maxlength=6 size=5 value="<%If Len(objRS("kgWeight")) > 0 Then Response.Write Round(objRS("kgWeight"),2)%>" onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">kg</td>
							<td><input type=text name=txtLbsWeight maxlength=6 size=5 value="<%=objRS("LbsWeight")%>" onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">lbs
							<input type=hidden name=oldKgWeight value="<%=objRS("kgWeight")%>">
							<input type=hidden name=oldLbsWeight value="<%=objRS("lbsWeight")%>"></td>
						</tr>
						<%If objRS("BMI") > 0 Then%>
							<tr><td></td><td bgcolor="#dbdbdb">BMI:</td><td><%=Round(objRS("BMI"),1)%></td></tr>
						<%End If%>

						<tr>
							<td ></td>
							<td colspan="2" bgcolor="#dbdbdb">Height/Weight Eval Date:</td>
							<td colspan="3"><input type=text name=txtHeightWeightDate onBlur="validate_date(this,'Eval Date')" maxlength=10 size=10 value=<%=objRS("HeightWeightDate")%>></td>
						</tr>

					  <%If Len(objRS("cmHeight")) > 0 Then%>
						<tr>
							<td ></td>
							<td colspan="2" bgcolor="#dbdbdb">Ideal Body Weight:</td>
							<td colspan="3"><%If Len(objRS("IdealBodyWeight")) > 0 Then Response.Write Round(objRS("IdealBodyWeight"),2)%> kg</td>
						</tr>

						<tr>
							<td ></td>
							<td colspan="2" bgcolor="#dbdbdb">Max Allowance Weight:</td>
							<td colspan="3"><%If Len(objRS("MaxAllowWeight")) > 0 Then Response.Write Round(objRS("MaxAllowWeight"),2)%> kg</td>

						</tr>

						<tr>
							<td ></td>
							<td colspan="2" bgcolor="#dbdbdb">Min Allowance Weight:</td>
							<td colspan="3"><%If Len(objRS("MinAllowWeight")) > 0 Then Response.Write Round(objRS("MinAllowWeight"),2)%> kg</td>
						</tr>
					  <%End If%>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">BSA:</td>
							<td><input type=text name=txtBSA maxlength=5 size=5 value=<%=objRS("BSA")%>>m<sup><font size=-1>2</font></sup></td>
						</tr>

					</table>

					<hr>

					<Table border=0 cellpadding="0" cellspacing="1" width="100%">
						<tr><td><p><font face="Arial Black">Clinical Info</font></p></td>
							<td></td>
						</tr>

						<tr>
									<td colspan="2" bgcolor="#dbdbdb" width="40%">NYHA Class</td>
									<td colspan="2"><Select name=txtNYHAClass><Option>
									<Option <% If objRS("NYHAClass")="1" Then Response.Write "Selected"%> value=1>I - No Limitations
									<Option <% If objRS("NYHAClass")="2" Then Response.Write "Selected"%> value=2>II - Slight Limitations
									<Option <% If objRS("NYHAClass")="3" Then Response.Write "Selected"%> value=3>III - Marked Limitations
									<Option <% If objRS("NYHAClass")="5" Then Response.Write "Selected"%> value=5>IIIB - Moderate to Severe Limitations
									<Option <% If objRS("NYHAClass")="4" Then Response.Write "Selected"%> value=4>IV - Severe Limitations
									</Select></td>
								</tr>

								<tr>
									<td colspan="2" bgcolor="#dbdbdb">Angina/Coronary Artery Disease</td>
									<td colspan="2"><Select name=txtAngina >
											<Option <% If objRS("AnginaCAD")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("AnginaCAD")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("AnginaCAD")="Yes, and documented Coronary Artery Disease" Then Response.Write "Selected"%>>Yes, and documented Coronary Artery Disease
											<Option <% If objRS("AnginaCAD")="Yes, with no documented Coronary Artery Disease" Then Response.Write "Selected"%>>Yes, with no documented Coronary Artery Disease
											<Option <% If objRS("AnginaCAD")="Yes, but Coronary Artery Disease unknown" Then Response.Write "Selected"%>>Yes, but Coronary Artery Disease unknown
											<Option <% If objRS("AnginaCAD")="Status Unknown" Then Response.Write "Selected"%>>Status Unknown
											</Select></td>
								</tr>

						<tr>
							<td colspan="2" bgcolor="#dbdbdb">Drug Treated Systemic Hypertension</td>
							<td colspan="2"><input type=radio name=txtSysHTN value="Yes" <% If objRS("SysHypertension")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtSysHTN value="No" <% If objRS("SysHypertension")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtSysHTN value="Unk" <% If objRS("SysHypertension")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>

						<tr>
							<td colspan="2" bgcolor="#dbdbdb">Symptomatic Cerebrovascular Disease</td>
							<td colspan="2"><input type=radio name=txtCVD value="Yes" <% If objRS("CVD")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtCVD value="No" <% If objRS("CVD")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtCVD value="Unk" <% If objRS("CVD")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>

						<tr>
							<td colspan="2" bgcolor="#dbdbdb">Symptomatic Peripheral Vascular Disease</td>
							<td colspan="2"><input type=radio name=txtPVD value="Yes" <% If objRS("PVD")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPVD value="No" <% If objRS("PVD")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtPVD value="Unk" <% If objRS("PVD")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>

						<tr>
							<td colspan="2" bgcolor="#dbdbdb">Asthma/COPD/Emphysema</td>
							<td colspan="2"><input type=radio name=txtACE value="Yes" <% If objRS("ACE")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtACE value="No" <% If objRS("ACE")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtACE value="Unk" <% If objRS("ACE")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>

						<tr>
						<td colspan="2" bgcolor="#dbdbdb">Malignancies</td>
						<td colspan="2"><input type=radio name=txtMalignancy value="Yes" <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtMalignancy value="No" <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtMalignancy value="Unk" <% If objRS("Malignancy")="Unk" Then Response.Write "CHECKED"%>> Unk
						if Yes, Type:<Select name=txtTypeMalignancy >
											<Option <% If objRS("TypeMalignancy")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TypeMalignancy")="Skin Melanoma" Then Response.Write "Selected"%>>Skin Melanoma
											<Option <% If objRS("TypeMalignancy")="Skin Non-Melanoma" Then Response.Write "Selected"%>>Skin Non-Melanoma
											<Option  <% If objRS("TypeMalignancy")="CNS Tumor" Then Response.Write "Selected"%>>CNS Tumor
											<Option  <% If objRS("TypeMalignancy")="Genitourinary" Then Response.Write "Selected"%>>Genitourinary
											<Option  <% If objRS("TypeMalignancy")="Breast" Then Response.Write "Selected"%>>Breast
											<Option <% If objRS("TypeMalignancy")="Thyroid" Then Response.Write "Selected"%>>Thyroid
											<Option  <% If objRS("TypeMalignancy")="Tongue/Throat/Larynx" Then Response.Write "Selected"%>>Tongue/Throat/Larynx
											<Option  <% If objRS("TypeMalignancy")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("TypeMalignancy")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
											<Option  <% If objRS("TypeMalignancy")="Liver" Then Response.Write "Selected"%>>Liver
											<Option  <% If objRS("TypeMalignancy")="Prostate" Then Response.Write "Selected"%>>Prostate
											<Option  <% If objRS("TypeMalignancy")="Other" Then Response.Write "Selected"%>>Other
											</Select>
						</td>

					</tr>

						<tr>
							<td bgcolor="#dbdbdb" width="17%">Diabetes</td>
							<td width="30%" ><Select name="txtDiabetes" >
											<Option <% If objRS("Diabetes")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Diabetes")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("Diabetes")="Type I" Then Response.Write "Selected"%>>Type I
											<Option <% If objRS("Diabetes")="Type II" Then Response.Write "Selected"%>>Type II
											<Option <% If objRS("Diabetes")="Type Other" Then Response.Write "Selected"%>>Type Other
											<Option <% If objRS("Diabetes")="Type Unknown" Then Response.Write "Selected"%>>Type Unknown
											<Option <% If objRS("Diabetes")="Diabetes Status Unknown" Then Response.Write "Selected"%>>Diabetes Status Unknown
											</Select></td>
							<td width="20%" bgcolor="#dbdbdb">Dyslipidemia</td>
							<td width="33%"><input type=radio name=txtDyslipidemia value="Yes" <% If objRS("Dyslipidemia")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtDyslipidemia value="No" <% If objRS("Dyslipidemia")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtDyslipidemia value="Unk" <% If objRS("Dyslipidemia")="Unk" Then Response.Write "CHECKED"%>> Unk</td>

						</tr>

						<tr>
							<td  bgcolor="#dbdbdb">PHTN</td>
							<td ><Select name="txtPHTN" >
											<Option <% If objRS("PHTN")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PHTN")="Primary" Then Response.Write "Selected"%>>Primary
											<Option <% If objRS("PHTN")="Secondary" Then Response.Write "Selected"%>>Secondary
											<Option <% If objRS("PHTN")="Eisenmengers" Then Response.Write "Selected"%>>Eisenmengers
											</Select></td>
							<td bgcolor="#dbdbdb">Sleep Apnea</td>
							<td ><input type=radio name=txtSleepApnea value="Yes" <% If objRS("SleepApnea")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtSleepApnea value="No" <% If objRS("SleepApnea")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtSleepApnea value="Unk" <% If objRS("SleepApnea")="Unk" Then Response.Write "CHECKED"%>> Unk</td>

						</tr>

						<tr>
							<td  bgcolor="#dbdbdb">CAD</td>
							<td ><Select name="txtCAD" >
											<Option <% If objRS("CAD")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CAD")="Yes" Then Response.Write "Selected"%>>Yes
											<Option <% If objRS("CAD")="None" Then Response.Write "Selected"%>>None
											</Select></td>
							<td  bgcolor="#dbdbdb">Depression</td>
							<td ><input type=radio name=txtDepression value="Yes" <% If objRS("Depression")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtDepression value="No" <% If objRS("Depression")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtDepression value="Unk" <% If objRS("Depression")="Unk" Then Response.Write "CHECKED"%>> Unk</td>

						</tr>

						<tr>
							<td  bgcolor="#dbdbdb">Arrhythmia</td>
							<td colspan="3"><Select name="txtArrhythmia" >
											<Option <% If objRS("Arrhythmia")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Arrhythmia")="Atrial fibrillation" Then Response.Write "Selected"%>>Atrial fibrillation
											<Option <% If objRS("Arrhythmia")="Atrial flutter" Then Response.Write "Selected"%>>Atrial flutter
											<Option <% If objRS("Arrhythmia")="PSVT" Then Response.Write "Selected"%>>PSVT
											<Option <% If objRS("Arrhythmia")="Ventricular" Then Response.Write "Selected"%>>Ventricular
											<Option <% If objRS("Arrhythmia")="Heart block" Then Response.Write "Selected"%>>Heart block
											<Option <% If objRS("Arrhythmia")="Bradycardia" Then Response.Write "Selected"%>>Bradycardia
											</Select></td>
						</tr>

							<tr>
								<td  bgcolor="#dbdbdb">MI</td>
								<td ><input type=radio name=txtMI value="Yes" <% If objRS("MI")="Yes" Then Response.Write "CHECKED"%>> Yes
									<input type=radio name=txtMI value="No" <% If objRS("MI")="No" Then Response.Write "CHECKED"%>> No
									<input type=radio name=txtMI value="Unk" <% If objRS("MI")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
								<td  bgcolor="#dbdbdb">Obesity</td>
								<td ><input type=radio name=txtObesity value="Yes" <% If objRS("Obesity")="Yes" Then Response.Write "CHECKED"%>> Yes
									<input type=radio name=txtObesity value="No" <% If objRS("Obesity")="No" Then Response.Write "CHECKED"%>> No
									<input type=radio name=txtObesity value="Unk" <% If objRS("Obesity")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
							</tr>

						<tr>
							<td  bgcolor="#dbdbdb">Previous blood transfusions/Dates:</td>
							<td ><input type=text name=txtTransfusion maxlength=200 size=25 value="<%=objRS("Transfusion")%>" ></td>
							<td  bgcolor="#dbdbdb">Pregnancies:</td>
							<td ><input type=text name=txtPregnancy maxlength=200 size=25 value="<%=objRS("Pregnancy")%>" ></td>

						</tr>


						</table>

						<Table border=0 cellpadding="0" cellspacing="1" width="100%">

						<tr>
							<td width="17%" bgcolor="#dbdbdb">CIED:</td>
							<td width="83%">
					        <%Set objRS1 = oConn.Execute("SELECT * FROM HeartCE" & _
					        " WHERE PatientID = " & Request.QueryString("ID") & _
					        " AND Event in ('UWM R CAR TYPE','UWM R CAR MANUFACTURER','UWM R CAR MODEL','UWM R CAR PACEMAKER DEPENDENT')" & _
					        " ORDER BY Replace(Event,'UWM R CAR PACEMAKER DEPENDENT','a') desc")
							Do While Not objRS1.EOF
			                    eventType = objRS1("Event")
			                    eventVal = objRS1("EventVal")
			                    If eventType = "UWM R CAR TYPE" Then
			                    	Response.Write "Type: <i>" & eventVal & "</i>"
			                    ElseIf eventType = "UWM R CAR MODEL" Then
			                    	Response.Write "&nbsp;&nbsp;Model: <i>" & eventVal & "</i>"
			                    ElseIf eventType = "UWM R CAR MANUFACTURER" Then
			                    	Response.Write "<br>Manufacturer: <i>" & eventVal & "</i>"
			                    ElseIf eventType = "UWM R CAR PACEMAKER DEPENDENT" Then
			                    	Response.Write "&nbsp;&nbsp;Pacemaker Dependent: <i>" & eventVal & "</i>"
			                    End If
								objRS1.MoveNext
							Loop
							objRS1.Close
							Set objRS1 = Nothing%>
							</td>
						</tr>
						<tr>
							<td width="17%" bgcolor="#dbdbdb">Echo:</td>
							<td width="83%">Date:<input type=text name=txtEchoDate maxlength=10 size=10 value="<% If Len(objRS("EchoDate")) > 0 Then Response.Write Replace(objRS("EchoDate"),"1/1/1900","") %>" ID="Text1" onBlur="validate_date(this,'Echo Date')">
							EF:<input type=text name=txtEchoEF maxlength=5 size=3 value="<%=objRS("EchoEF")%>">%&nbsp
							RA:<input type=text name=txtEchoRA maxlength=10 size=5 value="<%=objRS("EchoRA")%>">&nbsp
							PAP:<input type=text name=txtEchoPAP maxlength=10 size=5 value="<%=objRS("EchoPAP")%>"></td>
						</tr>

						<tr>
							<td width="17%" bgcolor="#dbdbdb">Allergies:</td>
							<td width="83%" ><input type=text name="txtAllergies" maxlength=100 size=75 value="<%=objRS("Allergies")%>"></td>
						</tr>

						<tr>
							<td  bgcolor="#dbdbdb">Alcohol History:</td>
							<td  ><input type=text name=txtAlcoholHx maxlength=200 size=75 value="<%=objRS("AlcoholHx")%>"></td>
						</tr>

						<tr>
							<td  bgcolor="#dbdbdb">Tobacco History:</td>
							<td></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="1" width="100%">

						<tr>	<td width="6%"></td>
								<td colspan="2">Smoked?
								<input type=radio name=txtSmoked value="Yes" <% If objRS("Smoked")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtSmoked value="No" <% If objRS("Smoked")="No" Then Response.Write "CHECKED"%>> No
								</td>
						</tr>

						<tr><tD width="6%"></td>
							<td width="40%" >If Yes, # of Pack per Year: <Select name="txtSmokingPackYears" >
											<Option <% If objRS("SmokingPackYears")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("SmokingPackYears")="0-10" Then Response.Write "Selected"%>>0-10
											<Option <% If objRS("SmokingPackYears")="11-20" Then Response.Write "Selected"%>>11-20
											<Option <% If objRS("SmokingPackYears")="21-30" Then Response.Write "Selected"%>>21-30
											<Option <% If objRS("SmokingPackYears")="31-40" Then Response.Write "Selected"%>>31-40
											<Option <% If objRS("SmokingPackYears")="41-50" Then Response.Write "Selected"%>>41-50
											<Option <% If objRS("SmokingPackYears")=">50" Then Response.Write "Selected"%>>>50
											<Option <% If objRS("SmokingPackYears")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>

							<td width="54%">Duration of Abstinence: <Select name="txtSmokingQuit" >
											<Option <% If objRS("SmokingQuit")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("SmokingQuit")="0-2 months" Then Response.Write "Selected"%>>0-2 months
											<Option <% If objRS("SmokingQuit")="3-12 months" Then Response.Write "Selected"%>>3-12 months
											<Option <% If objRS("SmokingQuit")="13-24 months" Then Response.Write "Selected"%>>13-24 months
											<Option <% If objRS("SmokingQuit")="25-36 months" Then Response.Write "Selected"%>>25-36 months
											<Option <% If objRS("SmokingQuit")="37-48 months" Then Response.Write "Selected"%>>37-48 months
											<Option <% If objRS("SmokingQuit")="49-60 months" Then Response.Write "Selected"%>>49-60 months
											<Option <% If objRS("SmokingQuit")=">60 months" Then Response.Write "Selected"%>>>60 months
											<Option <% If objRS("SmokingQuit")="Continues to Smoke" Then Response.Write "Selected"%>>Continues to Smoke
											<Option <% If objRS("SmokingQuit")="Unknown Duration" Then Response.Write "Selected"%>>Unknown Duration
											</Select></td>

						</tr>

						<tr>	<td width="6%"></td>
								<td colspan="3">Chewed?
								<input type=radio name=txtChewed value="Yes" <% If objRS("Chewed")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtChewed value="No" <% If objRS("Chewed")="No" Then Response.Write "CHECKED"%>> No
								</td>
						</tr>

						<tr><tD></td>
							<td>If Yes, # of Can per Year: <input type=text name=txtChewingCanYears size=10 maxlength=50 value="<%=objRS("ChewingCanYears")%>"></td>
							<td>Duration of Abstinence: <input type=text name=txtChewingQuit size=20 maxlength=50 value="<%=objRS("ChewingQuit")%>"></td>
						</tr>

						</table>
						<Table border=0 cellpadding="0" cellspacing="1" width="100%">

						<tr><tD bgcolor="#dbdbdb">Recreational Drugs History:</td>
							<td ><input type=text name=txtDrugsHx maxlength=200 size=75 value="<%=objRS("DrugsHx")%>"></td>
						</tr>

						<tr>
							<td width="16%"  bgcolor="#dbdbdb">Other Medical History:</td>
							<td width="84%" ><textarea rows=5 cols=75 maxlength=4000 style="font:10pt Arial" name=txtOtherMed><%=objRS("OtherMedHx")%></textarea></td>
						</tr>

						<tr>
							<td width="16%"  bgcolor="#dbdbdb">Social History:</td>
							<td width="84%" ><textarea rows=2 cols=75 maxlength=4000 style="font:10pt Arial" name=txtSocialHx ><%=objRS("SocialHx")%></textarea></td>
						</tr>

						<tr>
							<td width="16%"  bgcolor="#dbdbdb">Family History:</td>
							<td width="84%" ><textarea rows=2 cols=75 maxlength=4000 style="font:10pt Arial" name=txtFamilyHx ><%=objRS("FamilyHx")%></textarea></td>
						</tr>

						<tr>
							<td width="16%"  bgcolor="#dbdbdb">Employment/Education History:</td>
							<td width="84%" ><textarea rows=2 cols=75 maxlength=4000 style="font:10pt Arial" name=txtEmployHx ><%=objRS("EmployHx")%></textarea></td>
						</tr>

						<tr>
							<td bgcolor="#dbdbdb">Medication History:</td>
							<td><textarea rows=5 cols=75 maxlength=4000 style="font:10pt Arial" name=txtMedsHx><%=objRS("MedsHx")%></textarea></td>
						</tr>

						<tr>
							<td bgcolor="#dbdbdb">Comments:</td>
							<td ><textarea rows=4 cols=75 maxlength=4000 style="font:10pt Arial" name=txtAntibioRegimt><%=objRS("AntibioRegimt")%></textarea></td>
						</tr>
					</table>
					<hr>
					<table border=0 cellpadding="0" cellspacing="1" width="100%">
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

