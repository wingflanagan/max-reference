<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white">
		<table border="0" cellpadding="0" cellspacing="0">
			<tr>
				<td valign="top" width="597">

					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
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

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qpagePatientInfo"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute
					%>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS("HospitalNum")%>  DOB: <%=objRS("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>

			<%


' *******************************************************************************************************
' * Step1: Display the list of all compatible Kidney donors
' *******************************************************************************************************
		If not objRS("PatientType")="Donor" Then
			If Request.Form("Action") = "FindKidneyDonors" Then
					Set objCmd1 = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = "ListMatchingKidneyDonors"
					objCmd1.CommandType = adCmdStoredProc

					objParm1.Name = "ID"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("ID")
					objCmd1.Parameters.Append objParm1

					Set objRS1 = objCmd1.Execute
					If objRS1.EOF Then%>
					<p>No compatible Kidney Donors were found.</p>
					<p>Verifiy that Recipient has BMI and ABO entered on the last referral date.</p>
				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td width="40%">Recipient Last Referral Date: <%=objRS1.Fields(1)%></font></td>
						<td width="10%">ABO:<font face="Arial Black"><%=objRS1.Fields(2)%></font></td>
						<td width="10%">BMI:<font face="Arial Black"><%=Round(objRS1.Fields(3),1)%></font></td>
						<td width="40%" align="center">HLA: <font face="Arial Black">A <%=objRS1.Fields(13)%>-<%=objRS1.Fields(14)%> B <%=objRS1.Fields(15)%>-<%=objRS1.Fields(16)%> DR <%=objRS1.Fields(17)%>-<%=objRS1.Fields(18)%></font></td>

					</tr>
					</table>
					<p><font face="Arial Black">List of all Potential Kidney Donors</font>
					<br>(*compatible Blood Type and BMI +/-35% )</p>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="23%" bgcolor="#dbdbdb" align="center">Potential  Donor  Name</td>
							<td width="14%" bgcolor="#dbdbdb" align="center">Last Referral Date</td>
							<td width="15%" bgcolor="#dbdbdb" align="center">Agree for</td>
							<td width="6%" bgcolor="#dbdbdb" align="center">ABO</td>
							<td width="6%" bgcolor="#dbdbdb" align="center">BMI</td>
							<td width="28%" bgcolor="#dbdbdb" align="center">HLA</td>
							<td width="8%"></td>
						</tr>

						<%Do While not objRS1.EOF%>
						<TR>
						<form action=donorRecipient.asp?ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay>
						<input type="hidden" name="Action" value="AddCompatibleKidneyDonor">
						<Input type="hidden" name="DonorID" value="<%=objRS1("DonorPatientID")%>">
							<td align="center" ><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=demog&page=vbs/patient/summary.asp&donor=Y&ID=<%=objRS1("DonorPatientID")%>&MRN=U<%=objRS1("HospitalNum")%>><%=objRS1("LastName")%>, <%=objRS1("FirstName")%></a></td>
							<td align="center" ><%=objRS1("ReferralDate")%>&nbsp;</td>
							<TD align="center" ><%=objRS1("DonorAgree")%>&nbsp;</TD>
							<TD align="center" ><%=objRS1("ABO")%>&nbsp;</TD>
							<TD align="center"><%=Round(objRS1("BMI"),1)%>&nbsp;</TD>
							<TD align="center" >A <%=objRS1("HLAA1")%>-<%=objRS1("HLAA2")%> B <%=objRS1("HLAB1")%>-<%=objRS1("HLAB2")%> DR <%=objRS1("HLADR1")%>-<%=objRS1("HLADR2")%>&nbsp;</TD>
							<td  align="center"><input type=submit name=btnSubmit value="Add">
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>

						</td></form>
						</TR>
							<%objRS1.MoveNext
						Loop%>

						</table>
					<%End If
					objRS1.Close
					Set objRS1 = Nothing
					Set objParm1 = Nothing
					Set objCmd1 = Nothing

			End If
' *******************************************************************************************************
' * Step2: Display the list of all compatible Liver donors
' *******************************************************************************************************

			If Request.Form("Action") = "FindLiverDonors" Then
					Set objCmd1 = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = "listMatchingLiverDonors"
					objCmd1.CommandType = adCmdStoredProc

					objParm1.Name = "ID"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("ID")
					objCmd1.Parameters.Append objParm1

					Set objRS1 = objCmd1.Execute
				If objRS1.EOF Then%>
					<p>No compatible Liver Donors were found.</p>
					<p>Verifiy that Recipient has BMI and ABO entered on the last referral date.</p>
				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td width="40%">Recipient Last Referral Date: <%=objRS1.Fields(1)%></font></td>
						<td width="10%">ABO:<font face="Arial Black"><%=objRS1.Fields(2)%></font></td>
						<td width="10%">BMI:<font face="Arial Black"><%=Round(objRS1.Fields(3),1)%></font></td>
						<td width="40%" align="center">HLA: <font face="Arial Black">A <%=objRS1.Fields(13)%>-<%=objRS1.Fields(14)%> B <%=objRS1.Fields(15)%>-<%=objRS1.Fields(16)%> DR <%=objRS1.Fields(17)%>-<%=objRS1.Fields(18)%></font></td>

					</tr>
					</table>
					<p><font face="Arial Black">List of all Potential Liver Donors</font>
					<br>(*compatible Blood Type and BMI +/-35% )</p>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="23%" bgcolor="#dbdbdb" align="center">Potential  Donor  Name</td>
							<td width="14%" bgcolor="#dbdbdb" align="center">Last Referral Date</td>
							<td width="15%" bgcolor="#dbdbdb" align="center">Agree for</td>
							<td width="6%" bgcolor="#dbdbdb" align="center">ABO</td>
							<td width="6%" bgcolor="#dbdbdb" align="center">BMI</td>
							<td width="28%" bgcolor="#dbdbdb" align="center">HLA</td>
							<td width="8%"></td>
						</tr>

						<%Do While not objRS1.EOF%>
						<TR>
						<form action=donorRecipient.asp?ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay>
						<input type="hidden" name="Action" value="AddCompatibleLiverDonor">
						<Input type="hidden" name="DonorID" value="<%=objRS1("DonorPatientID")%>">
							<td align="center" ><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=demog&page=vbs/patient/summary.asp&donor=Y&ID=<%=objRS1("DonorPatientID")%>&MRN=U<%=objRS1("HospitalNum")%>><%=objRS1("LastName")%>, <%=objRS1("FirstName")%></a></td>
							<td align="center" ><%=objRS1("ReferralDate")%>&nbsp;</td>
							<TD align="center" ><%=objRS1("DonorAgree")%>&nbsp;</TD>
							<TD align="center" ><%=objRS1("ABO")%>&nbsp;</TD>
							<TD align="center"><%=Round(objRS1("BMI"),1)%>&nbsp;</TD>
							<TD align="center" >A <%=objRS1("HLAA1")%>-<%=objRS1("HLAA2")%> B <%=objRS1("HLAB1")%>-<%=objRS1("HLAB2")%> DR <%=objRS1("HLADR1")%>-<%=objRS1("HLADR2")%>&nbsp;</TD>
							<td  align="center"><input type=submit name=btnSubmit value="Add">
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>


						</td></form>
						</TR>
							<%objRS1.MoveNext
						Loop%>

						</table>
					<%End If
					objRS1.Close
					Set objRS1 = Nothing
					Set objParm1 = Nothing
					Set objCmd1 = Nothing

			End If

' *******************************************************************************************************
' * Step3: Display the list of all compatible Kidney recipients
' *******************************************************************************************************

		ElseIf objRS("PatientType")="Donor" Then
			If Request.Form("Action") = "FindKidneyRecipients" Then
					Set objCmd1 = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = "listMatchingKidneyRecipients"
					objCmd1.CommandType = adCmdStoredProc

					objParm1.Name = "ID"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("ID")
					objCmd1.Parameters.Append objParm1

					Set objRS1 = objCmd1.Execute
				If objRS1.EOF Then%>
					<p>No compatible Kidney Recipients were found.</p>
					<p>Verifiy that Donor has BMI and ABO entered on the last referral date.</p>
				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td width="40%">Donor Last Referral Date: <%=objRS1.Fields(1)%></font></td>
						<td width="10%">ABO:<font face="Arial Black"><%=objRS1.Fields(2)%></font></td>
						<td width="10%">BMI:<font face="Arial Black"><%=Round(objRS1.Fields(3),1)%></font></td>
						<td width="40%" align="center">HLA: <font face="Arial Black">A <%=objRS1.Fields(12)%>-<%=objRS1.Fields(13)%> B <%=objRS1.Fields(14)%>-<%=objRS1.Fields(15)%> DR <%=objRS1.Fields(16)%>-<%=objRS1.Fields(17)%></font></td>

					</tr>
					</table>
					<p><font face="Arial Black">List of all Potential Kidney Recipients</font>
					<br>(*compatible Blood Type and BMI +/-35% )</p>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="23%" bgcolor="#dbdbdb" align="center">Potential  Recipient  Name</td>
							<td width="14%" bgcolor="#dbdbdb" align="center">Last Referral Date</td>
							<td width="15%" bgcolor="#dbdbdb" align="center">Organ</td>
							<td width="6%" bgcolor="#dbdbdb" align="center">ABO</td>
							<td width="6%" bgcolor="#dbdbdb" align="center">BMI</td>
							<td width="28%" bgcolor="#dbdbdb" align="center">HLA</td>
							<td width="8%"></td>
						</tr>

						<%Do While not objRS1.EOF%>
						<TR>
						<form action=donorRecipient.asp?ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay>
						<input type="hidden" name="Action" value="AddCompatibleKidneyRecipient">
						<Input type="hidden" name="RecipientID" value="<%=objRS1("PatientID")%>">
							<td align="center" ><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=demog&page=vbs/patient/summary.asp&donor=N&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%>><%=objRS1("LastName")%>, <%=objRS1("FirstName")%></a></td>
							<td align="center" ><%=objRS1("ReferralDate")%>&nbsp;</td>
							<TD align="center" ><%=objRS1("Organ")%>&nbsp;</TD>
							<TD align="center" ><%=objRS1("ABO")%>&nbsp;</TD>
							<TD align="center"><%=Round(objRS1("BMI"),1)%>&nbsp;</TD>
							<TD align="center" >A <%=objRS1("HLAA1")%>-<%=objRS1("HLAA2")%> B <%=objRS1("HLAB1")%>-<%=objRS1("HLAB2")%> DR <%=objRS1("HLADR1")%>-<%=objRS1("HLADR2")%>&nbsp;</TD>
							<td  align="center"><input type=submit name=btnSubmit value="Add">
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>

						</td></form>
						</TR>
							<%objRS1.MoveNext
						Loop%>

						</table>
					<%End If
					objRS1.Close
					Set objRS1 = Nothing
					Set objParm1 = Nothing
					Set objCmd1 = Nothing
			End If

' *******************************************************************************************************
' * Step4: Display the list of all compatible Liver recipients
' *******************************************************************************************************

			If Request.Form("Action") = "FindLiverRecipients" Then
					Set objCmd1 = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = "listMatchingLiverRecipients"
					objCmd1.CommandType = adCmdStoredProc

					objParm1.Name = "ID"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("ID")
					objCmd1.Parameters.Append objParm1

					Set objRS1 = objCmd1.Execute
				If objRS1.EOF Then%>
					<p>No compatible Liver Recipients were found.</p>
					<p>Verifiy that Donor has BMI and ABO entered on the last referral date.</p>
				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td width="40%">Donor Last Referral Date: <%=objRS1.Fields(1)%></font></td>
						<td width="10%">ABO:<font face="Arial Black"><%=objRS1.Fields(2)%></font></td>
						<td width="10%">BMI:<font face="Arial Black"><%=Round(objRS1.Fields(3),1)%></font></td>
						<td width="40%" align="center">HLA: <font face="Arial Black">A <%=objRS1.Fields(12)%>-<%=objRS1.Fields(13)%> B <%=objRS1.Fields(14)%>-<%=objRS1.Fields(15)%> DR <%=objRS1.Fields(16)%>-<%=objRS1.Fields(17)%></font></td>

					</tr>
					</table>
					<p><font face="Arial Black">List of all Potential Liver Recipients</font>
					<br>(*compatible Blood Type and BMI +/-35% )</p>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="23%" bgcolor="#dbdbdb" align="center">Potential  Recipient  Name</td>
							<td width="14%" bgcolor="#dbdbdb" align="center">Last Referral Date</td>
							<td width="15%" bgcolor="#dbdbdb" align="center">Organ</td>
							<td width="6%" bgcolor="#dbdbdb" align="center">ABO</td>
							<td width="6%" bgcolor="#dbdbdb" align="center">BMI</td>
							<td width="28%" bgcolor="#dbdbdb" align="center">HLA</td>
							<td width="8%"></td>
						</tr>

						<%Do While not objRS1.EOF%>
						<TR>
						<form action=donorRecipient.asp?ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay>
						<input type="hidden" name="Action" value="AddCompatibleLiverRecipient">
						<Input type="hidden" name="RecipientID" value="<%=objRS1("PatientID")%>">
							<td align="center" ><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=demog&page=vbs/patient/summary.asp&donor=N&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%>><%=objRS1("LastName")%>, <%=objRS1("FirstName")%></a></td>
							<td align="center" ><%=objRS1("ReferralDate")%>&nbsp;</td>
							<TD align="center" ><%=objRS1("Organ")%>&nbsp;</TD>
							<TD align="center" ><%=objRS1("ABO")%>&nbsp;</TD>
							<TD align="center"><%=Round(objRS1("BMI"),1)%>&nbsp;</TD>
							<TD align="center" >A <%=objRS1("HLAA1")%>-<%=objRS1("HLAA2")%> B <%=objRS1("HLAB1")%>-<%=objRS1("HLAB2")%> DR <%=objRS1("HLADR1")%>-<%=objRS1("HLADR2")%>&nbsp;</TD>
							<td  align="center"><input type=submit name=btnSubmit value="Add">
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>

						</td></form>
						</TR>
							<%objRS1.MoveNext
						Loop%>

						</table>
					<%End If
					objRS1.Close
					Set objRS1 = Nothing
					Set objParm1 = Nothing
					Set objCmd1 = Nothing
			End If

	End If
		'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
					oConn.Close
					Set oConn = Nothing
			%>
					</p>
				</td>
			</tr>
		</table>
	</body>
</html>