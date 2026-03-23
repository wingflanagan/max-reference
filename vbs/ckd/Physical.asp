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
								<b><%If objRS2("RenalPatient")=True then response.Write "Renal Patient"%></b></Font></td>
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
				objRS1.Open "Select * from CKDClinic Where (PatientID =" & Request.QueryString("ID")&") ", oConn, 1, 3
				
				Do While not objRS1.EOF	
				If ISNULL(objRS1("AuthenticatedBy")) then 	
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE CKDClinic SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", BPLArm1 = '"& Cstr(newstr(Request.Form("txtBPLArm1"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", BPRArm1 = '"& Cstr(newstr(Request.Form("txtBPRArm1"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", BPLArm2 = '"& Cstr(newstr(Request.Form("txtBPLArm2"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", BPRArm2 = '"& Cstr(newstr(Request.Form("txtBPRArm2"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", BPLArm3 = '"& Cstr(newstr(Request.Form("txtBPLArm3"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", BPRArm3 = '"& Cstr(newstr(Request.Form("txtBPRArm3"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", PulseR= '"& Cstr(newstr(Request.Form("txtPulseR"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", PulseL = '"& Cstr(newstr(Request.Form("txtPulseL"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Temperature = '"& Cstr(newstr(Request.Form("txtTemperature"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Appearance = '"& Cstr(newstr(Request.Form("txtAppearance"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", NoDistress = '"& Cstr(newstr(Request.Form("txtNoDistress"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", normocephalic = '"& Cstr(newstr(Request.Form("txtnormocephalic"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", atraumatic = '"& Cstr(newstr(Request.Form("txtatraumatic"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Sclera = '"& Cstr(newstr(Request.Form("txtSclera"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Oropharynx = '"& Cstr(newstr(Request.Form("txtOropharynx"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", ScleraDetail = '"& Cstr(newstr(Request.Form("txtScleraDetail"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", OropharynxDetail = '"& Cstr(newstr(Request.Form("txtOropharynxDetail"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Dentition = '"& Cstr(newstr(Request.Form("txtDentition"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", DentitionDetail = '"& Cstr(newstr(Request.Form("txtDentitionDetail"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", CardiacS1 = '"& Cstr(newstr(Request.Form("txtCardiacS1"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", CardiacS2 = '"& Cstr(newstr(Request.Form("txtCardiacS2"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", CardiacRub = '"& Cstr(newstr(Request.Form("txtCardiacRub"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", CardiacGallop = '"& Cstr(newstr(Request.Form("txtCardiacGallop"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", CardiacMurmur = '"& Cstr(newstr(Request.Form("txtCardiacMurmur"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", CardiacDetail = '"& Cstr(newstr(Request.Form("txtCardiacDetail"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", LungsSound = '"& Cstr(newstr(Request.Form("txtLungsSound"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", LungsSoundDetail = '"& Cstr(newstr(Request.Form("txtLungsSoundDetail"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", LungsRales = '"& Cstr(newstr(Request.Form("txtLungsRales"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", LungsDetail = '"& Cstr(newstr(Request.Form("txtLungsDetail"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", LungsCrackles = '"& Cstr(newstr(Request.Form("txtLungsCrackles"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Abdomen = '"& Cstr(newstr(Request.Form("txtAbdomen"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Abdomendetail = '"& Cstr(newstr(Request.Form("txtAbdomendetail"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Bowel = '"& Cstr(newstr(Request.Form("txtBowel"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", BowelDetail = '"& Cstr(newstr(Request.Form("txtBowelDetail"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Aorta = '"& Cstr(newstr(Request.Form("txtAorta"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", AortaDetail = '"& Cstr(newstr(Request.Form("txtAortaDetail"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Hernia = '"& Cstr(newstr(Request.Form("txtHernia"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", HerniaDetail = '"& Cstr(newstr(Request.Form("txtHerniaDetail"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Extremity = '"& Cstr(newstr(Request.Form("txtExtremity"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", ExtremityDetail = '"& Cstr(newstr(Request.Form("txtExtremityDetail"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", FootUlcers = '"& Cstr(newstr(Request.Form("txtFootUlcers"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", DialysisAccess = '"& Cstr(newstr(Request.Form("txtDialysisAccess"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", DialysisDescript = '"& Cstr(newstr(Request.Form("txtDialysisDescript"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", DialysisCatheter = '"& Cstr(newstr(Request.Form("txtDialysisCatheter"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", DialysisDetail = '"& Cstr(newstr(Request.Form("txtDialysisDetail"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Neuro = '"& Cstr(newstr(Request.Form("txtNeuro"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", NeuroDetail = '"& Cstr(newstr(Request.Form("txtNeuroDetail"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", NeuroAlert3X = '"& Cstr(newstr(Request.Form("txtNeuroAlert3X"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", NormalSpeech = '"& Cstr(newstr(Request.Form("txtNormalSpeech"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", SkinNoRash = '"& Cstr(newstr(Request.Form("txtSkinNoRash"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", SkinExcor = '"& Cstr(newstr(Request.Form("txtSkinExcor"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", SkinUlcer = '"& Cstr(newstr(Request.Form("txtSkinUlcer"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", SkinNodule = '"& Cstr(newstr(Request.Form("txtSkinNodule"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", SkinDetail = '"& Cstr(newstr(Request.Form("txtSkinDetail"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", PulsePopL = '"& Cstr(newstr(Request.Form("txtPulsePopL"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", PulsePopR = '"& Cstr(newstr(Request.Form("txtPulsePopR"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", PulseDorsalR = '"& Cstr(newstr(Request.Form("txtPulseDorsalR"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", PulseDorsalL = '"& Cstr(newstr(Request.Form("txtPulseDorsalL"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", ExamOther = '"& Cstr(newstr(Request.Form("txtExamOther"&objRS1("CKDID"))))&"'"
										
					If Len(Request.Form("txtWeightLbs"&objRS1("CKDID")))=0 Then
						If Len(Request.Form("txtWeightKg"&objRS1("CKDID")))>0 Then
						strSQL = strSQL & ", WeightLbs = " &CInt(Request.Form("txtWeightKg"&objRS1("CKDID"))*2.2)
						Else
						strSQL = strSQL & ", WeightLbs = Null"
						End IF
					Else
						strSQL = strSQL & ", WeightLbs = "& CDbl(Request.Form("txtWeightLbs"&objRS1("CKDID")))
					End If
					If Len(Request.Form("txtWeightKg"&objRS1("CKDID")))=0 Then
						If Len(Request.Form("txtWeightLbs"&objRS1("CKDID")))>0 Then
						strSQL = strSQL & ", WeightKg = " &CInt(Request.Form("txtWeightLbs"&objRS1("CKDID"))/2.2)
						Else
						strSQL = strSQL & ", WeightKg = Null"
						End IF
					Else
						strSQL = strSQL & ", WeightKg = "& CDbl(Request.Form("txtWeightKg"&objRS1("CKDID")))
					End If

					If Len(Request.Form("txtHeightIn"&objRS1("CKDID")))=0 Then
						strSQL = strSQL & ", HeightIn = Null"
					Else
						strSQL = strSQL & ", HeightIn = "& CDbl(Request.Form("txtHeightIn"&objRS1("CKDID")))
					End If


					'Set the Where clause
					strSQL = strSQL & " Where (CKDID =" & objRS1("CKDID")&") "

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

			End If


					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from CKDClinic Where (PatientID =" & Request.QueryString("ID")&") order by VisitDate desc", oConn, 1, 3
					%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>	<form action="physical.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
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
    					</table>
					
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td ><p><font face="Arial Black">Vital</font></p></td>
							<td  >Weight: <%=objRS("WeightLbs")%>lbs, <%=objRS("WeightKg")%>kgs</td>
							<td >Height: <%=objRS("HeightIn")%>inches  BMI: <%If Len(objRS("WeightLbs"))>0 and Len(objRS("HeightIn"))>0 then response.Write Round(CDbl( objRS("WeightLbs") / (objRS("HeightIn") * objRS("HeightIn") ) * 703),2)%></td>
						</tr>

						<tr><td width="10%"><p><font face="Arial Black">Signs</font></p></td>
							<td width="48%" >Blood pressure:L arm <%=objRS("BPLArm1")%>, <%=objRS("BPLArm2")%>, <%=objRS("BPLArm3")%></td>
							<td width="42%">R arm <%=objRS("BPRArm1")%>, <%=objRS("BPRArm2")%>, <%=objRS("BPRArm3")%></td>
						</tr>
						<tr><td width="10%"></td>
							<td width="48%" >Temperature: <%=objRS("Temperature")%></td>
							<td width="42%">Pulse:L <%=objRS("PulseL")%> /R <%=objRS("PulseR")%></td>

						</tr>
						<tr>	<td  ><p><font face="Arial Black">General</font></p></td>
							<td colspan="2" >Appearance: <%=objRS("Appearance")%>, <%if objRS("NoDistress")="Yes" Then Response.Write "No apparent distress"%>
						</tr>

						<tr><td ><p><font face="Arial Black">HEENT</font></p></td>
							<td  colspan="2"><%If objRS("normocephalic")="Yes" Then Response.Write "normocephalic "%>
									<% If objRS("atraumatic")="Yes" Then Response.Write "atraumatic "%>
						</tr>
						<tr><td></td>
							<td colspan="2">Sclera: <%=objRS("Sclera")%> <%=objRS("ScleraDetail")%>
						
						</tr>
						<tr><td ></td>
							<td colspan="2" >Oropharynx:<%=objRS("Oropharynx")%> <%=objRS("OropharynxDetail")%>
						</tr>
						<tr><td></td>
							<td colspan="2">Dentition:<%= objRS("Dentition")%> <%=objRS("DentitionDetail")%>
						</tr>
						
						<tr><td ><p><font face="Arial Black">Heart</font></p></td>
							<td  colspan="2">Cardiac: <%If Len(objRS("CardiacS1"))>0 then response.write "S1 "&objRS("CardiacS1")%> <%If Len(objRS("CardiacS2"))>0 then response.write "S2 "&objRS("CardiacS2")%>
							        <% If objRS("CardiacRub")="Yes" Then Response.Write " rub "%>
									<% If objRS("CardiacGallop")="Yes" Then Response.Write " gallop "%>
									<% If objRS("CardiacMurmur")="Yes" Then Response.Write " murmur "%>
									</td>
								</tr>
							<tr><td></td>	
							<td  colspan="2"><%=objRS("CardiacDetail")%></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Lungs</font></p></td>
							<td  colspan="2"><%=objRS("LungsSound")%>
									<% If objRS("LungsRales")="Yes" Then Response.Write " rales "%>
									<% If objRS("LungsCrackles")="Yes" Then Response.Write " crackles "%>
						</tr>

						<tr><td ></td>
							<td  colspan="2"><%=objRS("LungsDetail")%></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Abdomen</font></p></td>
							<td  colspan="2"><%=objRS("Abdomen")%> <%=objRS("AbdomenDetail")%></td>
						</tr>

						
						<tr><td ></td>
							<td  colspan="2">Bowel sounds: <%=objRS("Bowel")%> <%=objRS("BowelDetail")%></td>
						</tr>
						<tr><td ></td>
							<td  colspan="2">Aorta:  <%=objRS("Aorta")%> <%=objRS("AortaDetail")%></td>
						</tr>
						<tr><td ></td>
							<td  colspan="2">Hernia: <%=objRS("Hernia")%> <%=objRS("HerniaDetail")%></td>
						</tr>
						<tr><td colspan="3"><font face="Arial Black">Extremities: </font>
						        <%=objRS("Extremity")%>	 <% If objRS("FootUlcers")="Yes" Then Response.Write " foot ulcers"%>
							</td>

						</tr>
						<tr><td ></td>
							<td  colspan="2"><%=objRS("ExtremityDetail")%></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Dialysis</font></p></td>
							<td  colspan="2">Access: <%=objRS("DialysisAccess")%>
											, Description: <%=objRS("DialysisDescript")%>
									        , PD Catheter: <% =objRS("DialysisCatheter")%>
										
							</td>
						</tr>
						<tr><td></td>
						<td colspan="2"><%=objRS("DialysisDetail")%></td></tr>
						
						<tr><td ><font face="Arial Black">Neuro</font></td>
							<td  colspan="2">Cranial Nerves: <%=objRS("Neuro")%>
									 <% If objRS("NeuroAlert3X")="Yes" Then Response.Write "alert and oriented x3"%>
							         <% If objRS("NormalSpeech")="Yes" Then Response.Write "normal speech"%>
							</td>

						</tr>
												
						<tr><td></td>
						<td colspan="2"><%=objRS("NeuroDetail")%></td></tr>
						
						<tr><td ><font face="Arial Black">Skin</font></td>
						    <td  colspan="2"> <% If objRS("SkinNoRash")="Yes" Then Response.Write "no rashes"%>
							<% If objRS("SkinExcor")="Yes" Then Response.Write "excoriation"%>
							<% If objRS("SkinUlcer")="Yes" Then Response.Write "ulcers"%>
							<% If objRS("SkinNodule")="Yes" Then Response.Write "nodules"%>
							</td>

						</tr>
						<tr><td></td>
						<td colspan="2"><%=objRS("SkinDetail")%></td></tr>
						
						
						<tr><td ><p><font face="Arial Black">Pulses</font></p></td>
							<td>Popliteal:L <%=objRS("PulsePopL")%>, R <%=objRS("PulsePopR")%></td>
							<td>/Dorsalis Pedis:L <%=objRS("PulseDorsalL")%>, R <%=objRS("PulseDorsalR")%></td>

						</tr>
																		
						<tr><td ><p><font face="Arial Black">Other</font></p></td>
							<td  colspan="2"><%=objRS("ExamOther")%></td>
						</tr>


						</table>
						<hr>
					<%Else%>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>	<td  colspan="3"><p><font color="red">Visit Date: <%=objRS("VisitDate")%></font></p></td>
						</tr>

						<tr><td ><p><font face="Arial Black">Vital</font></p></td>
							<td  >Weight:<input type=text name="txtWeightLbs<%=objRS("CKDID")%>"  maxlength=50 size=5 value="<%=objRS("WeightLbs")%>">lbs,
								<input type=text name="txtWeightKg<%=objRS("CKDID")%>"  maxlength=50 size=5 value="<%=objRS("WeightKg")%>">kgs</td>
							<td >Height:<input type=text name="txtHeightIn<%=objRS("CKDID")%>"  maxlength=50 size=3 value="<%=objRS("HeightIn")%>">inches
							 BMI: <%If Len(objRS("WeightLbs"))>0 and Len(objRS("HeightIn"))>0 then response.Write Round(CDbl(objRS("WeightLbs") / (objRS("HeightIn") * objRS("HeightIn") ) * 703),2)%></td>
								

						</tr>

						<tr><td width="10%"><p><font face="Arial Black">Signs</font></p></td>
							<td width="45%" >Blood pressure:<br>L arm <input type=text name="txtBPLArm1<%=objRS("CKDID")%>"  maxlength=50 size=5 value="<%=objRS("BPLArm1")%>">
							<input type=text name="txtBPLArm2<%=objRS("CKDID")%>"  maxlength=50 size=5 value="<%=objRS("BPLArm2")%>" ID="Text1">
							<input type=text name="txtBPLArm3<%=objRS("CKDID")%>"  maxlength=50 size=5 value="<%=objRS("BPLArm3")%>" ID="Text2">
										</td>
							<td width="45%">R arm <input type=text name="txtBPRArm1<%=objRS("CKDID")%>"  maxlength=50 size=5 value="<%=objRS("BPRArm1")%>">
							<input type=text name="txtBPRArm2<%=objRS("CKDID")%>"  maxlength=50 size=5 value="<%=objRS("BPRArm2")%>" ID="Text3">
							<input type=text name="txtBPRArm3<%=objRS("CKDID")%>"  maxlength=50 size=5 value="<%=objRS("BPRArm3")%>" ID="Text4"></td>


						</tr>
						<tr><td width="10%"></td>
							<td >Temperature:<input type=text name="txtTemperature<%=objRS("CKDID")%>"  maxlength=50 size=20 value="<%=objRS("Temperature")%>"></td>
							<td >Pulse:L<input type=text name="txtPulseL<%=objRS("CKDID")%>"  maxlength=50 size=10 value="<%=objRS("PulseL")%>">
									/R<input type=text name="txtPulseR<%=objRS("CKDID")%>"  maxlength=50 size=10 value="<%=objRS("PulseR")%>"></td>

						</tr>
						<tr>	<td  ><p><font face="Arial Black">General</font></p></td>
							<td colspan="2" >Appearance: <input type=text name="txtAppearance<%=objRS("CKDID")%>"  maxlength=50 size=40 value="<%=objRS("Appearance")%>">
							<input type=checkbox name="txtNoDistress<%=objRS("CKDID")%>"  value="Yes" <% If objRS("NoDistress")="Yes" Then Response.Write "CHECKED"%> >No apparent distress</td>
						</tr>

						<tr><td ><p><font face="Arial Black">HEENT</font></p></td>
							<td  colspan="2">
							        <input type=checkbox name="txtnormocephalic<%=objRS("CKDID")%>"  value="Yes" <% If objRS("normocephalic")="Yes" Then Response.Write "CHECKED"%> >normocephalic
									<input type=checkbox name="txtatraumatic<%=objRS("CKDID")%>"  value="Yes" <% If objRS("atraumatic")="Yes" Then Response.Write "CHECKED"%> >atraumatic</td>
						</tr>
						<tr><td></td>
							<td colspan="2">Sclera:<Select name="txtSclera<%=objRS("CKDID")%>" >
									<Option <% If objRS("Sclera")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Sclera")="anicteric" Then Response.Write "Selected"%>>anicteric
									<Option <% If objRS("Sclera")="icteric" Then Response.Write "Selected"%>>icteric
									<Option <% If objRS("Sclera")="injected" Then Response.Write "Selected"%>>injected
									</Select>	<input type=text name="txtScleraDetail<%=objRS("CKDID")%>"  maxlength=50 size=50 value="<%=objRS("ScleraDetail")%>"></td>
						
						</tr>
						<tr><td ></td>
							<td colspan="2" >Oropharynx:<Select name="txtOropharynx<%=objRS("CKDID")%>" >
									<Option <% If objRS("Oropharynx")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Oropharynx")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("Oropharynx")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select>
								<input type=text name="txtOropharynxDetail<%=objRS("CKDID")%>"  maxlength=50 size=50 value="<%=objRS("OropharynxDetail")%>"></td>
						</tr>
						<tr><td></td>
							<td colspan="2">Dentition:<Select name="txtDentition<%=objRS("CKDID")%>" >
									<Option <% If objRS("Dentition")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Dentition")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("Dentition")="poor" Then Response.Write "Selected"%>>poor
									</Select>
								<input type=text name="txtDentitionDetail<%=objRS("CKDID")%>"  maxlength=50 size=50 value="<%=objRS("DentitionDetail")%>"></td>
						</tr>
						
						<tr><td ><p><font face="Arial Black">Heart</font></p></td>
							<td  colspan="2">Cardiac: S1<Select name="txtCardiacS1<%=objRS("CKDID")%>" >
									<Option <% If objRS("CardiacS1")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("CardiacS1")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("CardiacS1")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select>
									S2<Select name="txtCardiacS2<%=objRS("CKDID")%>" >
									<Option <% If objRS("CardiacS2")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("CardiacS2")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("CardiacS2")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select>
									<input type=checkbox name="txtCardiacRub<%=objRS("CKDID")%>"  value="Yes" <% If objRS("CardiacRub")="Yes" Then Response.Write "CHECKED"%> >rub
									<input type=checkbox name="txtCardiacGallop<%=objRS("CKDID")%>"  value="Yes" <% If objRS("CardiacGallop")="Yes" Then Response.Write "CHECKED"%> >gallop
									<input type=checkbox name="txtCardiacMurmur<%=objRS("CKDID")%>"  value="Yes" <% If objRS("CardiacMurmur")="Yes" Then Response.Write "CHECKED"%>>murmur
									</td>
								</tr>
							<tr><td></td>	
							<td  colspan="2"><input type=text name="txtCardiacDetail<%=objRS("CKDID")%>"  maxlength=50 size=80 value="<%=objRS("CardiacDetail")%>"></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Lungs</font></p></td>
							<td  colspan="2"><Select name="txtLungsSound<%=objRS("CKDID")%>" >
									<Option <% If objRS("LungsSound")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("LungsSound")="clear to auscultation bilaterally" Then Response.Write "Selected"%>>clear to auscultation bilaterally
									<Option <% If objRS("LungsSound")="decreased sounds" Then Response.Write "Selected"%>>decreased sounds
									</Select>
							<input type=checkbox name="txtLungsRales<%=objRS("CKDID")%>"  value="Yes" <% If objRS("LungsRales")="Yes" Then Response.Write "CHECKED"%> >rales
									<input type=checkbox name="txtLungsCrackles<%=objRS("CKDID")%>"  value="Yes" <% If objRS("LungsCrackles")="Yes" Then Response.Write "CHECKED"%> >crackles</td>
						</tr>

						<tr><td ></td>
							<td  colspan="2"><input type=text name="txtLungsDetail<%=objRS("CKDID")%>"  maxlength=50 size=80 value="<%=objRS("LungsDetail")%>"></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Abdomen</font></p></td>
							<td  colspan="2"><Select name="txtAbdomen<%=objRS("CKDID")%>" >
									<Option <% If objRS("Abdomen")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Abdomen")="non tender" Then Response.Write "Selected"%>>non tender
									<Option <% If objRS("Abdomen")="rigid" Then Response.Write "Selected"%>>rigid
									<Option <% If objRS("Abdomen")="soft" Then Response.Write "Selected"%>>soft
									<Option <% If objRS("Abdomen")="soft and non tender" Then Response.Write "Selected"%>>soft and non tender
									<Option <% If objRS("Abdomen")="tender" Then Response.Write "Selected"%>>tender
									<Option <% If objRS("Abdomen")="rigid and tender" Then Response.Write "Selected"%>>rigid and tender
									</Select>
							<input type=text name="txtAbdomenDetail<%=objRS("CKDID")%>"  maxlength=50 size=60 value="<%=objRS("AbdomenDetail")%>"></td>
						</tr>

						
						<tr><td ></td>
							<td  colspan="2">Bowel sounds<Select name="txtBowel<%=objRS("CKDID")%>" >
									<Option <% If objRS("Bowel")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Bowel")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("Bowel")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select>
							<input type=text name="txtBowelDetail<%=objRS("CKDID")%>"  maxlength=50 size=58 value="<%=objRS("BowelDetail")%>"></td>
						</tr>
						<tr><td ></td>
							<td  colspan="2">Aorta<Select name="txtAorta<%=objRS("CKDID")%>" >
									<Option <% If objRS("Aorta")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Aorta")="palpable" Then Response.Write "Selected"%>>palpable
									<Option <% If objRS("Aorta")="not palpable" Then Response.Write "Selected"%>>not palpable
									</Select>
							<input type=text name="txtAortaDetail<%=objRS("CKDID")%>"  maxlength=50 size=60 value="<%=objRS("AortaDetail")%>"></td>
						</tr>
						<tr><td ></td>
							<td  colspan="2">Hernia<Select name="txtHernia<%=objRS("CKDID")%>" >
									<Option <% If objRS("Hernia")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Hernia")="present" Then Response.Write "Selected"%>>present
									<Option <% If objRS("Hernia")="absent" Then Response.Write "Selected"%>>absent
									</Select>
							<input type=text name="txtHerniaDetail<%=objRS("CKDID")%>"  maxlength=50 size=65 value="<%=objRS("HerniaDetail")%>"></td>
						</tr>
						<tr><td colspan="3"><font face="Arial Black">Extremities</font>
						
							<Select name="txtExtremity<%=objRS("CKDID")%>" >
									<Option <% If objRS("Extremity")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Extremity")="no edema" Then Response.Write "Selected"%>>no edema
									<Option <% If objRS("Extremity")="trace edema" Then Response.Write "Selected"%>>trace edema
									<Option <% If objRS("Extremity")="1+ pitting edema" Then Response.Write "Selected"%>>1+ pitting edema
									<Option <% If objRS("Extremity")="2+ pitting edema" Then Response.Write "Selected"%>>2+ pitting edema
									<Option <% If objRS("Extremity")="3+ pitting edema" Then Response.Write "Selected"%>>3+ pitting edema
									</Select>
									<input type=checkbox name="txtFootUlcers<%=objRS("CKDID")%>"  value="Yes" <% If objRS("FootUlcers")="Yes" Then Response.Write "CHECKED"%> >foot ulcers
							</td>

						</tr>
						<tr><td ></td>
							<td  colspan="2"><input type=text name="txtExtremityDetail<%=objRS("CKDID")%>"  maxlength=50 size=80 value="<%=objRS("ExtremityDetail")%>"></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Dialysis</font></p></td>
							<td  colspan="2">Access
							<Select name="txtDialysisAccess<%=objRS("CKDID")%>" >
							        <Option <% If objRS("DialysisAccess")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("DialysisAccess")="fistula" Then Response.Write "Selected"%>>fistula
									<Option <% If objRS("DialysisAccess")="graft" Then Response.Write "Selected"%>>graft
									</Select>
							Description
							<Select name="txtDialysisDescript<%=objRS("CKDID")%>" >
							        <Option <% If objRS("DialysisDescript")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("DialysisDescript")="good thrill" Then Response.Write "Selected"%>>good thrill
									<Option <% If objRS("DialysisDescript")="poor thrill" Then Response.Write "Selected"%>>poor thrill
									<Option <% If objRS("DialysisDescript")="pulsatile" Then Response.Write "Selected"%>>pulsatile
									<Option <% If objRS("DialysisDescript")="aneurysmatic" Then Response.Write "Selected"%>>aneurysmatic
									</Select>	
							<br />PD Catheter
							<Select name="txtDialysisCatheter<%=objRS("CKDID")%>" >
							        <Option <% If objRS("DialysisCatheter")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("DialysisCatheter")="without erythema or drainage" Then Response.Write "Selected"%>>without erythema or drainage
									<Option <% If objRS("DialysisCatheter")="crusting noted" Then Response.Write "Selected"%>>crusting noted
									<Option <% If objRS("DialysisCatheter")="erythema or discharge" Then Response.Write "Selected"%>>erythema or discharge
									</Select>			
							</td>
						</tr>
						<tr><td></td>
						<td colspan="2"><input type=text name="txtDialysisDetail<%=objRS("CKDID")%>"  maxlength=50 size=80 value="<%=objRS("DialysisDetail")%>"></td></tr>
						
						<tr><td ><font face="Arial Black">Neuro</font></td>
							<td  colspan="2">Cranial Nerves: <Select name="txtNeuro<%=objRS("CKDID")%>" >
									<Option <% If objRS("Neuro")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Neuro")="grossly normal" Then Response.Write "Selected"%>>grossly normal
									<Option <% If objRS("Neuro")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select>
							<input type=checkbox name="txtNeuroAlert3X<%=objRS("CKDID")%>"  value="Yes" <% If objRS("NeuroAlert3X")="Yes" Then Response.Write "CHECKED"%> >alert and oriented x3
							<input type=checkbox name="txtNormalSpeech<%=objRS("CKDID")%>"  value="Yes" <% If objRS("NormalSpeech")="Yes" Then Response.Write "CHECKED"%> >normal speech
							</td>

						</tr>
												
						<tr><td></td>
						<td colspan="2"><input type=text name="txtNeuroDetail<%=objRS("CKDID")%>"  maxlength=50 size=80 value="<%=objRS("NeuroDetail")%>"></td></tr>
						
						<tr><td ><font face="Arial Black">Skin</font></td>
						    <td  colspan="2">
							<input type=checkbox name="txtSkinNoRash<%=objRS("CKDID")%>"  value="Yes" <% If objRS("SkinNoRash")="Yes" Then Response.Write "CHECKED"%> />no rashes
							<input type=checkbox name="txtSkinExcor<%=objRS("CKDID")%>"  value="Yes" <% If objRS("SkinExcor")="Yes" Then Response.Write "CHECKED"%> >excoriation
							<input type=checkbox name="txtSkinUlcer<%=objRS("CKDID")%>"  value="Yes" <% If objRS("SkinUlcer")="Yes" Then Response.Write "CHECKED"%> >ulcers
							<input type=checkbox name="txtSkinNodule<%=objRS("CKDID")%>"  value="Yes" <% If objRS("SkinNodule")="Yes" Then Response.Write "CHECKED"%> >nodules
							</td>

						</tr>
						<tr><td></td>
						<td colspan="2"><input type=text name="txtSkinDetail<%=objRS("CKDID")%>"  maxlength=50 size=80 value="<%=objRS("SkinDetail")%>"></td></tr>
						
						
						<tr><td ><p><font face="Arial Black">Pulses</font></p></td>
							<td>Popliteal:L<input type=text name="txtPulsePopL<%=objRS("CKDID")%>"  maxlength=50 size=8 value="<%=objRS("PulsePopL")%>">
										R<input type=text name="txtPulsePopR<%=objRS("CKDID")%>"  maxlength=50 size=8 value="<%=objRS("PulsePopR")%>"></td>
							<td>/Dorsalis Pedis:L<input type=text name="txtPulseDorsalL<%=objRS("CKDID")%>"  maxlength=50 size=7 value="<%=objRS("PulseDorsalL")%>">
									R<input type=text name="txtPulseDorsalR<%=objRS("CKDID")%>"  maxlength=50 size=7 value="<%=objRS("PulseDorsalR")%>"></td>

						</tr>
						
						
						<tr><td ><p><font face="Arial Black">Other</font></p></td>
							<td  colspan="2"><textarea rows=3 cols=65 name="txtExamOther<%=objRS("CKDID")%>" ><%=objRS("ExamOther")%></textarea></td>
						</tr>


						</table>
						<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
						<hr>	
					<%End IF%>	
					
					<%objRS.MoveNext
							Loop%>
					
					</form>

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

