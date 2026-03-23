<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
<%Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientFUVisit"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "VID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("VID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute%>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
			<tr>
				
				<td valign="top" width="597">



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
				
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

					%>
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
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><p>Visit Date: <font color="Red"><%=objRS2("VisitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
				<%


	If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE FUVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", FUNextAppoint = '"& Cstr(newstr(Request.Form("txtFUNextAppoint")))&"'"
					strSQL = strSQL & ", FUNextLabs = '"& Cstr(newstr(Request.Form("txtFUNextLabs")))&"'"
					strSQL = strSQL & ", FUAddAppoint = '"& Cstr(newstr(Request.Form("txtFUAddAppoint"))) & "'"
					strSQL = strSQL & ", FUNewMeds = '"& Cstr(newstr(Request.Form("txtFUNewMeds")))&"'"
					strSQL = strSQL & ", FUChangeMeds = '"& Cstr(newstr(Request.Form("txtFUChangeMeds")))&"'"
					strSQL = strSQL & ", FUComments = '"& Cstr(newstr(Request.Form("txtFUComments")))&"'"
						If Request.Form("txtFUTesting") = 1 Then strSQL = strSQL & ", FUTesting = 1 " Else strSQL = strSQL & ", FUTesting = 0 "
						If Request.Form("txtABDCT") = 1 Then strSQL = strSQL & ", ABDCT = 1 " Else strSQL = strSQL & ", ABDCT = 0 "
						If Request.Form("txtABDMRI") = 1 Then strSQL = strSQL & ", ABDMRI = 1 " Else strSQL = strSQL & ", ABDMRI = 0 "
						If Request.Form("txtABDUS") = 1 Then strSQL = strSQL & ", ABDUS = 1 " Else strSQL = strSQL & ", ABDUS = 0 "
						If Request.Form("txtAbdUSEnhanced") = 1 Then strSQL = strSQL & ", AbdUSEnhanced = 1 " Else strSQL = strSQL & ", AbdUSEnhanced = 0 "
						If Request.Form("txtAFP") = 1 Then strSQL = strSQL & ", AFP = 1 " Else strSQL = strSQL & ", AFP = 0 "
						If Request.Form("txtAnesthesia") = 1 Then strSQL = strSQL & ", Anesthesia = 1 " Else strSQL = strSQL & ", Anesthesia = 0 "
						If Request.Form("txtCardiacConsult") = 1 Then strSQL = strSQL & ", CardiacConsult = 1 " Else strSQL = strSQL & ", CardiacConsult = 0 "
						If Request.Form("txtCardiacCT") = 1 Then strSQL = strSQL & ", CardiacCT = 1 " Else strSQL = strSQL & ", CardiacCT = 0 "
						If Request.Form("txtCardiacFU") = 1 Then strSQL = strSQL & ", CardiacFU = 1 " Else strSQL = strSQL & ", CardiacFU = 0 "
						If Request.Form("txtCardiacMRI") = 1 Then strSQL = strSQL & ", CardiacMRI = 1 " Else strSQL = strSQL & ", CardiacMRI = 0 "
						If Request.Form("txtCarotidDop") = 1 Then strSQL = strSQL & ", CarotidDop = 1 " Else strSQL = strSQL & ", CarotidDop = 0 "
						If Request.Form("txtChestCT") = 1 Then strSQL = strSQL & ", ChestCT = 1 " Else strSQL = strSQL & ", ChestCT = 0 "
						If Request.Form("txtChestXRay") = 1 Then strSQL = strSQL & ", ChestXRay = 1 " Else strSQL = strSQL & ", ChestXRay = 0 "
						If Request.Form("txtColon") = 1 Then strSQL = strSQL & ", Colon = 1 " Else strSQL = strSQL & ", Colon = 0 "
						If Request.Form("txtCoronaryAngio") = 1 Then strSQL = strSQL & ", CoronaryAngio = 1 " Else strSQL = strSQL & ", CoronaryAngio = 0 "
						If Request.Form("txtDDC") = 1 Then strSQL = strSQL & ", DDC = 1 " Else strSQL = strSQL & ", DDC = 0 "
						If Request.Form("txtDEXA") = 1 Then strSQL = strSQL & ", DEXA = 1 " Else strSQL = strSQL & ", DEXA = 0 "
						If Request.Form("txtEKG") = 1 Then strSQL = strSQL & ", EKG = 1 " Else strSQL = strSQL & ", EKG = 0 "
						If Request.Form("txtECHO") = 1 Then strSQL = strSQL & ", ECHO = 1 " Else strSQL = strSQL & ", ECHO = 0 "
						If Request.Form("txtEndocrineConsult") = 1 Then strSQL = strSQL & ", EndocrineConsult = 1 " Else strSQL = strSQL & ", EndocrineConsult = 0 "
						If Request.Form("txtERCP") = 1 Then strSQL = strSQL & ", ERCP = 1 " Else strSQL = strSQL & ", ERCP = 0 "
						If Request.Form("txtHeadCT") = 1 Then strSQL = strSQL & ", HeadCT = 1 " Else strSQL = strSQL & ", HeadCT = 0 "
						If Request.Form("txtHeadMRI") = 1 Then strSQL = strSQL & ", HeadMRI = 1 " Else strSQL = strSQL & ", HeadMRI = 0 "
						If Request.Form("txtHematology") = 1 Then strSQL = strSQL & ", Hematology = 1 " Else strSQL = strSQL & ", Hematology = 0 "
						If Request.Form("txtIDConsult") = 1 Then strSQL = strSQL & ", IDConsult = 1 " Else strSQL = strSQL & ", IDConsult = 0 "
						If Request.Form("txtIRConsult") = 1 Then strSQL = strSQL & ", IRConsult = 1 " Else strSQL = strSQL & ", IRConsult = 0 "
						If Request.Form("txtInfluenza") = 1 Then strSQL = strSQL & ", Influenza = 1 " Else strSQL = strSQL & ", Influenza = 0 "
						If Request.Form("txtLVOPP") = 1 Then strSQL = strSQL & ", LVOPP = 1 " Else strSQL = strSQL & ", LVOPP = 0 "
						If Request.Form("txtLiverBx") = 1 Then strSQL = strSQL & ", LiverBx = 1 " Else strSQL = strSQL & ", LiverBx = 0 "
						If Request.Form("txtNutrition") = 1 Then strSQL = strSQL & ", Nutrition = 1 " Else strSQL = strSQL & ", Nutrition = 0 "
						If Request.Form("txtPulmonary") = 1 Then strSQL = strSQL & ", Pulmonary = 1 " Else strSQL = strSQL & ", Pulmonary = 0 "
						If Request.Form("txtRenalConsult") = 1 Then strSQL = strSQL & ", RenalConsult = 1 " Else strSQL = strSQL & ", RenalConsult = 0 "
						If Request.Form("txtRheumatology") = 1 Then strSQL = strSQL & ", Rheumatology = 1 " Else strSQL = strSQL & ", Rheumatology = 0 "
						If Request.Form("txtSCCAOncology") = 1 Then strSQL = strSQL & ", SCCAOncology = 1 " Else strSQL = strSQL & ", SCCAOncology = 0 "
						If Request.Form("txtStressTest") = 1 Then strSQL = strSQL & ", StressTest = 1 " Else strSQL = strSQL & ", StressTest = 0 "
						If Request.Form("txtUSTIPS") = 1 Then strSQL = strSQL & ", USTIPS = 1 " Else strSQL = strSQL & ", USTIPS = 0 "
						If Request.Form("txtTXNeph") = 1 Then strSQL = strSQL & ", TXNeph = 1 " Else strSQL = strSQL & ", TXNeph = 0 "
						If Request.Form("txtVascular") = 1 Then strSQL = strSQL & ", Vascular = 1 " Else strSQL = strSQL & ", Vascular = 0 "
						If Request.Form("txtOtherTest") = 1 Then strSQL = strSQL & ", OtherTest = 1 " Else strSQL = strSQL & ", OtherTest = 0 "
					strSQL = strSQL & ", ABDCTDetail = '"& Cstr(newstr(Request.Form("txtABDCTDetail")))&"'"	
					strSQL = strSQL & ", ABDMRIDetail = '"& Cstr(newstr(Request.Form("txtABDMRIDetail")))&"'"	
					strSQL = strSQL & ", ABDUSDetail = '"& Cstr(newstr(Request.Form("txtABDUSDetail")))&"'"	
					strSQL = strSQL & ", AbdUSEnhancedDetail = '"& Cstr(newstr(Request.Form("txtAbdUSEnhancedDetail")))&"'"	
					strSQL = strSQL & ", AFPDetail = '"& Cstr(newstr(Request.Form("txtAFPDetail")))&"'"	
					strSQL = strSQL & ", AnesthesiaDetail = '"& Cstr(newstr(Request.Form("txtAnesthesiaDetail")))&"'"	
					strSQL = strSQL & ", CardiacConsultDetail = '"& Cstr(newstr(Request.Form("txtCardiacConsultDetail")))&"'"	
					strSQL = strSQL & ", CardiacCTDetail = '"& Cstr(newstr(Request.Form("txtCardiacCTDetail")))&"'"	
					strSQL = strSQL & ", CardiacFUDetail = '"& Cstr(newstr(Request.Form("txtCardiacFUDetail")))&"'"	
					strSQL = strSQL & ", CardiacMRIDetail = '"& Cstr(newstr(Request.Form("txtCardiacMRIDetail")))&"'"	
					strSQL = strSQL & ", ChestCTDetail = '"& Cstr(newstr(Request.Form("txtChestCTDetail")))&"'"	
					strSQL = strSQL & ", CarotidDopDetail = '"& Cstr(newstr(Request.Form("txtCarotidDopDetail")))&"'"	
					strSQL = strSQL & ", ChestXRayDetail = '"& Cstr(newstr(Request.Form("txtChestXRayDetail")))&"'"	
					strSQL = strSQL & ",  ColonDetail  = '"& Cstr(newstr(Request.Form("txtColonDetail")))&"'"	
					strSQL = strSQL & ", CoronaryAngioDetail = '"& Cstr(newstr(Request.Form("txtCoronaryAngioDetail")))&"'"	
					strSQL = strSQL & ", DDCDetail = '"& Cstr(newstr(Request.Form("txtDDCDetail")))&"'"	
					strSQL = strSQL & ", DexaDetail = '"& Cstr(newstr(Request.Form("txtDexaDetail")))&"'"	
					strSQL = strSQL & ", ECHODetail = '"& Cstr(newstr(Request.Form("txtECHODetail")))&"'"	
					strSQL = strSQL & ", EKGDetail = '"& Cstr(newstr(Request.Form("txtEKGDetail")))&"'"	
					strSQL = strSQL & ", EndocrineConsultDetail = '"& Cstr(newstr(Request.Form("txtEndocrineConsultDetail")))&"'"	
					strSQL = strSQL & ", ERCPDetail = '"& Cstr(newstr(Request.Form("txtERCPDetail")))&"'"	
					strSQL = strSQL & ", HeadCTDetail = '"& Cstr(newstr(Request.Form("txtHeadCTDetail")))&"'"	
					strSQL = strSQL & ", HeadMRIDetail = '"& Cstr(newstr(Request.Form("txtHeadMRIDetail")))&"'"	
					strSQL = strSQL & ", HematologyDetail = '"& Cstr(newstr(Request.Form("txtHematologyDetail")))&"'"	
					strSQL = strSQL & ", IDConsultDetail = '"& Cstr(newstr(Request.Form("txtIDConsultDetail")))&"'"	
					strSQL = strSQL & ",  InfluenzaDetail = '"& Cstr(newstr(Request.Form("txtInfluenzaDetail")))&"'"	
					strSQL = strSQL & ", IRConsultDetail = '"& Cstr(newstr(Request.Form("txtIRConsultDetail")))&"'"	
					strSQL = strSQL & ", LVOPPDetail = '"& Cstr(newstr(Request.Form("txtLVOPPDetail")))&"'"
					strSQL = strSQL & ", LiverBxDetail = '"& Cstr(newstr(Request.Form("txtLiverBxDetail")))&"'"
					strSQL = strSQL & ", NutritionDetail = '"& Cstr(newstr(Request.Form("txtNutritionDetail")))&"'"
					strSQL = strSQL & ", PulmonaryDetail = '"& Cstr(newstr(Request.Form("txtPulmonaryDetail")))&"'"
					strSQL = strSQL & ", RenalConsultDetail = '"& Cstr(newstr(Request.Form("txtRenalConsultDetail")))&"'"
					strSQL = strSQL & ", RheumatologyDetail = '"& Cstr(newstr(Request.Form("txtRheumatologyDetail")))&"'"
					strSQL = strSQL & ", SCCAOncologyDetail = '"& Cstr(newstr(Request.Form("txtSCCAOncologyDetail")))&"'"
					strSQL = strSQL & ", StressTestDetail = '"& Cstr(newstr(Request.Form("txtStressTestDetail")))&"'"
					strSQL = strSQL & ", USTIPSDetail = '"& Cstr(newstr(Request.Form("txtUSTIPSDetail")))&"'"
					strSQL = strSQL & ", TXNephDetail = '"& Cstr(newstr(Request.Form("txtTXNephDetail")))&"'"
					strSQL = strSQL & ", VascularDetail = '"& Cstr(newstr(Request.Form("txtVascularDetail")))&"'"
					strSQL = strSQL & ", OtherTestDetail = '"& Cstr(newstr(Request.Form("txtOtherTestDetail")))&"'"
					

					'Set the Where clause
					strSQL = strSQL & " Where (VisitID =" & Request.QueryString("VID")&") "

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
					objRS.Open "Select * From FUVisits Where VisitID="&Request.QueryString("VID")&" " , oConn, 1, 3
    
   %>

				<p><center><font face="Arial Black">Liver Transplant Surgery Clinic <br />Patient Visit Instructions</font></center></p>
				<form action="visitSummary.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay>
				<input type="hidden" name="Action" value="Update">
		<Table border=0 cellpadding="0" cellspacing="2" width="115%" ID="Table1">
			<tr>
				<td bgcolor="#dbdbdb"><p><font face="Arial Black">Next Appointment:</font></p></td>
				<td><textarea rows=2 cols=50 name=txtFUNextAppoint><%=objRS("FUNextAppoint")%></textarea></td>
			</tr>
			<tr></tr>
			<tr>
				<td bgcolor="#dbdbdb"><p><font face="Arial Black">Next Labs:</font></p></td>
				<td><textarea rows=2 cols=50 name=txtFUNextLabs><%=objRS("FUNextLabs")%></textarea></td>
			</tr>

			<tr></tr>
			<tr>
				<td bgcolor="#dbdbdb"><p><font face="Arial Black">Additonal Appointment(s):</font></p></td>
				<td><textarea rows=2 cols=50 name=txtFUAddAppoint><%=objRS("FUAddAppoint")%></textarea></td>
			</tr>
			
			<tr></tr>
			<tr>
			    <td ><font face="Arial Black" size="+1">Testing Needed<input type=checkbox name="txtFUTesting" value=1 <%if objRS("FUTesting") then Response.Write "CHECKED"%> ></td>
			    <td></td>
			    </tr>
			
			<tr><td colspan="2">
            <Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr>
								<td bgcolor="#dbdbdb" colspan="5" ><font face="Arial Black">Testing</font></td>

						</tr>
						<tr><td width="20%"><input type=checkbox name="txtABDCT" value=1 <% if objRS("ABDCT") then Response.Write "CHECKED"%> ID="Checkbox79">Abd CT: <input type=text name=txtABDCTDetail maxlength=500 size=20 value="<%=objRS("ABDCTDetail")%>"></td>
							<td width="20%"><input type=checkbox name="txtABDMRI" value=1 <% if objRS("ABDMRI") then Response.Write "CHECKED"%> ID="Checkbox96">Abd MRI: <input type=text name=txtABDMRIDetail maxlength=500 size=20 value="<%=objRS("ABDMRIDetail")%>"></td>
						</tr>
						<tr>	<td width="20%"><input type=checkbox name="txtABDUS" value=1 <% if objRS("ABDUS") then Response.Write "CHECKED"%> ID="Checkbox194">Abd US: <input type=text name=txtABDUSDetail maxlength=500 size=20 value="<%=objRS("ABDUSDetail")%>"></td>
							<td width="20%"><input type=checkbox name="txtAbdUSEnhanced" value=1 <% if objRS("AbdUSEnhanced") then Response.Write "CHECKED"%> ID="Checkbox232">Abd US Contrast Enh.: <input type=text name=txtAbdUSEnhancedDetail maxlength=500 size=20 value="<%=objRS("AbdUSEnhancedDetail")%>"></td>
							
						</tr>
						<tr><td width="20%" ><input type=checkbox name="txtAFP" value=1 <% if objRS("AFP") then Response.Write "CHECKED"%> ID="Checkbox233">AFP: <input type=text name=txtAFPDetail maxlength=500 size=20 value="<%=objRS("AFPDetail")%>"></td>
							<td width="20%" ><input type=checkbox name="txtAnesthesia" value=1 <% if objRS("Anesthesia") then Response.Write "CHECKED"%> ID="Checkbox124">Anesthesia: <input type=text name=txtAnesthesiaDetail maxlength=500 size=20 value="<%=objRS("AnesthesiaDetail")%>"></td>
                         </tr>
						<tr>   <td ><input type=checkbox name="txtCardiacConsult" value=1 <% if objRS("CardiacConsult") then Response.Write "CHECKED"%> ID="Checkbox148">Cardiac Consult: <input type=text name=txtCardiacConsultDetail maxlength=500 size=20 value="<%=objRS("CardiacConsultDetail")%>"></td>
							
						<td ><input type=checkbox name="txtCardiacCT" value=1 <% if objRS("CardiacCT") then Response.Write "CHECKED"%> ID="Checkbox184">Cardiac CT: <input type=text name=txtCardiacCTDetail maxlength=500 size=20 value="<%=objRS("CardiacCTDetail")%>"></td>
						</tr>
						<tr>	<td ><input type=checkbox name="txtCardiacFU" value=1 <% if objRS("CardiacFU") then Response.Write "CHECKED"%> ID="Checkbox187">Cardiac F/U: <input type=text name=txtCardiacFUDetail maxlength=500 size=20 value="<%=objRS("CardiacFUDetail")%>"></td>
							<td ><input type=checkbox name="txtCardiacMRI" value=1 <% if objRS("CardiacMRI") then Response.Write "CHECKED"%> ID="Checkbox188">Cardiac MRI: <input type=text name=txtCardiacMRIDetail maxlength=500 size=20 value="<%=objRS("CardiacMRIDetail")%>"></td>
						</tr>
						<tr>	<td ><input type=checkbox name="txtChestCT" value=1 <% if objRS("ChestCT") then Response.Write "CHECKED"%> ID="Checkbox159">Chest CT: <input type=text name=txtChestCTDetail maxlength=500 size=20 value="<%=objRS("ChestCTDetail")%>"></td>
							<td ><input type=checkbox name="txtCarotidDop" value=1 <% if objRS("CarotidDop") then Response.Write "CHECKED"%> ID="Checkbox159">Carotid Doppler: <input type=text name=txtCarotidDopDetail maxlength=500 size=20 value="<%=objRS("CarotidDopDetail")%>"></td>
							
						</tr>
						<tr><td > <input type=checkbox name="txtChestXRay" value=1 <% if objRS("ChestXRay") then Response.Write "CHECKED"%> ID="Checkbox185">Chest X-Ray: <input type=text name=txtChestXRayDetail maxlength=500 size=20 value="<%=objRS("ChestXRayDetail")%>"></td>
							<td>  <input type=checkbox name="txtColon" value=1 <% if objRS("Colon") then Response.Write "CHECKED"%> ID="Checkbox99">Colon: <input type=text name=txtColonDetail maxlength=500 size=20 value="<%=objRS("ColonDetail")%>"></td>
							</tr>
						<tr><td>  <input type=checkbox name="txtCoronaryAngio" value=1 <% if objRS("CoronaryAngio") then Response.Write "CHECKED"%> ID="Checkbox17">Coronary Angiogram: <input type=text name=txtCoronaryAngioDetail maxlength=500 size=20 value="<%=objRS("CoronaryAngioDetail")%>"></td>
						    <td>  <input type=checkbox name="txtDDC" value=1 <% if objRS("DDC") then Response.Write "CHECKED"%> ID="Checkbox131">DDC: <input type=text name=txtDDCDetail maxlength=500 size=20 value="<%=objRS("DDCDetail")%>"></td>
						    
						</tr>
						<tr><td > <input type=checkbox name="txtDEXA" value=1 <% if objRS("DEXA") then Response.Write "CHECKED"%> ID="Checkbox101">DEXA: <input type=text name=txtDexaDetail maxlength=500 size=20 value="<%=objRS("DexaDetail")%>"></td>
							
							<td > <input type=checkbox name="txtECHO" value=1 <% if objRS("ECHO") then Response.Write "CHECKED"%> ID="Checkbox20">ECHO: <input type=text name=txtECHODetail maxlength=500 size=20 value="<%=objRS("ECHODetail")%>"></td>
							
						    
						</tr>
						<tr><td > <input type=checkbox name="txtEKG" value=1 <% if objRS("EKG") then Response.Write "CHECKED"%> ID="Checkbox87">EKG: <input type=text name=txtEKGDetail maxlength=500 size=20 value="<%=objRS("EKGDetail")%>"></td>
							<td > <input type=checkbox name="txtEndocrineConsult" value=1 <% if objRS("EndocrineConsult") then Response.Write "CHECKED"%> ID="Checkbox192">Endocrine Consult: <input type=text name=txtEndocrineConsultDetail maxlength=500 size=20 value="<%=objRS("EndocrineConsultDetail")%>"></td>
						</tr>
						<tr>   <td > <input type=checkbox name="txtERCP" value=1 <% if objRS("ERCP") then Response.Write "CHECKED"%> ID="Checkbox195">ERCP: <input type=text name=txtERCPDetail maxlength=500 size=20 value="<%=objRS("ERCPDetail")%>"></td>
						   <td > <input type=checkbox name="txtHeadCT" value=1 <% if objRS("HeadCT") then Response.Write "CHECKED"%> ID="Checkbox126">Head CT: <input type=text name=txtHeadCTDetail maxlength=500 size=20 value="<%=objRS("HeadCTDetail")%>"></td>
							 
						</tr>
						<tr><td > <input type=checkbox name="txtHeadMRI" value=1 <% if objRS("HeadMRI") then Response.Write "CHECKED"%> ID="Checkbox127">Head MRI: <input type=text name=txtHeadMRIDetail maxlength=500 size=20 value="<%=objRS("HeadMRIDetail")%>"></td>
							<td > <input type=checkbox name="txtHematology" value=1 <% if objRS("Hematology") then Response.Write "CHECKED"%> ID="Checkbox102">Hematology: <input type=text name=txtHematologyDetail maxlength=500 size=20 value="<%=objRS("HematologyDetail")%>"></td>
													    
						</tr>
						<tr><td > <input type=checkbox name="txtIDConsult" value=1 <% if objRS("IDConsult") then Response.Write "CHECKED"%> ID="Checkbox149">ID Consult: <input type=text name=txtIDConsultDetail maxlength=500 size=20 value="<%=objRS("IDConsultDetail")%>"></td>
						    <td ><input type=checkbox name="txtInfluenza" value=1 <% if objRS("Influenza") then Response.Write "CHECKED"%> ID="Checkbox74">Influenza: <input type=text name=txtInfluenzaDetail maxlength=500 size=20 value="<%=objRS("InfluenzaDetail")%>"></td>
							
						</tr>
						<tr> <td > <input type=checkbox name="txtIRConsult" value=1 <% if objRS("IRConsult") then Response.Write "CHECKED"%> ID="Checkbox235">IR Consult: <input type=text name=txtIRConsultDetail maxlength=500 size=20 value="<%=objRS("IRConsultDetail")%>"></td>
						    <td ><input type=checkbox name="txtLVOPP" value=1 <% if objRS("LVOPP") then Response.Write "CHECKED"%> ID="Checkbox166">LVOPP: <input type=text name=txtLVOPPDetail maxlength=500 size=20 value="<%=objRS("LVOPPDetail")%>"></td>
							</tr>
						<tr><td ><input type=checkbox name="txtLiverBx" value=1 <% if objRS("LiverBx") then Response.Write "CHECKED"%> ID="Checkbox2">Liver Bx: <input type=text name=txtLiverBxDetail maxlength=500 size=20 value="<%=objRS("LiverBxDetail")%>"></td>
							<td><input type=checkbox name="txtNutrition" value=1 <% if objRS("Nutrition") then Response.Write "CHECKED"%> ID="Checkbox107">Nutrition F/U: <input type=text name=txtNutritionDetail maxlength=500 size=20 value="<%=objRS("NutritionDetail")%>"></td>
						</tr>
						<tr>	  
						<td>  <input type=checkbox name="txtPulmonary" value=1 <% if objRS("Pulmonary") then Response.Write "CHECKED"%> ID="Checkbox80">Pulmonary Consult: <input type=text name=txtPulmonaryDetail maxlength=500 size=20 value="<%=objRS("PulmonaryDetail")%>"></td>
						   <td > <input type=checkbox name="txtRenalConsult" value=1 <% if objRS("RenalConsult") then Response.Write "CHECKED"%> ID="Checkbox197">Renal Consult: <input type=text name=txtRenalConsultDetail maxlength=500 size=20 value="<%=objRS("RenalConsultDetail")%>"></td>
						</tr>
						<tr> <td>  <input type=checkbox name="txtRheumatology" value=1 <% if objRS("Rheumatology") then Response.Write "CHECKED"%> ID="Checkbox229">Rheumatology: <input type=text name=txtRheumatologyDetail maxlength=500 size=20 value="<%=objRS("RheumatologyDetail")%>"></td>
							   <td>  <input type=checkbox name="txtSCCAOncology" value=1 <% if objRS("SCCAOncology") then Response.Write "CHECKED"%> ID="Checkbox229">SCCA Oncology: <input type=text name=txtSCCAOncologyDetail maxlength=500 size=20 value="<%=objRS("SCCAOncologyDetail")%>"></td>
						</tr>
						<tr>	<td>  <input type=checkbox name="txtStressTest" value=1 <% if objRS("StressTest") then Response.Write "CHECKED"%> ID="Checkbox228">Stress Test: <input type=text name=txtStressTestDetail maxlength=500 size=20 value="<%=objRS("StressTestDetail")%>"></td>
							    
						 <td > <input type=checkbox name="txtUSTIPS" value=1 <% if objRS("USTIPS") then Response.Write "CHECKED"%> ID="Checkbox97">US TIPS: <input type=text name=txtUSTIPSDetail maxlength=500 size=20 value="<%=objRS("USTIPSDetail")%>"></td>
						</tr>
						<tr>        <td>  <input type=checkbox name="txtTXNeph" value=1 <% if objRS("TXNeph") then Response.Write "CHECKED"%> ID="Checkbox198">Transplant Nephrology: <input type=text name=txtTXNephDetail maxlength=500 size=20 value="<%=objRS("TXNephDetail")%>"></td>
							    
						
						         <td > <input type=checkbox name="txtVascular" value=1 <% if objRS("Vascular") then Response.Write "CHECKED"%> ID="Checkbox82">Vascular Consult: <input type=text name=txtVascularDetail maxlength=500 size=20 value="<%=objRS("VascularDetail")%>"></td>
						                                
						</tr>
						<tr>
						         <td colspan="2"> <input type=checkbox name="txtOtherTest" value=1 <% if objRS("OtherTest") then Response.Write "CHECKED"%> ID="Checkbox1">Other: <input type=text name=txtOtherTestDetail maxlength=500 size=70 value="<%=objRS("OtherTestDetail")%>"></td>
						                               
						</tr>
						</Table>
				</td></tr>	
				<tr>
				<td bgcolor="#dbdbdb"><p><font face="Arial Black">New Medication(s):</font></p></td>
				<td><textarea rows=2 cols=50 name=txtFUNewMeds><%=objRS("FUNewMeds")%></textarea></td>
			</tr>
			<tr></tr>
			<tr>
				<td bgcolor="#dbdbdb"><p><font face="Arial Black">Change(s) to Current Medications:</font></p></td>
				<td><textarea rows=2 cols=50 name=txtFUChangeMeds><%=objRS("FUChangeMeds")%></textarea></td>
			</tr>
			<tr>
				<td bgcolor="#dbdbdb"><p><font face="Arial Black">Other Instructions:</font></p></td>
				<td><textarea rows=4 cols=50 name=txtFUComments><%=objRS("FUComments")%></textarea></td>
			</tr>	
				</table>
				<br />
				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing

					If FullAccess then%>

						<input type=submit name=btnSubmit value="Save">
					<%End If%>
                    
				</form>
			
			 <form target="report" action="visitSummaryPreview.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay ID="Form1">
								<input type=submit name=btnSubmit value="Print Preview" ></form>
						
			<%


		'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing
		
	


		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		oConn.Close
		Set oConn = Nothing%>


					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

