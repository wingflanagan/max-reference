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

					Set objRS2 = objCmd2.Execute
					
					
					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					%>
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
							<td><input onclick = "window.print();" value="Print" type="button" /></td>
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
					strSQL = strSQL & "LastSavedBy = '"&UserRS("UserName")&" "&Cstr(Date) & "'"
					strSQL = strSQL & ", FUNextAppoint = '"& Cstr(newstr(Request.Form("txtFUNextAppoint")))&"'"
					strSQL = strSQL & ", FUNextAppointTime = '"& Cstr(newstr(Request.Form("txtFUNextAppointTime")))&"'"
					strSQL = strSQL & ", FUNextLabs = '"& Cstr(newstr(Request.Form("txtFUNextLabs")))&"'"
					strSQL = strSQL & ", FUAddAppoint = '"& Cstr(newstr(Request.Form("txtFUAddAppoint"))) & "'"
						If Request.Form("txtABDCT") = 1 Then strSQL = strSQL & ", ABDCT = 1 " Else strSQL = strSQL & ", ABDCT = 0 "
						If Request.Form("txtABDUS") = 1 Then strSQL = strSQL & ", ABDUS = 1 " Else strSQL = strSQL & ", ABDUS = 0 "
						If Request.Form("txtCardiacConsult") = 1 Then strSQL = strSQL & ", CardiacConsult = 1 " Else strSQL = strSQL & ", CardiacConsult = 0 "
						If Request.Form("txtChestXRay") = 1 Then strSQL = strSQL & ", ChestXRay = 1 " Else strSQL = strSQL & ", ChestXRay = 0 "
						If Request.Form("txtDDC") = 1 Then strSQL = strSQL & ", DDC = 1 " Else strSQL = strSQL & ", DDC = 0 "
						If Request.Form("txtEndocrineConsult") = 1 Then strSQL = strSQL & ", EndocrineConsult = 1 " Else strSQL = strSQL & ", EndocrineConsult = 0 "
						If Request.Form("txtIRConsult") = 1 Then strSQL = strSQL & ", IRConsult = 1 " Else strSQL = strSQL & ", IRConsult = 0 "
						If Request.Form("txtLiverBx") = 1 Then strSQL = strSQL & ", LiverBx = 1 " Else strSQL = strSQL & ", LiverBx = 0 "
						If Request.Form("txtNutrition") = 1 Then strSQL = strSQL & ", Nutrition = 1 " Else strSQL = strSQL & ", Nutrition = 0 "
						If Request.Form("txtTXNeph") = 1 Then strSQL = strSQL & ", TXNeph = 1 " Else strSQL = strSQL & ", TXNeph = 0 "
						If Request.Form("txtVascular") = 1 Then strSQL = strSQL & ", Vascular = 1 " Else strSQL = strSQL & ", Vascular = 0 "
					strSQL = strSQL & ", ABDCTDetail = '"& Cstr(newstr(Request.Form("txtABDCTDetail")))&"'"	
					strSQL = strSQL & ", ABDUSDetail = '"& Cstr(newstr(Request.Form("txtABDUSDetail")))&"'"	
					strSQL = strSQL & ", ChestXRayDetail = '"& Cstr(newstr(Request.Form("txtChestXRayDetail")))&"'"	
					strSQL = strSQL & ", LiverBxDetail = '"& Cstr(newstr(Request.Form("txtLiverBxDetail")))&"'"
					strSQL = strSQL & ", OtherTestDetail = '"& Cstr(newstr(Request.Form("txtOtherTestDetail")))&"'"
					
					If Request.Form("txtFUPostOpReturn") = 1 Then strSQL = strSQL & ", FUPostOpReturn = 1 " Else strSQL = strSQL & ", FUPostOpReturn = 0 "
					If Request.Form("txtFUTuesday") = 1 Then strSQL = strSQL & ", FUTuesday = 1 " Else strSQL = strSQL & ", FUTuesday = 0 "
					If Request.Form("txtFUFriday") = 1 Then strSQL = strSQL & ", FUFriday = 1 " Else strSQL = strSQL & ", FUFriday = 0 "
					If Request.Form("txtFULTFUReturn") = 1 Then strSQL = strSQL & ", FULTFUReturn = 1 " Else strSQL = strSQL & ", FULTFUReturn = 0 "
					If Request.Form("txtFUDonorReturn") = 1 Then strSQL = strSQL & ", FUDonorReturn = 1 " Else strSQL = strSQL & ", FUDonorReturn = 0 "
					If Request.Form("txtFUBloodDraw") = 1 Then strSQL = strSQL & ", FUBloodDraw = 1 " Else strSQL = strSQL & ", FUBloodDraw = 0 "
					If Request.Form("txtFUPharmacist") = 1 Then strSQL = strSQL & ", FUPharmacist = 1 " Else strSQL = strSQL & ", FUPharmacist = 0 "
					If Request.Form("txtFUNurse") = 1 Then strSQL = strSQL & ", FUNurse = 1 " Else strSQL = strSQL & ", FUNurse = 0 "
					If Request.Form("txtFUCheckOut") = 1 Then strSQL = strSQL & ", FUCheckOut = 1 " Else strSQL = strSQL & ", FUCheckOut = 0 "
					If Request.Form("txtFUCheckOutHCC") = 1 Then strSQL = strSQL & ", FUCheckOutHCC = 1 " Else strSQL = strSQL & ", FUCheckOutHCC = 0 "
					If Request.Form("txtFUinEpic") = 1 Then strSQL = strSQL & ", FUinEpic = 1 " Else strSQL = strSQL & ", FUinEpic = 0 "
					If Request.Form("txtFUtoTS") = 1 Then strSQL = strSQL & ", FUtoTS = 1 " Else strSQL = strSQL & ", FUtoTS = 0 "
					If Request.Form("txtFUstanding") = 1 Then strSQL = strSQL & ", FUstanding = 1 " Else strSQL = strSQL & ", FUstanding = 0 "
					If Request.Form("txtFULVORP") = 1 Then strSQL = strSQL & ", FULVORP = 1 " Else strSQL = strSQL & ", FULVORP = 0 "
					If Request.Form("txtFUTac") = 1 Then strSQL = strSQL & ", FUTac = 1 " Else strSQL = strSQL & ", FUTac = 0 "
					If Request.Form("txtFUHRisk") = 1 Then strSQL = strSQL & ", FUHRisk = 1 " Else strSQL = strSQL & ", FUHRisk = 0 "
					If Request.Form("txtFUUA") = 1 Then strSQL = strSQL & ", FUUA = 1 " Else strSQL = strSQL & ", FUUA = 0 "
					If Request.Form("txtFUCSA") = 1 Then strSQL = strSQL & ", FUCSA = 1 " Else strSQL = strSQL & ", FUCSA = 0 "
					If Request.Form("txtFUCMV") = 1 Then strSQL = strSQL & ", FUCMV = 1 " Else strSQL = strSQL & ", FUCMV = 0 "
					If Request.Form("txtFUUCX") = 1 Then strSQL = strSQL & ", FUUCX = 1 " Else strSQL = strSQL & ", FUUCX = 0 "
					If Request.Form("txtFUSirol") = 1 Then strSQL = strSQL & ", FUSirol = 1 " Else strSQL = strSQL & ", FUSirol = 0 "
					If Request.Form("txtFUEBV") = 1 Then strSQL = strSQL & ", FUEBV = 1 " Else strSQL = strSQL & ", FUEBV = 0 "
					If Request.Form("txtFULipid") = 1 Then strSQL = strSQL & ", FULipid = 1 " Else strSQL = strSQL & ", FULipid = 0 "
					If Request.Form("txtFUVitD") = 1 Then strSQL = strSQL & ", FUVitD = 1 " Else strSQL = strSQL & ", FUVitD = 0 "
					If Request.Form("txtFUPTH") = 1 Then strSQL = strSQL & ", FUPTH = 1 " Else strSQL = strSQL & ", FUPTH = 0 "
					If Request.Form("txtFUBxLabsToday") = 1 Then strSQL = strSQL & ", FUBxLabsToday = 1 " Else strSQL = strSQL & ", FUBxLabsToday = 0 "
					If Request.Form("txtFUBxLabsMorning") = 1 Then strSQL = strSQL & ", FUBxLabsMorning = 1 " Else strSQL = strSQL & ", FUBxLabsMorning = 0 "
					If Request.Form("txtFULFTs") = 1 Then strSQL = strSQL & ", FULFTs = 1 " Else strSQL = strSQL & ", FULFTs = 0 "
					If Request.Form("txtBxProteinuria") = 1 Then strSQL = strSQL & ", BxProteinuria = 1 " Else strSQL = strSQL & ", BxProteinuria = 0 "
					If Request.Form("txtFUDSA") = 1 Then strSQL = strSQL & ", FUDSA = 1 " Else strSQL = strSQL & ", FUDSA = 0 "
					If Request.Form("txtFUUSToday") = 1 Then strSQL = strSQL & ", FUUSToday = 1 " Else strSQL = strSQL & ", FUUSToday = 0 "
					If Request.Form("txtFUUSNextVisit") = 1 Then strSQL = strSQL & ", FUUSNextVisit = 1 " Else strSQL = strSQL & ", FUUSNextVisit = 0 "
					If Request.Form("txtFUUSNextAvail") = 1 Then strSQL = strSQL & ", FUUSNextAvail = 1 " Else strSQL = strSQL & ", FUUSNextAvail = 0 "
					If Request.Form("txtUSProteinuria") = 1 Then strSQL = strSQL & ", USProteinuria = 1 " Else strSQL = strSQL & ", USProteinuria = 0 "
					If Request.Form("txtFUUSCysts") = 1 Then strSQL = strSQL & ", FUUSCysts = 1 " Else strSQL = strSQL & ", FUUSCysts = 0 "
					If Request.Form("txtABDCTcontrast") = 1 Then strSQL = strSQL & ", ABDCTcontrast = 1 " Else strSQL = strSQL & ", ABDCTcontrast = 0 "
					If Request.Form("txtFUUSLFTs") = 1 Then strSQL = strSQL & ", FUUSLFTs = 1 " Else strSQL = strSQL & ", FUUSLFTs = 0 "
					If Request.Form("txtFURadNextVisit") = 1 Then strSQL = strSQL & ", FURadNextVisit = 1 " Else strSQL = strSQL & ", FURadNextVisit = 0 "
					If Request.Form("txtFURadToday") = 1 Then strSQL = strSQL & ", FURadToday = 1 " Else strSQL = strSQL & ", FURadToday = 0 "
					If Request.Form("txtFURadNextAvail") = 1 Then strSQL = strSQL & ", FURadNextAvail = 1 " Else strSQL = strSQL & ", FURadNextAvail = 0 "
					If Request.Form("txtPsychiatry") = 1 Then strSQL = strSQL & ", Psychiatry = 1 " Else strSQL = strSQL & ", Psychiatry = 0 "
					If Request.Form("txtFUInfusion") = 1 Then strSQL = strSQL & ", FUInfusion = 1 " Else strSQL = strSQL & ", FUInfusion = 0 "
					If Request.Form("txtFUHydration") = 1 Then strSQL = strSQL & ", FUHydration = 1 " Else strSQL = strSQL & ", FUHydration = 0 "
					If Request.Form("txtLVOPP") = 1 Then strSQL = strSQL & ", LVOPP = 1 " Else strSQL = strSQL & ", LVOPP = 0 "
					If Request.Form("txtReferralOther") = 1 Then strSQL = strSQL & ", ReferralOther = 1 " Else strSQL = strSQL & ", ReferralOther = 0 "
					
					strSQL = strSQL & ", FUSurgeon = '"& Cstr(newstr(Request.Form("txtFUSurgeon")))&"'"	
					strSQL = strSQL & ", LiverBxAppoint = '"& Cstr(newstr(Request.Form("txtLiverBxAppoint")))&"'"	
					strSQL = strSQL & ", FUReferrals = '"& Cstr(newstr(Request.Form("txtFUReferrals")))&"'"	
					strSQL = strSQL & ", FUReferralMD = '"& Cstr(newstr(Request.Form("txtFUReferralMD")))&"'"	
					strSQL = strSQL & ", USAppointDate = '"& Cstr(newstr(Request.Form("txtUSAppointDate")))&"'"	
					strSQL = strSQL & ", FUComments = '"& Cstr(newstr(Request.Form("txtFUComments")))&"'"	
					strSQL = strSQL & ", FUHydrationDetail = '"& Cstr(newstr(Request.Form("txtFUHydrationDetail")))&"'"	
					strSQL = strSQL & ", FUInfusionDetail = '"& Cstr(newstr(Request.Form("txtFUInfusionDetail")))&"'"	
					strSQL = strSQL & ", FUSurgeonOther = '"& Cstr(newstr(Request.Form("txtFUSurgeonOther")))&"'"	
					strSQL = strSQL & ", FUAddInfo = '"& Cstr(newstr(Request.Form("txtFUAddInfo")))&"'"	
					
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
		
		If Request.Form("btnSubmit") = "Nurse Review" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE FUVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & "RNReview = '"&UserRS("UserName")&" "&Cstr(Date) & "'"
		            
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
		
		If Request.Form("btnSubmit") = "Coord. Review" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE FUVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & "PCCReview = '"&UserRS("UserName")&" "&Cstr(Date) & "'"
		            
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
                
				<p><center><font face="Arial Black" >Liver Transplant Clinic Follow Up<br />Post Surgery Clinic</font></center></p>
				
				<form action="visitPostSurgForm.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay>
				<input type="hidden" name="Action" value="Update">
		<Table border=1 cellpadding="0" cellspacing="0" width="115%" ID="Table1">
			<tr>
			    <td bgcolor="#dbdbdb" width="40%"><font face="Arial Black">APPOINTMENT TYPE</td>
			    <td bgcolor="#dbdbdb" width="20%"><font face="Arial Black">DAY</td>
			    <td bgcolor="#dbdbdb" width="40%"><font face="Arial Black">LIVER TRANSPLANT SURGEONS</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFUPostOpReturn" value=1 <% if objRS("FUPostOpReturn") then Response.Write "CHECKED"%>>Post-Op Return</td>
			    <td><input type=checkbox name="txtFUTuesday" value=1 <% if objRS("FUTuesday") then Response.Write "CHECKED"%>>Tuesday</td>
			    <td><input type=checkbox name="txtFUSurgeon" value="Baktha" <% if objRS("FUSurgeon")="Baktha" then Response.Write "CHECKED"%>>Dr. Baktha</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFULTFUReturn" value=1 <% if objRS("FULTFUReturn") then Response.Write "CHECKED"%>>LTFU Return</td>
			    <td><input type=checkbox name="txtFUFriday" value=1 <% if objRS("FUFriday") then Response.Write "CHECKED"%>>Friday</td>
			    <td><input type=checkbox name="txtFUSurgeon" value="Kling" <% if objRS("FUSurgeon")="Kling" then Response.Write "CHECKED"%>>Dr. Kling</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFUDonorReturn" value=1 <% if objRS("FUDonorReturn") then Response.Write "CHECKED"%>>Donor Return</td>
			    <td bgcolor="#dbdbdb" ><font face="Arial Black">RETURN APPOINT.</td>
			    <td><input type=checkbox name="txtFUSurgeon" value="Rayhill" <% if objRS("FUSurgeon")="Rayhill" then Response.Write "CHECKED"%>>Dr. Rayhill</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFUBloodDraw" value=1 <% if objRS("FUBloodDraw") then Response.Write "CHECKED"%>>Blood Draw</td>
			    <td rowspan="5">Date: <input type=text name="txtFUNextAppoint" size=9 value="<%=objRS("FUNextAppoint") %>"><br><br>Time:<input type=text name="txtFUNextAppointTime" size=9 value="<%=objRS("FUNextAppointTime") %>"></td>
			    <td><input type=checkbox name="txtFUSurgeon" value="Reyes" <% if objRS("FUSurgeon")="Reyes" then Response.Write "CHECKED"%>>Dr. Reyes</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtNutrition" value=1 <% if objRS("Nutrition") then Response.Write "CHECKED"%>>Dietitian</td>
			    
			     <td><input type=checkbox name="txtFUSurgeon" value="Sibulesky" <% if objRS("FUSurgeon")="Sibulesky" then Response.Write "CHECKED"%>>Dr. Sibulesky</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFUPharmacist" value=1 <% if objRS("FUPharmacist") then Response.Write "CHECKED"%>>Pharmacist</td>
			    
			     <td><input type=checkbox name="txtFUSurgeon" value="Sturdevant" <% if objRS("FUSurgeon")="Sturdevant" then Response.Write "CHECKED"%>>Dr. Sturdevant</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFUNurse" value=1 <% if objRS("FUNurse") then Response.Write "CHECKED"%>>Nurse</td>
			    
			     <td><input type=checkbox name="txtFUSurgeon" value="Dick" <% if objRS("FUSurgeon")="Dick" then Response.Write "CHECKED"%>>Dr. Dick</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFUCheckOut" value=1 <% if objRS("FUCheckOut") then Response.Write "CHECKED"%>>Check out</td>
			    
			     <td>Other:<input type=text name="txtFUSurgeonOther" size=25 value="<%=objRS("FUSurgeonOther") %>"></td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFUCheckOutHCC" value=1 <% if objRS("FUCheckOutHCC") then Response.Write "CHECKED"%>>Check outw/HCC surveillance</td>
			    <td colspan="2">Additionnal Info:<textarea rows=3 cols=47 name=txtFUAddInfo><%=objRS("FUAddInfo")%></textarea></td>
			    
			</tr>
		    </table>
		    
		    <font face="Arial Black">PC: </font><input type=checkbox name="txtFUinEpic" value=1 <% if objRS("FUinEpic") then Response.Write "CHECKED"%>>in EPIC <input type=checkbox name="txtFUtoTS" value=1 <% if objRS("FUtoTS") then Response.Write "CHECKED"%>>add to TS <input type=checkbox name="txtFUstanding" value=1 <% if objRS("FUstanding") then Response.Write "CHECKED"%>>standing</font>
		     
		    <Table border=1 cellpadding="0" cellspacing="0" width="115%" ID="Table3">
			<tr>
			    <td bgcolor="#dbdbdb" colspan="3"><font face="Arial Black">RETURN APPT LABS</font> <input type=checkbox name="txtLVOPP" value=1 <% if objRS("LVOPP") then Response.Write "CHECKED"%>>UW</td>
			</tr>
			<tr>
			    <td width="33%"><input type=checkbox name="txtFULVORP" value=1 <% if objRS("FULVORP") then Response.Write "CHECKED"%>>LVORP w/ Diff</td>
			    <td width="33%"><input type=checkbox name="txtFUTac" value=1 <% if objRS("FUTac") then Response.Write "CHECKED"%>>TAC</td>
			    <td width="33%"><input type=checkbox name="txtFUHRisk" value=1 <% if objRS("FUHRisk") then Response.Write "CHECKED"%>>High risk donor</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFUUA" value=1 <% if objRS("FUUA") then Response.Write "CHECKED"%>>UA Pr/Cr with reflex UCX</td>
			    <td><input type=checkbox name="txtFUCSA" value=1 <% if objRS("FUCSA") then Response.Write "CHECKED"%>>CSA</td>
			    <td><input type=checkbox name="txtFUCMV" value=1 <% if objRS("FUCMV") then Response.Write "CHECKED"%>>CMV PCR</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFUUCX" value=1 <% if objRS("FUUCX") then Response.Write "CHECKED"%>>UCX only</td>
			    <td><input type=checkbox name="txtFUSirol" value=1 <% if objRS("FUSirol") then Response.Write "CHECKED"%>>Sirolimus</td>
			    <td><input type=checkbox name="txtFUEBV" value=1 <% if objRS("FUEBV") then Response.Write "CHECKED"%>>EBV PCR</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFULipid" value=1 <% if objRS("FULipid") then Response.Write "CHECKED"%>>Lipid Panel</td>
			    <td><input type=checkbox name="txtFUVitD" value=1 <% if objRS("FUVitD") then Response.Write "CHECKED"%>>Vitamin D (25-OH)</td>
			    <td><input type=checkbox name="txtFUPTH" value=1 <% if objRS("FUPTH") then Response.Write "CHECKED"%>>PTH</td>
			</tr>
			<tr>
			    <td colspan="3">Other: <input type=text name="txtFUNextLabs" size=80 value="<%=objRS("FUNextLabs") %>"></td>
			   
			</tr>
			</Table> 
		    <Table border=1 cellpadding="0" cellspacing="0" width="115%" ID="Table4">
			<tr>
			    <td bgcolor="#dbdbdb" colspan="2"><font face="Arial Black">TESTING</font></td>
			</tr>
		    <tr>
			    <td width="50%"> <font face="Arial Black">Biopsy: </font> <input type=checkbox name="txtLiverBx" value=1 <% if objRS("LiverBx") then Response.Write "CHECKED"%>>Liver
			    <br><input type=checkbox name="txtFUBxLabsToday" value=1 <% if objRS("FUBxLabsToday") then Response.Write "CHECKED"%>>Biops labs today <input type=checkbox name="txtFUBxLabsMorning" value=1 <% if objRS("FUBxLabsMorning") then Response.Write "CHECKED"%> />Biopsy labs morning of
			    <br>Date scheduled: <input type=text name="txtLiverBxAppoint" size=20 value="<%=objRS("LiverBxAppoint") %>">
			    </td>
			    <td width="50%"><input type=checkbox name="txtFULFTs" value=1 <% if objRS("FULFTs") then Response.Write "CHECKED"%>>increased LFTs
			    <br><input type=checkbox name="txtBxProteinuria" value=1 <% if objRS("BxProteinuria") then Response.Write "CHECKED"%>>proteinuria <input type=checkbox name="txtFUDSA" value=1 <% if objRS("FUDSA") then Response.Write "CHECKED"%>>+/new DSA
			    <br>other: <input type=text name="txtLiverBxDetail" size=35 value="<%=objRS("LiverBxDetail")%>" >
			    </td>
			</tr>
			<tr><td colspan="2"><hr /></td></tr>
		     <tr>
			    <td width="50%"> <font face="Arial Black">US: </font> <input type=checkbox name="txtABDUS" value=1 <% if objRS("ABDUS") then Response.Write "CHECKED"%>>Transplant
			    <br>When: <input type=checkbox name="txtFUUSToday" value=1 <% if objRS("FUUSToday") then Response.Write "CHECKED"%>>Today <input type=checkbox name="txtFUUSNextVisit" value=1 <% if objRS("FUUSNextVisit") then Response.Write "CHECKED"%> />Next Visit <input type=checkbox name="txtFUUSNextAvail" value=1 <% if objRS("FUUSNextAvail") then Response.Write "CHECKED"%> />Next Avail.
			    <br>Date scheduled: <input type=text name="txtUSAppointDate" size=20 value="<%=objRS("USAppointDate") %>">
			    </td>
			    <td width="50%"><input type=checkbox name="txtFUUSLFTs" value=1 <% if objRS("FUUSLFTs") then Response.Write "CHECKED"%>>increased LFTs <input type=checkbox name="txtFUUSCysts" value=1 <% if objRS("FUUSCysts") then Response.Write "CHECKED"%>>evaluate cysts
			    <br><input type=checkbox name="txtUSProteinuria" value=1 <% if objRS("USProteinuria") then Response.Write "CHECKED"%>>proteinuria
			    <br>other: <input type=text name="txtABDUSDetail" size=35 value="<%=objRS("ABDUSDetail")%>" >
			    </td>
			</tr>
			<tr><td colspan="2"><hr /></td></tr>
			 <tr>
			    <td width="50%"> <font face="Arial Black">Radiology: </font> <input type=checkbox name="txtABDCTcontrast" value=1 <% if objRS("ABDCTcontrast") then Response.Write "CHECKED"%>>CT contrast <input type=checkbox name="txtABDCT" value=1 <% if objRS("ABDCT") then Response.Write "CHECKED"%>>CT non-con <input type=checkbox name="txtChestXRay" value=1 <% if objRS("ChestXRay") then Response.Write "CHECKED"%>>CXR
			    <br>When: <input type=checkbox name="txtFURadToday" value=1 <% if objRS("FURadToday") then Response.Write "CHECKED"%>>Today <input type=checkbox name="txtFURadNextVisit" value=1 <% if objRS("FURadNextVisit") then Response.Write "CHECKED"%> />Next Visit <input type=checkbox name="txtFURadNextAvail" value=1 <% if objRS("FURadNextAvail") then Response.Write "CHECKED"%> />Next Avail.
			    <br>Date scheduled: <input type=text name="txtABDCTDetail" size=20 value="<%=objRS("ABDCTDetail") %>">
			    </td>
			    <td width="50%"> other:<input type=text name="txtOtherTestDetail" size=35 value="<%=objRS("OtherTestDetail")%>" >
			    <br>
			    <br>Reason: <input type=text name="txtChestXRayDetail" size=35 value="<%=objRS("ChestXRayDetail")%>" >
			    </td>
			</tr>
			<tr><td colspan="2"><hr /></td></tr>
			 <tr>
			    <td width="50%"> <font face="Arial Black">Referral: </font> <input type=checkbox name="txtIRConsult" value=1 <% if objRS("IRConsult") then Response.Write "CHECKED"%>>IR <input type=checkbox name="txtTXNeph" value=1 <% if objRS("TXNeph") then Response.Write "CHECKED"%>>Nephrology <input type=checkbox name="txtEndocrineConsult" value=1 <% if objRS("EndocrineConsult") then Response.Write "CHECKED"%>>Endocrine <input type=checkbox name="txtDDC" value=1 <% if objRS("DDC") then Response.Write "CHECKED"%> ID="Checkbox3">DDC
			    <br>Any particular MD: <input type=text name="txtFUReferralMD" size=20 value="<%=objRS("FUReferralMD") %>">
			    <br>Reason: <input type=text name="txtFUReferrals" size=30 value="<%=objRS("FUReferrals") %>">
			    </td>
			    <td width="50%"><input type=checkbox name="txtCardiacConsult" value=1 <% if objRS("CardiacConsult") then Response.Write "CHECKED"%> ID="Checkbox2">Cardiology <input type=checkbox name="txtPsychiatry" value=1 <% if objRS("Psychiatry") then Response.Write "CHECKED"%> ID="Checkbox4">Psychiatry <input type=checkbox name="txtReferralOther" value=1 <% if objRS("ReferralOther") then Response.Write "CHECKED"%> ID="Checkbox1">Other
			    <br>detail: <br ><textarea rows=2 cols=30 name=txtFUAddAppoint><%=objRS("FUAddAppoint")%></textarea>
			    			   
			    </td>
			   
			</tr>
			<tr><td colspan="2"><hr /></td></tr>
			 <tr>
			    <td  colspan="2"> <font face="Arial Black">4-South: </font>
			    <br><input type=checkbox name="txtFUHydration" value=1 <% if objRS("FUHydration") then Response.Write "CHECKED"%>>Hydration/infusion <input type=text name="txtFUHydrationDetail" size=60 value="<%=objRS("FUHydrationDetail") %>">
			    <br><input type=checkbox name="txtFUInfusion" value=1 <% if objRS("FUInfusion") then Response.Write "CHECKED"%>>Iron infusion <input type=text name="txtFUInfusionDetail" size=65 value="<%=objRS("FUInfusionDetail") %>">
			  
			    </td>
			</tr>
		    </Table>  
		     <Table border=1 cellpadding="0" cellspacing="0" width="115%" ID="Table5">
			<tr>
			    <td bgcolor="#dbdbdb"><font face="Arial Black">COMMENT</font></td>
			</tr>
			<tr>
			<td><textarea rows=2 cols=70 name=txtFUComments><%=objRS("FUComments")%></textarea></td>
			</tr>
		   
		    </Table>
		    
				<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">	
				<tr>
				
				<td align="left">
				<%	If FullAccess then%>

						<input type=submit name=btnSubmit value="Save">
					<%End If%>
                </td>  
				<td width="40%" align="right"><i>Last saved by: <%=objRS("LastSavedBy") %></i></td>
			</tr>  
				 </Table> 					
					</form>
					
			<form action="visitPostSurgform.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay>
				<%If Len(objRS("RNReview"))> 0 then 
				  response.write "Nurse Reviewed: "&objRS("RNReview")
				Else
				    If FullAccess then%>
                       	<input type=submit name="btnSubmit" value="Nurse Review">
				   <%End If
				End If  %>			
						<br><br>
				<%If Len(objRS("PCCReview"))> 0 then 
				  response.write "Coord. Reviewed: "&objRS("PCCReview")
				Else
				    If FullAccess then%>		
						<input type=submit name="btnSubmit" value="Coord. Review">
					  <%End If
				End If  %>		
								
		</form>		
					
			<%


		'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing
		
	UserRS.Close
	Set UserRS=Nothing


		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		oConn.Close
		Set oConn = Nothing%>


					

					</td>
			</tr>
		</table>
	</body>

</html>

