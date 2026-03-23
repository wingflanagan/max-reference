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


If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ", MedCondition = '"& Cstr(Request.Form("txtMedCondition")) & "'"
					strSQL = strSQL & ", FunctionStatus = '"& Cstr(Request.Form("txtFunctionStatus")) & "'"
					strSQL = strSQL & ", PhyCapacity = '"& Cstr(Request.Form("txtPhyCapacity")) & "'"
					strSQL = strSQL & ", OtherFactors = '"& Cstr(newstr(Request.Form("txtOtherFactors"))) & "'"
					If Len(Request.Form("txtCmHeight"))=0 Then
						strSQL = strSQL & ", inHeight = Null"
						strSQL = strSQL & ", ftHeight = Null"
						strSQL = strSQL & ", cmHeight = Null"
					Else
						strSQL = strSQL & ", cmHeight = "& CLng(Request.Form("txtCmHeight"))
						strSQL = strSQL & ", ftHeight = " &CInt(Fix(Request.Form("txtCmHeight") / 30.48))
						strSQL = strSQL & ", inHeight = " &CInt(((Request.Form("txtCmHeight") /30.48)-Fix(Request.Form("txtCmHeight") / 30.48))*12)

					End If
					If Len(Request.Form("txtKgWeight"))=0 Then
						strSQL = strSQL & ", lbsWeight = Null"
						strSQL = strSQL & ", kgWeight = Null"
						strSQL = strSQL & ", BMI = Null"
					Else
						strSQL = strSQL & ", kgWeight = "& CDbl(Request.Form("txtKgWeight"))
						strSQL = strSQL & ", lbsWeight = " &CInt(Request.Form("txtKgWeight")*2.2)
						If Len(Request.Form("txtCmHeight"))=0 Then
						strSQL = strSQL & ", BMI = Null"
						Else
							strSQL = strSQL & ", BMI = " &CDbl(Request.Form("txtKgWeight")/Request.Form("txtCmHeight")/Request.Form("txtCmHeight")*10000)
						End If
					End If
					strSQL = strSQL & ", FamilyHeartPb = '" &Cstr(Request.Form("txtFamilyHeartPb")) & "'"
					strSQL = strSQL & ", FamilyHeartPbDetail = '" &Cstr(Request.Form("txtFamilyHeartPbDetail")) & "'"
					strSQL = strSQL & ", FamilyAllergy = '" &Cstr(Request.Form("txtFamilyAllergy")) & "'"
					strSQL = strSQL & ", FamilyAllergyDetail = '" &Cstr(Request.Form("txtFamilyAllergyDetail")) & "'"
					strSQL = strSQL & ", FamilyDiabetes = '" &Cstr(Request.Form("txtFamilyDiabetes")) & "'"
					strSQL = strSQL & ", FamilyDiabetesDetail = '" &Cstr(Request.Form("txtFamilyDiabetesDetail")) & "'"
					strSQL = strSQL & ", FamilyCancer = '" &Cstr(Request.Form("txtFamilyCancer")) & "'"
					strSQL = strSQL & ", FamilyCancerDetail = '" &Cstr(Request.Form("txtFamilyCancerDetail")) & "'"
					strSQL = strSQL & ", FamilyBleeding = '" &Cstr(Request.Form("txtFamilyBleeding")) & "'"
					strSQL = strSQL & ", FamilyBleedingDetail = '" &Cstr(Request.Form("txtFamilyBleedingDetail")) & "'"
					strSQL = strSQL & ", FamilyAnesthesiaPb = '" &Cstr(Request.Form("txtFamilyAnesthesiaPb")) & "'"
					strSQL = strSQL & ", FamilyAnesthesiaPbDetail = '" &Cstr(Request.Form("txtFamilyAnesthesiaPbDetail")) & "'"
					strSQL = strSQL & ", FamilyLiverDz = '" &Cstr(Request.Form("txtFamilyLiverDz")) & "'"
					strSQL = strSQL & ", FamilyLiverDzDetail = '" &Cstr(Request.Form("txtFamilyLiverDzDetail")) & "'"
					strSQL = strSQL & ", FamilyRenalDz = '" &Cstr(Request.Form("txtFamilyRenalDz")) & "'"
					strSQL = strSQL & ", FamilyRenalDzDetail = '" &Cstr(Request.Form("txtFamilyRenalDzDetail")) & "'"
					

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxKPClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", ExhVAccess = '" &Cstr(Request.Form("txtExhVAccess")) & "'"
					strSQL = strSQL & ", ExhPAccess = '" &Cstr(Request.Form("txtExhPAccess")) & "'"
					strSQL = strSQL & ", Blindness = '" &Cstr(Request.Form("txtBlindness")) & "'"
					strSQL = strSQL & ", Amputation = '"& Cstr(Request.Form("txtAmputation"))&"' "
					strSQL = strSQL & ", Gastroparesis = '"& Cstr(Request.Form("txtGastroparesis"))&"' "
					
					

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
					objCmd3.CommandText = "qPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = 4124

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="CKD.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td  colspan="2"><p><font color="red">Visit Date: <%=objRS("ReferralDate")%></font></p></td>
							<td width="10%" bgcolor="#dbdbdb"><font color="Purple">Height:</td>
							<td width="15%"><input type=text name=txtCmHeight maxlength=3 size=5 value="<%=objRS("cmHeight")%>" >cm.</td>
							<td width="10%" align="right"><%If objRS("ftHeight")>0 Then
										Response.Write objRS("ftHeight")
										Response.Write " ft."
										Else
										Response.Write "&nbsp;"
									End If %></td>
							<td width="15%"><%If objRS("inHeight")>0 Then
										Response.Write objRS("inHeight")
										Response.Write " in."
										Else
										Response.Write "&nbsp;"
									End If %></td>
						<td bgcolor="#dbdbdb"><font color="Purple">Weight:</td>
							<td><input type=text name=txtKgWeight maxlength=5 size=5 value="<%=objRS("kgWeight")%>" >kg.</td>
							<td ></td>
							<td><%If objRS("lbsWeight")>0 Then
										Response.Write objRS("lbsWeight")
										Response.Write " lbs."
										Else
										Response.Write "&nbsp;"
									End If %>
									</td>
							<td>BMI:
							<%If objRS("BMI")>0 Then
								Response.Write Round(objRS("BMI"),1)
								End If%></td>			
					</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
							<td width="20%"><p><font face="Arial Black">Renal Disease</font></p></td>
							<td width="20%" bgcolor="#dbdbdb">Biopsy:</td>
							<td ><input type=radio name=txtAmputation value="Yes" <% If objRS("Amputation")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtAmputation value="No" <% If objRS("Amputation")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtAmputation value="Unk" <% If objRS("Amputation")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr></tr>
						<tr><td></td>
						<td bgcolor="#dbdbdb">Diagnosis:</td>
						<td><Select name=txtMedCondition >
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>Diagnosis 1
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Diagnosis 2
											</Select>
											
							<Select name=txtMedCondition >
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>Diagnosis 1
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Diagnosis 2
											</Select>
							<Select name=txtMedCondition >
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>Diagnosis 1
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Diagnosis 2
											</Select>								</td>
							
						</tr>
						<tr></tr>
						<tr><td></td>
						<td bgcolor="#dbdbdb">CKD Stage:</td>
						<td><input type=text name="txtAbdomenDetai"  maxlength=50 size=10 value=""></td>
						</tr>
						<tr></tr>
						<tr><td></td>
						<td bgcolor="#dbdbdb">Creatinine:</td>
						<td><input type=text name="txtAbdomenDetai"  maxlength=50 size=10 value="">
						Protenuria:<input type=text name="txtAbdomenDetai"  maxlength=50 size=10 value="">
					
						</td>
				    	</tr>   
						
						
					</table>
					<hr>
					
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
							<td width="20%"><p><font face="Arial Black">Anemia</font></p></td>
							<td width="10%" bgcolor="#dbdbdb">Target:</td>
							<td ><Select name=txtMedCondition >
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>10-12 Hgrs
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>TSAT > 20
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Ferritin > 100
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
						<td bgcolor="#dbdbdb">Lab Values</td>
						<td>HcT<input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value="">
						HgB<input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value="">
						Fe<input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value="">
						TIBC<input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value="">
						Ferritin<input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value="">
						%Saturation<input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value="">
						B12<input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value="">
						Folate<input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value="">
						
						</td>
						</tr>
						<tr></tr>
						<tr><td></td>
						<td bgcolor="#dbdbdb">Rx</td>
						<td>EPO: Dose<input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value="">
						Darbepoetin: Dose<input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value="">
						<br />Fe: <Select name=txtMedCondition >
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>Fe SO4
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Iron dextran
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Fe gluconate
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Fe sucrose
											</Select>
							Dose<input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value="">
						
						</td>
						</tr>
						
				</Table>
				<hr>
					
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr>
							<td width="20%"><p><font face="Arial Black">Acid Base</font></p></td>
							
					        <td width="10%" bgcolor="#dbdbdb">HCO3:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value=""><i>Target 24mEq/L</i></td>
					    </tr>
					    <tr></tr>
					    <tr><td></td>
					        <td width="10%" bgcolor="#dbdbdb">Rx:</td>
							<td>Bicarb<input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value=""></td>
					    </tr>
					</table>
					
				<hr>
					
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr>
							<td width="20%"><p><font face="Arial Black">Hypertension</font></p></td>
							 <td width="10%" bgcolor="#dbdbdb">BP:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value=""><i>Target <=130/80 </i></td>
					    </tr>
					    <tr></tr>
					    <tr><td></td>
					        <td width="10%" bgcolor="#dbdbdb">Edema:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value=""></td>
					    </tr>
					    <tr></tr>
					    <tr><td></td>
					        <td width="10%" bgcolor="#dbdbdb">Education:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=60 value=""></td>
					    </tr>
					    <tr></tr>
					    <tr><td></td>
					        <td width="10%" bgcolor="#dbdbdb">Rx:</td>
							<td><Select name=txtMedCondition >
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>ACEI
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>ARB
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Diuretie
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Beta Blocker
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Alpha Blocker
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Calcium Chanel Blocker
											</Select>Dose: <input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value="">
								<br /><Select name=txtMedCondition >
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>ACEI
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>ARB
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Diuretie
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Beta Blocker
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Alpha Blocker
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Calcium Chanel Blocker
											</Select>Dose: <input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value="">	
						    <br /><Select name=txtMedCondition >
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>ACEI
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>ARB
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Diuretie
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Beta Blocker
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Alpha Blocker
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Calcium Chanel Blocker
											</Select>Dose: <input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value="">			
								<br /><Select name=txtMedCondition >
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>ACEI
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>ARB
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Diuretie
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Beta Blocker
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Alpha Blocker
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Calcium Chanel Blocker
											</Select>Dose: <input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value="">		
											</td>
					    </tr>
					</table>	
					<hr>
					
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr>
							<td width="20%"><p><font face="Arial Black">Hyperparathyroidism</font></p></td>
							<td width="10%" bgcolor="#dbdbdb">PTH:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value=""><i>Target 100-150</i></td>
						</tr>
						<tr></tr>		
					    <tr><td></td>
					        <td width="10%" bgcolor="#dbdbdb">Ca:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value=""><i>Target 9.0-10.1</i></td>
					    </tr>
					    <tr></tr>
					    <tr><td></td>
					        <td width="10%" bgcolor="#dbdbdb">PO4:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value=""><i>Target 4-5</i></td>
					    </tr>
					    <tr></tr>
					    <tr><td></td>
					        <td width="10%" bgcolor="#dbdbdb">VitD:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value=""><i>Target 30</i></td>
					    </tr>
					    <tr></tr>
					    <tr><td></td>
					        <td width="10%" bgcolor="#dbdbdb">Education:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=50 value=""></td>
					    </tr>
					    <tr></tr>
					    <tr><td></td>
					        <td width="10%" bgcolor="#dbdbdb">Rx Binders:</td>
							<td><Select name=txtMedCondition >
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>Ca CO3
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Ca Ac
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Seralamor
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Lanthanum
											</Select>Dose: <input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value="">
								<br /><Select name=txtMedCondition >
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>Ca CO3
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Ca Ac
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Seralamor
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Lanthanum
											</Select>Dose: <input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value="">	
						    <br /><Select name=txtMedCondition >
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>Ca CO3
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Ca Ac
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Seralamor
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Lanthanum
											</Select>Dose: <input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value="">			
								<br /><Select name=txtMedCondition >
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>Ca CO3
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Ca Ac
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Seralamor
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Lanthanum
											</Select>Dose: <input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value="">		
											</td>
					    </tr>
					</table>
					<hr>
					
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr>
							<td width="20%"><p><font face="Arial Black">Access</font></p></td>
							
					        <td width="10%" bgcolor="#dbdbdb">Testing:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=30 value=""></td>
					    </tr>
					    <tr></tr>
					    <tr><td></td>
					        <td width="10%" bgcolor="#dbdbdb">Handed:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=30 value=""></td>
					    </tr>
					    <tr></tr>
					    <tr><td></td>
					        <td width="10%" bgcolor="#dbdbdb">Type:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=30 value=""></td>
					    </tr>
					    <tr></tr>
					    <tr><td></td>
					        <td width="10%" bgcolor="#dbdbdb">Paced:</td>
							<td>Date:<input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value="">
							<br />Institution:<input type=text name="txtAbdomenDetai"  maxlength=10 size=40 value="">
							
							<br />Surgeon's name:<input type=text name="txtAbdomenDetai"  maxlength=10 size=34 value="">
							<br />Anatomie location:<input type=text name="txtAbdomenDetai"  maxlength=10 size=32 value="">
							</td>
					    </tr>
					    <tr></tr>
					    <tr><td></td>
					        <td width="10%" bgcolor="#dbdbdb">Education:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=60 value=""></td>
					    </tr>
					</table>
					<hr>
					
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr>
							<td width="20%"><p><font face="Arial Black">Nutrition</font></p></td>
							
					        <td width="10%" bgcolor="#dbdbdb">Albumia:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value=""></td>
					    </tr>
					    <tr></tr>
					    <tr><td></td>
					        <td  bgcolor="#dbdbdb">Glucose:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value=""></td>
					    </tr>
					    <tr></tr>
					    <tr><td></td>
					        <td  bgcolor="#dbdbdb">Cholesterol:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value=""></td>
					    </tr>
					    <tr></tr>
					    <tr><td></td>
					        <td width="10%" bgcolor="#dbdbdb">Education:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=60 value=""></td>
					    </tr>
					</table>
					<hr>
					
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table8">
						<tr>
							<td width="20%"><p><font face="Arial Black">Hyperkalemia</font></p></td>
							
					        <td width="20%" bgcolor="#dbdbdb">K+:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value=""></td>
					    </tr>
					    <tr></tr>
					    <tr><td></td>
					        <td  bgcolor="#dbdbdb">Diet:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value=""></td>
					    </tr>
					    <tr></tr>
					    <tr><td></td>
					        <td  bgcolor="#dbdbdb">Exchange resia:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=10 value=""></td>
					    </tr>
					    
					</table>
					<hr>
					
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
						<tr>
							<td width="20%"><p><font face="Arial Black">General Health</font></p></td>
							
					        <td width="20%" bgcolor="#dbdbdb">Smoking cessation:</td>
							<td><Select name=txtMedCondition >
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>Stopped
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Referred
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>NA
											</Select>
									<input type=text name="txtAbdomenDetai"  maxlength=10 size=55 value=""></td>
					    </tr>
					    <tr></tr>
					    <tr><td></td>
					        <td  bgcolor="#dbdbdb">Exercise:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=60 value=""></td>
					    </tr>
					    
					</table>
					<hr>
					
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table10">
						<tr>
							<td width="20%"><p><font face="Arial Black">Education</font></p></td>
							
					        <td width="20%" bgcolor="#dbdbdb">Peritoneal Dialysis:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=60 value=""></td>
					    </tr>
					    <tr></tr>
					    <tr><td></td>
					        <td  bgcolor="#dbdbdb">Home Dialysis:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=60 value=""></td>
					    </tr>
					    <tr></tr>
					    <tr><td></td>
					        <td  bgcolor="#dbdbdb">Center Dialysis:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=60 value=""></td>
					    </tr>
					     <tr></tr>
					    <tr><td></td>
					        <td  bgcolor="#dbdbdb">Transplant Referral:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=60 value=""></td>
					    </tr>
					     <tr></tr>
					    <tr><td></td>
					        <td  bgcolor="#dbdbdb">Living Donor:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=60 value=""></td>
					    </tr>
					     <tr></tr>
					    <tr><td></td>
					        <td  bgcolor="#dbdbdb">Tx Evaluation:</td>
							<td><input type=text name="txtAbdomenDetai"  maxlength=10 size=60 value=""></td>
					    </tr>
					</table>
					<hr>
					<% 'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
					
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from IDClinical Where (PatientID =" & Request.QueryString("ID")&") ", oConn, 1, 3
					 %>
					
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table11">
						<tr><td colspan="3"><font face="Arial Black">Vaccinations </font></td>
							<td ><i>Dose 1</i></td>
							<td ><i>Dose 2</i></td>
							<td ><i>Dose 3</i></td>
						</tr>
						<tr>
							<td width="10%"></td>
							<td width="22%" bgcolor="#dbdbdb">Hepatitis A:</td>
							<td width="23%"  ><input type=radio name=txtVaccHepA value="Yes" <% If objRS("VaccHepA")="Yes" Then Response.Write "CHECKED"%> ID="Radio16">Yes
								<input type=radio name=txtVaccHepA value="No" <% If objRS("VaccHepA")="No" Then Response.Write "CHECKED"%> ID="Radio17">No
								<input type=radio name=txtVaccHepA value="Unk" <% If objRS("VaccHepA")="Unk" Then Response.Write "CHECKED"%> ID="Radio18">Unk</td>
							<td  width="15%" ><input type=text name=txtVaccHepADose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccHepADose1")%>" ID="Text8"></td>
							<td  width="15%"><input type=text name=txtVaccHepADose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccHepADose2")%>" ID="Text10"></td>
							<td  width="15%" ></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Hepatitis B:</td>
							<td ><input type=radio name=txtVaccHepB value="Yes" <% If objRS("VaccHepB")="Yes" Then Response.Write "CHECKED"%> ID="Radio19">Yes
								<input type=radio name=txtVaccHepB value="No" <% If objRS("VaccHepB")="No" Then Response.Write "CHECKED"%> ID="Radio20">No
								<input type=radio name=txtVaccHepB value="Unk" <% If objRS("VaccHepB")="Unk" Then Response.Write "CHECKED"%> ID="Radio21">Unk</td>
							<td ><input type=text name=txtVaccHepBDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccHepBDose1")%>" ID="Text11"></td>
							<td ><input type=text name=txtVaccHepBDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccHepBDose2")%>" ID="Text12"></td>
							<td ><input type=text name=txtVaccHepBDose3 maxlength=10 onBlur="validate_date(this,'Dose 3 Date')" size=9 value="<%=objRS("VaccHepBDose3")%>" ID="Text14"></td>
						</tr>
						
						<tr></tr>
						
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Influenza:</td>
							<td ><input type=radio name=txtVaccFlu value="Yes" <% If objRS("VaccFlu")="Yes" Then Response.Write "CHECKED"%> ID="Radio22">Yes
								<input type=radio name=txtVaccFlu value="No" <% If objRS("VaccFlu")="No" Then Response.Write "CHECKED"%> ID="Radio23">No
								<input type=radio name=txtVaccFlu value="Unk" <% If objRS("VaccFlu")="Unk" Then Response.Write "CHECKED"%> ID="Radio24">Unk</td>
							<td ><input type=text name=txtVaccFluDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccFluDose1")%>" ID="Text15"></td>
							<td ></td>
							<td ></td>
						</tr>
						
						<tr></tr>
						
											
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Pneumovax: </td>
							<td ><input type=radio name=txtVaccPneumovax value="Yes" <% If objRS("VaccPneumovax")="Yes" Then Response.Write "CHECKED"%> ID="Radio43">Yes
								<input type=radio name=txtVaccPneumovax value="No" <% If objRS("VaccPneumovax")="No" Then Response.Write "CHECKED"%> ID="Radio44">No
								<input type=radio name=txtVaccPneumovax value="Unk" <% If objRS("VaccPneumovax")="Unk" Then Response.Write "CHECKED"%> ID="Radio45">Unk</td>
							<td ><input type=text name=txtVaccPneumovaxDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccPneumovaxDose1")%>" ID="Text26"></td>
							<td ><input type=text name=txtVaccPneumovaxDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccPneumovaxDose2")%>" ID="Text29"></td>
							<td ></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Tetanus/Diphtheria:</td>
							<td ><input type=radio name=txtVaccTetDiph value="Yes" <% If objRS("VaccTetDiph")="Yes" Then Response.Write "CHECKED"%> ID="Radio46">Yes
								<input type=radio name=txtVaccTetDiph value="No" <% If objRS("VaccTetDiph")="No" Then Response.Write "CHECKED"%> ID="Radio47">No
								<input type=radio name=txtVaccTetDiph value="Unk" <% If objRS("VaccTetDiph")="Unk" Then Response.Write "CHECKED"%> ID="Radio48">Unk</td>
							<td ><input type=text name=txtVaccTetDiphDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccTetDiphDose1")%>" ID="Text30"></td>
							<td ><input type=text name=txtVaccTetDiphDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccTetDiphDose2")%>" ID="Text31"></td>
							<td ><input type=text name=txtVaccTetDiphDose3 maxlength=10 onBlur="validate_date(this,'Dose 3 Date')" size=9 value="<%=objRS("VaccTetDiphDose3")%>" ID="Text32"></td>
						</tr>
						
					</table>
					
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
						</tr>
					</table>

				<%	
        objRS.Close
	    Set objRS = Nothing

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

