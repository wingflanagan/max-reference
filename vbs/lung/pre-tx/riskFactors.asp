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
				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("LungFullAccess")
					UserRS.Close
					Set UserRS=Nothing

' *******************************************************************************************************
' * Step1: Display the Lab data of a selected Liver Recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxLungClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", IVPulmSepsisEpisode = '"& Cstr(Request.Form("txtIVPulmSepsisEpisode")) & "'"
					strSQL = strSQL & ", Corticosteroid = '"& Cstr(Request.Form("txtCorticosteroid")) & "'"
					strSQL = strSQL & ", PanResistantInf = '"& Cstr(Request.Form("txtPanResistantInf")) & "'"
					strSQL = strSQL & ", InfIVTherapy = '"& Cstr(Request.Form("txtInfIVTherapy")) & "'"
					strSQL = strSQL & ", ImpDefibrillator = '"& Cstr(Request.Form("txtImpDefibrillator")) & "'"
					strSQL = strSQL & ", OtherFactors = '"& Cstr(newstr(Request.Form("txtOtherFactors"))) & "'"
					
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
					objCmd3.CommandText = "qLungPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="riskFactors.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Referral Date: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						
						<tr>
							<td width="40%" bgcolor="#dbdbdb">IV Treated Pulmonary Sepsis Episode >=2 in last 12 months: </td>
							<td width="60%"><input type=radio name=txtIVPulmSepsisEpisode value="Yes" <% If objRS("IVPulmSepsisEpisode")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtIVPulmSepsisEpisode value="No" <% If objRS("IVPulmSepsisEpisode")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtIVPulmSepsisEpisode value="Unk" <% If objRS("IVPulmSepsisEpisode")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Corticosteroid Dependency >=5mg/day: </td>
							<td ><input type=radio name=txtCorticosteroid value="Yes" <% If objRS("Corticosteroid")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtCorticosteroid value="No" <% If objRS("Corticosteroid")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtCorticosteroid value="Unk" <% If objRS("Corticosteroid")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Pan-Resistant Bacterial Lung Infection: </td>
							<td ><input type=radio name=txtPanResistantInf value="Yes" <% If objRS("PanResistantInf")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPanResistantInf value="No" <% If objRS("PanResistantInf")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtPanResistantInf value="Unk" <% If objRS("PanResistantInf")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Infection Requiring IV Drug Therapy within 2/wks prior to listing: </td>
							<td ><input type=radio name=txtInfIVTherapy value="Yes" <% If objRS("InfIVTherapy")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtInfIVTherapy value="No" <% If objRS("InfIVTherapy")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtInfIVTherapy value="Unk" <% If objRS("InfIVTherapy")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
					<%If objRS("Organ")="Lung&Heart" then%>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Implantable Defibrillator: </td>
							<td ><input type=radio name=txtImpDefibrillator value="Yes" <% If objRS("ImpDefibrillator")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtImpDefibrillator value="No" <% If objRS("ImpDefibrillator")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtImpDefibrillator value="Unk" <% If objRS("ImpDefibrillator")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
					<%End If%>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Other Risk Factors:</td>
							<td  ><textarea rows=3 cols=60 name=txtOtherFactors><%=objRS("OtherFactors")%></textarea></td>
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

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing


' *******************************************************************************************************
' * Step2: Display the Lab data of a selected Donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" Then%>
			<p>Not available for Donors</p>

		<%End If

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

