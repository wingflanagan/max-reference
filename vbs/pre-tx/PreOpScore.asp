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
					Dim MindRS
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim Meld
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim MindRSINR
					Dim MindRSBIL
					Dim conn_tatyana
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim objParm4
					Dim adCmdText
					Dim CalculCr
					Dim CalculBil
					Dim CalculINR
					Dim MessageCode
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim Score1
					Dim Score2
					Dim Score3
					Dim Score4
					Dim Score5
					Dim Score6
					Dim Score7
					Dim Score8
					Dim Score9
					Dim Score10
					Dim Score11
					Dim Score12
					Dim Score13
					Dim totalPoints
					Dim Score14
					Dim Score15
					Dim Score16
					Dim Score17
					Dim adParamInput
					Dim iDate

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfoReferral"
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

' *******************************************************************************************************
' * Step1: Display the Lab data of a selected Liver Recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" and not objRS2("PatientType")="Outside Tx" and objRS2("Organ")="Liver" Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", MedCondition = '" &Cstr(Request.Form("txtMedCondition")) & "'"
					strSQL = strSQL & ", LifeSupport = '" &Cstr(Request.Form("txtLifeSupport")) & "'"
					strSQL = strSQL & ", PrevAbdSurg = '" &Cstr(Request.Form("txtPrevAbdSurg")) & "'"
					strSQL = strSQL & ", DialysisType = '" &Cstr(Request.Form("txtDialysis")) & "'"
					strSQL = strSQL & ", PepticUlcer = '" &Cstr(Request.Form("txtUlcer")) & "'"
					If Len(Request.Form("txtCreatinine"))=0 Then
						strSQL = strSQL & ", Creatinine = Null"
					Else
						strSQL = strSQL & ", Creatinine = "& CDbl(Request.Form("txtCreatinine"))
					End If
					If Len(Request.Form("txtAlbumin"))=0 Then
						strSQL = strSQL & ", Albumin = Null"
					Else
						strSQL = strSQL & ", Albumin = "& CDbl(Request.Form("txtAlbumin"))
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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxLClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					
					strSQL = strSQL & ", PortalVein = '"& Cstr(Request.Form("txtPortalVein")) & "'"
					strSQL = strSQL & ", Encephalopathy = '"& Cstr(Request.Form("txtEncephalopathy")) & "'"
					strSQL = strSQL & ", Ascites = '"& Cstr(Request.Form("txtAscites")) & "'"
					strSQL = strSQL & ", HCCException = '"& Cstr(Request.Form("txtHCCException")) & "'"
					strSQL = strSQL & ", TIPSS = '"& Cstr(Request.Form("txtTIPSS")) & "'"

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
						strSQL = "UPDATE PatientDemographic SET "

						'Add the value to the SQL string
						strSQL = strSQL & " NumLTx = "& Cint(Request.Form("txtNumLTx"))
												
						'Set the Where clause
						strSQL = strSQL & " Where (PatientID =" &  Request.QueryString("ID") &") "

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

				If Request.Form("btnSubmit") = "Save Score" Then
					
				
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into max_adm.PreOpRiskScore (ReferralID "
					strValues = "Values (" &CStr(Request.QueryString("Referral")) &" "

					'Add the value if present
					strInsert = strInsert & ", RiskDate"
					strValues = strValues &", '"& Now() & "' "
					

					strInsert = strInsert & ", Risk"
					strValues = strValues &", "& CLng(Request.Form("txtPoints"))

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strInsert &") "& strValues &")"
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing

					
							
				End If

                    Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="PreOPScore.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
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
									<td colspan=2><b>Preoperative Risk Score for Liver Transplant</b></td>
								
									<td align=center ><b>POINTS</b></td>
									<td ></td>
								</tr>
								<tr>
									<td width="35%" bgcolor="#dbdbdb">Age</td>
									<td width="40%"><a href="../patient/Demographic.asp?Referral=<%=objRS("ReferralID")%>&ID=<%=objRS("PatientID")%>"><%=objRS2("PatientAge")%></a></td>
									<td align=center width="15%" ><b><%If objRS2("PatientAge")>=18 and objRS2("PatientAge")<=38 then Score1=0 else if objRS2("PatientAge")>=39 and objRS2("PatientAge")<=59 then Score1=1 else if objRS2("PatientAge")>=60 and objRS2("PatientAge")<=74 then Score1=2 else if objRS2("PatientAge")>74 then Score1=3%><%=Score1%></b></td>
									<td width="10%"></td>
								</tr>
								<tr></tr>
								<tr>
									<td  bgcolor="#dbdbdb">Gender</td>
									<td ><a href="../patient/Demographic.asp?Referral=<%=objRS("ReferralID")%>&ID=<%=objRS("PatientID")%>"> <%=objRS("Gender")%></a></td>
									<td align=center ><b><%if objRS("Gender")="M" then Score2=0 else if objRS("Gender")="F" then Score2=1%><%=Score2%></b></td>
								</tr>
								<tr></tr>
								<tr>
									<td bgcolor="#dbdbdb">Location Before Transplant</td>
									<td><Select name=txtMedCondition ID="Select1">
											<Option <% If objRS("MedCondition")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MedCondition")="Not Hospitalized" Then Response.Write "Selected"%>>Not Hospitalized
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>In Intensive Care Unit
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Hospitalized Not in ICU
											</Select></td>
									<td align=center ><b><%if objRS("MedCondition")="Not Hospitalized" then Score3=0 else if objRS("MedCondition")="Hospitalized Not in ICU" then Score3=2 else if objRS("MedCondition")="In Intensive Care Unit" Then Score3=5%><%=Score3%></b></td>
									<td ></td>
								</tr>
								<tr></tr>
								<tr>
									<td bgcolor="#dbdbdb"><font color="Purple">Patient on life support</td>
									<td ><input type=radio name=txtLifeSupport value="Yes" <% If objRS("LifeSupport")="Yes" Then Response.Write "CHECKED"%> ID="Radio3"> Yes
											<input type=radio name=txtLifeSupport value="No" <% If objRS("LifeSupport")="No" Then Response.Write "CHECKED"%> ID="Radio4"> No
									</td>
									<td align=center ><b><%if objRS("LifeSupport")="No" then Score4=0 else if objRS("LifeSupport")="Yes" then Score4=5%><%=Score4%></b></td>
								</tr>
								<tr></tr>
								<tr>
									<td  bgcolor="#dbdbdb"><font color="Purple">Portal vein thrombosis</td>
									<td ><input type=radio name=txtPortalVein value="Yes" <% If objRS("PortalVein")="Yes" Then Response.Write "CHECKED"%> ID="Radio5"> Yes
										<input type=radio name=txtPortalVein value="No" <% If objRS("PortalVein")="No" Then Response.Write "CHECKED"%> ID="Radio6"> No</td>
									<td align=center ><b><%if objRS("PortalVein")="No" then Score5=0 else if objRS("PortalVein")="Yes" then Score5=3%><%=Score5%></b></td>
								
								</tr>
								<tr></tr>
								<tr>
									<td  bgcolor="#dbdbdb"><font color="Purple">Previous Abdominal Surgery</td>
									<td ><input type=radio name=txtPrevAbdSurg value="Yes" <% If objRS("PrevAbdSurg")="Yes" Then Response.Write "CHECKED"%> ID="Radio22"> Yes
								<input type=radio name=txtPrevAbdSurg value="No" <% If objRS("PrevAbdSurg")="No" Then Response.Write "CHECKED"%> ID="Radio23"> No</td>
								<td align=center ><b><%if objRS("PrevAbdSurg")="No" then Score6=0 else if objRS("PrevAbdSurg")="Yes" then Score6=1%><%=Score6%></b></td>
								
								</tr>
						<tr></tr>
						<tr><td bgcolor="#dbdbdb"># Previous Liver Transplants:</td>
							<td >
								<Select name=txtNumLTx ID="Select2">
											<Option <% If objRS("NumLTx")="0" Then Response.Write "Selected"%>>0
											<Option <% If objRS("NumLTx")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("NumLTx")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("NumLTx")="3" Then Response.Write "Selected"%>>3
											</Select></td>
							<td align=center ><b><%if objRS("NumLTx")="0" then Score7=0 else if objRS("NumLTx")<>"0" then Score7=4%><%=Score7%></b></td>
												
						</tr>
						<tr></tr>
								<tr>
									<td  bgcolor="#dbdbdb"><font color="Purple">TIPPS</td>
									<td ><input type=radio name=txtTIPSS value="Yes" <% If objRS("TIPSS")="Yes" Then Response.Write "CHECKED"%> ID="Radio1"> Yes
										<input type=radio name=txtTIPSS value="No" <% If objRS("TIPSS")="No" Then Response.Write "CHECKED"%> ID="Radio2"> No
									</td>
									<td align=center ><b><%if objRS("TIPSS")="No" then Score8=0 else if objRS("TIPSS")="Yes" then Score8=1%><%=Score8%></b></td>
								
						</tr>
						<tr></tr>
						<tr>	<td bgcolor="#dbdbdb"><font color="Purple">Dialysis</td>
								<td><Select name=txtDialysis ID="Select3">
											<Option <% If objRS("DialysisType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DialysisType")="No Dialysis" Then Response.Write "Selected"%>>No Dialysis
											<Option <% If objRS("DialysisType")="Hemodialysis" Then Response.Write "Selected"%>>Hemodialysis
											<Option <% If objRS("DialysisType")="Peritoneal Dialysis" Then Response.Write "Selected"%>>Peritoneal Dialysis
											<Option value="CAVH: Continuous ArteriovenoHemofiltrationus" <% If objRS("DialysisType")="CAVH: Continuous ArteriovenoHemofiltrationus" Then Response.Write "Selected"%>>CAVH
											<Option value="CV VH: Continuous Venous/Venous Hemofiltration"<% If objRS("DialysisType")="CV VH: Continuous Venous/Venous Hemofiltration" Then Response.Write "Selected"%>>CV/VH
											<Option value="Dialysis-Unknown Type was performed"<% If objRS("DialysisType")="Dialysis-Unknown Type was performed" Then Response.Write "Selected"%>>Unknown Type was performed
											<Option <% If objRS("DialysisType")="Dialysis Status Unknown" or objRS("DialysisType")="Unknown" Then Response.Write "Selected"%>>Dialysis Status Unknown
											</Select></td>
								<td align=center ><b><% if objRS("DialysisType")="No Dialysis"  then Score9=0 else if Len(objRS("DialysisType"))>0 and objRS("DialysisType")<>"No Dialysis"  then Score9=3%><%=Score9%></b></td>
											
						</tr>
						
						<tr></tr>
								<tr>
									<td  bgcolor="#dbdbdb">HCC Exception</td>
									<td ><input type=radio name=txtHCCException value="Yes" <% If objRS("HCCException")="Yes" Then Response.Write "CHECKED"%> ID="Radio7"> Yes
										<input type=radio name=txtHCCException  value="No" <% If objRS("HCCException")="No" Then Response.Write "CHECKED"%> ID="Radio8"> No
									</td>
									<td align=center ><b><%if objRS("HCCException")="No" then Score10=1 else if objRS("HCCException")="Yes" then Score10=0%><%=Score10%></b></td>
								
						</tr>
						<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from MELDScore Where ReferralID =" & Request.QueryString("Referral")&" Order by ScoreDate DESC", Oconn, 1, 3
						if not objRS1.EOF then%>
						<tr></tr>
								<tr>
									<td  bgcolor="#dbdbdb">MELD Score <i>(last on <%=Left(objRS1("ScoreDate"),10)%>)</i> </td>
									<td ><a href="labData.asp?Referral=<%=objRS("ReferralID")%>&ID=<%=objRS("PatientID")%>"><%=objRS1("Score")%> </a></td>
									<td align=center ><b><%if objRS1("Score")<=22 then Score11=0 else if objRS1("Score")>=23 then Score11=2%><%=Score11%></b></td>
								
								</tr>
						<%Else%>
						<tr></tr>
								<tr>
									<td  bgcolor="#dbdbdb">MELD Score </td>
									<td ><a href="labData.asp?Referral=<%=objRS("ReferralID")%>&ID=<%=objRS("PatientID")%>">ENTER HERE</a></td>
									<td align=center ></td>
								
								</tr>
						<%End If%>		
						<tr></tr>
						<%objRS1.Close
							Set objRS1 = Nothing%>
						<tr>
									<td bgcolor="#dbdbdb">Absolute Creatinine</td>
									<td ><input type=text name=txtCreatinine onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value=<%=objRS("Creatinine")%>>mg/dl</td>
									<td align=center ><b><%if objRS("Creatinine")<=1.7 then Score12=0 else if objRS("Creatinine")>1.7 and objRS("Creatinine")<2.6 then Score12=2 else if objRS("Creatinine")>=2.6 then Score12=3%><%=Score12%></b></td>
								</tr>
						<tr></tr>
								<tr>
									<td  bgcolor="#dbdbdb">BMI</td>
									<td><a href="riskFactors.asp?Referral=<%=objRS("ReferralID")%>&ID=<%=objRS("PatientID")%>"><%if len(objRS("BMI"))>0 then Response.Write Round(objRS("BMI"),1)%></a></td>
									<td align=center ><b><%if objRS("BMI")>=18.5 then Score13=0 else if objRS("BMI")<18.5 then Score13=3%><%=Score13%></b></td>
								
						</tr>		
								<tr ></tr>
								<tr>
									<td bgcolor="#dbdbdb">Ascites</td>
									<td><input type=radio name=txtAscites value="Yes" <% If objRS("Ascites")="Yes" Then Response.Write "CHECKED"%> ID="Radio9"> Yes
								<input type=radio name=txtAscites value="No" <% If objRS("Ascites")="No" Then Response.Write "CHECKED"%> ID="Radio10"> No
								</td>
								<td align=center ><b><%if objRS("Ascites")="No" then Score14=0 else if objRS("Ascites")="Yes" then Score14=1%><%=Score14%></b></td>
								
						</tr>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb" ><font color="Purple">Peptic Ulcer Disease</td>
									<td ><Select name=txtUlcer ID="Select4">
											<Option <% If objRS("PepticUlcer")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PepticUlcer")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("PepticUlcer")="Yes, active within the last year" Then Response.Write "Selected"%>>Yes, active within the last year
											<Option <% If objRS("PepticUlcer")="Yes, not active within the last year" Then Response.Write "Selected"%>>Yes, not active within the last year
											<Option <% If objRS("PepticUlcer")="Yes, Drug Treated" or objRS("PepticUlcer")="Yes, Not Drug Treated" or objRS("PepticUlcer")="Yes, Treatment Unknown" or objRS("PepticUlcer")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
									<td align=center ><b><%if objRS("PepticUlcer")="No" then Score15=0 else if Len(objRS("PepticUlcer"))>0 and objRS("PepticUlcer")<>"No" then Score15=1%><%=Score15%></b></td>
										
								</tr>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb">Encephalopathy</td>
									<td ><Select name=txtEncephalopathy ID="Select5">
											<Option <% If objRS("Encephalopathy")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Encephalopathy")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("Encephalopathy")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("Encephalopathy")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("Encephalopathy")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("Encephalopathy")="4" Then Response.Write "Selected"%>>4
											</Select></td>
									<td align=center ><b><%if objRS("Encephalopathy")="No" then Score16=0 else if objRS("Encephalopathy")="1" or objRS("Encephalopathy")="2"  then Score16=1 else if objRS("Encephalopathy")="3" or objRS("Encephalopathy")="4"  then Score16=4%><%=Score16%></b></td>
								
								</tr>		
								<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb">Total Serum Albumin</td>
									<td><input type=text name=txtAlbumin size=5 onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 value="<%=objRS("Albumin")%>" ID="Text1">g/dl</td>
							<td align=center ><b><%if objRS("Albumin")>=3 then Score17=0 else if objRS("Albumin")>=2.2 and objRS("Albumin")<3 then Score17=1 else if objRS("Albumin")<2.2 then Score17=2%><%=Score17%></b></td>
								</tr>												
						
						<tr>
							<td colspan=2>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Calculate">
								<Input Type="reset" Value="Reset">
								<%End If%>
							</form>	</td>
							
							<%If FullAccess and Len(Score1)>0 and Len(Score2)>0 and Len(Score3)>0 and Len(Score4)>0 and Len(Score5)>0 and Len(Score6)>0 and Len(Score7)>0 and Len(Score8)>0 and Len(Score9)>0 and Len(Score10)>0 and Len(Score11)>0 and Len(Score12)>0 and Len(Score13)>0 and Len(Score14)>0 and Len(Score15)>0 and Len(Score16)>0 and Len(Score17)>0 then
							%><td align=center><font color=red size=+1><b><%TotalPoints=Score1+Score2+Score3+Score4+Score5+Score6+Score7+Score8+SCore9+Score10+Score11+Score12+SCore13+Score14+Score15+Score16+Score17%><%=totalPoints%></font></b></td>
								<td><form action="PreOPScore.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
								<input type=submit name=btnSubmit value="Save Score" ID="Submit1">
								<input type="hidden" name="txtPoints" value=<%=TotalPoints%> >
								</form>	</td>
							<%End If%>
							
						</tr>
						<tr><td colspan=4><hr color="#191995"></td></tr>
						<tr><td><font color="#191995">LOW RISK: 0-6 Points</font></td>
							<td><font color="#191995">MODERATE RISK: 7-18 Points</font></td>
							<td colspan=2><font color="#191995">HIGH RISK: 19+ Points</font></td>
						</tr>
						</Table>
						<hr color="#191995">

												
						<Table border=1 cellpadding="0" cellspacing="0" width="50%">
						<tr>
									<td width="45%"><font face="Arial Black">PreOp Risk Score</font></td>
									<td width="25%" bgcolor="#dbdbdb" align="Center">SCORE</td>

						</tr>
					

						<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from max_adm.PreOpRiskScore Where ReferralID =" & Request.QueryString("Referral")&" Order by RiskDate DESC", Oconn, 1, 3

						Do While Not objRS1.EOF%>
						<tr>
									<td align="right"><Table border=0 cellpadding="0" cellspacing="0" width="100%">
															<tr><td width="20%" align="right">Date:</td>
																<td width="80%" align="center" ><%=objRS1("RiskDate")%></td>
															</tr>
													</table>
													</td>
									<td align="Center"><font face="Arial Black"><%=objRS1("Risk")%></font></td>

						</tr>
						<%objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing	%>
						</table>



				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
				


		End If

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

