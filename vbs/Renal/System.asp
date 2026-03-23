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
				objRS1.Open "Select * from RenalClinic Where (PatientID =" & Request.QueryString("ID")&") ", oConn, 1, 3
				
				Do While not objRS1.EOF	
				If ISNULL(objRS1("AuthenticatedBy")) then 
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE RenalClinic SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", InitialReason = '"& Cstr(newstr(Request.Form("txtInitialReason"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", ReturnReason = '"& Cstr(newstr(Request.Form("txtReturnReason"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", ProblemReason = '"& Cstr(newstr(Request.Form("txtProblemReason"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", BPAtHome = '"& Cstr(Request.Form("txtBPAtHome"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", BPFrequency = '"& Cstr(Request.Form("txtBPFrequency"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", BPFrom = '"& Cstr(newstr(Request.Form("txtBPFrom"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", BPTo = '"& Cstr(newstr(Request.Form("txtBPTo"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", BPReadings = '"& Cstr(newstr(Request.Form("txtBPReadings"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", Skin = '"& Cstr(Request.Form("txtSkin"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", SkinOther = '"& Cstr(Request.Form("txtSkinOther"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Cough = '"& Cstr(Request.Form("txtCough"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Atelectasis = '"& Cstr(Request.Form("txtAtelectasis"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", ChestPain= '"& Cstr(Request.Form("txtChestPain"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Headaches = '"& Cstr(Request.Form("txtHeadaches"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", ShortBreath = '"& Cstr(Request.Form("txtShortBreath"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Orthopnea = '"& Cstr(Request.Form("txtOrthopnea"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Fatigue = '"& Cstr(Request.Form("txtFatigue"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", LossAppetite = '"& Cstr(Request.Form("txtLossAppetite"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Malaise = '"& Cstr(Request.Form("txtMalaise"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Nausea = '"& Cstr(Request.Form("txtNausea"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Vomiting = '"& Cstr(Request.Form("txtVomiting"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Constipation = '"& Cstr(Request.Form("txtConstipation"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Diarrhea = '"& Cstr(Request.Form("txtDiarrhea"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", KidneyPain = '"& Cstr(Request.Form("txtKidneyPain"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", MusclePain = '"& Cstr(Request.Form("txtMusclePain"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", MuscleCramps = '"& Cstr(Request.Form("txtMuscleCramps"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Cramps = '"& Cstr(Request.Form("txtCramps"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", VisionChange = '"& Cstr(Request.Form("txtVisionChange"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Sweating = '"& Cstr(Request.Form("txtSweating"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Palpitations = '"& Cstr(Request.Form("txtPalpitations"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", SleepDisturb = '"& Cstr(Request.Form("txtSleepDisturb"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Nightmares = '"& Cstr(Request.Form("txtNightmares"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", DifficultSleep = '"& Cstr(Request.Form("txtDifficultSleep"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Weakness = '"& Cstr(Request.Form("txtWeakness"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Syncope = '"& Cstr(Request.Form("txtSyncope"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Edema = '"& Cstr(Request.Form("txtedema"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", BloodUrine = '"& Cstr(Request.Form("txtBloodUrine"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Nocturia = '"& Cstr(Request.Form("txtNocturia"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Dysuria = '"& Cstr(Request.Form("txtDysuria"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", AltConscious = '"& Cstr(Request.Form("txtAltConscious"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", SleepApnea = '"& Cstr(Request.Form("txtSleepApnea"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Apnea = '"& Cstr(Request.Form("txtApnea"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Respiratory = '"& Cstr(Request.Form("txtRespiratory"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Gastro = '"& Cstr(Request.Form("txtGastro"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Cardiovascular = '"& Cstr(Request.Form("txtCardiovascular"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Uro = '"& Cstr(Request.Form("txtUro"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Nervous = '"& Cstr(Request.Form("txtNervous"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Musculos = '"& Cstr(Request.Form("txtMusculos"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", Eyes = '"& Cstr(Request.Form("txtEyes"&objRS1("RenalID")))&"'"
					strSQL = strSQL & ", OtherProblem = '"& Cstr(newstr(Request.Form("txtOtherProblem"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", ReviewNegative = '"& Cstr(newstr(Request.Form("txtReviewNegative"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", Statement = '"& Cstr(newstr(Request.Form("txtStatement"&objRS1("RenalID"))))&"'"
					
					'Set the Where clause
					strSQL = strSQL & " Where (RenalID =" & objRS1("RenalID")&") "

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
					objRS.Open "Select * from RenalClinic Where (PatientID =" & Request.QueryString("ID")&") order by VisitDate desc", oConn, 1, 3
					%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>	<form action="system.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
								
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								
						</tr>
					</table>
						<hr>
					<%Do While not objRS.EOF%>	
					<%If Len(objRS("AuthenticatedBy"))>0 then%>		
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>	<td  colspan="3"><p><font color="red">Visit Date: <%=objRS("VisitDate")%></font></p></td>
						</tr>
						<%If objRS("ClinicType")="Initial" then
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From qPhysicians Where PatientID="&Request.QueryString("ID")&" and Referring=1 " , oConn, 1, 3
					%>
						<tr>	<td  colspan="3"><font face="Arial Black">Consult requested 
						<%If not objRS1.EOF then%>
						by Dr. <%=objRS1("FName")&" "& objRS1("LName")%>
							<%If Len(objRS1("Address1"))>0 then%>
								 of <%=objRS1("Address1")&", "&objRS1("City")&" "&objRS1("sTATE")%>
								<%Else%>
								of <%=objRS1("City")&" "&objRS1("STATE")%>
								<%End IF%>
						<%end IF%>		
						<%objRS1.Close
							Set objRS1 = Nothing%>
						 for <%=objRS2("PatientAge")%>-year old 
						 <%if objRS2("Gender")="F" then %>
							female
							<% elseif objRS2("Gender")="M" then %>
							  male
							<%End If%>
						 for <%=objRS("InitialReason")%></font></td>
						</tr>
						<%End IF%>
						<%If objRS("ClinicType")="Return" then%>
						<tr><td  colspan="3"><font face="Arial Black">
						<%=objRS2("PatientAge")%>-year old 
						 <%if objRS2("Gender")="F" then %>
							female
							<% elseif objRS2("Gender")="M" then %>
							  male
							<%End If%>
						returns to Clinic for <%=objRS("ReturnReason")%></font></td>
						</tr>
						<%end If%>
						<tr><td><p><font face="Arial Black">Blood Pressure</font></p></td>
							<td colspan="2" >At home: <%=objRS("BPAtHome")&" "&objRS("BPFrequency")%></td>
						</tr>

						<tr><td width="20%" ></td>
							<td width="35%" ></td>
							<td width="45%"></td>

						</tr>
						<tr><td  ></td>
							<td colspan="2">When checked ranges from <%=objRS("BPFrom")%> to <%=objRS("BPTo")%>
							Most readings are: <%=objRS("BPReadings")%></td>

						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						

						<tr>	<td width="20%" ><p><font face="Arial Black">History of Present Illness</font></p></td>
							<td width="80%"><%=objRS("ProblemReason")%></td>
						</tr>
						
						</table>
					
						
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="2"><p><font face="Arial Black">Review of Systems</font></p></td>
						
						</tr>
						<tr><td width="10%"></td>
							<td width="90%">
								<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr> <td bgcolor="#dbdbdb">Skin:</td>
									<td><%=objRS("Skin")%> <%=objRS("SkinOther")%></td>
								</tr>
														
								<tr></tr>
								<tr><td bgcolor="#dbdbdb">Respiratory:</td>
									<td ><input type=radio <% If objRS("Cough")="Yes" Then Response.Write "CHECKED"%> >Cough
									<input type=radio <% If objRS("Atelectasis")="Yes" Then Response.Write "CHECKED"%>>Atelectasis
									<input type=radio  <% If objRS("ShortBreath")="Yes" Then Response.Write "CHECKED"%> >Breath shortness
									<input type=radio  <% If objRS("Orthopnea")="Yes" Then Response.Write "CHECKED"%> >Orthopnea
									</td>
								</tr>
								<tr><td ></td>
									<td > <%=objRS("Respiratory")%></td>
								</tr>
								<tr><td bgcolor="#dbdbdb">Gastrointestinal:</td>
									<td ><input type=radio <% If objRS("LossAppetite")="Yes" Then Response.Write "CHECKED"%> >Loss in appetite
									<input type=radio  <% If objRS("Nausea")="Yes" Then Response.Write "CHECKED"%> >Nausea
									<input type=radio  <% If objRS("Vomiting")="Yes" Then Response.Write "CHECKED"%> >Vomiting
									<input type=radio  <% If objRS("Diarrhea")="Yes" Then Response.Write "CHECKED"%> >Diarrhea
									<input type=radio  <% If objRS("Constipation")="Yes" Then Response.Write "CHECKED"%> >Constipation
									</td>
								</tr>
								<tr><td ></td>
									<td > <%=objRS("Gastro")%></td>
								</tr>
								<tr><td bgcolor="#dbdbdb">Cardiovascular:</td>
									<td ><input type=radio  <% If objRS("Palpitations")="Yes" Then Response.Write "CHECKED"%> >Palpitations
									<input type=radio  <% If objRS("ChestPain")="Yes" Then Response.Write "CHECKED"%> >Chest Pain
									<input type=radio  <% If objRS("Edema")="Yes" Then Response.Write "CHECKED"%> >Edema
									</td>
								</tr>
								<tr><td ></td>
									<td > <%=objRS("Cardiovascular")%></td>
								</tr>
								<tr><td bgcolor="#dbdbdb">Urological/renal:</td>
									<td ><input type=radio  <% If objRS("Kidneypain")="Yes" Then Response.Write "CHECKED"%> >Kidney pain
									<input type=radio  <% If objRS("BLoodUrine")="Yes" Then Response.Write "CHECKED"%> >Blood in urine
									<input type=radio  <% If objRS("Nocturia")="Yes" Then Response.Write "CHECKED"%> >Nocturia
									<input type=radio  <% If objRS("Dysuria")="Yes" Then Response.Write "CHECKED"%> >Dysuria
									</td>
								</tr>
								<tr><td ></td>
									<td > <%=objRS("Uro")%></td>
								</tr>
								<tr><td bgcolor="#dbdbdb">Central Nervous System:</td>
									<td ><input type=radio  <% If objRS("Syncope")="Yes" Then Response.Write "CHECKED"%> >Syncope
									<input type=radio  <% If objRS("AltConscious")="Yes" Then Response.Write "CHECKED"%> >Altered consciousness
									<input type=radio  <% If objRS("Headaches")="Yes" Then Response.Write "CHECKED"%> >Headaches
									</td>
								</tr>
								<tr><td ></td>
									<td > <%=objRS("Nervous")%></td>
								</tr>
								<tr><td bgcolor="#dbdbdb">Musculoskeletal:</td>
									<td ><input type=radio  <% If objRS("MusclePain")="Yes" Then Response.Write "CHECKED"%> >Muscle Pain
									<input type=radio  <% If objRS("Fatigue")="Yes" Then Response.Write "CHECKED"%> >Fatigue
									<input type=radio  <% If objRS("MuscleCramps")="Yes" Then Response.Write "CHECKED"%> >Cramps
									<%=objRS("Cramps")%></td>
								</tr>
								<tr><td ></td>
									<td > <%=objRS("Musculos")%></td>
								</tr>
								<tr><td bgcolor="#dbdbdb">General:</td>
									<td ><input type=radio  <% If objRS("SleepDisturb")="Yes" Then Response.Write "CHECKED"%> >Sleep disturbance
									<input type=radio  <% If objRS("Nightmares")="Yes" Then Response.Write "CHECKED"%> >Nightmares
									<input type=radio  <% If objRS("DifficultSleep")="Yes" Then Response.Write "CHECKED"%> >Difficulty sleeping
									<input type=radio  <% If objRS("SleepApnea")="Yes" Then Response.Write "CHECKED"%> >Sleep apnea
									<%=objRS("Apnea")%>
									<input type=radio  <% If objRS("Malaise")="Yes" Then Response.Write "CHECKED"%> >Malaise
									<input type=radio <% If objRS("Sweating")="Yes" Then Response.Write "CHECKED"%> >Sweating
									<input type=radio  <% If objRS("Weakness")="Yes" Then Response.Write "CHECKED"%> >Weakness
									</td>
								</tr>
								<tr></tr>
								<tr><td bgcolor="#dbdbdb">Eyes:</td>
									<td ><input type=radio  <% If objRS("VisionChange")="Yes" Then Response.Write "CHECKED"%> >Change in vision
									</td>
								</tr>
								<tr><td ></td>
									<td > <%=objRS("Eyes")%></td>
								</tr>
								<tr> <td bgcolor="#dbdbdb">Other:</td>
									<td ><%=objRS("OtherProblem")%></td>
									</tr>
								<tr> <td ></td>
									<td ><input type=radio  <% If objRS("ReviewNegative")="Yes" Then Response.Write "CHECKED"%> >Other than above, remaining review of systems is negative</td>
									</tr>
								
								<tr><td bgcolor="#dbdbdb">Statement</td>
							         <td><textarea rows=3 cols=57 ><%=objRS("Statement")%></textarea></td>
						</tr>	
									
								</table>
							</td>

						</tr>

						</table>
						<hr>
					<%Else%>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>	<td  colspan="3"><p><font color="red">Visit Date: <%=objRS("VisitDate")%></font></p></td>
						</tr>
						<%If objRS("ClinicType")="Initial" then
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From qPhysicians Where PatientID="&Request.QueryString("ID")&" and Referring=1 " , oConn, 1, 3
					%>
						<tr>	<td  colspan="3"><font face="Arial Black">Consult requested 
						<%If not objRS1.EOF then%>
						by Dr. <%=objRS1("FName")&" "& objRS1("LName")%>
							<%If Len(objRS1("Address1"))>0 then%>
								 of <%=objRS1("Address1")&", "&objRS1("City")&" "&objRS1("STATE")%>
								<%Else%>
								of <%=objRS1("City")&" "&objRS1("STATE")%>
								<%End IF%>
						<%end IF%>	
						<%objRS1.Close
							Set objRS1 = Nothing%>
						 for <%=objRS2("PatientAge")%>-year old 
							 <%if objRS2("Gender")="F" then %>
							female
							<% elseif objRS2("Gender")="M" then %>
							  male
							<%End If%>
						 for 
						<input type=text name="txtInitialReason<%=objRS("RenalID")%>"  maxlength=500 size=50 value="<%=objRS("InitialReason")%>">
						</font></td>
						</tr>
						<%End IF%>
						<%If objRS("ClinicType")="Return" then%>
						<tr><td  colspan="3"><font face="Arial Black">
						<%=objRS2("PatientAge")%>-year old 
						 <%if objRS2("Gender")="F" then %>
							female
							<% elseif objRS2("Gender")="M" then %>
							  male
							<%End If%>
						returns to Clinic for <input type=text name="txtReturnReason<%=objRS("RenalID")%>"  maxlength=500 size=70 value="<%=objRS("ReturnReason")%>" ID="Text1"></font></td>
						</tr>
						<%end If%>
						<tr><td><p><font face="Arial Black">Blood Pressure</font></p></td>
							<td colspan="2" >At home:<Select name="txtBPAtHome<%=objRS("RenalID")%>" ID="Select1">
									<Option <% If objRS("BPAtHome")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("BPAtHome")="monitoring" Then Response.Write "Selected"%>>monitoring
									<Option <% If objRS("BPAtHome")="not monitoring" Then Response.Write "Selected"%>>not monitoring
									</Select>
								<Select name="txtBPFrequency<%=objRS("RenalID")%>" ID="Select2">
									<Option <% If objRS("BPFrequency")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("BPFrequency")="regularly" Then Response.Write "Selected"%>>regularly
									<Option <% If objRS("BPFrequency")="infrequently" Then Response.Write "Selected"%>>infrequently
									</Select></td>
						</tr>

						<tr><td width="20%" ></td>
							<td width="35%" ></td>
							<td width="45%"></td>

						</tr>
						<tr><td  ></td>
							<td colspan="2">When checked ranges from <input type=text name="txtBPFrom<%=objRS("RenalID")%>"  maxlength=50 size=5 value="<%=objRS("BPFrom")%>" ID="Text5"> to
								<input type=text name="txtBPTo<%=objRS("RenalID")%>"  maxlength=50 size=5 value="<%=objRS("BPTo")%>" ID="Text6">
						    Most readings are:<input type=text name="txtBPReadings<%=objRS("RenalID")%>"  maxlength=500 size=6 value="<%=objRS("BPReadings")%>" ></td>

						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						

						<tr>	<td width="20%" ><p><font face="Arial Black">Present Illness Feeling since last visit</font></p></td>
							<td width="80%"><textarea rows=4 cols=57 name="txtProblemReason<%=objRS("RenalID")%>" ><%=objRS("ProblemReason")%></textarea></td>
						</tr>
						
						</table>
					
						
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="2" ><p><font face="Arial Black">Review of Systems</font></p></td>
							
						</tr>
						<tr><td width="10%"></td>
							<td width="90%">
								<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr> <td bgcolor="#dbdbdb">Skin:</td>
									<td ><Select name="txtSkin<%=objRS("RenalID")%>" >
									<Option <% If objRS("Skin")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Skin")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("Skin")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select>
									<input type=text name="txtSkinOther<%=objRS("RenalID")%>"  maxlength=50 size=36 value="<%=objRS("SkinOther")%>" ></td>
								</tr>
								<tr></tr>
								<tr><td bgcolor="#dbdbdb">Respiratory:</td>
									<td ><input type=checkbox name="txtCough<%=objRS("RenalID")%>"  value="Yes" <% If objRS("Cough")="Yes" Then Response.Write "CHECKED"%> >Cough
									<input type=checkbox name="txtAtelectasis<%=objRS("RenalID")%>"  value="Yes" <% If objRS("Atelectasis")="Yes" Then Response.Write "CHECKED"%> >Atelectasis
									<input type=checkbox name="txtShortBreath<%=objRS("RenalID")%>"  value="Yes" <% If objRS("ShortBreath")="Yes" Then Response.Write "CHECKED"%> >Breath shortness
									<input type=checkbox name="txtOrthopnea<%=objRS("RenalID")%>"  value="Yes" <% If objRS("Orthopnea")="Yes" Then Response.Write "CHECKED"%> >Orthopnea
									</td>
								</tr>
								<tr><td ></td>
									<td >Other <input type=text name="txtRespiratory<%=objRS("RenalID")%>"  maxlength=50 size=55 value="<%=objRS("Respiratory")%>"></td>
								</tr>
								<tr><td bgcolor="#dbdbdb">Gastrointestinal:</td>
									<td ><input type=checkbox name="txtLossAppetite<%=objRS("RenalID")%>"  value="Yes" <% If objRS("LossAppetite")="Yes" Then Response.Write "CHECKED"%> >Loss in appetite
									<input type=checkbox name="txtNausea<%=objRS("RenalID")%>"  value="Yes" <% If objRS("Nausea")="Yes" Then Response.Write "CHECKED"%> >Nausea
									<input type=checkbox name="txtVomiting<%=objRS("RenalID")%>"  value="Yes" <% If objRS("Vomiting")="Yes" Then Response.Write "CHECKED"%>>Vomiting
									<input type=checkbox name="txtDiarrhea<%=objRS("RenalID")%>"  value="Yes" <% If objRS("Diarrhea")="Yes" Then Response.Write "CHECKED"%>>Diarrhea
									<input type=checkbox name="txtConstipation<%=objRS("RenalID")%>"  value="Yes" <% If objRS("Constipation")="Yes" Then Response.Write "CHECKED"%> >Constipation
									</td>
								</tr>
								<tr><td ></td>
									<td >Other <input type=text name="txtGastro<%=objRS("RenalID")%>"  maxlength=50 size=55 value="<%=objRS("Gastro")%>" ></td>
								</tr>
								<tr><td bgcolor="#dbdbdb">Cardiovascular:</td>
									<td ><input type=checkbox name="txtPalpitations<%=objRS("RenalID")%>"  value="Yes" <% If objRS("Palpitations")="Yes" Then Response.Write "CHECKED"%> >Palpitations
									<input type=checkbox name="txtChestPain<%=objRS("RenalID")%>"  value="Yes" <% If objRS("ChestPain")="Yes" Then Response.Write "CHECKED"%> >Chest Pain
									<input type=checkbox name="txtEdema<%=objRS("RenalID")%>"  value="Yes" <% If objRS("Edema")="Yes" Then Response.Write "CHECKED"%> >Edema
									</td>
								</tr>
								<tr><td ></td>
									<td >Other <input type=text name="txtCardiovascular<%=objRS("RenalID")%>"  maxlength=50 size=55 value="<%=objRS("Cardiovascular")%>" ></td>
								</tr>
								<tr><td bgcolor="#dbdbdb">Urological/renal:</td>
									<td ><input type=checkbox name="txtKidneypain<%=objRS("RenalID")%>"  value="Yes" <% If objRS("Kidneypain")="Yes" Then Response.Write "CHECKED"%> >Kidney pain
									<input type=checkbox name="txtBLoodUrine<%=objRS("RenalID")%>"  value="Yes" <% If objRS("BLoodUrine")="Yes" Then Response.Write "CHECKED"%> >Blood in urine
									<input type=checkbox name="txtNocturia<%=objRS("RenalID")%>"  value="Yes" <% If objRS("Nocturia")="Yes" Then Response.Write "CHECKED"%> >Nocturia
									<input type=checkbox name="txtDysuria<%=objRS("RenalID")%>"  value="Yes" <% If objRS("Dysuria")="Yes" Then Response.Write "CHECKED"%> >Dysuria
									</td>
								</tr>
								<tr><td ></td>
									<td >Other <input type=text name="txtUro<%=objRS("RenalID")%>"  maxlength=50 size=55 value="<%=objRS("Uro")%>" ></td>
								</tr>
								<tr><td bgcolor="#dbdbdb">Central Nervous System:</td>
									<td ><input type=checkbox name="txtSyncope<%=objRS("RenalID")%>"  value="Yes" <% If objRS("Syncope")="Yes" Then Response.Write "CHECKED"%> >Syncope
									<input type=checkbox name="txtAltConscious<%=objRS("RenalID")%>"  value="Yes" <% If objRS("AltConscious")="Yes" Then Response.Write "CHECKED"%> >Altered consciousness
									<input type=checkbox name="txtHeadaches<%=objRS("RenalID")%>"  value="Yes" <% If objRS("Headaches")="Yes" Then Response.Write "CHECKED"%> >Headaches
									</td>
								</tr>
								<tr><td ></td>
									<td >Other <input type=text name="txtNervous<%=objRS("RenalID")%>"  maxlength=50 size=55 value="<%=objRS("Nervous")%>" ></td>
								</tr>
								<tr><td bgcolor="#dbdbdb">Musculoskeletal:</td>
									<td ><input type=checkbox name="txtMusclePain<%=objRS("RenalID")%>"  value="Yes" <% If objRS("MusclePain")="Yes" Then Response.Write "CHECKED"%> >Muscle Pain
									<input type=checkbox name="txtFatigue<%=objRS("RenalID")%>"  value="Yes" <% If objRS("Fatigue")="Yes" Then Response.Write "CHECKED"%> >Fatigue
									<input type=checkbox name="txtMuscleCramps<%=objRS("RenalID")%>"  value="Yes" <% If objRS("MuscleCramps")="Yes" Then Response.Write "CHECKED"%> >Cramps
									<input type=text name="txtCramps<%=objRS("RenalID")%>"  maxlength=50 size=20 value="<%=objRS("Cramps")%>" ></td>
								</tr>
								<tr><td ></td>
									<td >Other <input type=text name="txtMusculos<%=objRS("RenalID")%>"  maxlength=50 size=55 value="<%=objRS("Musculos")%>"></td>
								</tr>
								<tr><td bgcolor="#dbdbdb">General:</td>
									<td ><input type=checkbox name="txtSleepDisturb<%=objRS("RenalID")%>" value="Yes" <% If objRS("SleepDisturb")="Yes" Then Response.Write "CHECKED"%> >Sleep disturbance
									<input type=checkbox name="txtNightmares<%=objRS("RenalID")%>" value="Yes" <% If objRS("Nightmares")="Yes" Then Response.Write "CHECKED"%> >Nightmares
									<input type=checkbox name="txtDifficultSleep<%=objRS("RenalID")%>"  value="Yes" <% If objRS("DifficultSleep")="Yes" Then Response.Write "CHECKED"%> >Difficulty sleeping
									<input type=checkbox name="txtSleepApnea<%=objRS("RenalID")%>"  value="Yes" <% If objRS("SleepApnea")="Yes" Then Response.Write "CHECKED"%> >Sleep apnea
									<input type=text name="txtApnea<%=objRS("RenalID")%>"  maxlength=50 size=10 value="<%=objRS("Apnea")%>" >
									<input type=checkbox name="txtMalaise<%=objRS("RenalID")%>"  value="Yes" <% If objRS("Malaise")="Yes" Then Response.Write "CHECKED"%>>Malaise
									<input type=checkbox name="txtSweating<%=objRS("RenalID")%>" value="Yes" <% If objRS("Sweating")="Yes" Then Response.Write "CHECKED"%> >Sweating
									<input type=checkbox name="txtWeakness<%=objRS("RenalID")%>"  value="Yes" <% If objRS("Weakness")="Yes" Then Response.Write "CHECKED"%> >Weakness
									</td>
								</tr>
								<tr></tr>
								<tr><td bgcolor="#dbdbdb">Eyes:</td>
									<td ><input type=checkbox name="txtVisionChange<%=objRS("RenalID")%>"  value="Yes" <% If objRS("VisionChange")="Yes" Then Response.Write "CHECKED"%>>Change in vision
									</td>
								</tr>
								<tr><td ></td>
									<td >Other <input type=text name="txtEyes<%=objRS("RenalID")%>"  maxlength=50 size=55 value="<%=objRS("Eyes")%>" ID="Text2"></td>
								</tr>
															
								<tr> <td bgcolor="#dbdbdb">Other:</td>
									<td ><input type=text name="txtOtherProblem<%=objRS("RenalID")%>"  maxlength=500 size=65 value="<%=objRS("OtherProblem")%>"></td>
									</tr>
								<tr> <td ></td>
									<td ><input type=checkbox name="txtReviewNegative<%=objRS("RenalID")%>"  value="Yes" <% If objRS("ReviewNegative")="Yes" Then Response.Write "CHECKED"%> >Other than above, remaining review of systems is negative</td>
									</tr>	
										
								<tr>	<td bgcolor="#dbdbdb">Statement</td>
							        <td><textarea rows=3 cols=57 name="txtStatement<%=objRS("RenalID")%>" ><%=objRS("Statement")%></textarea></td>
						</tr>	
								</table>
							</td>

						</tr>

						</table>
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

