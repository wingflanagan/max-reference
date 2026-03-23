<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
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
		<table border="0" cellpadding="0" cellspacing="0">
					<%
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim idonor
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim objParm3
					Dim objParm4
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim conn_mindu,conn_mindh,rs,MRN,cmv,ebvIGG
					Function newstr(str)
						newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					Set conn_mindu = Server.CreateObject("ADODB.Connection")
					conn_mindu.Open Session("conn_mind")
					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")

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
					objParm2.Value = Request.QueryString("Referral")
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

			<%
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess = UserRS("LungFullAccess")
					MRN = "U"&Replace(objRS2("HospitalNum"),"-","")

			If not objRS2("PatientType")="Donor" Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1


					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE LungTransplants SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& newstr(Date) & "'"
					strSQL = strSQL & ", LCadaverUNOSID = '"& newstr(Request.Form("txtLCadaverUNOSID")) & "'"
					strSQL = strSQL & ", UNOSMatchID = '"& newstr(Request.Form("txtUNOSMatchID")) & "'"
					strSQL = strSQL & ", LDistance = '"& newstr(Request.Form("txtLDistance")) & "'"
					If Request.Form("txtLDistance") = "Local OPO (LCNW)" Then
					    strSQL = strSQL & ", LOPO = 'WALC'"
					ElseIf Request.Form("txtLOPO") = "Other" Then
						strSQL = strSQL & ", LOPO = '" & newstr(Request.Form("LOPOOther")) & "'"
					Else
					    strSQL = strSQL & ", LOPO = '"& newstr(Request.Form("txtLOPO")) & "'"
					End If
					strSQL = strSQL & ", DonorHosp = '"& newstr(Request.Form("DonorHosp")) & "'"
					strSQL = strSQL & ", DonorCityState = '"& newstr(Request.Form("DonorCityState")) & "'"
					If Len(Request.Form("txtLHeight"))=0 Then
						strSQL = strSQL & ", LHeight = Null"
					Else
						strSQL = strSQL & ", LHeight = "& CInt(Request.Form("txtLHeight"))
					End If
					If Len(Request.Form("txtLAge"))=0 Then
						strSQL = strSQL & ", LAge = Null"
					Else
						strSQL = strSQL & ", LAge = "& CInt(Request.Form("txtLAge"))
					End If
					strSQL = strSQL & ", LGender = '"& newstr(Request.Form("txtLGender")) & "'"
					strSQL = strSQL & ", LRace = '"& newstr(Request.Form("txtLRace")) & "'"
					If Len(Request.Form("txtLWeight"))=0 Then
						strSQL = strSQL & ", LWeight = Null"
					Else
						strSQL = strSQL & ", LWeight = "& CDbl(Request.Form("txtLWeight"))

					End If

					strSQL = strSQL & ", LABO = '"& newstr(Request.Form("txtLABO")) & "'"
					strSQL = strSQL & ", LRh = '"& newstr(Request.Form("txtLRh")) & "'"
					If Len(Request.Form("txtLCheck1"))>0 then
					strSQL = strSQL & ", LCheck1 = '"& newstr(Request.Form("txtLCheck1")) & "'"
					End If
					If Len(Request.Form("txtLCheck2"))>0 then
					strSQL = strSQL & ", LCheck2 = '"& newstr(Request.Form("txtLCheck2")) & "'"
					End IF
					If Len(Request.Form("txtLCheckDate"))>0 then
					strSQL = strSQL & ", LCheckDate = '"&  newstr(Request.Form("txtLCheckDate")) & "'"
					End IF
					strSQL = strSQL & ", LHLAA1 = '"& newstr(Request.Form("txtLHLAA1")) & "'"
					strSQL = strSQL & ", LHLAA2 = '"& newstr(Request.Form("txtLHLAA2")) & "'"
					strSQL = strSQL & ", LHLAB1 = '"& newstr(Request.Form("txtLHLAB1")) & "'"
					strSQL = strSQL & ", LHLAB2 = '"& newstr(Request.Form("txtLHLAB2")) & "'"
					strSQL = strSQL & ", LHLADR1 = '"& newstr(Request.Form("txtLHLADR1")) & "'"
					strSQL = strSQL & ", LHLADR2 = '"& newstr(Request.Form("txtLHLADR2")) & "'"
					strSQL = strSQL & ", LCMV = '"& newstr(Request.Form("txtLCMV")) & "'"
					strSQL = strSQL & ", LHCV = '"& newstr(Request.Form("txtLHCV")) & "'"
					strSQL = strSQL & ", LHCVN = '"& newstr(Request.Form("txtLHCVN")) & "'"
					strSQL = strSQL & ", LEBV = '"& newstr(Request.Form("txtLEBV")) & "'"
					strSQL = strSQL & ", LHBcAbV = '"& newstr(Request.Form("txtLHBcAbV")) & "'"
					strSQL = strSQL & ", LHBsAgV = '"& newstr(Request.Form("txtLHBsAgV")) & "'"
					strSQL = strSQL & ", LHBsAbV = '"& newstr(Request.Form("txtLHBsAbV")) & "'"
					strSQL = strSQL & ", HepBNAT = '"& newstr(Request.Form("txtHepBNAT")) & "'"
					strSQL = strSQL & ", Toxoplasma = '"& newstr(Request.Form("txtToxoplasma")) & "'"
					strSQL = strSQL & ", LHighRiskDonorViral = '"& newstr(Request.Form("txtLHighRiskDonorViral")) & "'"
					If Request.Form("txtBrainDeath") = 1 Then
					strSQL = strSQL & ", BrainDeath = 1 "
					Else
					strSQL = strSQL & ", BrainDeath = 0 "
					End If
					strSQL = strSQL & ", DonorDeath = '"& newstr(Request.Form("txtDonorDeath")) & "'"
					strSQL = strSQL & ", DonorDeathOther = '"& newstr(Request.Form("txtDonorDeathOther")) & "'"
					strSQL = strSQL & ", CrossClampTime = '"& newstr(Request.Form("txtCrossClampTime")) & "'"
					strSQL = strSQL & ", ProcSurg = '" & Request.Form("ProcSurg") & "'"
					strSQL = strSQL & ", ProcSurg1 = '" & Request.Form("ProcSurg1") & "'"
					strSQL = strSQL & ", ProcNurse = '" & Request.Form("ProcNurse") & "'"
					strSQL = strSQL & ", ProcNurse1 = '" & Request.Form("ProcNurse1") & "'"
					strSQL = strSQL & ", ProcType = '" & Request.Form("ProcType") & "'"
					strSQL = strSQL & ", ProcDate = '" & Request.Form("ProcDate") & "'"
					strSQL = strSQL & ", TransHosp = '" & Request.Form("TransHosp") & "'"
					strSQL = strSQL & ", TransHospSpec = '" & newstr(Request.Form("TransHospSpec")) & "'"
					strSQL = strSQL & ", TransUWMC = '" & Request.Form("TransUWMC") & "'"
					strSQL = strSQL & ", TransUWMCSpec = '" & newstr(Request.Form("TransUWMCSpec")) & "'"
					If Request.Form("txtAsystole") = 1 Then
					strSQL = strSQL & ", Asystole = 1 "
					Else
					strSQL = strSQL & ", Asystole = 0 "
					End If
					If Request.Form("txtExpandedDonor") = 1 Then
						strSQL = strSQL & ", ExpandedDonor = 1 "
					Else
						strSQL = strSQL & ", ExpandedDonor = 0 "
					End If
					If Request.Form("txtDCD") = 1 Then
						strSQL = strSQL & ", DCD = 1 "
					Else
						strSQL = strSQL & ", DCD = 0 "
					End If
					If Request.Form("txtEXVIVO") = 1 Then
						strSQL = strSQL & ", EXVIVO = 1 "
					Else
						strSQL = strSQL & ", EXVIVO = 0 "
					End If
					If Request.Form("RemovedWait") = 1 Then
						strSQL = strSQL & ", RemovedWait = 1 "
					Else
						strSQL = strSQL & ", RemovedWait = 0 "
					End If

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

					If (Request.Form("txtLHCV") = "POS" And Request.Form("oldLHCV") <> "POS") Or (Request.Form("txtLHCVN") = "POS" And Request.Form("oldLHCVN") <> "POS") Then
						sendMail Session("user_id")&"@uw.edu","uwlungtx@uw.edu,edlease@uw.edu,naomi.weatherford@va.gov,Christabel.Muwanguzi@va.gov,khoffman@uw.edu,arich@uw.edu",Session("user_id")&"@uw.edu","Lung Recipient Donor Hepatitis C Antibody " & Request.Form("txtLHCV") & " / NAT " & Request.Form("txtLHCVN"),objRS2("LastName")&", "&objRS2("FirstName")&" (U"&Replace(objRS2("HospitalNum"),"-","")&") is a recipient of a Hepatitis C Antibody " & Request.Form("txtLHCV") & " / NAT " & Request.Form("txtLHCVN") & " Donor on " & objRS2("TxDate") & "."
					End If
					If (Request.Form("txtLCMV") = "POS" Or Request.Form("txtLCMV") = "UNK") And Request.Form("txtLCMV") <> Request.Form("oldLCMV") Then
						cmv = getLabCMV(MRN,Request("ID"),conn_mindu,conn_mindh,oConn)
						If InStr(LCase(cmv),"neg") > 0 Then
					        sendMail Session("user_id")&"@uw.edu","uwlungtx@uw.edu,edlease@uw.edu,arich@uw.edu",Session("user_id")&"@uw.edu","Lung Recipient CMV Negative / Donor "&Request.Form("txtLCMV"),"Lung Recipient "&objRS2("LastName")&", "&objRS2("FirstName")&" (U"&Replace(objRS2("HospitalNum"),"-","")&") CMV Negative / Donor "&Request.Form("txtLCMV")&"."
						End If
					End If
					If (Request.Form("txtLEBV") = "POS" Or Request.Form("txtLEBV") = "UNK") And Request.Form("txtLEBV") <> Request.Form("oldLEBV") Then
						ebvIGG = getLab(MRN,Request("ID"),"EBVIGG","71",conn_mindu,conn_mindh,oConn)
						If Len(ebvIGG) > 0 And InStr(LCase(ebvIGG),"pos") = 0 Then
					        sendMail Session("user_id")&"@uw.edu","uwlungtx@uw.edu,edlease@uw.edu,arich@uw.edu",Session("user_id")&"@uw.edu","Lung Recipient EBV Negative / Donor "&Request.Form("txtLEBV"),"Lung Recipient "&objRS2("LastName")&", "&objRS2("FirstName")&" (U"&Replace(objRS2("HospitalNum"),"-","")&") EBV Negative / Donor "&Request.Form("txtLEBV")&"."
						End If
					End If
					If Request.Form("txtLHighRiskDonorViral") = "Yes" Then
					    Set objRS1 = oConn.Execute("Select * from IDReviewHighRiskDonors where PatientID = " & Request.QueryString("ID") & " and TxID = " & Request.QueryString("Tx"))
						If objRS1.EOF Then
							oConn.Execute("Insert into IDReviewHighRiskDonors (PatientID,TxID,Organ,TxDate,Removed)" & _
							" Values (" & Request.QueryString("ID") & "," & Request.QueryString("Tx") & ",'Lung','" & objRS2("TxDate") & "',0)")
						ElseIf objRS1("Removed") Then
							oConn.Execute("UPDATE IDReviewHighRiskDonors SET Removed = 0 WHERE TxID = " & Request.QueryString("Tx"))
						End If
						objRS1.Close
						Set objRS1 = Nothing
						If Request.Form("oldLHighRiskDonorViral") <> "Yes" Then
					        sendMail Session("user_id")&"@uw.edu","uwlungtx@uw.edu,edlease@uw.edu,naomi.weatherford@va.gov,Christabel.Muwanguzi@va.gov,Jeffrey.Edelman@va.gov,arich@uw.edu",Session("user_id")&"@uw.edu","High Risk Donor Lung Transplant",objRS2("LastName")&", "&objRS2("FirstName")&" (U"&Replace(objRS2("HospitalNum"),"-","")&") is a recipient of a CDC High-Risk Donor on "&objRS2("TxDate")&"."
						End If
					ElseIf Request.Form("txtLHighRiskDonorViral") = "No" Then
						oConn.Execute("UPDATE IDReviewHighRiskDonors SET Removed = 1 WHERE TxID = " & Request.QueryString("Tx"))
					End If
			End If
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qLungTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="donor.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=objRS("TxID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%="Lung "&objRS("LungType")%></font></p></td>
							<td><p>Tx on: <font color="Red"><%=objRS("TxDate")%></font></p></td>
					</tr>
					</table>

					<hr color="#191995">
							<Table border=0 cellpadding="2" cellspacing="1">
							<tr>
								<td bgcolor="#dbdbdb">Donor ABO and Recipient ABO Compatibility Checked By:</td><td>
								<%If Len(objRS("LCheck1"))>0 then%>
								<%=objRS("LCheck1")%>
								<%Else%>
								<input type=text name="txtLCheck1" size=10 value="<%=objRS("LCheck1")%>" ID="Text9">
								<%end if%>
								and
								<%If Len(objRS("LCheck2"))>0 then%>
								<%=objRS("LCheck2")%>
								<%Else%>
								<input type=text name="txtLCheck2" size=10 value="<%=objRS("LCheck2")%>" ID="Text10">
								<%end if%>
								on
								<%If Len(objRS("LCheckDate"))>0 then %>
								<%=objRS("LCheckDate")%>
								<%Else%>
								<input type=text name=txtLCheckDate size=10 onBlur="validate_date(this,'Checked Date')" maxlength=10 value=<%=objRS("LCheckDate")%>>
								<%end If%>
								</td></tr>
							</table>
						<Table border=0 cellpadding="0" cellspacing="1" width="100%">
						<tr>
							<td width="19%" bgcolor="#dbdbdb">UNOS Donor ID:</td>
							<td width="30%"><input type=text name="txtLCadaverUNOSID" size=13 value="<%=objRS("LCadaverUNOSID")%>"></td>
						</tr>
						<tr>
							<td width="19%" bgcolor="#dbdbdb">UNOS Match ID:</td>
							<td width="30%"><input type=text name="txtUNOSMatchID" size=13 value="<%=objRS("UNOSMatchID")%>"></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Distance:</td>
							<td><Select name=txtLDistance >
											<Option <% If objRS("LDistance")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LDistance")="Local OPO (LCNW)" Then Response.Write "Selected"%>>Local OPO (LCNW)
											<Option <% If objRS("LDistance")="Regional (Oregon/Hawaii)" Then Response.Write "Selected"%>>Regional (Oregon/Hawaii)
											<Option <% If objRS("LDistance")="National (all other)" Then Response.Write "Selected"%>>National (all other)
											</Select></td>
							<td ></td>
							<td ></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb">OPO:</td>
							<td><Select name=txtLOPO onchange="DropDownChanged(this.value,'LOPOOther')">
											<Option><%=objRS("LOPO")%>
											<Option <% If objRS("LOPO")="WALC" Then Response.Write "Selected"%>>WALC
											<Option <% If objRS("LOPO")="ORUO" Then Response.Write "Selected"%>>ORUO
											<Option <% If objRS("LOPO")="NVLV" Then Response.Write "Selected"%>>NVLV
											<Option <% If objRS("LOPO")="CADN" Then Response.Write "Selected"%>>CADN
											<Option <% If objRS("LOPO")="CAGS" Then Response.Write "Selected"%>>CAGS
											<Option <% If objRS("LOPO")="CAOP" Then Response.Write "Selected"%>>CAOP
											<Option <% If objRS("LOPO")="CASD" Then Response.Write "Selected"%>>CASD
											<Option <% If objRS("LOPO")="AZOB" Then Response.Write "Selected"%>>AZOB
											<Option <% If objRS("LOPO")="HIOP" Then Response.Write "Selected"%>>HIOP
											<Option <% If objRS("LOPO")="UTOP" Then Response.Write "Selected"%>>UTOP
											<Option <% If objRS("LOPO")="CORS" Then Response.Write "Selected"%>>CORS
											<Option <% If objRS("LOPO")="NMOP" Then Response.Write "Selected"%>>NMOP
											<Option <% If objRS("LOPO")="ZCAN" Then Response.Write "Selected"%>>ZCAN
											<Option>Other</Select><input type=text name="LOPOOther" size=12 maxlength=50 id="LOPOOther" style="display:none">
							</td>
							<td ></td>
							<td ></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Donor Hospital:</td>
							<td><input type=text name="DonorHosp" size=25  value="<%=objRS("DonorHosp")%>"></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" nowrap>Donor City, State:</td>
							<td><input type=text name="DonorCityState" size=25  value="<%=objRS("DonorCityState")%>"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Height:</td>
							<td><input type=text name=txtLHeight onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')" maxlength=7 size=5 value=<%=objRS("LHeight")%>>cm.</td>
							<td bgcolor="#dbdbdb">Weight:</td>
							<td><input type=text name=txtLWeight onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')" maxlength=7 size=5 value=<% If Len(objRS("LWeight"))>0 Then Response.Write Round(objRS("LWeight"),1)%>>kg.</td>
							<td bgcolor="#dbdbdb">Age:</td>
							<td><input type=text name=txtLAge onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')" maxlength=3 size=3 value=<%=objRS("LAge")%>> years</td>
							<td bgcolor="#dbdbdb">Gender:</td>
							<td><Select name=txtLGender >
											<Option <% If objRS("LGender")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LGender")="Male" Then Response.Write "Selected"%>>Male
											<Option <% If objRS("LGender")="Female" Then Response.Write "Selected"%>>Female
											</Select></td>
							<td bgcolor="#dbdbdb">Race:</td>
							<td><Select name=txtLRace >
											<Option <% If objRS("LRace")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LRace")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("LRace")="AK N" Then Response.Write "Selected"%>>AK N
											<Option <% If objRS("LRace")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("LRace")="H" Then Response.Write "Selected"%>>H
											<Option <% If objRS("LRace")="NA" Then Response.Write "Selected"%>>NA
											<Option <% If objRS("LRace")="PI" Then Response.Write "Selected"%>>PI
											<Option <% If objRS("LRace")="W" Then Response.Write "Selected"%>>W
											</Select></td>
						</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="1" width="100%">
						<tr></tr>
						<tr>
							<td width="11%" bgcolor="#dbdbdb">ABO:</td>
							<td width="11%"><Select name=txtLABO >
											<Option <% If objRS("LABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS("LABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("LABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("LABO")="AB" Then Response.Write "Selected"%>>AB
											<Option <% If objRS("LABO")="A1" Then Response.Write "Selected"%>>A1
											<Option <% If objRS("LABO")="A2" Then Response.Write "Selected"%>>A2
											<Option <% If objRS("LABO")="A1B" Then Response.Write "Selected"%>>A1B
											<Option <% If objRS("LABO")="A2B" Then Response.Write "Selected"%>>A2B
											</Select></td>
							<td bgcolor="#dbdbdb" width="12%">Rhesus:</td>
							<td width="48%"><input type=radio name=txtLRh value=POS <% If objRS("LRh")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtLRh value=NEG <% If objRS("LRh")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtLRh value=UNK <% If objRS("LRh")="UNK" Then Response.Write "CHECKED"%>>UNK</td>
						</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="1" width="100%">
							<tr><td></td>
							<td colspan=7>
							<Table border=0 cellpadding="0" cellspacing="1" width="100%">
								<tr>
								<td></td>
								<td>A</td>
								<td>A</td>
								<td>B</td>
								<td>B</td>
								<td>DR</td>
								<td>DR</td>
								</tr>
								<tr>
								<td bgcolor="#dbdbdb">HLA:</td>
								<td><Select name=txtLHLAA1 >
											<Option <% If objRS("LHLAA1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLAA1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("LHLAA1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("LHLAA1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("LHLAA1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("LHLAA1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("LHLAA1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("LHLAA1")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("LHLAA1")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("LHLAA1")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("LHLAA1")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("LHLAA1")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("LHLAA1")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("LHLAA1")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("LHLAA1")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("LHLAA1")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("LHLAA1")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("LHLAA1")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("LHLAA1")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("LHLAA1")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("LHLAA1")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("LHLAA1")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("LHLAA1")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("LHLAA1")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("LHLAA1")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("LHLAA1")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("LHLAA1")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("LHLAA1")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("LHLAA1")="2403" Then Response.Write "Selected"%>>2403
											</Select> </td>
								<td><Select name=txtLHLAA2 >
											<Option <% If objRS("LHLAA2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLAA2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("LHLAA2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("LHLAA2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("LHLAA2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("LHLAA2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("LHLAA2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("LHLAA2")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("LHLAA2")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("LHLAA2")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("LHLAA2")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("LHLAA2")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("LHLAA2")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("LHLAA2")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("LHLAA2")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("LHLAA2")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("LHLAA2")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("LHLAA2")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("LHLAA2")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("LHLAA2")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("LHLAA2")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("LHLAA2")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("LHLAA2")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("LHLAA2")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("LHLAA2")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("LHLAA2")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("LHLAA2")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("LHLAA2")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("LHLAA2")="2403" Then Response.Write "Selected"%>>2403
											</Select> </td>
								<td><Select name=txtLHLAB1 >
											<Option <% If objRS("LHLAB1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLAB1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("LHLAB1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("LHLAB1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("LHLAB1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("LHLAB1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("LHLAB1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("LHLAB1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("LHLAB1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("LHLAB1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("LHLAB1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("LHLAB1")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("LHLAB1")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("LHLAB1")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("LHLAB1")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("LHLAB1")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("LHLAB1")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("LHLAB1")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("LHLAB1")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("LHLAB1")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("LHLAB1")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("LHLAB1")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("LHLAB1")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("LHLAB1")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("LHLAB1")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("LHLAB1")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("LHLAB1")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("LHLAB1")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("LHLAB1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("LHLAB1")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("LHLAB1")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("LHLAB1")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("LHLAB1")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("LHLAB1")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("LHLAB1")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("LHLAB1")="58" Then Response.Write "Selected"%>>58
											<Option <% If objRS("LHLAB1")="59" Then Response.Write "Selected"%>>59
											<Option <% If objRS("LHLAB1")="60" Then Response.Write "Selected"%>>60
											<Option <% If objRS("LHLAB1")="61" Then Response.Write "Selected"%>>61
											<Option <% If objRS("LHLAB1")="62" Then Response.Write "Selected"%>>62
											<Option <% If objRS("LHLAB1")="63" Then Response.Write "Selected"%>>63
											<Option <% If objRS("LHLAB1")="64" Then Response.Write "Selected"%>>64
											<Option <% If objRS("LHLAB1")="65" Then Response.Write "Selected"%>>65
											<Option <% If objRS("LHLAB1")="67" Then Response.Write "Selected"%>>67
											<Option <% If objRS("LHLAB1")="70" Then Response.Write "Selected"%>>70
											<Option <% If objRS("LHLAB1")="71" Then Response.Write "Selected"%>>71
											<Option <% If objRS("LHLAB1")="72" Then Response.Write "Selected"%>>72
											<Option <% If objRS("LHLAB1")="73" Then Response.Write "Selected"%>>73
											<Option <% If objRS("LHLAB1")="75" Then Response.Write "Selected"%>>75
											<Option <% If objRS("LHLAB1")="76" Then Response.Write "Selected"%>>76
											<Option <% If objRS("LHLAB1")="77" Then Response.Write "Selected"%>>77
											<Option <% If objRS("LHLAB1")="78" Then Response.Write "Selected"%>>78
											<Option <% If objRS("LHLAB1")="81" Then Response.Write "Selected"%>>81
											<Option <% If objRS("LHLAB1")="703" Then Response.Write "Selected"%>>703
											<Option <% If objRS("LHLAB1")="3901" Then Response.Write "Selected"%>>3901
											<Option <% If objRS("LHLAB1")="3902" Then Response.Write "Selected"%>>3902
											<Option <% If objRS("LHLAB1")="4005" Then Response.Write "Selected"%>>4005
											<Option <% If objRS("LHLAB1")="5102" Then Response.Write "Selected"%>>5102
											<Option <% If objRS("LHLAB1")="5103" Then Response.Write "Selected"%>>5103
											<Option <% If objRS("LHLAB1")="8201" Then Response.Write "Selected"%>>8201
											</Select> </td>
								<td><Select name=txtLHLAB2 >
											<Option <% If objRS("LHLAB2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLAB2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("LHLAB2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("LHLAB2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("LHLAB2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("LHLAB2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("LHLAB2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("LHLAB2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("LHLAB2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("LHLAB2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("LHLAB2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("LHLAB2")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("LHLAB2")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("LHLAB2")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("LHLAB2")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("LHLAB2")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("LHLAB2")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("LHLAB2")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("LHLAB2")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("LHLAB2")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("LHLAB2")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("LHLAB2")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("LHLAB2")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("LHLAB2")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("LHLAB2")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("LHLAB2")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("LHLAB2")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("LHLAB2")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("LHLAB2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("LHLAB2")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("LHLAB2")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("LHLAB2")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("LHLAB2")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("LHLAB2")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("LHLAB2")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("LHLAB2")="58" Then Response.Write "Selected"%>>58
											<Option <% If objRS("LHLAB2")="59" Then Response.Write "Selected"%>>59
											<Option <% If objRS("LHLAB2")="60" Then Response.Write "Selected"%>>60
											<Option <% If objRS("LHLAB2")="61" Then Response.Write "Selected"%>>61
											<Option <% If objRS("LHLAB2")="62" Then Response.Write "Selected"%>>62
											<Option <% If objRS("LHLAB2")="63" Then Response.Write "Selected"%>>63
											<Option <% If objRS("LHLAB2")="64" Then Response.Write "Selected"%>>64
											<Option <% If objRS("LHLAB2")="65" Then Response.Write "Selected"%>>65
											<Option <% If objRS("LHLAB2")="67" Then Response.Write "Selected"%>>67
											<Option <% If objRS("LHLAB2")="70" Then Response.Write "Selected"%>>70
											<Option <% If objRS("LHLAB2")="71" Then Response.Write "Selected"%>>71
											<Option <% If objRS("LHLAB2")="72" Then Response.Write "Selected"%>>72
											<Option <% If objRS("LHLAB2")="73" Then Response.Write "Selected"%>>73
											<Option <% If objRS("LHLAB2")="75" Then Response.Write "Selected"%>>75
											<Option <% If objRS("LHLAB2")="76" Then Response.Write "Selected"%>>76
											<Option <% If objRS("LHLAB2")="77" Then Response.Write "Selected"%>>77
											<Option <% If objRS("LHLAB2")="78" Then Response.Write "Selected"%>>78
											<Option <% If objRS("LHLAB2")="81" Then Response.Write "Selected"%>>81
											<Option <% If objRS("LHLAB2")="703" Then Response.Write "Selected"%>>703
											<Option <% If objRS("LHLAB2")="3901" Then Response.Write "Selected"%>>3901
											<Option <% If objRS("LHLAB2")="3902" Then Response.Write "Selected"%>>3902
											<Option <% If objRS("LHLAB2")="4005" Then Response.Write "Selected"%>>4005
											<Option <% If objRS("LHLAB2")="5102" Then Response.Write "Selected"%>>5102
											<Option <% If objRS("LHLAB2")="5103" Then Response.Write "Selected"%>>5103
											<Option <% If objRS("LHLAB2")="8201" Then Response.Write "Selected"%>>8201
											</Select> </td>
								</td>
								<td><Select name=txtLHLADR1 >
											<Option <% If objRS("LHLADR1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLADR1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("LHLADR1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("LHLADR1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("LHLADR1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("LHLADR1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("LHLADR1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("LHLADR1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("LHLADR1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("LHLADR1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("LHLADR1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("LHLADR1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("LHLADR1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("LHLADR1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("LHLADR1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("LHLADR1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("LHLADR1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("LHLADR1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("LHLADR1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("LHLADR1")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("LHLADR1")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("LHLADR1")="1404" Then Response.Write "Selected"%>>1404
											</Select> </td>
								<td><Select name=txtLHLADR2 >
											<Option <% If objRS("LHLADR2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LHLADR2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("LHLADR2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("LHLADR2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("LHLADR2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("LHLADR2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("LHLADR2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("LHLADR2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("LHLADR2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("LHLADR2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("LHLADR2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("LHLADR2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("LHLADR2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("LHLADR2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("LHLADR2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("LHLADR2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("LHLADR2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("LHLADR2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("LHLADR2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("LHLADR2")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("LHLADR2")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("LHLADR2")="1404" Then Response.Write "Selected"%>>1404
											</Select>
								</td></tr>
								</table>
								</td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb">CMV:</td>
								<td colspan="3"><input type=radio name=txtLCMV value=POS <% If objRS("LCMV")="POS" Then Response.Write "CHECKED"%>>POS
								<input type=radio name=txtLCMV value=NEG <% If objRS("LCMV")="NEG" Then Response.Write "CHECKED"%>>NEG
								<input type=radio name=txtLCMV value=UNK <% If objRS("LCMV")="UNK" Then Response.Write "CHECKED"%>>UNK
								<input type=hidden name=oldLCMV value=<%=objRS("LCMV")%>>
								</td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb">EBV:</td>
								<td colspan="3"><input type=radio name=txtLEBV value=POS <% If objRS("LEBV")="POS" Then Response.Write "CHECKED"%>>POS
								<input type=radio name=txtLEBV value=NEG <% If objRS("LEBV")="NEG" Then Response.Write "CHECKED"%>>NEG
								<input type=radio name=txtLEBV value=UNK <% If objRS("LEBV")="UNK" Then Response.Write "CHECKED"%>>UNK
								<input type=hidden name=oldLEBV value=<%=objRS("LEBV")%>>
								</td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb">Hep C antibody:</td>
								<td colspan="3"><input type=radio name=txtLHCV value=POS <% If objRS("LHCV")="POS" Then Response.Write "CHECKED"%>>POS
								<input type=radio name=txtLHCV value=NEG <% If objRS("LHCV")="NEG" Then Response.Write "CHECKED"%>>NEG
								<input type=radio name=txtLHCV value=UNK <% If objRS("LHCV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>
								<input type=hidden name=oldLHCV value=<%=objRS("LHCV")%>>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb">Hep C NAT:</td>
								<td colspan="3"><input type=radio name=txtLHCVN value=POS <% If objRS("LHCVN")="POS" Then Response.Write "CHECKED"%>>POS
								<input type=radio name=txtLHCVN value=NEG <% If objRS("LHCVN")="NEG" Then Response.Write "CHECKED"%>>NEG
								<input type=radio name=txtLHCVN value=UNK <% If objRS("LHCVN")="UNK" Then Response.Write "CHECKED"%>>UNK</td>
								<input type=hidden name=oldLHCVN value=<%=objRS("LHCVN")%>>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb">Hep B core antibody:</td>
								<td colspan="3"><input type=radio name=txtLHBcAbV value=POS <% If objRS("LHBcAbV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtLHBcAbV value=NEG <% If objRS("LHBcAbV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtLHBcAbV value=UNK <% If objRS("LHBcAbV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb">Hep B surface antigen:</td>
								<td colspan="3"><input type=radio name=txtLHBsAgV value=POS <% If objRS("LHBsAgV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtLHBsAgV value=NEG <% If objRS("LHBsAgV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtLHBsAgV value=UNK <% If objRS("LHBsAgV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb">Hep B surface antibody:</td>
								<td colspan="3"><input type=radio name=txtLHBsAbV value=POS <% If objRS("LHBsAbV")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtLHBsAbV value=NEG <% If objRS("LHBsAbV")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtLHBsAbV value=UNK <% If objRS("LHBsAbV")="UNK" Then Response.Write "CHECKED"%>>UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb">Hep B NAT:</td>
								<td colspan="3"><input type=radio name=txtHepBNAT value=POS <% If objRS("HepBNAT")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtHepBNAT value=NEG <% If objRS("HepBNAT")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtHepBNAT value=UNK <% If objRS("HepBNAT")="UNK" Then Response.Write "CHECKED"%>>UNK</td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb">Toxoplasma:</td>
								<td colspan="3"><input type=radio name=txtToxoplasma value=POS <% If objRS("Toxoplasma")="POS" Then Response.Write "CHECKED"%> ID="Radio3">POS
										<input type=radio name=txtToxoplasma value=NEG <% If objRS("Toxoplasma")="NEG" Then Response.Write "CHECKED"%> ID="Radio4">NEG
										<input type=radio name=txtToxoplasma value=UNK <% If objRS("Toxoplasma")="UNK" Then Response.Write "CHECKED"%> ID="Radio5">UNK</td>

							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb" nowrap>High Risk Donor for other Viral Disease:</td>
								<td colspan="3"><input type=radio name=txtLHighRiskDonorViral value=Yes <% If objRS("LHighRiskDonorViral")="Yes" Then Response.Write "CHECKED"%> ID="Radio1">Yes
								<input type=radio name=txtLHighRiskDonorViral value=No <% If objRS("LHighRiskDonorViral")="No" Then Response.Write "CHECKED"%> ID="Radio2">No
								<input type=hidden name=oldLHighRiskDonorViral value=<%=objRS("LHighRiskDonorViral")%>>
								</td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan=4 bgcolor="#dbdbdb">
								Brain Death:<input type=checkbox name="txtBrainDeath" value=1 <%if objRS("BrainDeath") then Response.Write "CHECKED"%>>&nbsp;&nbsp;
								DCD:<input type=checkbox name="txtDCD" value=1 <%if objRS("DCD") then Response.Write "CHECKED"%>>&nbsp;&nbsp;
								EXVIVO:<input type=checkbox name="txtEXVIVO" value=1 <%if objRS("EXVIVO") then Response.Write "CHECKED"%>>&nbsp;&nbsp;
								Asystole:<input type=checkbox name="txtAsystole" value=1 <%if objRS("Asystole") then Response.Write "CHECKED"%>>&nbsp;&nbsp;
								Expanded Donor:<input type=checkbox name="txtExpandedDonor" value=1 <%if objRS("ExpandedDonor") then Response.Write "CHECKED"%>>
								</td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb" nowrap>Donor Cause of Death:</td>
								<td colspan="5"><Select name=txtDonorDeath>
											<Option <% If objRS("DonorDeath")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DonorDeath")="Trauma" Then Response.Write "Selected"%>>Trauma
											<Option <% If objRS("DonorDeath")="CVA" Then Response.Write "Selected"%>>CVA
											<Option <% If objRS("DonorDeath")="Anoxia" Then Response.Write "Selected"%>>Anoxia
											<Option <% If objRS("DonorDeath")="Other" Then Response.Write "Selected"%>>Other
											</Select>
								<input type=text name="txtDonorDeathOther" size=35  value="<%=objRS("DonorDeathOther")%>"></td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb" nowrap>Procurement Surgeon:</td>
								<td colspan="5">
								<select name=ProcSurg>
										<option value="">
										<%Set rs = oConn.Execute("SELECT * FROM LungEmployees WHERE Title = 'Procurement Surgeon' ORDER BY EmployLName,EmployFName")
										Do Until rs.EOF%>
											<option value="<%=rs("EmployeeLogin")%>" <%If rs("EmployeeLogin") = objRS("ProcSurg") Then Response.Write "selected"%>><%=rs("EmployLName")%>, <%=rs("EmployFName")%></option>
											<%rs.MoveNext
										Loop%>
								</select>
								<select name=ProcSurg1>
										<option value="">
										<%rs.MoveFirst
										Do Until rs.EOF%>
											<option value="<%=rs("EmployeeLogin")%>" <%If rs("EmployeeLogin") = objRS("ProcSurg1") Then Response.Write "selected"%>><%=rs("EmployLName")%>, <%=rs("EmployFName")%></option>
											<%rs.MoveNext
										Loop
										rs.Close
										Set rs = Nothing%>
								</select>
								</td>
							</tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb" nowrap>Procurement Nurse/Tech:</td>
								<td colspan="5">
								<select name=ProcNurse>
										<option value="">
										<%Set rs = oConn.Execute("SELECT * FROM LungEmployees WHERE Title = 'Procurement Nurse' ORDER BY EmployLName,EmployFName")
										Do Until rs.EOF%>
											<option value="<%=rs("EmployeeLogin")%>" <%If rs("EmployeeLogin") = objRS("ProcNurse") Then Response.Write "selected"%>><%=rs("EmployLName")%>, <%=rs("EmployFName")%></option>
											<%rs.MoveNext
										Loop%>
								</select>
								<select name=ProcNurse1>
										<option value="">
										<%rs.MoveFirst
										Do Until rs.EOF%>
											<option value="<%=rs("EmployeeLogin")%>" <%If rs("EmployeeLogin") = objRS("ProcNurse1") Then Response.Write "selected"%>><%=rs("EmployLName")%>, <%=rs("EmployFName")%></option>
											<%rs.MoveNext
										Loop
										rs.Close
										Set rs = Nothing%>
								</select>
								</td>
							</tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb" nowrap>Procurement Type:</td>
								<td><Select name=ProcType>
											<Option>
											<Option <% If objRS("ProcType")="32445 Lung Surgical" Then Response.Write "Selected"%>>32445 Lung Surgical
											<Option <% If objRS("ProcType")="32445 Lung Procurement" Then Response.Write "Selected"%>>32445 Lung Procurement
											<Option <% If objRS("ProcType")="33930 Heart/Lung Surgical" Then Response.Write "Selected"%>>33930 Heart/Lung Surgical
											<Option <% If objRS("ProcType")="33930 Heart/Lung Procurement" Then Response.Write "Selected"%>>33930 Heart/Lung Procurement
											</Select></td>
							</tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb">Procurement Date:</td>
								<td><input type=text name=ProcDate size=10 onBlur="validate_date(this,'Procurement Date')" maxlength=10 value=<%=objRS("ProcDate")%>></td>
							</tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb">Cross Clamp Time:</td>
								<td colspan="5"><input type=text name="txtCrossClampTime" size=15 value="<%=objRS("CrossClampTime")%>" ID="Text1"> PST</td>
							</tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb" nowrap>Transportation to Donor Hospital:</td>
								<td nowrap><Select name=TransHosp>
											<Option>
											<Option <% If objRS("TransHosp")="AeroAir" Then Response.Write "Selected"%>>AeroAir
											<Option <% If objRS("TransHosp")="First Call" Then Response.Write "Selected"%>>First Call
											<Option <% If objRS("TransHosp")="All American Town Car" Then Response.Write "Selected"%>>All American Town Car
											<Option <% If objRS("TransHosp")="AMR" Then Response.Write "Selected"%>>AMR
											<Option <% If objRS("TransHosp")="Taxi" Then Response.Write "Selected"%> value="Taxi">Taxi - specify
											<Option <% If objRS("TransHosp")="Commercial Airlines" Then Response.Write "Selected"%> value="Commercial Airlines">Commercial Airlines - specify
											<Option <% If objRS("TransHosp")="Air and Ground" Then Response.Write "Selected"%> value="Air and Ground">Air and Ground - specify
											<Option <% If objRS("TransHosp")="Other" Then Response.Write "Selected"%> value="Other">Other - specify
											</Select></td>
											<td nowrap>Specify: <input type=text name="TransHospSpec" size=25 maxlength=50 value="<%=objRS("TransHospSpec")%>"></td>
							</tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb" nowrap>Transportation Return to UWMC:</td>
								<td nowrap><Select name=TransUWMC>
											<Option>
											<Option <% If objRS("TransUWMC")="AeroAir" Then Response.Write "Selected"%>>AeroAir
											<Option <% If objRS("TransUWMC")="First Call" Then Response.Write "Selected"%>>First Call
											<Option <% If objRS("TransUWMC")="All American Town Car" Then Response.Write "Selected"%>>All American Town Car
											<Option <% If objRS("TransUWMC")="AMR" Then Response.Write "Selected"%>>AMR
											<Option <% If objRS("TransUWMC")="Taxi" Then Response.Write "Selected"%> value="Taxi">Taxi - specify
											<Option <% If objRS("TransUWMC")="Commercial Airlines" Then Response.Write "Selected"%> value="Commercial Airlines">Commercial Airlines - specify
											<Option <% If objRS("TransUWMC")="Air and Ground" Then Response.Write "Selected"%> value="Air and Ground">Air and Ground - specify
											<Option <% If objRS("TransUWMC")="Other" Then Response.Write "Selected"%> value="Other">Other - specify
											</Select></td>
											<td nowrap>Specify: <input type=text name="TransUWMCSpec" size=25 maxlength=50 value="<%=objRS("TransUWMCSpec")%>"></td>
							</tr>
							<tr><td></td>
								<td colspan="2" bgcolor="#dbdbdb" nowrap><b>Removed from UNOS Waiting List:</td>
								<td colspan="3"><input type=checkbox name="RemovedWait" value=1 <%if objRS("RemovedWait") then Response.Write "CHECKED"%>> Patient MUST be removed within 24 hours of transplant.
								</td>
							</tr>
							</table>
				<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td>
							<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%If Request("btnSubmit") = "Save" Then Response.Write "<font color=purple><b>Save Successful!</b></font>"
								Set rs = oConn.Execute("SELECT Job FROM LungEmployees WHERE EmployeeLogin = '" & Session("user_id") & "'")
								If rs("Job") = "Nurse" And objRS("RemovedWait") Then%>
									<input type=button value='Tx Notification' OnClick="window.open('../reports/emailTxNotif.asp?ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>')">
									<input type=button value='Financial Notification' OnClick="window.open('<%=Session("max2Url")%>lung/emailFinancialNotif.aspx?MRN=<%=MRN%>&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>')">
								<%End If
								rs.Close
								Set rs = Nothing
							End If%>
							</form></td>
						</tr>
					</table>
					<%
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
		End If
		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		UserRS.Close
		Set UserRS=Nothing
		oConn.Close
		Set oConn = Nothing
		conn_mindu.Close
		Set conn_mindu = Nothing
		conn_mindh.Close
		Set conn_mindh = Nothing
		%>
		</p>
	</td>
</tr>
</table>
</body>
</html>