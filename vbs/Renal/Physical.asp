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
					strSQL = strSQL & ", Appearance = '"& Cstr(newstr(Request.Form("txtAppearance"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", MoodAlert = '"& Cstr(newstr(Request.Form("txtMoodAlert"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", MoodConfused = '"& Cstr(newstr(Request.Form("txtMoodConfused"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", MoodAnxious = '"& Cstr(newstr(Request.Form("txtMoodAnxious"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", MoodOriented = '"& Cstr(newstr(Request.Form("txtMoodOriented"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", MoodAcuteDistress = '"& Cstr(newstr(Request.Form("txtMoodAcuteDistress"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", MoodNoAcuteDistress = '"& Cstr(newstr(Request.Form("txtMoodNoAcuteDistress"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", Respiration = '"& Cstr(newstr(Request.Form("txtRespiration"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", BPLArm1 = '"& Cstr(newstr(Request.Form("txtBPLArm1"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", BPRArm1 = '"& Cstr(newstr(Request.Form("txtBPRArm1"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", BPLArm2 = '"& Cstr(newstr(Request.Form("txtBPLArm2"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", BPRArm2 = '"& Cstr(newstr(Request.Form("txtBPRArm2"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", BPLArm3 = '"& Cstr(newstr(Request.Form("txtBPLArm3"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", BPRArm3 = '"& Cstr(newstr(Request.Form("txtBPRArm3"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", HR = '"& Cstr(newstr(Request.Form("txtHR"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", PulseR= '"& Cstr(newstr(Request.Form("txtPulseR"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", PulseL = '"& Cstr(newstr(Request.Form("txtPulseL"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", Fundi = '"& Cstr(newstr(Request.Form("txtFundi"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", FundiNotSeen = '"& Cstr(newstr(Request.Form("txtFundiNotSeen"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", FundiPickList = '"& Cstr(newstr(Request.Form("txtFundiPickList"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", Grade = '"& Cstr(newstr(Request.Form("txtGrade"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", Sclera = '"& Cstr(newstr(Request.Form("txtSclera"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", Conjunctiva = '"& Cstr(newstr(Request.Form("txtConjunctiva"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", Oropharynx = '"& Cstr(newstr(Request.Form("txtOropharynx"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", ScleraDetail = '"& Cstr(newstr(Request.Form("txtScleraDetail"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", ConjunctivaDetail = '"& Cstr(newstr(Request.Form("txtConjunctivaDetail"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", OropharynxDetail = '"& Cstr(newstr(Request.Form("txtOropharynxDetail"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", Neck = '"& Cstr(newstr(Request.Form("txtNeck"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", LymphNodes = '"& Cstr(newstr(Request.Form("txtLymphNodes"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", CarotidBruitL = '"& Cstr(newstr(Request.Form("txtCarotidBruitL"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", CarotidBruitR = '"& Cstr(newstr(Request.Form("txtCarotidBruitR"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", CarotidBruitLDetail = '"& Cstr(newstr(Request.Form("txtCarotidBruitLDetail"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", CarotidBruitRDetail = '"& Cstr(newstr(Request.Form("txtCarotidBruitRDetail"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", Thyroid = '"& Cstr(newstr(Request.Form("txtThyroid"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", ThyroidDetail = '"& Cstr(newstr(Request.Form("txtThyroidDetail"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", JVP = '"& Cstr(newstr(Request.Form("txtJVP"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", JVPDetail = '"& Cstr(newstr(Request.Form("txtJVPDetail"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", CardiacS1 = '"& Cstr(newstr(Request.Form("txtCardiacS1"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", CardiacS2 = '"& Cstr(newstr(Request.Form("txtCardiacS2"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", CardiacRub = '"& Cstr(newstr(Request.Form("txtCardiacRub"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", CardiacGallop = '"& Cstr(newstr(Request.Form("txtCardiacGallop"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", CardiacMurmur = '"& Cstr(newstr(Request.Form("txtCardiacMurmur"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", CardiacDetail = '"& Cstr(newstr(Request.Form("txtCardiacDetail"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", LungsSound = '"& Cstr(newstr(Request.Form("txtLungsSound"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", LungsSoundDetail = '"& Cstr(newstr(Request.Form("txtLungsSoundDetail"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", Lungs = '"& Cstr(newstr(Request.Form("txtLungs"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", LungsDetail = '"& Cstr(newstr(Request.Form("txtLungsDetail"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", Abdomen = '"& Cstr(newstr(Request.Form("txtAbdomen"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", Abdomendetail = '"& Cstr(newstr(Request.Form("txtAbdomendetail"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", Liver = '"& Cstr(newstr(Request.Form("txtLiver"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", LiverDetail = '"& Cstr(newstr(Request.Form("txtLiverDetail"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", Bowel = '"& Cstr(newstr(Request.Form("txtBowel"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", BowelDetail = '"& Cstr(newstr(Request.Form("txtBowelDetail"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", Renal = '"& Cstr(newstr(Request.Form("txtRenal"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", RenalDetail = '"& Cstr(newstr(Request.Form("txtRenalDetail"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", Neuro = '"& Cstr(newstr(Request.Form("txtNeuro"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", NeuroDetail = '"& Cstr(newstr(Request.Form("txtNeuroDetail"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", Reflex = '"& Cstr(newstr(Request.Form("txtReflex"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", ReflexDetail = '"& Cstr(newstr(Request.Form("txtReflexDetail"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", RectalDetail = '"& Cstr(newstr(Request.Form("txtRectalDetail"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", RectalDeferred = '"& Cstr(newstr(Request.Form("txtRectalDeferred"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", Extremity = '"& Cstr(newstr(Request.Form("txtExtremity"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", ExtremityDetail = '"& Cstr(newstr(Request.Form("txtExtremityDetail"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", PulsePopL = '"& Cstr(newstr(Request.Form("txtPulsePopL"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", PulsePopR = '"& Cstr(newstr(Request.Form("txtPulsePopR"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", PulseDorsalR = '"& Cstr(newstr(Request.Form("txtPulseDorsalR"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", PulseDorsalL = '"& Cstr(newstr(Request.Form("txtPulseDorsalL"&objRS1("RenalID"))))&"'"
					strSQL = strSQL & ", ExamOther = '"& Cstr(newstr(Request.Form("txtExamOther"&objRS1("RenalID"))))&"'"
					If Len(Request.Form("txtWeightLbs"&objRS1("RenalID")))=0 Then
						If Len(Request.Form("txtWeightKg"&objRS1("RenalID")))>0 Then
						strSQL = strSQL & ", WeightLbs = " &CInt(Request.Form("txtWeightKg"&objRS1("RenalID"))*2.2)
						Else
						strSQL = strSQL & ", WeightLbs = Null"
						End IF
					Else
						strSQL = strSQL & ", WeightLbs = "& CDbl(Request.Form("txtWeightLbs"&objRS1("RenalID")))
					End If
					If Len(Request.Form("txtWeightKg"&objRS1("RenalID")))=0 Then
						If Len(Request.Form("txtWeightLbs"&objRS1("RenalID")))>0 Then
						strSQL = strSQL & ", WeightKg = " &CInt(Request.Form("txtWeightLbs"&objRS1("RenalID"))/2.2)
						Else
						strSQL = strSQL & ", WeightKg = Null"
						End IF
					Else
						strSQL = strSQL & ", WeightKg = "& CDbl(Request.Form("txtWeightKg"&objRS1("RenalID")))
					End If

					If Len(Request.Form("txtHeightIn"&objRS1("RenalID")))=0 Then
						strSQL = strSQL & ", HeightIn = Null"
					Else
						strSQL = strSQL & ", HeightIn = "& CDbl(Request.Form("txtHeightIn"&objRS1("RenalID")))
					End If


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

						<tr>	<td  ><p><font face="Arial Black">General</font></p></td>
							<td>Appearance: <%=objRS("Appearance")%>, Mood: 
							<% If objRS("MoodAlert")="Yes" Then Response.Write " alert"%>
							<% If objRS("MoodAnxious")="Yes" Then Response.Write " anxious"%>
							<% If objRS("MoodConfused")="Yes" Then Response.Write " confused"%>
							<% If objRS("MoodOriented")="Yes" Then Response.Write " oriented"%>
							<% If objRS("MoodAcuteDistress")="Yes" Then Response.Write " in acute distress"%>
							<% If objRS("MoodNoAcuteDistress")="Yes" Then Response.Write " no acute distress"%></td>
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
							<td width="48%" >Respirations: <%=objRS("Respiration")%></td>
							<td width="42%">Pulse:L <%=objRS("PulseL")%> /R <%=objRS("PulseR")%></td>

						</tr>

						<tr><td ><p><font face="Arial Black">HEENT</font></p></td>
							<td  colspan="2">Fundi: <% If objRS("FundiNotSeen")="Yes" Then Response.Write "not seen clearly "%>
							<%=objRS("FundiPickList")%>, <%=objRS("Fundi")%> Grade: <%=objRS("Grade")%></td>
						</tr>
						<tr><td></td>
							<td >Sclera: <%=objRS("Sclera")&" "&objRS("ScleraDetail")%></td>
							<td>	Conjunctiva: <%=objRS("Conjunctiva")&" "&objRS("ConjunctivaDetail")%></td>
						
						</tr>
						<tr><td ></td>
							<td colspan="2" >Oropharynx: <%=objRS("Oropharynx")&" "&objRS("OropharynxDetail")%></td>
						</tr>
						<tr><td></td>
							<td >Neck: <%=objRS("Neck")%></td>
							<td>	Lymphadenopathy: <%=objRS("LymphNodes")%></td>

						</tr>
						<tr><td></td>
							<td >Carotid bruit: L <%=objRS("CarotidBruitL")&" "&objRS("CarotidBruitLDetail")%></td>
							<td>	R <%=objRS("CarotidBruitR")&" "&objRS("CarotidBruitRDetail")%></td>
						</tr>
						<tr><td></td>
							<td colspan="2">Thyroid: <%=objRS("Thyroid")&" "&objRS("ThyroidDetail")%></td>
						</tr>
						<tr><td></td>
							<td colspan="2">JVP: <%=objRS("JVP")&" "&objRS("JVPDetail")%></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Heart</font></p></td>
							<td  colspan="2">Cardiac: S1<%=objRS("CardiacS1")&" S2"&objRS("CardiacS2")%>
							<% If objRS("CardiacRub")="Yes" Then Response.Write " rub"%>
							<% If objRS("CardiacGallop")="Yes" Then Response.Write " gallop"%>
							<% If objRS("CardiacMurmur")="Yes" Then Response.Write " murmur"%></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Lungs</font></p></td>
							<td  colspan="2"><%=objRS("LungsSound")&" "&objRS("LungsSoundDetail")%></td>
						</tr>

						<tr><td ></td>
							<td  colspan="2"><%=objRS("Lungs")&" "&objRS("LungsDetail")%></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Abdomen</font></p></td>
							<td  colspan="2"><%=objRS("Abdomen")&" "&objRS("AbdomenDetail")%></td>
						</tr>

						<tr><td ></td>
							<td  colspan="2">Liver: <%=objRS("Liver")&" "&objRS("LiverDetail")%></td>
						</tr>
						<tr><td ></td>
							<td  colspan="2">Bowel sounds: <%=objRS("Bowel")&" "&objRS("BowelDetail")%></td>
						</tr>
						<tr><td ></td>
							<td  colspan="2">Renal bruit: <%=objRS("Renal")&"  "&objRS("RenalDetail")%></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Neuro</font></p></td>
							<td  colspan="2">Cranial Nerves: <%=objRS("Neuro")&" "&objRS("NeuroDetail")%></td>

						</tr>
						<tr><td></td>
							<td  colspan="2">Deep Tendon Reflexes: <%=objRS("Reflex")&" "&objRS("ReflexDetail")%></td>
						</tr>
						<tr><td><p><font face="Arial Black">Rectal/Pelvic</font></td>
							<td colspan="2"><%=objRS("RectalDetail")%></td>

						</tr>
						<tr><td></td>
							<td  colspan="2">Deferred: <%=objRS("RectalDeferred")%></td>
						</tr>
						<tr><td><p><font face="Arial Black">Extremities</font></td>
							<td colspan="2"><%=objRS("Extremity")&" "&objRS("ExtremityDetail")%></td>

						</tr>
						<tr><td ><p><font face="Arial Black">Pulses</font></p></td>
							<td>Popliteal: <%if len(objRS("PulsePopL"))>0 then response.write "L "&objRS("PulsePopL")%> <%if len(objRS("PulsePopR"))>0 then response.write "R "&objRS("PulsePopR")%></td>
							<td>/Dorsalis Pedis: <%If len(objRS("PulseDorsalL"))>0 then response.write "L "&objRS("PulseDorsalL")%> <%If len(objRS("PulseDorsalR"))>0 then response.write "R "&objRS("PulseDorsalR")%></td>

						</tr>
						<tr><td ><p><font face="Arial Black">Other</font></p></td>
							<td  colspan="2"><%=objRS("ExamOther")%></td>
						</tr>


						</table>
						<hr>
					<%Else%>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>	<td  colspan="2"><p><font color="red">Visit Date: <%=objRS("VisitDate")%></font></p></td>
						</tr>

						<tr>	<td  ><p><font face="Arial Black">General</font></p></td>
							<td>Appearance:<Select name="txtAppearance<%=objRS("RenalID")%>" >
									<Option <% If objRS("Appearance")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Appearance")="Thin" Then Response.Write "Selected"%>>Thin
									<Option <% If objRS("Appearance")="Well nourished" Then Response.Write "Selected"%>>Well nourished
									<Option <% If objRS("Appearance")="Mildly obese" Then Response.Write "Selected"%>>Mildly obese
									<Option <% If objRS("Appearance")="Obese" Then Response.Write "Selected"%>>Obese
									<Option <% If objRS("Appearance")="Morbidly obese" Then Response.Write "Selected"%>>Morbidly obese
									</Select>
								 Mood:
								 <input type=checkbox name="txtMoodAlert<%=objRS("RenalID")%>"  value="Yes" <% If objRS("MoodAlert")="Yes" Then Response.Write "CHECKED"%> >alert
								 <input type=checkbox name="txtMoodAnxious<%=objRS("RenalID")%>"  value="Yes" <% If objRS("MoodAnxious")="Yes" Then Response.Write "CHECKED"%> >anxious
								 <input type=checkbox name="txtMoodOriented<%=objRS("RenalID")%>"  value="Yes" <% If objRS("MoodOriented")="Yes" Then Response.Write "CHECKED"%> >oriented
								 <input type=checkbox name="txtMoodConfused<%=objRS("RenalID")%>"  value="Yes" <% If objRS("MoodConfused")="Yes" Then Response.Write "CHECKED"%> >confused
								 	</td>
						</tr>
						<tr><td></td>
							<td align=right><input type=checkbox name="txtMoodAcuteDistress<%=objRS("RenalID")%>"  value="Yes" <% If objRS("MoodAcuteDistress")="Yes" Then Response.Write "CHECKED"%> ID="Checkbox1">in acute distress
								 <input type=checkbox name="txtMoodNoAcuteDistress<%=objRS("RenalID")%>"  value="Yes" <% If objRS("MoodNoAcuteDistress")="Yes" Then Response.Write "CHECKED"%> ID="Checkbox2">no acute distress
								</td>
						</tr>
						</table>
					
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td ><p><font face="Arial Black">Vital</font></p></td>
							<td  >Weight:<input type=text name="txtWeightLbs<%=objRS("RenalID")%>"  maxlength=50 size=5 value="<%=objRS("WeightLbs")%>">lbs,
								<input type=text name="txtWeightKg<%=objRS("RenalID")%>"  maxlength=50 size=5 value="<%=objRS("WeightKg")%>">kgs</td>
							<td >Height:<input type=text name="txtHeightIn<%=objRS("RenalID")%>"  maxlength=50 size=3 value="<%=objRS("HeightIn")%>">inches
							 BMI: <%If Len(objRS("WeightLbs"))>0 and Len(objRS("HeightIn"))>0 then response.Write Round(CDbl(objRS("WeightLbs") / (objRS("HeightIn") * objRS("HeightIn") ) * 703),2)%></td>
								

						</tr>

						<tr><td width="10%"><p><font face="Arial Black">Signs</font></p></td>
							<td width="45%" >Blood pressure:<br>L arm <input type=text name="txtBPLArm1<%=objRS("RenalID")%>"  maxlength=50 size=5 value="<%=objRS("BPLArm1")%>">
							<input type=text name="txtBPLArm2<%=objRS("RenalID")%>"  maxlength=50 size=5 value="<%=objRS("BPLArm2")%>" ID="Text1">
							<input type=text name="txtBPLArm3<%=objRS("RenalID")%>"  maxlength=50 size=5 value="<%=objRS("BPLArm3")%>" ID="Text2">
										</td>
							<td width="45%">R arm <input type=text name="txtBPRArm1<%=objRS("RenalID")%>"  maxlength=50 size=5 value="<%=objRS("BPRArm1")%>">
							<input type=text name="txtBPRArm2<%=objRS("RenalID")%>"  maxlength=50 size=5 value="<%=objRS("BPRArm2")%>" ID="Text3">
							<input type=text name="txtBPRArm3<%=objRS("RenalID")%>"  maxlength=50 size=5 value="<%=objRS("BPRArm3")%>" ID="Text4"></td>


						</tr>
						
						<tr><td width="10%"></td>
							<td >Respirations:<input type=text name="txtRespiration<%=objRS("RenalID")%>"  maxlength=50 size=20 value="<%=objRS("Respiration")%>"></td>
							<td >Pulse:L<input type=text name="txtPulseL<%=objRS("RenalID")%>"  maxlength=50 size=10 value="<%=objRS("PulseL")%>">
									/R<input type=text name="txtPulseR<%=objRS("RenalID")%>"  maxlength=50 size=10 value="<%=objRS("PulseR")%>"></td>

						</tr>

						<tr><td ><p><font face="Arial Black">HEENT</font></p></td>
							<td  colspan="2">Fundi:
							<input type=checkbox name="txtFundiNotSeen<%=objRS("RenalID")%>"  value="Yes" <% If objRS("FundiNotSeen")="Yes" Then Response.Write "CHECKED"%> >not seen clearly
							<Select name="txtFundiPickList<%=objRS("RenalID")%>" >
									<Option <% If objRS("FundiPickList")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("FundiPickList")="eye movement" Then Response.Write "Selected"%>>eye movement
									<Option <% If objRS("FundiPickList")="pupils not dilated" Then Response.Write "Selected"%>>pupils not dilated
									<Option <% If objRS("FundiPickList")="significant refractive error" Then Response.Write "Selected"%>>significant refractive error
									</Select>		
							<input type=text name="txtFundi<%=objRS("RenalID")%>"  maxlength=50 size=60 value="<%=objRS("Fundi")%>">
								Grade:<Select name="txtGrade<%=objRS("RenalID")%>" >
									<Option <% If objRS("Grade")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Grade")="I" Then Response.Write "Selected"%>>I
									<Option <% If objRS("Grade")="II" Then Response.Write "Selected"%>>II
									<Option <% If objRS("Grade")="III" Then Response.Write "Selected"%>>III
									<Option <% If objRS("Grade")="IV" Then Response.Write "Selected"%>>IV
									</Select></td>
						</tr>
						<tr><td></td>
							<td >Sclera:<Select name="txtSclera<%=objRS("RenalID")%>" >
									<Option <% If objRS("Sclera")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Sclera")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("Sclera")="abnormal" Then Response.Write "Selected"%>>abnormal
									<Option <% If objRS("Sclera")="anicteric" Then Response.Write "Selected"%>>anicteric
									</Select><input type=text name="txtScleraDetail<%=objRS("RenalID")%>"  maxlength=50 size=23 value="<%=objRS("ScleraDetail")%>"></td>
							<td>	Conjunctiva:<Select name="txtConjunctiva<%=objRS("RenalID")%>" >
									<Option <% If objRS("Conjunctiva")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Conjunctiva")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("Conjunctiva")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select><input type=text name="txtConjunctivaDetail<%=objRS("RenalID")%>"  maxlength=50 size=23 value="<%=objRS("ConjunctivaDetail")%>"></td>
						
						</tr>
						<tr><td ></td>
							<td colspan="2" >Oropharynx:<Select name="txtOropharynx<%=objRS("RenalID")%>" >
									<Option <% If objRS("Oropharynx")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Oropharynx")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("Oropharynx")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select><input type=text name="txtOropharynxDetail<%=objRS("RenalID")%>"  maxlength=50 size=50 value="<%=objRS("OropharynxDetail")%>">
								</td>
						</tr>
						<tr><td></td>
							<td colspan="2">Neck:<Select name="txtNeck<%=objRS("RenalID")%>" >
									<Option <% If objRS("Neck")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Neck")="supple" Then Response.Write "Selected"%>>supple
									<Option <% If objRS("Neck")="rigid" Then Response.Write "Selected"%>>rigid
									</Select>
								Lymphadenopathy:<input type=text name="txtLymphNodes<%=objRS("RenalID")%>"  maxlength=50 size=40 value="<%=objRS("LymphNodes")%>"></td>

						</tr>
						<tr><td></td>
							<td >Carotid bruit: L:<Select name="txtCarotidBruitL<%=objRS("RenalID")%>" >
									<Option <% If objRS("CarotidBruitL")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("CarotidBruitL")="absent" Then Response.Write "Selected"%>>absent
									<Option <% If objRS("CarotidBruitL")="present" Then Response.Write "Selected"%>>present
									</Select>
									<input type=text name="txtCarotidBruitLDetail<%=objRS("RenalID")%>"  maxlength=50 size=15 value="<%=objRS("CarotidBruitLDetail")%>" ></td>
							<td>	R:<Select name="txtCarotidBruitR<%=objRS("RenalID")%>" >
									<Option <% If objRS("CarotidBruitR")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("CarotidBruitR")="absent" Then Response.Write "Selected"%>>absent
									<Option <% If objRS("CarotidBruitR")="present" Then Response.Write "Selected"%>>present
									</Select>
									<input type=text name="txtCarotidBruitRDetail<%=objRS("RenalID")%>"  maxlength=50 size=15 value="<%=objRS("CarotidBruitRDetail")%>"></td>
						</tr>
						<tr><td></td>
							<td colspan="2">Thyroid:<Select name="txtThyroid<%=objRS("RenalID")%>" >
									<Option <% If objRS("Thyroid")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Thyroid")="enlarged" Then Response.Write "Selected"%>>enlarged
									<Option <% If objRS("Thyroid")="not palpable" Then Response.Write "Selected"%>>not palpable
									</Select>
							<input type=text name="txtThyroidDetail<%=objRS("RenalID")%>"  maxlength=50 size=57 value="<%=objRS("ThyroidDetail")%>"></td>
						</tr>
						<tr><td></td>
							<td colspan="2">JVP:<Select name="txtJVP<%=objRS("RenalID")%>" >
									<Option <% If objRS("JVP")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("JVP")="elevated" Then Response.Write "Selected"%>>elevated
									<Option <% If objRS("JVP")="normal" Then Response.Write "Selected"%>>normal
									</Select>
							<input type=text name="txtJVPDetail<%=objRS("RenalID")%>"  maxlength=50 size=65 value="<%=objRS("JVPDetail")%>"></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Heart</font></p></td>
							<td  colspan="2">Cardiac: S1<Select name="txtCardiacS1<%=objRS("RenalID")%>" >
									<Option <% If objRS("CardiacS1")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("CardiacS1")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("CardiacS1")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select>
									S2<Select name="txtCardiacS2<%=objRS("RenalID")%>" >
									<Option <% If objRS("CardiacS2")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("CardiacS2")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("CardiacS2")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select>
									<input type=checkbox name="txtCardiacRub<%=objRS("RenalID")%>"  value="Yes" <% If objRS("CardiacRub")="Yes" Then Response.Write "CHECKED"%> >rub
									<input type=checkbox name="txtCardiacGallop<%=objRS("RenalID")%>"  value="Yes" <% If objRS("CardiacGallop")="Yes" Then Response.Write "CHECKED"%> >gallop
									<input type=checkbox name="txtCardiacMurmur<%=objRS("RenalID")%>"  value="Yes" <% If objRS("CardiacMurmur")="Yes" Then Response.Write "CHECKED"%>>murmur
									</td>
								</tr>
							<tr><td></td>	
							<td  colspan="2"><input type=text name="txtCardiacDetail<%=objRS("RenalID")%>"  maxlength=50 size=57 value="<%=objRS("CardiacDetail")%>"></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Lungs</font></p></td>
							<td  colspan="2"><Select name="txtLungsSound<%=objRS("RenalID")%>" >
									<Option <% If objRS("LungsSound")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("LungsSound")="clear P&A" Then Response.Write "Selected"%>>clear P&A
									<Option <% If objRS("LungsSound")="decreased sounds" Then Response.Write "Selected"%>>decreased sounds
									</Select>
							<input type=text name="txtLungsSoundDetail<%=objRS("RenalID")%>"  maxlength=50 size=60 value="<%=objRS("LungsSoundDetail")%>"></td>
						</tr>

						<tr><td ></td>
							<td  colspan="2"><Select name="txtLungs<%=objRS("RenalID")%>" >
									<Option <% If objRS("Lungs")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Lungs")="crackles" Then Response.Write "Selected"%>>crackles
									<Option <% If objRS("Lungs")="rales" Then Response.Write "Selected"%>>rales
									</Select>
							<input type=text name="txtLungsDetail<%=objRS("RenalID")%>"  maxlength=50 size=68 value="<%=objRS("LungsDetail")%>"></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Abdomen</font></p></td>
							<td  colspan="2"><Select name="txtAbdomen<%=objRS("RenalID")%>" >
									<Option <% If objRS("Abdomen")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Abdomen")="non tender" Then Response.Write "Selected"%>>non tender
									<Option <% If objRS("Abdomen")="rigid" Then Response.Write "Selected"%>>rigid
									<Option <% If objRS("Abdomen")="soft" Then Response.Write "Selected"%>>soft
									<Option <% If objRS("Abdomen")="soft and non tender" Then Response.Write "Selected"%>>soft and non tender
									<Option <% If objRS("Abdomen")="tender" Then Response.Write "Selected"%>>tender
									<Option <% If objRS("Abdomen")="rigid and tender" Then Response.Write "Selected"%>>rigid and tender
									</Select>
							<input type=text name="txtAbdomenDetail<%=objRS("RenalID")%>"  maxlength=50 size=68 value="<%=objRS("AbdomenDetail")%>"></td>
						</tr>

						<tr><td ></td>
							<td  colspan="2">Liver<Select name="txtLiver<%=objRS("RenalID")%>" >
									<Option <% If objRS("Liver")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Liver")="not enlarged" Then Response.Write "Selected"%>>not enlarged
									<Option <% If objRS("Liver")="enlarged" Then Response.Write "Selected"%>>enlarged
									</Select>
							<input type=text name="txtLiverDetail<%=objRS("RenalID")%>"  maxlength=50 size=60 value="<%=objRS("LiverDetail")%>"></td>
						</tr>
						<tr><td ></td>
							<td  colspan="2">Bowel sounds<Select name="txtBowel<%=objRS("RenalID")%>" >
									<Option <% If objRS("Bowel")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Bowel")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("Bowel")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select>
							<input type=text name="txtBowelDetail<%=objRS("RenalID")%>"  maxlength=50 size=58 value="<%=objRS("BowelDetail")%>"></td>
						</tr>
						<tr><td ></td>
							<td  colspan="2">Renal bruit<Select name="txtRenal<%=objRS("RenalID")%>" >
									<Option <% If objRS("Renal")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Renal")="present" Then Response.Write "Selected"%>>present
									<Option <% If objRS("Renal")="absent" Then Response.Write "Selected"%>>absent
									</Select>
							<input type=text name="txtRenalDetail<%=objRS("RenalID")%>"  maxlength=50 size=58 value="<%=objRS("RenalDetail")%>"></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Neuro</font></p></td>
							<td  colspan="2">Cranial Nerves: <Select name="txtNeuro<%=objRS("RenalID")%>" >
									<Option <% If objRS("Neuro")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Neuro")="grossly normal" Then Response.Write "Selected"%>>grossly normal
									<Option <% If objRS("Neuro")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select>
							<input type=text name="txtNeuroDetail<%=objRS("RenalID")%>"  maxlength=50 size=50 value="<%=objRS("NeuroDetail")%>"></td>

						</tr>
						<tr><td></td>
							<td  colspan="2">Deep Tendon Reflexes:<Select name="txtReflex<%=objRS("RenalID")%>" >
									<Option <% If objRS("Reflex")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Reflex")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("Reflex")="equal bilaterally" Then Response.Write "Selected"%>>equal bilaterally
									<Option <% If objRS("Reflex")="normal and equal bilaterally" Then Response.Write "Selected"%>>normal and equal bilaterally
									</Select>
							<input type=text name="txtReflexDetail<%=objRS("RenalID")%>"  maxlength=50 size=52 value="<%=objRS("ReflexDetail")%>"></td>
						</tr>
						<tr><td colspan="3"><p><font face="Arial Black">Rectal/Pelvic</font>
							<Select name="txtRectalDeferred<%=objRS("RenalID")%>" >
									<Option <% If objRS("RectalDeferred")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("RectalDeferred")="done" Then Response.Write "Selected"%>>done
									<Option <% If objRS("RectalDeferred")="deferred" Then Response.Write "Selected"%>>deferred
									</Select>
							<input type=text name="txtRectalDetail<%=objRS("RenalID")%>"  maxlength=50 size=77 value="<%=objRS("RectalDetail")%>"></td>

						</tr>
						
						<tr><td colspan="3"><p><font face="Arial Black">Extremities</font>
							<Select name="txtExtremity<%=objRS("RenalID")%>" >
									<Option <% If objRS("Extremity")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Extremity")="no edema" Then Response.Write "Selected"%>>no edema
									<Option <% If objRS("Extremity")="edema present" Then Response.Write "Selected"%>>edema present
									</Select>
							<input type=text name="txtExtremityDetail<%=objRS("RenalID")%>"  maxlength=50 size=60 value="<%=objRS("ExtremityDetail")%>"></td>

						</tr>
						<tr><td ><p><font face="Arial Black">Pulses</font></p></td>
							<td>Popliteal:L<input type=text name="txtPulsePopL<%=objRS("RenalID")%>"  maxlength=50 size=8 value="<%=objRS("PulsePopL")%>">
										R<input type=text name="txtPulsePopR<%=objRS("RenalID")%>"  maxlength=50 size=8 value="<%=objRS("PulsePopR")%>"></td>
							<td>/Dorsalis Pedis:L<input type=text name="txtPulseDorsalL<%=objRS("RenalID")%>"  maxlength=50 size=7 value="<%=objRS("PulseDorsalL")%>">
									R<input type=text name="txtPulseDorsalR<%=objRS("RenalID")%>"  maxlength=50 size=7 value="<%=objRS("PulseDorsalR")%>"></td>

						</tr>
						<tr><td ><p><font face="Arial Black">Other</font></p></td>
							<td  colspan="2"><textarea rows=3 cols=65 name="txtExamOther<%=objRS("RenalID")%>" ><%=objRS("ExamOther")%></textarea></td>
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

