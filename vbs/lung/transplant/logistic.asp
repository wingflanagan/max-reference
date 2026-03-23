<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html>
<head>
<title>MAX</title>
<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
</head>
<body bgcolor=white>
<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
<script language="javascript">
function DropDownChanged(objValue,objField) {
  if (objValue == "Other") {
    document.getElementById(objField).style.display = "block";
    document.getElementById(objField).select();
    document.getElementById(objField).focus();
  }
  else {
    document.getElementById(objField).value = "";
    document.getElementById(objField).style.display = "none";
  }
}
</script>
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
					Dim maxnum
					Dim oConn
					Dim oRS1
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim objParm4
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim surgeonFound
					Function sqlStr(str)
						sqlStr = Replace(Replace(str,"'","''"),CHR(34),"&quot;")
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
					objCmd2.CommandText = "qLungpagePatientInfoReferral"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.Form("txtRefID")&""&Request.QueryString ("Referral")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					%>
		<table border="0" cellpadding="0" cellspacing="0">
		<tr>
				<td valign="top" width="597">
					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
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
' * Step2: Display the Organ Matching data of a selected Lung Recipient from scroll bar
' *******************************************************************************************************

				If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE LungTransplants SET "

					'Add the value to the SQL string
					strSQL = strSQL & " TxDate = '" & Cstr(Request.Form("txtTxDate")) & "'"
					strSQL = strSQL & ", CutTime = '"& Cstr(Request.Form("txtCutTime")) & "'"
					strSQL = strSQL & ", LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", WaitingDays = '"& Cstr(Request.Form("txtWaitingDays")) & "'"
					strSQL = strSQL & ", LungType = '"& Cstr(Request.Form("txtLungType")) & "'"
					strSQL = strSQL & ", OtherTx = '"& Cstr(Request.Form("txtOtherTx")) & "'"
					strSQL = strSQL & ", OtherOrgan = '"& Cstr(Request.Form("txtOtherOrgan")) & "'"
					If Len(Request.Form("txtAdmitDate"))=0 Then
						strSQL = strSQL & ", AdmitDate = Null"
					Else
						strSQL = strSQL & ", AdmitDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtAdmitDate")) & "'"
					End If
					If Len(Request.Form("txtDischargeDate"))=0 Then
						strSQL = strSQL & ", DischargeDate = Null"
					Else
						strSQL = strSQL & ", DischargeDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtDischargeDate")) & "'"
					End If
					strSQL = strSQL & ", Transferred = '"& Cstr(Request.Form("txtTransferred")) & "'"
					strSQL = strSQL & ", Hosp90DaysPrior = '"& Cstr(Request.Form("txtHosp90DaysPrior")) & "'"
					If Len(Request.Form("txtOtherAdmitDate"))=0 Then
						strSQL = strSQL & ", OtherAdmitDate = Null"
					Else
						strSQL = strSQL & ", OtherAdmitDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtOtherAdmitDate")) & "'"
					End If

					If Request.Form("cboSurgeon1ID") = "Other" Then
						strSQL = strSQL & ", Surgeon1Other = '" & sqlStr(Request.Form("Surgeon1Other")) & "'"
					Else
						strSQL = strSQL & ", Surgeon1Other = ''"
					End If
					strSQL = strSQL & ", Surgeon1ID = '" & Request.Form("cboSurgeon1ID") & "'"
					If Request.Form("txtAttendingPresent") = 1 Then
					strSQL = strSQL & ", AttendingPresent = 1 "
					Else
					strSQL = strSQL & ", AttendingPresent = 0 "
					End If

					strSQL = strSQL & ", Surgeon2ID = '" &Cstr(Request.Form("cboSurgeon2ID")) & "'"
					If Request.Form("txtScrubbed1") = 1 Then
					strSQL = strSQL & ", Scrubbed1 = 1 "
					Else
					strSQL = strSQL & ", Scrubbed1 = 0 "
					End If
					strSQL = strSQL & ", Surgeon2ID2 = '" &Cstr(Request.Form("cboSurgeon2ID2")) & "'"
					If Request.Form("txtScrubbed2") = 1 Then
					strSQL = strSQL & ", Scrubbed2 = 1 "
					Else
					strSQL = strSQL & ", Scrubbed2 = 0 "
					End If
					strSQL = strSQL & ", Surgeon2ID3 = '" &Cstr(Request.Form("cboSurgeon2ID3")) & "'"
					If Request.Form("txtScrubbed3") = 1 Then
					strSQL = strSQL & ", Scrubbed3 = 1 "
					Else
					strSQL = strSQL & ", Scrubbed3 = 0 "
					End If
					strSQL = strSQL & ", ResidentName = '"& Cstr(Request.Form("txtResidentName")) & "'"
					strSQL = strSQL & ", OtherSurgeon = '"& Cstr(Request.Form("txtOtherSurgeon")) & "'"

					If Len(Request.Form("txtcmHeight"))=0 Then
						strSQL = strSQL & ", TxHeight = Null"
					Else
						strSQL = strSQL & ", TxHeight = "& CInt(Request.Form("txtcmHeight"))
					End If


					If Len(Request.Form("txtkgWeight"))=0 Then
						strSQL = strSQL & ", TxWeight = Null"
					Else
						strSQL = strSQL & ", TxWeight = "& CDbl(Request.Form("txtkgWeight"))
					End If
					strSQL = strSQL & ", RecipientCat = '"& Cstr(Request.Form("txtRecipientCat")) & "'"
					strSQL = strSQL & ", MalignancyListTx = '"& Cstr(Request.Form("txtMalignancyListTx")) & "'"
					strSQL = strSQL & ", MalignancyType = '"& Cstr(Request.Form("txtMalignancyType")) & "'"
					strSQL = strSQL & ", MalignancySpecify = '"& Cstr(Request.Form("txtMalignancySpecify")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (TxID =" & Request.QueryString("Tx")&") "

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

					If (Request.Form("txtLungType") = "Right Cadaveric" Or Request.Form("txtLungType") = "Left Cadaveric") And (Request.Form("oldLungType") = "" Or Request.Form("oldLungType") = "Bilateral Cadaveric") Then
						sendMail Session("user_id")&"@uw.edu","uwlungtx@uw.edu,edlease@uw.edu,arich@uw.edu",Session("user_id")&"@uw.edu","Single Lung Recipient "&objRS2("LastName")&", "&objRS2("FirstName")&" (U"&Replace(objRS2("HospitalNum"),"-","")&")",objRS2("LastName")&", "&objRS2("FirstName")&" (U"&Replace(objRS2("HospitalNum"),"-","")&") is a single lung transplant recipient.  Please determine need for annual lung cancer screening."
					End If

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE OtherProc SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", Attending1 = '"&Cstr(Request.Form("cboSurgeon1ID"))&"'"
					strSQL = strSQL & ", Attending2 = '"&Cstr(Request.Form("cboSurgeon2ID"))&"'"
					strSQL = strSQL & ", Residents = '"&Cstr(Request.Form("txtResidentName"))&"'"
					strSQL = strSQL & ", Assistant = '"&Cstr(Request.Form("txtOtherSurgeon"))&"'"
					'Set the Where clause
					strSQL = strSQL & " Where (PatientID="&Request.QueryString("ID")&" and ServiceDate='"&Request.Form("txtTxDate")&"') "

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
					objCmd3.CommandText = "qLungTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTransplant"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form onsubmit="return formvalidation(this)" action="logistic.asp?Referral=<%=Request.QueryString ("Referral")&""&Request.Form("txtRefID")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=objRS("TxID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td ><p><font face="Arial Black">Transplant(s) Perform</font></p></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Date of Service: <font color="Red">*</font></td>
							<td><input type=text name=txtTxDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("TxDate")%>></td>
							<td bgcolor="#dbdbdb">Total waiting days:</td>
							<td><input type=text name=txtWaitingDays maxlength=10 size=10 value=<%=objRS("WaitingDays")%>></td>

						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Cut Time:</td>
							<td><input type=text name=txtCutTime  maxlength=10 size=10 value="<%=objRS("CutTime")%>" ></td>
							<td ></td>
							<td></td>
						</tr>
						<tr><td width="20%"></td>
							<td width="20%"></td>
							<td width="23%"></td>
							<td width="20%"></td>
							<td width="17%"></td>
						</tr>
						<tr><td ></td>
							<td colspan="2" bgcolor="#dbdbdb">Lung  Transplanted: <Select name=txtLungType>
											<Option value="" <% If objRS("LungType")="" Then Response.Write "Selected"%>>
											<Option value="Bilateral Cadaveric" <% If objRS("LungType")="Bilateral Cadaveric" Then Response.Write "Selected"%>>Bilateral Cadaveric
											<Option value="Right Cadaveric" <% If objRS("LungType")="Right Cadaveric" Then Response.Write "Selected"%>>Right Cadaveric
											<Option value="Left Cadaveric" <% If objRS("LungType")="Left Cadaveric" Then Response.Write "Selected"%>>Left Cadaveric
											</Select></td>
							<td colspan="2"><input type=hidden name=oldLungType value='<%=objRS("LungType")%>'></td>
						</tr>
						<tr></tr>

						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb" >Other organs transplanted?
							<input type=radio name=txtOtherTx value="Yes" <% If objRS("OtherTx")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtOtherTx value="No" <% If objRS("OtherTx")="No" Then Response.Write "CHECKED"%>> No</td>
							<td colspan="2" bgcolor="#dbdbdb" align="right" >If Yes, what
							<Select name=txtOtherOrgan>
											<Option <% If objRS("OtherOrgan")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("OtherOrgan")="Liver" Then Response.Write "Selected"%>>Liver
											<Option <% If objRS("OtherOrgan")="Heart" Then Response.Write "Selected"%>>Heart
											<Option <% If objRS("OtherOrgan")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <% If objRS("OtherOrgan")="Pancreas" Then Response.Write "Selected"%>>Pancreas
											<Option <% If objRS("OtherOrgan")="Small bowel" Then Response.Write "Selected"%>>Small bowel
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Hospital admission date:<font color="Red">*</font>
							<input type=text name=txtAdmitDate size=13 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("AdmitDate")%>></td>
							<td colspan="2" bgcolor="#dbdbdb">Discharge date:
							<input type=text name=txtDischargeDate size=13 onBlur="validate_date(this,'Discharge Date')" maxlength=10 value=<%=objRS("DischargeDate")%>></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Was patient hospitalized during the last 90 days prior to tx?</td>
							<td colspan="2"><input type=radio name=txtHosp90DaysPrior value="Yes" <% If objRS("Hosp90DaysPrior")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtHosp90DaysPrior value="No" <% If objRS("Hosp90DaysPrior")="No" Then Response.Write "CHECKED"%>> No
							<input type=radio name=txtHosp90DaysPrior value="Unk" <% If objRS("Hosp90DaysPrior")="Unk" Then Response.Write "CHECKED"%>> Unk</td>


						</tr>

						<tr></tr>
						<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Was patient transferred from another hospital for tx?</td>
							<td ><input type=radio name=txtTransferred value="Yes" <% If objRS("Transferred")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtTransferred value="No" <% If objRS("Transferred")="No" Then Response.Write "CHECKED"%>> No</td>

						</tr>
						<tr></tr>
						<tr><td ></td>
							<td colspan="3" align="right" bgcolor="#dbdbdb">If Yes, date of admission to other hospital:</td>
							<td ><input type=text name=txtOtherAdmitDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("OtherAdmitDate")%>></td>

						</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
							<td ><p><font face="Arial Black">Surgical Team</font></p></td>
							<td  bgcolor="#dbdbdb"><font color="Purple">Attending Surgeon</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from LungAttendings WHERE Surgeon = 1 ORDER BY Name", Oconn, 1, 3
							%>
							<td><select name=cboSurgeon1ID onchange="DropDownChanged(this.value,'Surgeon1Other')">
							<option></option>
							<%
							Do While Not objRS3.EOF%>
								<option value="<%=objRS3("UPIN")%>"
								<%If objRS("Surgeon1ID") = objRS3("UPIN") Then
									Response.Write "Selected"
									surgeonFound = True
								End If%>
								><%=objRS3("Name")%></option>
								<%objRS3.MoveNext
							Loop
							objRS3.Close
							Set objRS3 = Nothing
							If surgeonFound Then%>
								<option value="Other">Other</Select><br><input type=text name="Surgeon1Other" size=15 maxlength=50 id="Surgeon1Other" style="display:none">
							<%Else%>
								<option value="Other" Selected>Other</Select><br><input type=text name="Surgeon1Other" size=15 maxlength=50 id="Surgeon1Other" value="<%=objRS("Surgeon1Other")%>" style="display:block">
							<%End If%>
							</td><td colspan="2">
							<input type=radio name=txtAttendingPresent value=1 <% If objRS("AttendingPresent") Then Response.Write "CHECKED"%> ID="Radio1"> Present and
							<input type=radio name=txtAttendingPresent value=0 <% If objRS("AttendingPresent")=False Then Response.Write "CHECKED"%> ID="Radio2"> immediately available for this operation including the key and critical portions</td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td  bgcolor="#dbdbdb">Assistant Surgeons</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from LungAttendings WHERE Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboSurgeon2ID ID="Select4">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Surgeon2ID")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td colspan="2"><input type=checkbox name="txtScrubbed1" value=1 <%if objRS("Scrubbed1") then Response.Write "CHECKED"%> ID="Checkbox2">Assisted due to lack of qualified resident</td>
						</tr>
						<tr>
							<td ></td>
							<td ></td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from LungAttendings WHERE Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboSurgeon2ID2 ID="Select5">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Surgeon2ID2")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td colspan="2"><input type=checkbox name="txtScrubbed2" value=1 <%if objRS("Scrubbed2") then Response.Write "CHECKED"%> ID="Checkbox3">Assisted due to lack of qualified resident</td>

						</tr>
						<tr>
							<td ></td>
							<td ></td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from LungAttendings WHERE Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboSurgeon2ID3 ID="Select6">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Surgeon2ID3")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td colspan="2"><input type=checkbox name="txtScrubbed3" value=1 <%if objRS("Scrubbed3") then Response.Write "CHECKED"%> ID="Checkbox4">Assisted due to lack of qualified resident</td>

						</tr>
						<tr></tr>
						<tr>
							<td width="20%"></td>
							<td width="20%" bgcolor="#dbdbdb">Resident Name</td>
							<td width="20%"><input type=text name="txtResidentName" maxlength=50 size=15 value="<%=objRS("ResidentName")%>" ID="Text1"></td>
							<td width="20%" bgcolor="#dbdbdb">Other Name</td>
							<td width="20%"><input type=text name="txtOtherSurgeon" maxlength=50 size=15 value="<%=objRS("OtherSurgeon")%>" ID="Text2"></td>
						</tr>

					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="20%"><p><font face="Arial Black">Recipient Info</font></p></td>
							<td colspan="4" bgcolor="#dbdbdb"><font color="Purple"><font color="Purple">Recipient Category:
							<Select name=txtRecipientCat>
											<Option <% If objRS("RecipientCat")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("RecipientCat")="Lung Transplant Alone" Then Response.Write "Selected"%>>Lung Transplant Alone
											<Option <% If objRS("RecipientCat")="Simultaneous Lung Heart" Then Response.Write "Selected"%>>Simultaneous Lung Heart
											<Option <% If objRS("RecipientCat")="Simultaneous Lung Liver" Then Response.Write "Selected"%>>Simultaneous Lung Liver
											<Option <% If objRS("RecipientCat")="Simultaneous Lung Kidney" Then Response.Write "Selected"%>>Simultaneous Lung Kidney
											</Select></td>
						</tr>
						<tr></tr>
						<tr>
							<td width="20%"></td>
							<td width="16%" bgcolor="#dbdbdb"><font color="Purple">Height:</td>
							<td width="29%"><input type=text name=txtcmHeight size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%=objRS("TxHeight")%>>cm.</td>
							<td bgcolor="#dbdbdb" width="18%"><font color="Purple">Weight:</td>
							<td width="17%"><input type=text name=txtkgWeight size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%If Len(objRS("TxWeight"))>0 Then Response.Write Round(objRS("TxWeight"),1)%>>kg.</td>

						</tr>

					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td width="20%"><p><font face="Arial Black">Risk Factors</font></p></td>
							<td width="25%" bgcolor="#dbdbdb"><font color="Purple">Malignancy between listing and tx</td>
							<td width="55%"><input type=radio name=txtMalignancyListTx value="Yes" <% If objRS("MalignancyListTx")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtMalignancyListTx value="No" <% If objRS("MalignancyListTx")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtMalignancyListTx value="Unk" <% If objRS("MalignancyListTx")="Unk" Then Response.Write "CHECKED"%>> Unk
							<font color="Purple">If Yes, type: </font><Select name=txtMalignancyType>
											<Option <% If objRS("MalignancyType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MalignancyType")="Skin Melanoma" Then Response.Write "Selected"%>>Skin Melanoma
											<Option <% If objRS("MalignancyType")="Skin Non-Melanoma" Then Response.Write "Selected"%>>Skin Non-Melanoma
											<Option  <% If objRS("MalignancyType")="CNS Tumor" Then Response.Write "Selected"%>>CNS Tumor
											<Option  <% If objRS("MalignancyType")="Genitourinary" Then Response.Write "Selected"%>>Genitourinary
											<Option  <% If objRS("MalignancyType")="Breast" Then Response.Write "Selected"%>>Breast
											<Option <% If objRS("MalignancyType")="Thyroid" Then Response.Write "Selected"%>>Thyroid
											<Option  <% If objRS("MalignancyType")="Tongue/Throat/Larynx" Then Response.Write "Selected"%>>Tongue/Throat/Larynx
											<Option  <% If objRS("MalignancyType")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("MalignancyType")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
											<Option  <% If objRS("MalignancyType")="Liver" Then Response.Write "Selected"%>>Liver
											<Option  <% If objRS("MalignancyType")="Other, specify" Then Response.Write "Selected"%>>Other, specify
											</Select>
							<font color="Purple">Specify:<input type=text name="txtMalignancySpecify" size=15 value="<%=objRS("MalignancySpecify")%>"></td>
						</tr>

					</table>
					<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
								<td>
								<%If FullAccess  then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
                            <td><form target="report"  action="../reports/letterTxedMD.asp?Tx=<%=objRS("TxID")%>" method=post name=frmDisplay ID="Form2">
					<input type=submit name=btnSubmit value="Preview Letter to MD" ></form></td>
						</tr>
					</table>

				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing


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

