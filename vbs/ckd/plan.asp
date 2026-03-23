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
					Server.ScriptTimeout=600
					
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS1bis
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objRS1ter
					Dim objCmd4
					Dim oConn
					Dim iDate
					Dim jDate
					Dim iblank
					Dim iAdd
					Dim maxdate
					Dim maxOrigin
					Dim previousValue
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
					Dim CalculCr
					Dim objRSIm
					Dim CalculBil
					Dim CalculINR
					Dim conn_amalga
					Dim amalgaRS
					Dim adVarChar
					Dim adDate
					Dim meld
					Dim objRSTest
					Dim sql
					Dim sqla
					Dim sqlm
					Dim MRN

					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_amalga = Server.CreateObject("ADODB.Connection")
					conn_amalga.Open Session("conn_amalga")
					conn_amalga.CommandTimeout = 600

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
' * Step1: Display the Plan data of a selected patient
' *******************************************************************************************************
				
			
			
'UPDATE order from the screen			
					
			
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
					strSQL = strSQL & ", RenalFunction = '"& Cstr(newstr(Request.Form("txtRenalFunction"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", BPGoal = '"& Cstr(newstr(Request.Form("txtBPGoal"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", BPPlan = '"& Cstr(newstr(Replace(Request.form("txtBPPlan"&objRS1("CKDID")),vbCrLf,"<BR>")))&"'"
					strSQL = strSQL & ", HgTarget = '"& Cstr(newstr(Request.Form("txtHgTarget"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", HgPlan = '"& Cstr(newstr(Replace(Request.form("txtHgPlan"&objRS1("CKDID")),vbCrLf,"<BR>")))&"'"
					strSQL = strSQL & ", PTHTarget = '"& Cstr(newstr(Request.Form("txtPTHTarget"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", MineralTarget = '"& Cstr(newstr(Request.Form("txtMineralTarget"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", MineralPlan = '"& Cstr(newstr(Replace(Request.form("txtMineralPlan"&objRS1("CKDID")),vbCrLf,"<BR>")))&"'"
					strSQL = strSQL & ", NutritionTarget = '"& Cstr(newstr(Request.Form("txtNutritionTarget"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", NutritionPlan = '"& Cstr(newstr(Replace(Request.form("txtNutritionPlan"&objRS1("CKDID")),vbCrLf,"<BR>")))&"'"
					strSQL = strSQL & ", DairyDaily = '"& Cstr(newstr(Request.Form("txtDairyDaily"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", ProteinIntake = '"& Cstr(newstr(Request.Form("txtProteinIntake"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", SodiumIntake = '"& Cstr(newstr(Request.Form("txtSodiumIntake"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", FishWeekly = '"& Cstr(newstr(Request.Form("txtFishWeekly"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Electrolyte = '"& Cstr(newstr(Request.Form("txtElectrolyte"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", MetabolicAcidosis = '"& Cstr(newstr(Request.Form("txtMetabolicAcidosis"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", ElectrolytePlan = '"& Cstr(newstr(Replace(Request.form("txtElectrolytePlan"&objRS1("CKDID")),vbCrLf,"<BR>")))&"'"
					strSQL = strSQL & ", KEEPClass = '"& Cstr(newstr(Request.Form("txtKEEPClass"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", ChoicesPg = '"& Cstr(newstr(Request.Form("txtChoicesPg"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", DialysisMode = '"& Cstr(newstr(Request.Form("txtDialysisMode"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", AccessType = '"& Cstr(newstr(Request.Form("txtAccessType"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", AccessSurgeon = '"& Cstr(newstr(Request.Form("txtAccessSurgeon"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", AccessPlcmt = '"& Cstr(newstr(Request.Form("txtAccessPlcmt"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", AccessIntervention = '"& Cstr(newstr(Request.Form("txtAccessIntervention"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", TxEducation = '"& Cstr(newstr(Request.Form("txtTxEducation"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", TxReferral = '"& Cstr(newstr(Request.Form("txtTxReferral"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", TxTeam = '"& Cstr(newstr(Request.Form("txtTxTeam"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", TxWaitlist = '"& Cstr(newstr(Request.Form("txtTxWaitlist"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", TxLKD = '"& Cstr(newstr(Request.Form("txtTxLKD"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Exercise = '"& Cstr(newstr(Request.Form("txtExercise"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", ETOH = '"& Cstr(newstr(Request.Form("txtETOH"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Smoking = '"& Cstr(newstr(Request.Form("txtSmoking"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", SmokingCessation = '"& Cstr(newstr(Request.Form("txtSmokingCessation"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", AssessPlan = '"& Cstr(newstr(Replace(Request.form("txtAssessPlan"&objRS1("CKDID")),vbCrLf,"<BR>")))&"'"
									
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
						<tr>	<form action="plan.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
								
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								
						</tr>
					</table>
						<hr>
					<%Do While not objRS.EOF					
					%>	
					
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>	<td  colspan="2"><p><font color="red">Visit Date: <%=objRS("VisitDate")%></font></p></td>
						</tr>
						<tr>
						    <td ><p><font face="Arial Black">CKD</font></p></td>
						</tr>
						</Table>
						
						
		
					
<%If Len(objRS("AuthenticatedBy"))>0 then%>	

        <table>
				<tr><td>Renal function:</td>
				    <td><%=objRS("RenalFunction")%></td>
				</tr>
				
				<tr><td>Meds for antiproteinuric therapy:</td>
				    <td>
				    <%Set objRS4= Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category in ('ACEI','Angiotensin II-Receptor Blocker','Diuretic','Renin Inhibitor','Calcium Channel Blocker') and (StopDate is Null or StopDate>='"&objRS("VisitDate")&"') and StartDate<='"&objRS("VisitDate")&"' order by StartDate" , oConn, 1, 3
								
								Do While Not objRS4.EOF
									response.write"<br> "&objRS4("Category")&": "&objRS4("Medication")&" "&objRS4("Dose")&" "&objRS4("Comment")
								objRS4.MoveNext
								Loop


								objRS4.Close
								Set objRS4 = Nothing%>
				</td>
				</tr>
				</table>	
				
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						    <td ><p><font face="Arial Black">Hypertension</font></p></td>
						</tr>
						</Table>
						<table>
				<tr><td>Blood pressure at:</td>
				    <td><%=objRS("BPGoal")%></td>
				</tr>
				<tr><td>Antihypertensive meds:</td>
				    <td>
				    <%Set objRS4= Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category not in ('ESA','PO4 Binders','Central Alpha Agonist','Diuretic','Alpha Blocker','Beta Blocker','Alpha and Beta Blocker','Direct Vasodilator','Calcimimetic','Calcium Channel Blocker') and (StopDate is Null or StopDate>='"&objRS("VisitDate")&"') and StartDate<='"&objRS("VisitDate")&"' order by StartDate" , oConn, 1, 3
								
								Do While Not objRS4.EOF
									response.write"<br> "&objRS4("Category")&": "&objRS4("Medication")&" "&objRS4("Dose")&" "&objRS4("Comment")
								objRS4.MoveNext
								Loop


								objRS4.Close
								Set objRS4 = Nothing%>
				    	</td>
				</tr>
				<tr><td>Plan:</td>
				    <td><%=objRS("BPPlan")%></td>
				</tr>
				</table>
				
	
					
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						    <td ><p><font face="Arial Black">Anemia</font></p></td>
						</tr>
						</Table>	
						<table>
				<tr><td>Hemoglobin is:</td>
				    <td><%=objRS("HgTarget")%></td>
				</tr>
				<tr><td>Plan:</td>
				    <td><%=objRS("HgPlan")%></td>
				</tr>
				</table>
					
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						    <td ><p><font face="Arial Black">Mineral Bone Metabolism</font></p></td>
						</tr>
						</Table>	
						<table>
				<tr><td>PTH target is:</td>
				    <td><%=objRS("PTHTarget")%></td>
				</tr>
				<tr><td>Mineral bone metabolism is:</td>
				    <td><%=objRS("MineralTarget")%></td>
				</tr>
				<tr><td>Plan:</td>
				    <td><%=objRS("MineralPlan")%></td>
				</tr>
				</table>
				
				
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						    <td ><p><font face="Arial Black">Nutrition</font></p></td>
						</tr>
						</Table>
					<table>
				<tr><td>Dietician  information:</td>
				    <td># dairy servings/day <%=objRS("DairyDaily")%>
				    <br />Protein intake mg/kg/day <%=objRS("ProteinIntake")%>
				    <br />Sodium mg/day <%=objRS("SodiumIntake")%>
				    <br /># fish servings/week <%=objRS("FishWeekly")%></td>
				</tr>    
				<tr><td>Nutritional status is:</td>
				    <td><%=objRS("NutritionTarget")%></td>
				</tr>
				<tr><td>Plan:</td>
				    <td><%=objRS("NutritionPlan")%></td>
				</tr>
				</table>
			
				
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						    <td ><p><font face="Arial Black">Electrolytes/Acid Base Status</font></p></td>
						</tr>
				</Table>
							
				<table>
				<tr><td>Patient is:</td>
				    <td> <%=objRS("Electrolyte")%></td>
				</tr>
				<tr><td>Metabolic acidosis:</td>
				    <td><%=objRS("MetabolicAcidosis")%></td>
				</tr>
				<tr><td>Plan:</td>
				    <td><%=objRS("ElectrolytePlan")%></td>
				</tr>
				</table>	
				
				
				
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						    <td ><p><font face="Arial Black">Choice of Dialysis Modality</font></p></td>
						</tr>
						</Table>
				<table>
				<tr><td>Attended KEEP class on:</td>
				    <td><%=objRS("KEEPClass")%></td>
				</tr>
				<tr><td>Attended Choices Program on:</td>
				    <td><%=objRS("ChoicesPg")%></td>
				</tr>
				<tr><td>Modality chosen:</td>
				    <td> <%=objRS("DialysisMode")%></td>
				</tr>
				</table>		
						
				
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						    <td ><p><font face="Arial Black">Dialysis Access</font></p></td>
						</tr>
						</Table>
				<table>
				<tr><td>Type:</td>
				    <td><%=objRS("AccessType")%></td>
				</tr>
				<tr><td>Surgeon:</td>
				    <td><%=objRS("AccessSurgeon")%></td>
				</tr>
				<tr><td>Date of Access Placement:</td>
				    <td><%=objRS("AccessPlcmt")%></td>
				</tr>
				<tr><td>Interventions:</td>
				    <td><%=objRS("AccessIntervention")%></td>
				</tr>
				</table>			
						
				
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						    <td ><p><font face="Arial Black">Transplant Readiness</font></p></td>
						</tr>
						</Table>
				<table>
				<tr><td>Educated about tx options on:</td>
				    <td><%=objRS("TxEducation")%></td>
				</tr>
				<tr><td>Referred for tx on:</td>
				    <td><%=objRS("TxReferral")%></td>
				</tr>
				<tr><td>Seen by tx team on:</td>
				    <td><%=objRS("TxTeam")%></td>
				</tr>
				<tr><td>Waitlisted for tx on:</td>
				    <td><%=objRS("TxWaitlist")%></td>
				</tr>
				<tr><td>Potential living donor:</td>
				    <td><%=objRS("TxLKD")%></td>
				</tr>
				</table>					
						
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						    <td ><p><font face="Arial Black">General Health Maintenance</font></p></td>
						</tr>
						</Table>				
				<table>
				<tr><td>Exercise:</td>
				    <td><%=objRS("Exercise")%></td>
				</tr>
				<tr><td>ETOH:</td>
				    <td><%=objRS("ETOH")%></td>
				</tr>
				<tr><td>Smoking:</td>
				    <td><%=objRS("Smoking")%></td>
				</tr>
				<tr><td>If smoker, plan for smoking cessation:</td>
				    <td><%=objRS("SmokingCessation")%></td>
				</tr>
				
				</table>	
				
				<%If Len(objRS("AssessPlan"))>0  then response.write objRS("AssessPlan")%>
				<hr />		
			
<%else %>		
				<%
				
	'to determine the greater lab date within the amalga table and the LabValue table
		maxdate= date()+1

		Set objRS1 = Server.CreateObject("ADODB.Recordset")
		adVarChar = 200
					adInteger = 3
					adDate = 7

					'Our PatientID field
       					 objRS1.Fields.Append "PatientID", adInteger, 20

					'Our LabValue or result field
        				objRS1.Fields.Append "LabValue", adVarChar, 2000

					'Our LabNum field
        				objRS1.Fields.Append "LabNum", adInteger, 15

					'Our LabDate field
        				objRS1.Fields.Append "LabDate", adDate, 50

					'Our EntryBy field
        				objRS1.Fields.Append "EntryBy", adVarChar, 50


					'Open the recordset
					objRS1.Open

		For iAdd=1 to 10

		maxOrigin= "None"
		MRN = "U" & Replace(objRS2("HospitalNum"),"-","")

		sql = "SELECT max(lr.ObservationDtTm) as maxcollectdate " & _
		"FROM azAEID.dbo.AEID203 e3," & _
        "azAEID.dbo.AEID201 e1," & _
        "azLab.dbo.OBR601 lr," & _
        "azLab.dbo.OBX601 lx," & _
        "uwCSI.dbo.max_labs m " & _
        "WHERE e3.SOIDexternal = '" & MRN & "' " & _
        "AND e3.OID = e1.OID " & _
        "AND e1.EID = lr.EID " & _
		"AND lr.ObservationDtTm < '" & maxdate & "' " & _
        "AND lr.EID = lx.EID " & _
        "AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        "AND lr.UniversalServiceId = lx.UniversalServiceId " & _
		"AND lx.ObservationId in ('CRE','GFRA','GFRB', 'MALRA', 'PCRAT') " 
		Set amalgaRS = conn_amalga.Execute(sql)

		set objRS4 = Server.CreateObject("ADODB.Recordset")
		objRS4.Open "Select max(LabDate) as maxlabdate From LabValues Where LabNum in (7, 48, 176,108, 147) and LabDate < '"&maxdate&"' and PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3
		If not ISNULL(objRS4("maxlabdate")) and not ISNULL(amalgaRS("maxcollectdate") ) then
			If amalgaRS("maxcollectdate") > objRS4("maxlabdate") then
			maxdate = amalgaRS("maxcollectdate")
			maxOrigin = "amalga"
			Else
			maxdate = objRS4("maxlabdate")
			maxOrigin = "LabValue"
			End IF
		elseif not ISNULL(objRS4("maxlabdate")) then
		maxdate = objRS4("maxlabdate")
		maxOrigin = "LabValue"
		Elseif not ISNULL(amalgaRS("maxcollectdate") ) then
		maxdate =amalgaRS("maxcollectdate")
		maxOrigin = "amalga"
		End If
		objRS4.close
		Set objRS4 = Nothing
		amalgaRS.close
		Set amalgaRS = Nothing

		If Len(Request("txtStartDate")) = 0 Then
		  sqla = "AND lr.ObservationDtTm = '" & maxdate & "' "
		  sqlm = "AND LabDate = '" & maxdate & "' "
		Else
		  sqla = "AND lr.ObservationDtTm between '" & Request("txtStartDate") & "' and '" & Request("txtEndDate") & "' "
		  sqlm = "AND LabDate between '" & Request("txtStartDate") & "' and '" & Request("txtEndDate") & "' "
		End If

		if maxOrigin = "None" then

		Elseif maxOrigin = "LabValue" then
				set objRSMAX = Server.CreateObject("ADODB.Recordset")
				objRSMAX.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" "&sqlm&"and LabNum in (7, 48, 176,108, 147) order by LabDate Asc, LabNum Asc" , oConn, 1, 3
					'Loop through the recordset objRSMAX adding each record to the objRS1
					Do While Not objRSMAX.EOF
					'Create a new row in our recordset
     					  	 objRS1.AddNew
     					  	objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      		 objRS1("LabValue") = objRSMAX("LabValue")
						If objRSMAX("LabNum")=1 then
						objRS1("LabNum") = 2
						ElseIf objRSMAX("LabNum")=2 then
						objRS1("LabNum") = 1
						Else
						objRS1("LabNum") = objRSMAX("LabNum")
						End If

						objRS1("LabDate") = objRSMAX("LabDate")
						If Len(objRSMAX("EntryBy"))>0 then
							objRS1("EntryBy") = objRSMAX("EntryBy")
						End IF
        					objRS1.Update

					objRSMAX.MoveNext
					Loop

					objRSMAX.Close
					Set objRSMAX = Nothing

		Elseif maxOrigin = "amalga" then
					sql = "SELECT code=lx.ObservationId,result=lx.ObservationValue,collect_dttm=lr.ObservationDtTm " & _
					"FROM azAEID.dbo.AEID203 e3," & _
        			"azAEID.dbo.AEID201 e1," & _
        			"azLab.dbo.OBR601 lr," & _
        			"azLab.dbo.OBX601 lx," & _
        			"uwCSI.dbo.max_labs m " & _
        			"WHERE e3.SOIDexternal = '" & MRN & "' " & _
        			"AND e3.OID = e1.OID " & _
        			"AND e1.EID = lr.EID " & sqla & _
        			"AND lr.EID = lx.EID " & _
        			"AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        			"AND lr.UniversalServiceId = lx.UniversalServiceId " & _
					"AND lx.ObservationId in ('CRE','GFRA','GFRB', 'MALRA', 'PCRAT') " 
					Set amalgaRS = conn_amalga.Execute(sql)
					'Loop through the recordset amalgaRS adding each record to the objRS1
					Do While Not amalgaRS.EOF
					  If Len(amalgaRS("result")) >0 Then
						
						IF amalgaRS("code")="CRE" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 7
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="MALRA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 108
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="GFRA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 48
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="GFRB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 176
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="PCRAT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 147
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						
						
						
					  End If
					  amalgaRS.MoveNext
					Loop
					amalgaRS.Close
					Set amalgaRS = Nothing
	End IF

	Next
	
	
	
	If not objRS1.EOF  then
		objRS1.Sort = "LabDate Desc, LabNum Asc"

				objRS1.MoveFirst
				jDate = 0
				iDate = objRS1("LabDate")%>
				<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb"><font size="-2">Date</font></td>
							<%Do While not objRS1.EOF%>

								<%If not iDate = jDate then%>
								<td align="center"><font size="-2"><%=objRS1("LabDate")%></font></td>
								<%End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>
						
						

						
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Cr</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 7
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<7 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=7 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>7 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=7 and previousValue<>7 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>7 and previousValue<7 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">eGFR (European American)</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 48
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<48 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=48 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>48 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=48 and previousValue<>48 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>48 and previousValue<48 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">eGFR (African American)</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 176
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<176 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=176 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>176 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=176 and previousValue<>176 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>176 and previousValue<176 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Alb/Cr</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 108
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<108 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=108 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>108 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=108 and previousValue<>108 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>108 and previousValue<108 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Protein/Cr</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 147
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<147 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=147 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>147 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=147 and previousValue<>147 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>147 and previousValue<147 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						</table>
						
				<%objRS1.MoveFirst				
				
				End IF 
				
				 objRS1.Close
					Set objRS1 = Nothing%>	
					
				<table>
				<tr><td>Renal function:</td>
				    <td><Select name="txtRenalFunction<%=objRS("CKDID")%>">
									<Option <% If objRS("RenalFunction")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("RenalFunction")="stable" Then Response.Write "Selected"%>>stable
									<Option <% If objRS("RenalFunction")="worsening" Then Response.Write "Selected"%>>worsening
									<Option <% If objRS("RenalFunction")="improved" Then Response.Write "Selected"%>>improved
								</Select></td>
				</tr>
				
				<tr><td>Meds for antiproteinuric therapy:</td>
				    <td>
				    <%Set objRS4= Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category in ('ACEI','Angiotensin II-Receptor Blocker','Diuretic','Renin Inhibitor','Calcium Channel Blocker') and (StopDate is Null or StopDate>='"&objRS("VisitDate")&"') and StartDate<='"&objRS("VisitDate")&"' order by StartDate" , oConn, 1, 3
								
								Do While Not objRS4.EOF
									response.write"<br> "&objRS4("Category")&": "&objRS4("Medication")&" "&objRS4("Dose")&" "&objRS4("Comment")
								objRS4.MoveNext
								Loop


								objRS4.Close
								Set objRS4 = Nothing%>
				</td>
				</tr>
				</table>	
						
				<hr />		
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						    <td ><p><font face="Arial Black">Hypertension</font></p></td>
						</tr>
						</Table>
						<table>
				<tr><td>Blood pressure is:</td>
				    <td><Select name="txtBPGoal<%=objRS("CKDID")%>">
									<Option <% If objRS("BPGoal")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("BPGoal")="at goal" Then Response.Write "Selected"%>>at goal
									<Option <% If objRS("BPGoal")="above goal" Then Response.Write "Selected"%>>above goal
									<Option <% If objRS("BPGoal")="below goal" Then Response.Write "Selected"%>>below goal
								</Select></td>
				</tr>
				<tr><td>Antihypertensive meds:</td>
				    <td>
				    <%Set objRS4= Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category not in ('IRON','ESA','PO4 Binders','Central Alpha Agonist','Diuretic','Alpha Blocker','Beta Blocker','Alpha and Beta Blocker','Direct Vasodilator','Calcimimetic','Calcium Channel Blocker') and (StopDate is Null or StopDate>='"&objRS("VisitDate")&"') and StartDate<='"&objRS("VisitDate")&"' order by StartDate" , oConn, 1, 3
								
								Do While Not objRS4.EOF
									response.write"<br> "&objRS4("Category")&": "&objRS4("Medication")&" "&objRS4("Dose")&" "&objRS4("Comment")
								objRS4.MoveNext
								Loop


								objRS4.Close
								Set objRS4 = Nothing%>
				    	</td>
				</tr>
				<tr><td>Plan:</td>
				    <td><input type=text name="txtBPPlan<%=objRS("CKDID")%>" maxlength=500 size=70 value="<%=objRS("BPPlan")%>">	</td>
				</tr>
				</table>
				
	
					
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						    <td ><p><font face="Arial Black">Anemia</font></p></td>
						</tr>
						</Table>
						
						
	<%
	
	
	'to determine the greater lab date within the amalga table and the LabValue table
		maxdate= date()+1

		Set objRS1 = Server.CreateObject("ADODB.Recordset")
		adVarChar = 200
					adInteger = 3
					adDate = 7

					'Our PatientID field
       					 objRS1.Fields.Append "PatientID", adInteger, 20

					'Our LabValue or result field
        				objRS1.Fields.Append "LabValue", adVarChar, 2000

					'Our LabNum field
        				objRS1.Fields.Append "LabNum", adInteger, 15

					'Our LabDate field
        				objRS1.Fields.Append "LabDate", adDate, 50

					'Our EntryBy field
        				objRS1.Fields.Append "EntryBy", adVarChar, 50


					'Open the recordset
					objRS1.Open

		For iAdd=1 to 10

		maxOrigin= "None"
		MRN = "U" & Replace(objRS2("HospitalNum"),"-","")

		sql = "SELECT max(lr.ObservationDtTm) as maxcollectdate " & _
		"FROM azAEID.dbo.AEID203 e3," & _
        "azAEID.dbo.AEID201 e1," & _
        "azLab.dbo.OBR601 lr," & _
        "azLab.dbo.OBX601 lx," & _
        "uwCSI.dbo.max_labs m " & _
        "WHERE e3.SOIDexternal = '" & MRN & "' " & _
        "AND e3.OID = e1.OID " & _
        "AND e1.EID = lr.EID " & _
		"AND lr.ObservationDtTm < '" & maxdate & "' " & _
        "AND lr.EID = lx.EID " & _
        "AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        "AND lr.UniversalServiceId = lx.UniversalServiceId " & _
		"AND lx.ObservationId in ('HB','HCT','FER', 'FE', 'TRSATD', 'TRNSAT','VITB12','FOLAT') " 
		Set amalgaRS = conn_amalga.Execute(sql)

		set objRS4 = Server.CreateObject("ADODB.Recordset")
		objRS4.Open "Select max(LabDate) as maxlabdate From LabValues Where LabNum in (94, 16, 54, 50, 53, 177, 178) and LabDate < '"&maxdate&"' and PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3
		If not ISNULL(objRS4("maxlabdate")) and not ISNULL(amalgaRS("maxcollectdate") ) then
			If amalgaRS("maxcollectdate") > objRS4("maxlabdate") then
			maxdate = amalgaRS("maxcollectdate")
			maxOrigin = "amalga"
			Else
			maxdate = objRS4("maxlabdate")
			maxOrigin = "LabValue"
			End IF
		elseif not ISNULL(objRS4("maxlabdate")) then
		maxdate = objRS4("maxlabdate")
		maxOrigin = "LabValue"
		Elseif not ISNULL(amalgaRS("maxcollectdate") ) then
		maxdate =amalgaRS("maxcollectdate")
		maxOrigin = "amalga"
		End If
		objRS4.close
		Set objRS4 = Nothing
		amalgaRS.close
		Set amalgaRS = Nothing

		If Len(Request("txtStartDate")) = 0 Then
		  sqla = "AND lr.ObservationDtTm = '" & maxdate & "' "
		  sqlm = "AND LabDate = '" & maxdate & "' "
		Else
		  sqla = "AND lr.ObservationDtTm between '" & Request("txtStartDate") & "' and '" & Request("txtEndDate") & "' "
		  sqlm = "AND LabDate between '" & Request("txtStartDate") & "' and '" & Request("txtEndDate") & "' "
		End If

		if maxOrigin = "None" then

		Elseif maxOrigin = "LabValue" then
				set objRSMAX = Server.CreateObject("ADODB.Recordset")
				objRSMAX.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" "&sqlm&"and LabNum in (94, 16, 54, 50, 53, 177, 178) order by LabDate Asc, LabNum Asc" , oConn, 1, 3
					'Loop through the recordset objRSMAX adding each record to the objRS1
					Do While Not objRSMAX.EOF
					'Create a new row in our recordset
     					  	 objRS1.AddNew
     					  	objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      		 objRS1("LabValue") = objRSMAX("LabValue")
						If objRSMAX("LabNum")=1 then
						objRS1("LabNum") = 2
						ElseIf objRSMAX("LabNum")=2 then
						objRS1("LabNum") = 1
						Else
						objRS1("LabNum") = objRSMAX("LabNum")
						End If

						objRS1("LabDate") = objRSMAX("LabDate")
						If Len(objRSMAX("EntryBy"))>0 then
							objRS1("EntryBy") = objRSMAX("EntryBy")
						End IF
        					objRS1.Update

					objRSMAX.MoveNext
					Loop

					objRSMAX.Close
					Set objRSMAX = Nothing

		Elseif maxOrigin = "amalga" then
					sql = "SELECT code=lx.ObservationId,result=lx.ObservationValue,collect_dttm=lr.ObservationDtTm " & _
					"FROM azAEID.dbo.AEID203 e3," & _
        			"azAEID.dbo.AEID201 e1," & _
        			"azLab.dbo.OBR601 lr," & _
        			"azLab.dbo.OBX601 lx," & _
        			"uwCSI.dbo.max_labs m " & _
        			"WHERE e3.SOIDexternal = '" & MRN & "' " & _
        			"AND e3.OID = e1.OID " & _
        			"AND e1.EID = lr.EID " & sqla & _
        			"AND lr.EID = lx.EID " & _
        			"AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        			"AND lr.UniversalServiceId = lx.UniversalServiceId " & _
					"AND lx.ObservationId in ('HB','HCT','FER', 'FE', 'TRSATD', 'TRNSAT','VITB12','FOLAT') "
					Set amalgaRS = conn_amalga.Execute(sql)
					'Loop through the recordset amalgaRS adding each record to the objRS1
					Do While Not amalgaRS.EOF
					  If Len(amalgaRS("result")) >0 Then
									
						IF amalgaRS("code")="HB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 94
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="HCT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 16
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="FER" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 54
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="TRSATD" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 53
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="TRNSAT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 53
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="FE" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 50
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="VITB12" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 177
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="FOLAT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 178
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						
					  End If
					  amalgaRS.MoveNext
					Loop
					amalgaRS.Close
					Set amalgaRS = Nothing
	End IF

	Next
	
	If not objRS1.EOF  then
		objRS1.Sort = "LabDate Desc, LabNum Asc"

				objRS1.MoveFirst
				jDate = 0
				iDate = objRS1("LabDate")%>
				<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb"><font size="-2">Date</font></td>
							<%Do While not objRS1.EOF%>

								<%If not iDate = jDate then%>
								<td align="center"><font size="-2"><%=objRS1("LabDate")%></font></td>
								<%End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>
						
						
                        <tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Hgb</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 94
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<94 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=94 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>94 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=94 and previousValue<>94 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>94 and previousValue<94 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Hct</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 16
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<16 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=16 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>16 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=16 and previousValue<>16 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>16 and previousValue<16 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Ferritin</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 54
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<54 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=54 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>54 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=54 and previousValue<>54 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>54 and previousValue<54 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Iron</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 50
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<50 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=50 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>50 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=50 and previousValue<>50 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>50 and previousValue<50 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Transferrin %Sat</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 53
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<53 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=53 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>53 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=53 and previousValue<>53 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>53 and previousValue<53 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Vit B12</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 177
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<177 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=177 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>177 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=177 and previousValue<>177 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>177 and previousValue<177 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Folic Acid</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 178
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<178 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=178 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>178 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=178 and previousValue<>178 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>178 and previousValue<178 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" bgcolor="#dbdbdb"><font size="-2">Epo/Darbo Dose</font></td>
							<%objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSIm = Server.CreateObject("ADODB.Recordset")
								objRSIm.Open "Select * From medication Where PatientID="&Request.QueryString("ID")&" and Category='ESA'  and (StartDate between '"&FormatDateTime(DateAdd("d",-30,jDate),2)&"' and '"&FormatDateTime(jDate,2)&"' )  and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3%>

								<td align="center"><font size="-2"><%if not objRSIm.EOF then response.write objRSIm("Medication")&" "&objRSIm("Dose")%>&nbsp;</font></td>
								<%objRSIm.Close
								Set objRSIm = Nothing
								End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>
						<tr>
							<td align="center" bgcolor="#dbdbdb"><font size="-2">Iron Dose</font></td>
							<%objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSIm = Server.CreateObject("ADODB.Recordset")
								objRSIm.Open "Select * From medication Where PatientID="&Request.QueryString("ID")&" and Category='Iron' and StartDate < '"&FormatDateTime(jDate,2)&"'  and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3%>

								<td align="center"><font size="-2">
								<%Do while not objRSIm.EOF%>
								<%=objRSIm("Medication")&" "&objRSIm("Dose")&"<br>"%>
								<%objRSIm.MoveNext
								Loop%>
								&nbsp;</font></td>
								<%objRSIm.Close
								Set objRSIm = Nothing
								End If%>
								
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>
						
						</table>
						
				<%objRS1.MoveFirst			
				
				End IF 
				
				objRS1.Close
					Set objRS1 = Nothing%>		
					
				
					<table>
				<tr><td>Hemoglobin is:</td>
				    <td><Select name="txtHgTarget<%=objRS("CKDID")%>">
									<Option <% If objRS("HgTarget")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("HgTarget")="above target" Then Response.Write "Selected"%>>above target
									<Option <% If objRS("HgTarget")="at target" Then Response.Write "Selected"%>>at target
									<Option <% If objRS("HgTarget")="below target" Then Response.Write "Selected"%>>below target
								</Select></td>
				</tr>
				<tr><td>Plan:</td>
				    <td><input type=text name="txtHgPlan<%=objRS("CKDID")%>" maxlength=500 size=70 value="<%=objRS("HgPlan")%>">	</td>
				</tr>
				</table>
					
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						    <td ><p><font face="Arial Black">Mineral Bone Metabolism</font></p></td>
						</tr>
						</Table>
						
						
	<%
	'to determine the greater lab date within the amalga table and the LabValue table
		maxdate= date()+1

		Set objRS1 = Server.CreateObject("ADODB.Recordset")
		adVarChar = 200
					adInteger = 3
					adDate = 7

					'Our PatientID field
       					 objRS1.Fields.Append "PatientID", adInteger, 20

					'Our LabValue or result field
        				objRS1.Fields.Append "LabValue", adVarChar, 2000

					'Our LabNum field
        				objRS1.Fields.Append "LabNum", adInteger, 15

					'Our LabDate field
        				objRS1.Fields.Append "LabDate", adDate, 50

					'Our EntryBy field
        				objRS1.Fields.Append "EntryBy", adVarChar, 50


					'Open the recordset
					objRS1.Open

		For iAdd=1 to 10

		maxOrigin= "None"
		MRN = "U" & Replace(objRS2("HospitalNum"),"-","")

		sql = "SELECT max(lr.ObservationDtTm) as maxcollectdate " & _
		"FROM azAEID.dbo.AEID203 e3," & _
        "azAEID.dbo.AEID201 e1," & _
        "azLab.dbo.OBR601 lr," & _
        "azLab.dbo.OBX601 lx," & _
        "uwCSI.dbo.max_labs m " & _
        "WHERE e3.SOIDexternal = '" & MRN & "' " & _
        "AND e3.OID = e1.OID " & _
        "AND e1.EID = lr.EID " & _
		"AND lr.ObservationDtTm < '" & maxdate & "' " & _
        "AND lr.EID = lx.EID " & _
        "AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        "AND lr.UniversalServiceId = lx.UniversalServiceId " & _
		"AND lx.ObservationId in ('CA','P','IPTH', 'VITDT') " 
		Set amalgaRS = conn_amalga.Execute(sql)

		set objRS4 = Server.CreateObject("ADODB.Recordset")
		objRS4.Open "Select max(LabDate) as maxlabdate From LabValues Where LabNum in (10,11, 74, 75) and LabDate < '"&maxdate&"' and PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3
		If not ISNULL(objRS4("maxlabdate")) and not ISNULL(amalgaRS("maxcollectdate") ) then
			If amalgaRS("maxcollectdate") > objRS4("maxlabdate") then
			maxdate = amalgaRS("maxcollectdate")
			maxOrigin = "amalga"
			Else
			maxdate = objRS4("maxlabdate")
			maxOrigin = "LabValue"
			End IF
		elseif not ISNULL(objRS4("maxlabdate")) then
		maxdate = objRS4("maxlabdate")
		maxOrigin = "LabValue"
		Elseif not ISNULL(amalgaRS("maxcollectdate") ) then
		maxdate =amalgaRS("maxcollectdate")
		maxOrigin = "amalga"
		End If
		objRS4.close
		Set objRS4 = Nothing
		amalgaRS.close
		Set amalgaRS = Nothing

		If Len(Request("txtStartDate")) = 0 Then
		  sqla = "AND lr.ObservationDtTm = '" & maxdate & "' "
		  sqlm = "AND LabDate = '" & maxdate & "' "
		Else
		  sqla = "AND lr.ObservationDtTm between '" & Request("txtStartDate") & "' and '" & Request("txtEndDate") & "' "
		  sqlm = "AND LabDate between '" & Request("txtStartDate") & "' and '" & Request("txtEndDate") & "' "
		End If

		if maxOrigin = "None" then

		Elseif maxOrigin = "LabValue" then
				set objRSMAX = Server.CreateObject("ADODB.Recordset")
				objRSMAX.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" "&sqlm&"and LabNum in (10,11, 74, 75) order by LabDate Asc, LabNum Asc" , oConn, 1, 3
					'Loop through the recordset objRSMAX adding each record to the objRS1
					Do While Not objRSMAX.EOF
					'Create a new row in our recordset
     					  	 objRS1.AddNew
     					  	objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      		 objRS1("LabValue") = objRSMAX("LabValue")
						If objRSMAX("LabNum")=1 then
						objRS1("LabNum") = 2
						ElseIf objRSMAX("LabNum")=2 then
						objRS1("LabNum") = 1
						Else
						objRS1("LabNum") = objRSMAX("LabNum")
						End If

						objRS1("LabDate") = objRSMAX("LabDate")
						If Len(objRSMAX("EntryBy"))>0 then
							objRS1("EntryBy") = objRSMAX("EntryBy")
						End IF
        					objRS1.Update

					objRSMAX.MoveNext
					Loop

					objRSMAX.Close
					Set objRSMAX = Nothing

		Elseif maxOrigin = "amalga" then
					sql = "SELECT code=lx.ObservationId,result=lx.ObservationValue,collect_dttm=lr.ObservationDtTm " & _
					"FROM azAEID.dbo.AEID203 e3," & _
        			"azAEID.dbo.AEID201 e1," & _
        			"azLab.dbo.OBR601 lr," & _
        			"azLab.dbo.OBX601 lx," & _
        			"uwCSI.dbo.max_labs m " & _
        			"WHERE e3.SOIDexternal = '" & MRN & "' " & _
        			"AND e3.OID = e1.OID " & _
        			"AND e1.EID = lr.EID " & sqla & _
        			"AND lr.EID = lx.EID " & _
        			"AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        			"AND lr.UniversalServiceId = lx.UniversalServiceId " & _
					"AND lx.ObservationId in ('CA','P','IPTH', 'VITDT') " 
					Set amalgaRS = conn_amalga.Execute(sql)
					'Loop through the recordset amalgaRS adding each record to the objRS1
					Do While Not amalgaRS.EOF
					  If Len(amalgaRS("result")) >0 Then
						
						
						IF amalgaRS("code")="CA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 10
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="P" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 11
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="IPTH" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 74
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="VITDT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 75
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						
					  End If
					  amalgaRS.MoveNext
					Loop
					amalgaRS.Close
					Set amalgaRS = Nothing
	End IF

	Next
	If not objRS1.EOF  then
		objRS1.Sort = "LabDate Desc, LabNum Asc"

				objRS1.MoveFirst
				jDate = 0
				iDate = objRS1("LabDate")%>
				<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb"><font size="-2">Date</font></td>
							<%Do While not objRS1.EOF%>

								<%If not iDate = jDate then%>
								<td align="center"><font size="-2"><%=objRS1("LabDate")%></font></td>
								<%End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>
						
						
                        <tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Ca</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 10
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<10 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=10 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>10 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=10 and previousValue<>10 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>10 and previousValue<10 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">P</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 11
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<11 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=11 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>11 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=11 and previousValue<>11 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>11 and previousValue<11 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">PTH</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 74
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<74 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=74 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>74 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=74 and previousValue<>74 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>74 and previousValue<74 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Vit D (25 Hydroxy)</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 75
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<75 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=75 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>75 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=75 and previousValue<>75 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>75 and previousValue<75 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" bgcolor="#dbdbdb"><font size="-2">Phos binder Dose</font></td>
							<%objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSIm = Server.CreateObject("ADODB.Recordset")
								objRSIm.Open "Select * From medication Where PatientID="&Request.QueryString("ID")&" and Category='PO4 Binders' and StartDate< '"&FormatDateTime(jDate,2)&"'  and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3%>

								<td align="center"><font size="-2">
								<%Do while not objRSIm.EOF%>
								<%=objRSIm("Medication")&" "&objRSIm("Dose")&"<br>"%>
								<%objRSIm.MoveNext
								Loop%>
								&nbsp;</font></td>
								
								<%objRSIm.Close
								Set objRSIm = Nothing
								End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>
						<tr>
							<td align="center" bgcolor="#dbdbdb"><font size="-2">Vitamin D Dose</font></td>
							<%objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSIm = Server.CreateObject("ADODB.Recordset")
								objRSIm.Open "Select * From medication Where PatientID="&Request.QueryString("ID")&" and Category='Vitamin D' and StartDate< '"&FormatDateTime(jDate,2)&"'  and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3%>

								<td align="center"><font size="-2">
								<%Do while not objRSIm.EOF%>
								<%=objRSIm("Medication")&" "&objRSIm("Dose")&"<br>"%>
								<%objRSIm.MoveNext
								Loop%>
								&nbsp;</font></td>
								
								<%objRSIm.Close
								Set objRSIm = Nothing
								End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>
						<tr>
							<td align="center" bgcolor="#dbdbdb"><font size="-2">Calcimimetic Dose</font></td>
							<%objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSIm = Server.CreateObject("ADODB.Recordset")
								objRSIm.Open "Select * From medication Where PatientID="&Request.QueryString("ID")&" and Category='Calcimimetic' and StartDate< '"&FormatDateTime(jDate,2)&"'  and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3%>

								<td align="center"><font size="-2">
								<%Do while not objRSIm.EOF%>
								<%=objRSIm("Medication")&" "&objRSIm("Dose")&"<br>"%>
								<%objRSIm.MoveNext
								Loop%>
								&nbsp;</font></td>
								
								<%objRSIm.Close
								Set objRSIm = Nothing
								End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>
						</table>
						
				<%objRS1.MoveFirst			
				
				End IF 
				
				objRS1.Close
					Set objRS1 = Nothing%>		
					
			
				<table>
				<tr><td>PTH target is:</td>
				    <td><input type=text name="txtPTHTarget<%=objRS("CKDID")%>"  maxlength=50 size=50 value="<%=objRS("PTHTarget")%>" ></td>
				</tr>
				<tr><td>Mineral bone metabolism is:</td>
				    <td><Select name="txtMineralTarget<%=objRS("CKDID")%>">
									<Option <% If objRS("MineralTarget")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("MineralTarget")="well controlled" Then Response.Write "Selected"%>>well controlled
									<Option <% If objRS("MineralTarget")="not at target" Then Response.Write "Selected"%>>not at target
								</Select></td>
				</tr>
				<tr><td>Plan:</td>
				    <td><input type=text name="txtMineralPlan<%=objRS("CKDID")%>" maxlength=500 size=70 value="<%=objRS("MineralPlan")%>">	</td>
				</tr>
				</table>
				
				
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						    <td ><p><font face="Arial Black">Nutrition</font></p></td>
						</tr>
						</Table>
						
						
	<%
	'to determine the greater lab date within the amalga table and the LabValue table
		maxdate= date()+1

		Set objRS1 = Server.CreateObject("ADODB.Recordset")
		adVarChar = 200
					adInteger = 3
					adDate = 7

					'Our PatientID field
       					 objRS1.Fields.Append "PatientID", adInteger, 20

					'Our LabValue or result field
        				objRS1.Fields.Append "LabValue", adVarChar, 2000

					'Our LabNum field
        				objRS1.Fields.Append "LabNum", adInteger, 15

					'Our LabDate field
        				objRS1.Fields.Append "LabDate", adDate, 50

					'Our EntryBy field
        				objRS1.Fields.Append "EntryBy", adVarChar, 50


					'Open the recordset
					objRS1.Open

		For iAdd=1 to 10

		maxOrigin= "None"
		MRN = "U" & Replace(objRS2("HospitalNum"),"-","")

		sql = "SELECT max(lr.ObservationDtTm) as maxcollectdate " & _
		"FROM azAEID.dbo.AEID203 e3," & _
        "azAEID.dbo.AEID201 e1," & _
        "azLab.dbo.OBR601 lr," & _
        "azLab.dbo.OBX601 lx," & _
        "uwCSI.dbo.max_labs m " & _
        "WHERE e3.SOIDexternal = '" & MRN & "' " & _
        "AND e3.OID = e1.OID " & _
        "AND e1.EID = lr.EID " & _
		"AND lr.ObservationDtTm < '" & maxdate & "' " & _
        "AND lr.EID = lx.EID " & _
        "AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        "AND lr.UniversalServiceId = lx.UniversalServiceId " & _
		"AND lx.ObservationId in ('ALB', 'PCRAT') " 
		Set amalgaRS = conn_amalga.Execute(sql)

		set objRS4 = Server.CreateObject("ADODB.Recordset")
		objRS4.Open "Select max(LabDate) as maxlabdate From LabValues Where LabNum in (27, 147) and LabDate < '"&maxdate&"' and PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3
		If not ISNULL(objRS4("maxlabdate")) and not ISNULL(amalgaRS("maxcollectdate") ) then
			If amalgaRS("maxcollectdate") > objRS4("maxlabdate") then
			maxdate = amalgaRS("maxcollectdate")
			maxOrigin = "amalga"
			Else
			maxdate = objRS4("maxlabdate")
			maxOrigin = "LabValue"
			End IF
		elseif not ISNULL(objRS4("maxlabdate")) then
		maxdate = objRS4("maxlabdate")
		maxOrigin = "LabValue"
		Elseif not ISNULL(amalgaRS("maxcollectdate") ) then
		maxdate =amalgaRS("maxcollectdate")
		maxOrigin = "amalga"
		End If
		objRS4.close
		Set objRS4 = Nothing
		amalgaRS.close
		Set amalgaRS = Nothing

		If Len(Request("txtStartDate")) = 0 Then
		  sqla = "AND lr.ObservationDtTm = '" & maxdate & "' "
		  sqlm = "AND LabDate = '" & maxdate & "' "
		Else
		  sqla = "AND lr.ObservationDtTm between '" & Request("txtStartDate") & "' and '" & Request("txtEndDate") & "' "
		  sqlm = "AND LabDate between '" & Request("txtStartDate") & "' and '" & Request("txtEndDate") & "' "
		End If

		if maxOrigin = "None" then

		Elseif maxOrigin = "LabValue" then
				set objRSMAX = Server.CreateObject("ADODB.Recordset")
				objRSMAX.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" "&sqlm&"and LabNum in (27, 147) order by LabDate Asc, LabNum Asc" , oConn, 1, 3
					'Loop through the recordset objRSMAX adding each record to the objRS1
					Do While Not objRSMAX.EOF
					'Create a new row in our recordset
     					  	 objRS1.AddNew
     					  	objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      		 objRS1("LabValue") = objRSMAX("LabValue")
						If objRSMAX("LabNum")=1 then
						objRS1("LabNum") = 2
						ElseIf objRSMAX("LabNum")=2 then
						objRS1("LabNum") = 1
						Else
						objRS1("LabNum") = objRSMAX("LabNum")
						End If

						objRS1("LabDate") = objRSMAX("LabDate")
						If Len(objRSMAX("EntryBy"))>0 then
							objRS1("EntryBy") = objRSMAX("EntryBy")
						End IF
        					objRS1.Update

					objRSMAX.MoveNext
					Loop

					objRSMAX.Close
					Set objRSMAX = Nothing

		Elseif maxOrigin = "amalga" then
					sql = "SELECT code=lx.ObservationId,result=lx.ObservationValue,collect_dttm=lr.ObservationDtTm " & _
					"FROM azAEID.dbo.AEID203 e3," & _
        			"azAEID.dbo.AEID201 e1," & _
        			"azLab.dbo.OBR601 lr," & _
        			"azLab.dbo.OBX601 lx," & _
        			"uwCSI.dbo.max_labs m " & _
        			"WHERE e3.SOIDexternal = '" & MRN & "' " & _
        			"AND e3.OID = e1.OID " & _
        			"AND e1.EID = lr.EID " & sqla & _
        			"AND lr.EID = lx.EID " & _
        			"AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        			"AND lr.UniversalServiceId = lx.UniversalServiceId " & _
					"AND lx.ObservationId in ('ALB', 'PCRAT') "
					Set amalgaRS = conn_amalga.Execute(sql)
					'Loop through the recordset amalgaRS adding each record to the objRS1
					Do While Not amalgaRS.EOF
					  If Len(amalgaRS("result")) >0 Then
						
						
						IF amalgaRS("code")="ALB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 27
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="PCRAT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 147
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
					  End If
					  amalgaRS.MoveNext
					Loop
					amalgaRS.Close
					Set amalgaRS = Nothing
	End IF

	Next
	
	If not objRS1.EOF  then
		objRS1.Sort = "LabDate Desc, LabNum Asc"

				objRS1.MoveFirst
				jDate = 0
				iDate = objRS1("LabDate")%>
				<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb"><font size="-2">Date</font></td>
							<%Do While not objRS1.EOF%>

								<%If not iDate = jDate then%>
								<td align="center"><font size="-2"><%=objRS1("LabDate")%></font></td>
								<%End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>
						
						
                       <tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">ALB</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 27
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<27 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=27 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>27 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=27 and previousValue<>27 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>27 and previousValue<27 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Protein/Cr</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 147
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<147 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=147 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>147 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=147 and previousValue<>147 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>147 and previousValue<147 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						
						</table>
						
				<%objRS1.MoveFirst			
				
				End IF 
				objRS1.Close
					Set objRS1 = Nothing%>		
					
				
					<table>
				<tr><td>Dietician  information:</td>
				    <td># dairy servings/day <input type=text name="txtDairyDaily<%=objRS("CKDID")%>" maxlength=50 size=15 value="<%=objRS("DairyDaily")%>">
				    <br />Protein intake mg/kg/day <input type=text name="txtProteinIntake<%=objRS("CKDID")%>" maxlength=50 size=15 value="<%=objRS("ProteinIntake")%>">
				    <br />Sodium mg/day <input type=text name="txtSodiumIntake<%=objRS("CKDID")%>" maxlength=50 size=15 value="<%=objRS("SodiumIntake")%>">
				    <br /># fish servings/week <input type=text name="txtFishWeekly<%=objRS("CKDID")%>" maxlength=50 size=15 value="<%=objRS("FishWeekly")%>"></td>
				</tr>    
				<tr><td>Nutritional status is:</td>
				    <td><Select name="txtNutritionTarget<%=objRS("CKDID")%>">
									<Option <% If objRS("NutritionTarget")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("NutritionTarget")="at target" Then Response.Write "Selected"%>>at target
									<Option <% If objRS("NutritionTarget")="not at target" Then Response.Write "Selected"%>>not at target
								</Select></td>
				</tr>
				<tr><td>Plan:</td>
				    <td><input type=text name="txtNutritionPlan<%=objRS("CKDID")%>" maxlength=500 size=70 value="<%=objRS("NutritionPlan")%>">	</td>
				</tr>
				</table>
			
				
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						    <td ><p><font face="Arial Black">Electrolytes/Acid Base Status</font></p></td>
						</tr>
						</Table>
						
						
	<%
	'to determine the greater lab date within the amalga table and the LabValue table
		maxdate= date()+1

		Set objRS1 = Server.CreateObject("ADODB.Recordset")
		adVarChar = 200
					adInteger = 3
					adDate = 7

					'Our PatientID field
       					 objRS1.Fields.Append "PatientID", adInteger, 20

					'Our LabValue or result field
        				objRS1.Fields.Append "LabValue", adVarChar, 2000

					'Our LabNum field
        				objRS1.Fields.Append "LabNum", adInteger, 15

					'Our LabDate field
        				objRS1.Fields.Append "LabDate", adDate, 50

					'Our EntryBy field
        				objRS1.Fields.Append "EntryBy", adVarChar, 50


					'Open the recordset
					objRS1.Open

		For iAdd=1 to 10

		maxOrigin= "None"
		MRN = "U" & Replace(objRS2("HospitalNum"),"-","")

		sql = "SELECT max(lr.ObservationDtTm) as maxcollectdate " & _
		"FROM azAEID.dbo.AEID203 e3," & _
        "azAEID.dbo.AEID201 e1," & _
        "azLab.dbo.OBR601 lr," & _
        "azLab.dbo.OBX601 lx," & _
        "uwCSI.dbo.max_labs m " & _
        "WHERE e3.SOIDexternal = '" & MRN & "' " & _
        "AND e3.OID = e1.OID " & _
        "AND e1.EID = lr.EID " & _
		"AND lr.ObservationDtTm < '" & maxdate & "' " & _
        "AND lr.EID = lx.EID " & _
        "AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        "AND lr.UniversalServiceId = lx.UniversalServiceId " & _
		"AND lx.ObservationId in ('K','CO2') " 
		Set amalgaRS = conn_amalga.Execute(sql)

		set objRS4 = Server.CreateObject("ADODB.Recordset")
		objRS4.Open "Select max(LabDate) as maxlabdate From LabValues Where LabNum in (1,4) and LabDate < '"&maxdate&"' and PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3
		If not ISNULL(objRS4("maxlabdate")) and not ISNULL(amalgaRS("maxcollectdate") ) then
			If amalgaRS("maxcollectdate") > objRS4("maxlabdate") then
			maxdate = amalgaRS("maxcollectdate")
			maxOrigin = "amalga"
			Else
			maxdate = objRS4("maxlabdate")
			maxOrigin = "LabValue"
			End IF
		elseif not ISNULL(objRS4("maxlabdate")) then
		maxdate = objRS4("maxlabdate")
		maxOrigin = "LabValue"
		Elseif not ISNULL(amalgaRS("maxcollectdate") ) then
		maxdate =amalgaRS("maxcollectdate")
		maxOrigin = "amalga"
		End If
		objRS4.close
		Set objRS4 = Nothing
		amalgaRS.close
		Set amalgaRS = Nothing

		If Len(Request("txtStartDate")) = 0 Then
		  sqla = "AND lr.ObservationDtTm = '" & maxdate & "' "
		  sqlm = "AND LabDate = '" & maxdate & "' "
		Else
		  sqla = "AND lr.ObservationDtTm between '" & Request("txtStartDate") & "' and '" & Request("txtEndDate") & "' "
		  sqlm = "AND LabDate between '" & Request("txtStartDate") & "' and '" & Request("txtEndDate") & "' "
		End If

		if maxOrigin = "None" then

		Elseif maxOrigin = "LabValue" then
				set objRSMAX = Server.CreateObject("ADODB.Recordset")
				objRSMAX.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" "&sqlm&"and LabNum in (1,4) order by LabDate Asc, LabNum Asc" , oConn, 1, 3
					'Loop through the recordset objRSMAX adding each record to the objRS1
					Do While Not objRSMAX.EOF
					'Create a new row in our recordset
     					  	 objRS1.AddNew
     					  	objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      		 objRS1("LabValue") = objRSMAX("LabValue")
						
						objRS1("LabNum") = objRSMAX("LabNum")
						
						objRS1("LabDate") = objRSMAX("LabDate")
						If Len(objRSMAX("EntryBy"))>0 then
							objRS1("EntryBy") = objRSMAX("EntryBy")
						End IF
        					objRS1.Update

					objRSMAX.MoveNext
					Loop

					objRSMAX.Close
					Set objRSMAX = Nothing

		Elseif maxOrigin = "amalga" then
					sql = "SELECT code=lx.ObservationId,result=lx.ObservationValue,collect_dttm=lr.ObservationDtTm " & _
					"FROM azAEID.dbo.AEID203 e3," & _
        			"azAEID.dbo.AEID201 e1," & _
        			"azLab.dbo.OBR601 lr," & _
        			"azLab.dbo.OBX601 lx," & _
        			"uwCSI.dbo.max_labs m " & _
        			"WHERE e3.SOIDexternal = '" & MRN & "' " & _
        			"AND e3.OID = e1.OID " & _
        			"AND e1.EID = lr.EID " & sqla & _
        			"AND lr.EID = lx.EID " & _
        			"AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        			"AND lr.UniversalServiceId = lx.UniversalServiceId " & _
					"AND lx.ObservationId in ('K','CO2') " 
					Set amalgaRS = conn_amalga.Execute(sql)
					'Loop through the recordset amalgaRS adding each record to the objRS1
					Do While Not amalgaRS.EOF
					  If Len(amalgaRS("result")) >0 Then
						
						
						IF amalgaRS("code")="K" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 1
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="CO2" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = amalgaRS("result")
							objRS1("LabNum") = 4
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
					  End If
					  amalgaRS.MoveNext
					Loop
					amalgaRS.Close
					Set amalgaRS = Nothing
	End IF

	Next
	
	If not objRS1.EOF  then
		objRS1.Sort = "LabDate Desc, LabNum Asc"

				objRS1.MoveFirst
				jDate = 0
				iDate = objRS1("LabDate")%>
				<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb"><font size="-2">Date</font></td>
							<%Do While not objRS1.EOF%>

								<%If not iDate = jDate then%>
								<td align="center"><font size="-2"><%=objRS1("LabDate")%></font></td>
								<%End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>
						
						
                       <tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">K</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 1
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<1 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=1 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>1 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=1 and previousValue<>1 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>1 and previousValue<1 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						 <tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">CO2</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 4
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<4 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=4 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>4 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=4 and previousValue<>4 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>4 and previousValue<4 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" bgcolor="#dbdbdb"><font size="-2">Sodium Bicarbonate Dose</font></td>
							<%objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSIm = Server.CreateObject("ADODB.Recordset")
								objRSIm.Open "Select * From medication Where PatientID="&Request.QueryString("ID")&" and Medication='Sodium Bicarbonate' and StartDate< '"&FormatDateTime(jDate,2)&"'  and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3%>

								<td align="center"><font size="-2">
								<%Do while not objRSIm.EOF%>
								<%=objRSIm("Medication")&" "&objRSIm("Dose")&"<br>"%>
								<%objRSIm.MoveNext
								Loop%>
								&nbsp;</font></td>
								
								<%objRSIm.Close
								Set objRSIm = Nothing
								End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>
						</table>
						
				<%objRS1.MoveFirst			
				
				End IF 
				
				objRS1.Close
					Set objRS1 = Nothing%>		
					
				
				<table>
				<tr><td>Patient is:</td>
				    <td><Select name="txtElectrolyte<%=objRS("CKDID")%>">
									<Option <% If objRS("Electrolyte")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Electrolyte")="normo" Then Response.Write "Selected"%>>normo
									<Option <% If objRS("Electrolyte")="hyperkalemic" Then Response.Write "Selected"%>>hyperkalemic
									<Option <% If objRS("Electrolyte")="hypokalemic" Then Response.Write "Selected"%>>hypokalemic
								</Select></td>
				</tr>
				<tr><td>Metabolic acidosis:</td>
				    <td><Select name="txtMetabolicAcidosis<%=objRS("CKDID")%>">
									<Option <% If objRS("MetabolicAcidosis")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("MetabolicAcidosis")="yes" Then Response.Write "Selected"%>>yes
									<Option <% If objRS("MetabolicAcidosis")="no" Then Response.Write "Selected"%>>no
								</Select></td>
				</tr>
				<tr><td>Plan:</td>
				    <td><input type=text name="txtElectrolytePlan<%=objRS("CKDID")%>" maxlength=500 size=70 value="<%=objRS("ElectrolytePlan")%>">	</td>
				</tr>
				</table>
				
				
				
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						    <td ><p><font face="Arial Black">Choice of Dialysis Modality</font></p></td>
						</tr>
						</Table>
				<table>
				<tr><td>Attended KEEP class on:</td>
				    <td><input type=text name="txtKEEPClass<%=objRS("CKDID")%>" maxlength=50 size=40 value="<%=objRS("KEEPClass")%>"></td>
				</tr>
				<tr><td>Attended Choices Program on:</td>
				    <td><input type=text name="txtChoicesPg<%=objRS("CKDID")%>" maxlength=50 size=40 value="<%=objRS("ChoicesPg")%>"></td>
				</tr>
				<tr><td>Modality chosen:</td>
				    <td><Select name="txtDialysisMode<%=objRS("CKDID")%>">
									<Option <% If objRS("DialysisMode")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("DialysisMode")="in center hemodialysis" Then Response.Write "Selected"%>>in center hemodialysis
									<Option <% If objRS("DialysisMode")="home hemodialysis" Then Response.Write "Selected"%>>home hemodialysis
									<Option <% If objRS("DialysisMode")="peritoneal dialysis" Then Response.Write "Selected"%>>peritoneal dialysis
								</Select></td>
				</tr>
				</table>		
						
				
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						    <td ><p><font face="Arial Black">Dialysis Access</font></p></td>
						</tr>
						</Table>
				<table>
				<tr><td>Type:</td>
				    <td><input type=text name="txtAccessType<%=objRS("CKDID")%>" maxlength=50 size=40 value="<%=objRS("AccessType")%>"></td>
				</tr>
				<tr><td>Surgeon:</td>
				    <td><input type=text name="txtAccessSurgeon<%=objRS("CKDID")%>" maxlength=50 size=40 value="<%=objRS("AccessSurgeon")%>"></td>
				</tr>
				<tr><td>Date of Access Placement:</td>
				    <td><input type=text name="txtAccessPlcmt<%=objRS("CKDID")%>" maxlength=50 size=40 value="<%=objRS("AccessPlcmt")%>"></td>
				</tr>
				<tr><td>Interventions:</td>
				    <td><input type=text name="txtAccessIntervention<%=objRS("CKDID")%>" maxlength=50 size=40 value="<%=objRS("AccessIntervention")%>"></td>
				</tr>
				</table>			
						
				
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						    <td ><p><font face="Arial Black">Transplant Readiness</font></p></td>
						</tr>
						</Table>
				<table>
				<tr><td>Educated about tx options on:</td>
				    <td><input type=text name="txtTxEducation<%=objRS("CKDID")%>" maxlength=50 size=40 value="<%=objRS("TxEducation")%>"></td>
				</tr>
				<tr><td>Referred for tx on:</td>
				    <td><input type=text name="txtTxReferral<%=objRS("CKDID")%>" maxlength=50 size=40 value="<%=objRS("TxReferral")%>"></td>
				</tr>
				<tr><td>Seen by tx team on:</td>
				    <td><input type=text name="txtTxTeam<%=objRS("CKDID")%>" maxlength=50 size=40 value="<%=objRS("TxTeam")%>"></td>
				</tr>
				<tr><td>Waitlisted for tx on:</td>
				    <td><input type=text name="txtTxWaitlist<%=objRS("CKDID")%>" maxlength=50 size=40 value="<%=objRS("TxWaitlist")%>"></td>
				</tr>
				<tr><td>Potential living donor:</td>
				    <td><input type=text name="txtTxLKD<%=objRS("CKDID")%>" maxlength=50 size=40 value="<%=objRS("TxLKD")%>"></td>
				</tr>
				</table>					
						
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						    <td ><p><font face="Arial Black">General Health Maintenance</font></p></td>
						</tr>
						</Table>				
				<table>
				<tr><td>Exercise:</td>
				    <td><input type=text name="txtExercise<%=objRS("CKDID")%>" maxlength=50 size=40 value="<%=objRS("Exercise")%>"></td>
				</tr>
				<tr><td>ETOH:</td>
				    <td><input type=text name="txtETOH<%=objRS("CKDID")%>" maxlength=50 size=40 value="<%=objRS("ETOH")%>"></td>
				</tr>
				<tr><td>Smoking:</td>
				    <td><input type=text name="txtSmoking<%=objRS("CKDID")%>" maxlength=50 size=40 value="<%=objRS("Smoking")%>"></td>
				</tr>
				<tr><td>If smoker, plan for smoking cessation:</td>
				    <td><input type=text name="txtSmokingCessation<%=objRS("CKDID")%>" maxlength=50 size=40 value="<%=objRS("SmokingCessation")%>"></td>
				</tr>
				
				</table>	
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						    <td ><p><font face="Arial Black">Other Assessment/Plan</font></p></td>
						</tr>
						</Table>
				<textarea rows=4 cols=57 name="txtAssessPlan<%=objRS("CKDID")%>" ><%=objRS("AssessPlan")%></textarea>							
						<hr>
											
	<%End if 				
					objRS.MoveNext
							Loop
							
					
					objRS.Close
					Set objRS = Nothing	
					
					

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
                   
                   conn_amalga.Close
					Set conn_amalga = Nothing

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

