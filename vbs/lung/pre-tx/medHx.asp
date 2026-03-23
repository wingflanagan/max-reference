<%Option Explicit%>
<html>
	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
	<body bgcolor=white>
	<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
	<script language="javascript">
	function DropDownChanged(objValue) {
  		if (objValue == "CYSTIC FIBROSIS") {
    		document.getElementById("cf").style.display = "table-row";
  		}
  		else {
    		document.getElementById("cf").style.display = "none";
  		}
  		if (objValue == "IDIOPATHIC INTERSTITIAL PNEUMONIA") {
    		document.getElementById("iip").style.display = "table-row";
  		}
  		else {
    		document.getElementById("iip").style.display = "none";
  		}
	}
</script>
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
					Dim adParamInput
					Dim cmHeight,ftHeight,inHeight,kgWeight,lbsWeight,goalKgWeight,goalLbsWeight
					Dim dxFound,oldCF
					Function newstr(str)
						newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Function isBlank(str)
						If Len(str) = 0 Then
							isBlank = "null"
						Else
							isBlank = str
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

					FullAccess= UserRS("LungFullAccess")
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
					strSQL = "UPDATE PreTxLungClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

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

					goalKgWeight = Request.Form("goalKgWeight")
					goalLbsWeight = Request.Form("goalLbsWeight")

					If Len(goalKgWeight) > 0 And goalKgWeight <> Request.Form("oldGoalKgWeight") Then
					  goalLbsWeight = CDbl(goalKgWeight*2.2)
					  strSQL = strSQL & ", goalKgWeight = " & goalKgWeight
					  strSQL = strSQL & ", goalLbsWeight = " & goalLbsWeight
					ElseIf Len(goalLbsWeight) > 0 And goalLbsWeight <> Request.Form("oldGoalLbsWeight") Then
					  goalKgWeight = CDbl(goalLbsWeight/2.2)
					  strSQL = strSQL & ", goalKgWeight = " & goalKgWeight
					  strSQL = strSQL & ", goalLbsWeight = " & goalLbsWeight
					ElseIf Len(goalKgWeight) = 0 And Len(goalLbsWeight) = 0 Then
					  strSQL = strSQL & ", goalKgWeight = Null"
					  strSQL = strSQL & ", goalLbsWeight = Null"
					End If

					If Len(goalKgWeight) > 0 And Len(cmHeight) > 0 Then
					  strSQL = strSQL & ", goalBMI = " & CDbl(goalKgWeight/cmHeight/cmHeight*10000)
					ElseIf Len(goalLbsWeight) > 0 And Len(ftHeight) > 0 Then
					  strSQL = strSQL & ", goalBMI = " & CDbl((goalLbsWeight*703)/((ftHeight*12+inHeight)*(ftHeight*12+inHeight)))
					Else
					  strSQL = strSQL & ", goalBMI = Null"
					End If
					strSQL = strSQL & ", waistCirc = '" & Request.Form("waistCirc") & "'"
					strSQL = strSQL & ", T12MuscleArea = " & isBlank(Request.Form("T12MuscleArea"))
					strSQL = strSQL & ", T12MuscleAttn = " & isBlank(Request.Form("T12MuscleAttn"))
					strSQL = strSQL & ", L1MuscleArea = " & isBlank(Request.Form("L1MuscleArea"))
					strSQL = strSQL & ", L1MuscleAttn = " & isBlank(Request.Form("L1MuscleAttn"))
					strSQL = strSQL & ", PrimDx = '" &Cstr(newstr(Request.Form("txtPrimDx"))) & "'"
					strSQL = strSQL & ", PrimDxSpecify = '" &Cstr(newstr(Request.Form("txtPrimDxSpecify"))) & "'"
					strSQL = strSQL & ", Diabetes = '"& Cstr(Request.Form("txtDiabetes")) & "'"
					strSQL = strSQL & ", PHTN = '" &Cstr(Request.Form("txtPHTN")) & "'"
					strSQL = strSQL & ", CAD = '" &Cstr(Request.Form("txtCAD")) & "'"
					strSQL = strSQL & ", Arrhythmia = '" &Cstr(Request.Form("txtArrhythmia")) & "'"
					strSQL = strSQL & ", PreventArrhythmia = '" &Cstr(Request.Form("txtPreventArrhythmia")) & "'"
					strSQL = strSQL & ", Osteoporosis = '" &Cstr(Request.Form("txtOsteoporosis")) & "'"
					strSQL = strSQL & ", MI = '" &Cstr(Request.Form("txtMI")) & "'"
					strSQL = strSQL & ", Dyslipidemia = '" &Cstr(Request.Form("txtDyslipidemia")) & "'"
					strSQL = strSQL & ", SleepApnea = '" &Cstr(Request.Form("txtSleepApnea")) & "'"
					strSQL = strSQL & ", Depression = '" &Cstr(Request.Form("txtDepression")) & "'"
					strSQL = strSQL & ", Pneumothoraces = '" &Cstr(Request.Form("txtPneumothoraces")) & "'"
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
					strSQL = strSQL & ", CompressionFx= '" &Cstr(Request.Form("txtCompressionFx")) & "'"
					strSQL = strSQL & ", SiteFx = '" &Cstr(Request.Form("txtSiteFx")) & "'"
					strSQL = strSQL & ", Malignancy = '" &Cstr(Request.Form("txtMalignancy")) & "'"
					strSQL = strSQL & ", TypeMalignancy = '" &Cstr(Request.Form("txtTypeMalignancy")) & "'"
					strSQL = strSQL & ", DialysisType = '"& Cstr(Request.Form("txtDialysis")) & "'"
					strSQL = strSQL & ", PepticUlcer = '" &Cstr(Request.Form("txtUlcer")) & "' "
					strSQL = strSQL & ", AnginaCAD = '" &Cstr(Request.Form("txtAngina")) & "'"
					strSQL = strSQL & ", SysHypertension = '" &Cstr(Request.Form("txtSysHTN")) & "'"
					strSQL = strSQL & ", CVD = '" &Cstr(Request.Form("txtCVD")) & "'"
					strSQL = strSQL & ", PVD = '" &Cstr(Request.Form("txtPVD")) & "'"
					strSQL = strSQL & ", NewSocialHx = '" &Cstr(newstr(Request.Form("txtNewSocialHx"))) & "'"
					strSQL = strSQL & ", FamilyHx = '" &Cstr(newstr(Request.Form("txtFamilyHx"))) & "'"
					strSQL = strSQL & ", EmployHx = '" &Cstr(newstr(Request.Form("txtEmployHx"))) & "'"
					strSQL = strSQL & ", Pregnancy = '" &Cstr(newstr(Request.Form("txtPregnancy"))) & "'"
					strSQL = strSQL & ", Transfusion = '" &Cstr(newstr(Request.Form("txtTransfusion"))) & "'"
					strSQL = strSQL & ", HxIllness = '" &Cstr(newstr(Request.Form("txtHxIllness"))) & "'"
					strSQL = strSQL & ", MedsHx = '" &Cstr(newstr(Request.Form("txtMedsHx"))) & "'"
					strSQL = strSQL & ", AntibioRegimt = '" &Cstr(newstr(Request.Form("txtAntibioRegimt"))) & "'"
					If Len(Request.Form("iipAIP")) = 1 Then
					  strSQL = strSQL & ",iipAIP = 1"
					Else
					  strSQL = strSQL & ",iipAIP = 0"
					End If
					If Len(Request.Form("iipBOOP")) = 1 Then
					  strSQL = strSQL & ",iipBOOP = 1"
					Else
					  strSQL = strSQL & ",iipBOOP = 0"
					End If
					If Len(Request.Form("iipDIP")) = 1 Then
					  strSQL = strSQL & ",iipDIP = 1"
					Else
					  strSQL = strSQL & ",iipDIP = 0"
					End If
					If Len(Request.Form("iipIPF")) = 1 Then
					  strSQL = strSQL & ",iipIPF = 1"
					Else
					  strSQL = strSQL & ",iipIPF = 0"
					End If
					If Len(Request.Form("iipNIP")) = 1 Then
					  strSQL = strSQL & ",iipNIP = 1"
					Else
					  strSQL = strSQL & ",iipNIP = 0"
					End If
					If Len(Request.Form("iipLIP")) = 1 Then
					  strSQL = strSQL & ",iipLIP = 1"
					Else
					  strSQL = strSQL & ",iipLIP = 0"
					End If
					If Len(Request.Form("iipRB")) = 1 Then
					  strSQL = strSQL & ",iipRB = 1"
					Else
					  strSQL = strSQL & ",iipRB = 0"
					End If
					If Request.Form("txtPrimDx") = "CYSTIC FIBROSIS" Then
					  If Request.Form("txtCF") = "Y" Then
					    strSQL = strSQL & ", CF = 1 "
					    If Len(Request.Form("oldCF")) = 0 Then
					      oldCF = False
					    Else
					      oldCF = Request.Form("oldCF")
					    End If
					    If Not oldCF Then
					      oConn.Execute("INSERT INTO LungReminders (PatientID,ReminderDate,Reminder,StudyID)" & _
					      " VALUES ("&Request.QueryString("ID")&",'"&Date&"','Annual Vitamin A/E/D',0)")
					      oConn.Execute("INSERT INTO LungReminders (PatientID,ReminderDate,Reminder,StudyID)" & _
					      " VALUES ("&Request.QueryString("ID")&",'"&Date&"','Colon cancer screening after age 30 and within 2 years after transplant',0)")
					      oConn.Execute("INSERT INTO LungReminders (PatientID,ReminderDate,Reminder,StudyID)" & _
					      " VALUES ("&Request.QueryString("ID")&",'"&Date&"','UWMC CF PATIENT',0)")
					    End If
					  ElseIf Request.Form("txtCF") = "N" Then
					    strSQL = strSQL & ", CF = 0 "
					  Else
					    strSQL = strSQL & ", CF = null "
					  End If
					Else
					  strSQL = strSQL & ", CF = null "
					End If
					If Request.Form("txtHxIllness") <> Request.Form("oldHxIllness") Then
						strSQL = strSQL & ",HxIllnessUpdBy = '" & Session("user_id") & "',HxIllnessUpdDt = '" & Now() & "'"
					End If
					If Request.Form("txtNewSocialHx") <> Request.Form("oldNewSocialHx") Then
						strSQL = strSQL & ",NewSocialHxUpdBy = '" & Session("user_id") & "',NewSocialHxUpdDt = '" & Now() & "'"
					End If
					If Request.Form("txtFamilyHx") <> Request.Form("oldFamilyHx") Then
						strSQL = strSQL & ",FamilyHxUpdBy = '" & Session("user_id") & "',FamilyHxUpdDt = '" & Now() & "'"
					End If
					If Request.Form("txtEmployHx") <> Request.Form("oldEmployHx") Then
						strSQL = strSQL & ",EmployHxUpdBy = '" & Session("user_id") & "',EmployHxUpdDt = '" & Now() & "'"
					End If
					If Request.Form("txtMedsHx") <> Request.Form("oldMedsHx") Then
						strSQL = strSQL & ",MedsHxUpdBy = '" & Session("user_id") & "',MedsHxUpdDt = '" & Now() & "'"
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
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Exec qLungPreTxClinical @IDReferral = " & Request.QueryString("Referral"), oConn, 1, 3

					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select PatientID from PreTxLungClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into PreTxLungClinical (PatientID, ReferralID) Values (" &CStr(Request.QueryString("ID")) & ", " &CStr(Request.QueryString("Referral")) & ")"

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

					End If
					oRS1.Close
					Set oRS1 = Nothing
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
							<td align="right" bgcolor="#dbdbdb" nowrap><b>Diagnosis:</td>
							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from LungDiagnosis", Oconn, 1, 3
							%>
							<td colspan="2"><select name=txtPrimDx style="font:10pt Arial" onchange="DropDownChanged(this.value)">
							<option></option>
							<%
							dxFound = False
							Do While Not objRS1.EOF%>
								<option value="<%=objRS1("LDx")%>"
								<%If objRS("PrimDx")=objRS1("LDx") Then
									Response.Write " selected"
									dxFound = True
								End If%>><%=objRS1("LDx")%></option>
								<%objRS1.MoveNext
							Loop
							objRS1.Close
							Set objRS1 = Nothing
							If Not dxFound And Len(objRS("PrimDx")) > 0 Then
								Response.Write "<option value='"&objRS("PrimDx")&"' selected>"&objRS("PrimDx")&"</option>"
							End If%>
							</select></td>
						</tr>
						<%If objRS("PrimDx") = "IDIOPATHIC INTERSTITIAL PNEUMONIA" Then
							Response.Write "<tr valign=baseline id='iip' style='display:table-row'>"
						Else
							Response.Write "<tr valign=baseline id='iip' style='display:none'>"
						End If%>
									<td align="right" bgcolor="#dbdbdb" nowrap>IIP Disease Entities:</td>
									<td colspan="2" nowrap>
									<input type=checkbox name=iipAIP value=1 <%If objRS("iipAIP") Then Response.Write "checked"%>>Acute interstitial pneumonia<br>
									<input type=checkbox name=iipBOOP value=1 <%If objRS("iipBOOP") Then Response.Write "checked"%>>Cryptogenic organizing pneumonia / Bronchiolitis obliterans with organizing pneumonia (BOOP)<br>
									<input type=checkbox name=iipDIP value=1 <%If objRS("iipDIP") Then Response.Write "checked"%>>Desquamative interstitial pneumonia<br>
									<input type=checkbox name=iipIPF value=1 <%If objRS("iipIPF") Then Response.Write "checked"%>>Idiopathic pulmonary fibrosis (IPF)<br>
									<input type=checkbox name=iipNIP value=1 <%If objRS("iipNIP") Then Response.Write "checked"%>>Nonspecific interstitial pneumonia<br>
									<input type=checkbox name=iipLIP value=1 <%If objRS("iipLIP") Then Response.Write "checked"%>>Lymphocytic interstitial pneumonia (LIP)<br>
									<input type=checkbox name=iipRB value=1 <%If objRS("iipRB") Then Response.Write "checked"%>>Respiratory bronchiolitis-associated interstitial lung disease
									</td>
						</tr>

						<tr>
									<td align="right" bgcolor="#dbdbdb">Specify:</td>
									<td colspan="2"><input type=text name=txtPrimDxSpecify maxlength=1000 size=70 value="<%=objRS("PrimDxSpecify")%>"></td>
						</tr>
						<%If objRS("PrimDx") = "CYSTIC FIBROSIS" Then
							Response.Write "<tr valign=baseline id='cf' style='display:table-row'>"
						Else
							Response.Write "<tr valign=baseline id='cf' style='display:none'>"
						End If%>
									<td align="right" bgcolor="#dbdbdb" nowrap>UWMC CF Patient?</td>
									<td><input type=radio name=txtCF value=Y <%If objRS("CF") Then Response.Write "checked"%>>Yes
									<input type=radio name=txtCF value=N <%If Not objRS("CF") Then Response.Write "checked"%>>No
									<input type=hidden name=oldCF value="<%=objRS("CF")%>"></td>
						</tr>
						<tr valign=top>
									<td align="right" bgcolor="#dbdbdb" nowrap>Hx of Present Illness:</td>
									<td colspan="2"><textarea rows=15 cols=100 style="font:8pt Arial" name=txtHxIllness><%=objRS("HxIllness")%></textarea>
									<input type=hidden name=oldHxIllness value="<%=objRS("HxIllness")%>">
									<%If Len(objRS("HxIllnessUpdBy")) > 0 Then Response.Write "<br><font size=1>"&objRS("HxIllnessUpdBy")&" "&objRS("HxIllnessUpdDt")%>
									</td>
						</tr>
						</Table>
						<hr>
					<Table border=0 cellpadding="0" cellspacing="1">
						<tr>
							<td width=200><font face="Arial Black">Body Habitus</font></td>
							<td width=150 bgcolor="#dbdbdb">Height:</td>
							<td><input type=text name=txtCmHeight maxlength=6 size=5 value="<%=objRS("cmHeight")%>" onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">cm
							&nbsp;&nbsp;<input type=text name=txtFtHeight maxlength=6 size=2 value="<%=objRS("ftHeight")%>" onkeyup="this.value=this.value.replace(/\D/g,'')">ft
							&nbsp;&nbsp;<input type=text name=txtInHeight maxlength=6 size=2 value="<%=objRS("inHeight")%>" onkeyup="this.value=this.value.replace(/\D/g,'')">in
							<input type=hidden name=oldCmHeight value="<%=objRS("cmHeight")%>">
							<input type=hidden name=oldFtHeight value="<%=objRS("ftHeight")%>">
							<input type=hidden name=oldInHeight value="<%=objRS("inHeight")%>"></td>
						</tr>

						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Weight:</td>
							<td><input type=text name=txtKgWeight maxlength=6 size=5 value="<%If Len(objRS("kgWeight")) > 0 Then Response.Write Round(objRS("kgWeight"),2)%>" onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">kg
							&nbsp;&nbsp;<input type=text name=txtLbsWeight maxlength=6 size=5 value="<%=objRS("LbsWeight")%>" onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">lbs
							<input type=hidden name=oldKgWeight value="<%=objRS("kgWeight")%>">
							<input type=hidden name=oldLbsWeight value="<%=objRS("lbsWeight")%>"></td>
						</tr>
						<%If objRS("BMI") > 0 Then%>
							<tr><td></td><td bgcolor="#dbdbdb">BMI:</td><td><%=Round(objRS("BMI"),2)%></td></tr>
						<%End If%>

						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Height/Weight Eval Date:</td>
							<td><input type=text name=txtHeightWeightDate onBlur="validate_date(this,'Eval Date')" maxlength=10 size=10 value=<%=objRS("HeightWeightDate")%>></td>
						</tr>

					  <%If Len(objRS("cmHeight")) > 0 Then%>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Ideal Body Weight:</td>
							<td><%=Round(objRS("IdealBodyWeight"),2)%> kg</td>
						</tr>

						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Max Allowance Weight:</td>
							<td><%=Round(objRS("MaxAllowWeight"),2)%> kg</td>

						</tr>

						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Min Allowance Weight:</td>
							<td><%=Round(objRS("MinAllowWeight"),2)%> kg</td>

						</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb" nowrap>Goal Weight:</td>
							<td><input type=text name=goalKgWeight maxlength=6 size=5 value="<%If Len(objRS("goalKgWeight")) > 0 Then Response.Write Round(objRS("goalKgWeight"),2)%>" onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">kg
							&nbsp;&nbsp;<input type=text name=goalLbsWeight maxlength=6 size=5 value="<%=objRS("goalLbsWeight")%>" onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">lbs
							<input type=hidden name=oldGoalKgWeight value="<%=objRS("goalKgWeight")%>">
							<input type=hidden name=oldGoalLbsWeight value="<%=objRS("goalLbsWeight")%>"></td>
						</tr>
						<%If objRS("goalBMI") > 0 Then%>
							<tr><td></td><td bgcolor="#dbdbdb">Goal BMI:</td><td><%=Round(objRS("goalBMI"),2)%></td></tr>
						<%End If%>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb" nowrap>Waist Circ:</td>
							<td><input type=text name=waistCirc maxlength=10 size=5 value="<%=objRS("waistCirc")%>" onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">cm</td>
						</tr>
					  <%End If%>
					</table>
					<hr>
					<!--Table border=0 cellpadding="0" cellspacing="1">
						<tr><td width=200><font face="Arial Black">Sarcopenia Measurement</td><td colspan=2><font face="Arial Black">Normal Muscle Area > 2000 mm2 / Attenuation 35-50 HU</td></tr>
						<tr><td></td><td width=150 bgcolor="#dbdbdb">T12 Muscle Area:</td><td><input type=text name=T12MuscleArea maxlength=6 size=5 value="<%=objRS("T12MuscleArea")%>" onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">mm2</td></tr>
                        <tr><td></td><td bgcolor="#dbdbdb">T12 Muscle Attenuation:</td><td><input type=text name=T12MuscleAttn maxlength=6 size=5 value="<%=objRS("T12MuscleAttn")%>" onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">HU</td></tr>
						<tr><td></td><td bgcolor="#dbdbdb">L1 Muscle Area:</td><td><input type=text name=L1MuscleArea maxlength=6 size=5 value="<%=objRS("L1MuscleArea")%>" onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">mm2</td></tr>
                        <tr><td></td><td bgcolor="#dbdbdb">L1 Muscle Attenuation:</td><td><input type=text name=L1MuscleAttn maxlength=6 size=5 value="<%=objRS("L1MuscleAttn")%>" onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">HU</td></tr>
					</table-->
						<Table border=0 cellpadding="0" cellspacing="1" width="100%">
						<tr><td><p><font face="Arial Black">Clinical Info</font></p></td>
							<td></td>
						</tr>
						<tr>
							<td  bgcolor="#dbdbdb">Alcohol History:</td>
							<td  ><input type=text name=txtAlcoholHx maxlength=200 size=75 style="font:8pt Arial" value="<%=objRS("AlcoholHx")%>"></td>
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
							<td>If Yes, # of Can per Year: <input type=text name=txtChewingCanYears size=10 value="<%=objRS("ChewingCanYears")%>"></td>
							<td>Duration of Abstinence: <input type=text name=txtChewingQuit size=20 value="<%=objRS("ChewingQuit")%>"></td>
						</tr>

						</table>
						<Table border=0 cellpadding="0" cellspacing="1" width="100%">

						<tr><td nowrap align=right bgcolor="#dbdbdb">Recreational Drugs History:</td>
							<td ><input type=text name=txtDrugsHx maxlength=200 size=75 style="font:8pt Arial" value="<%=objRS("DrugsHx")%>"></td>
						</tr>

						<tr valign=top>
							<td nowrap align=right width="16%"  bgcolor="#dbdbdb">Other Medical History:</td>
							<td width="84%" ><textarea rows=15 cols=100 style="font:8pt Arial" name=txtOtherMed><%=objRS("OtherMedHx")%></textarea></td>
						</tr>

						<tr valign=top>
							<td nowrap align=right width="16%"  bgcolor="#dbdbdb">Social History:</td>
							<td width="84%" ><textarea rows=10 cols=100 style="font:8pt Arial" name=txtNewSocialHx ><%=objRS("NewSocialHx")%></textarea>
							<input type=hidden name=oldNewSocialHx value="<%=objRS("NewSocialHx")%>">
							<%If Len(objRS("NewSocialHxUpdBy")) > 0 Then Response.Write "<br><font size=1>"&objRS("NewSocialHxUpdBy")&" "&objRS("NewSocialHxUpdDt")%>
							</td>
						</tr>

						<tr valign=top>
							<td nowrap align=right width="16%"  bgcolor="#dbdbdb">Family History:</td>
							<td width="84%" ><textarea rows=10 cols=100 style="font:8pt Arial" name=txtFamilyHx ><%=objRS("FamilyHx")%></textarea>
							<input type=hidden name=oldFamilyHx value="<%=objRS("FamilyHx")%>">
							<%If Len(objRS("FamilyHxUpdBy")) > 0 Then Response.Write "<br><font size=1>"&objRS("FamilyHxUpdBy")&" "&objRS("FamilyHxUpdDt")%>
							</td>
						</tr>

						<tr valign=top>
							<td nowrap align=right width="16%"  bgcolor="#dbdbdb">Employment/Education History:</td>
							<td width="84%" ><textarea rows=10 cols=100 style="font:8pt Arial" name=txtEmployHx ><%=objRS("EmployHx")%></textarea>
							<input type=hidden name=oldEmployHx value="<%=objRS("EmployHx")%>">
							<%If Len(objRS("EmployHxUpdBy")) > 0 Then Response.Write "<br><font size=1>"&objRS("EmployHxUpdBy")&" "&objRS("EmployHxUpdDt")%>
							</td>
						</tr>

						<tr valign=top>
							<td nowrap align=right bgcolor="#dbdbdb">Medication History:</td>
							<td ><textarea rows=20 cols=100 style="font:8pt Arial" name=txtMedsHx ><%=objRS("MedsHx")%></textarea>
							<input type=hidden name=oldMedsHx value="<%=objRS("MedsHx")%>">
							<%If Len(objRS("MedsHxUpdBy")) > 0 Then Response.Write "<br><font size=1>"&objRS("MedsHxUpdBy")&" "&objRS("MedsHxUpdDt")%>
							</td>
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
				<%
				objRS.Close
				Set objRS = Nothing
		End If
		objRS2.Close
		Set objRS2 = Nothing
		oConn.Close
		Set oConn = Nothing
		%>
		</p>
		</td>
		</tr>
		</table>
	</body>
</html>