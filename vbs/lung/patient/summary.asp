<%Option Explicit%>
<html>
	<head>
		<title>MAX</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
		<%
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRSTx
					Dim objRSDate
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objRS6
					Dim objCmd
					Dim objParm
					Dim objConn
					Dim strValues
					Dim strSQL
					Dim strSQLtx
					Dim strSQL1
					Dim strSQL2
					Dim strSQL3
					Dim strSQL4
					Dim adCmdText
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim RecordPatientID
					Dim PatientIDFromVessel


					'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")


					RecordPatientID=Request.QueryString ("ID")

			'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = objConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("LungFullAccess")
					UserRS.Close
					Set UserRS=Nothing

					Dim UserSSN
					Dim ViewSSN
					Set UserSSN=Server.CreateObject("ADODB.recordset")
					Set UserSSN = objConn.Execute("SELECT SSNAccess FROM LungEmployees WHERE EmployeeLogin = '" &Session("user_id")& "'")
					If UserSSN.EOF then
					ViewSSN=FALSE
					Else
						If UserSSN("SSNAccess")=TRUE then
						ViewSSN=TRUE
							Else
						ViewSSN=FALSE
						End If
					End IF
					UserSSN.Close
					Set UserSSN=Nothing


' *******************************************************************************************************
' * Step2: Display the summary of a selected patient from findPatientResponse.asp
' *******************************************************************************************************


					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL = "Select * from qLungSummary Where PatientID =" & RecordPatientID &" ORDER BY ReferralDate DESC "
					'Open the recordset getting the patient details
					objRS.Open strSQL, objConn,1 , 3%>
				<tr>

				<td valign="top" width="800">

					<p>



					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
							<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")&" "&Left(objRS("MiddleName"),1)%></b></Font></td>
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



					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRSDate = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = objConn
					objCmd.CommandText = "qLastContactDate"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = RecordPatientID
					objCmd.Parameters.Append objParm

					Set objRSDate = objCmd.Execute


					Set objRSTx = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQLtx = "Select TxDate, PatientID from dbo.LungTransplants Where PatientID =" & RecordPatientID &" ORDER BY TxDate DESC "
					'Open the recordset getting the patient details
					objRSTx.Open strSQLtx, objConn,1 , 3%>

					<%

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL1 = "Select * from EmergencyContacts Where PatientID =" & RecordPatientID &" and Relationship<>'Guarantor' order by PriorityNumber,LastName,FirstName,MiddleName"
					'Open the recordset getting the patient details
					objRS1.Open strSQL1, objConn,1 , 3

					Set objRS2 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select b.LName,b.FName,b.Phone,b.Fax from Providers a,Physicians b Where a.PatientID =" & RecordPatientID &" AND a.PhysicianID = b.PhysicianID AND a.PCP = 1 AND a.Inactive = 0 ORDER BY b.LName,b.FName"
					'Open the recordset getting the patient details
					objRS2.Open strSQL2, objConn,1 , 3

					Set objRS6 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select b.LName,b.FName,b.Phone,b.Fax from Providers a,Physicians b Where a.PatientID =" & RecordPatientID &" AND a.PhysicianID = b.PhysicianID AND a.PCP = 0 AND a.Inactive = 0 AND Specialty = 'Pulmonologist' ORDER BY b.LName,b.FName"
					'Open the recordset getting the patient details
					objRS6.Open strSQL2, objConn,1 , 3

					Set objRS3 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL3 = "Select * from Insurance Where PatientID =" & RecordPatientID &" and Inactive=0 Order by OrderNum "
					'Open the recordset getting the patient details
					objRS3.Open strSQL3, objConn,1 , 3

					Set objRS4 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL4 = "Select * from OtherContacts Where PatientID =" & RecordPatientID &" order by LastName,FirstName,MiddleName"
					'Open the recordset getting the patient details
					objRS4.Open strSQL4, objConn,1 , 3

					Dim HRisk
				    HRisk = ""
				     Set objRS5 =  Server.CreateObject("ADODB.Recordset")
					 objRS5.Open "Select* from IDReviewHighRiskDonors where PatientID = " & RecordPatientID&" and Removed ='0' ", objConn, 1, 3
					If not objRS5.EOF then
					HRisk = "Recipient of organ from CDC high risk donor"
					End If
					objRS5.Close
					Set objRS5 = Nothing
					%>
			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right" valign=top>
							<td align="left" >
							<Font color="#191995"  size=2>

								</Font></td>
							<td align="left">
							<%If objRS("FlagStartDate")<=Now() and objRS("FlagEndDate")>=Now() then%>

							<Font color="red"  size=3><b><%=objRS("Flag")%></b></Font>

							<%End IF%>
							<%if len(HRisk)>0 then%>

							<Font color="red"  size=3><b><%=HRisk%></b></Font>
							<%end if %>
							</td>
							<td align="left" ><Font color="#191995"  size=3><b><%if not objRSTx.EOF then response.write objRSTx("TxDate")%></b></Font></td>

							<td align="right"><Font color="#191995"  size=3><b><%=objRS("LungPatientStatus")%></b></Font></td>
							<td><input type=button value="Patient Form" onclick="window.open('demoForm.asp?ID=<%=RecordPatientID%>')">&nbsp<input onclick = "window.print();" value="Print" type="button"/></td>
							</tr>
			</table>
			<hr>
				<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="8%" bgcolor="#dbdbdb">SSN#:</td>
							<td width="14%" ><%If ViewSSN then response.Write objRS("SSN") else response.Write "###-##-"&Right(objRS("SSN"),4)%>
							                 <br /> <%If ViewSSN then response.Write objRS("AltSSN") else response.Write "###-##-"&Right(objRS("AltSSN"),4)%></td>
							<td width="10%" bgcolor="#dbdbdb">Gender:</td>
							<td width="14%"><% If objRS("Gender")="F" Then Response.Write "Female" else if objRS("Gender")="M" then Response.Write "Male"%></td>
							<td width="6%" bgcolor="#dbdbdb">Age:</td>
							<td width="14%"><%=Int((Date()-objRS("DOB"))/365.25)%></td>
							<td width="14%" bgcolor="#dbdbdb">Organ type:</td>
							<td width="20%"><%=objRS("Organ")%></td>
						</tr>
				</table>

					<hr color="#191995">
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Address</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Home Phone</td>
							<td width="2%"></td>
							<td></td>
						</tr>
						<tr>
							<td  colspan="2" rowspan="2"><%=objRS("Address")%></td>
							<td width="2%"></td>
							<td><%=objRS("HomePhone")%></td>
							<td width="2%"></td>
							<td rowspan="4"></td>
						</tr>
						<tr>
							<td></td>
							<td></td>
							<td></td>
							<td></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">City</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Work Phone</td>
							<td width="2%"></td>
						</tr>
						<tr>
							<td colspan="2"><%=objRS("City")%></td>
							<td width="2%"></td>
							<td ><%=objRS("WorkPhone")%></td>
							<td width="2%"></td>
						</tr>
						<tr>
							<td width="14%" bgcolor="#dbdbdb">State</td>
							<td width="17%" bgcolor="#dbdbdb">Zip/Postal Code</td>
							<td width="2%"></td>
							<td width="17%" bgcolor="#dbdbdb">Cell Phone</td>
							<td width="2%"></td>
							<td></td>
						</tr>
						<tr>
							<td><%=objRS("State")%></td>
							<td><%=objRS("Zip")%>- <%=objRS("Zipext")%></td>
							<td width="2%"></td>
							<td><%=objRS("CellPhone")%></td>
							<td></td>
							<td rowspan="4"></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Country</td>
							<td width="2%"></td>
							<td></td>
							<td width="2%"></td>
						</tr>
						<tr>
							<td colspan="2"><%=objRS("Country")%></td>
							<td width="2%"></td>
							<td></td>
							<td width="2%"></td>
						</tr>
						<%If Len(objRS("TMP_ADDR_LINE_1")) > 0 And objRS("TMP_ADDR_START_DT") <= Date And objRS("TMP_ADDR_END_DT") >= Date Then
							Response.Write "<tr><td colspan=4 nowrap><hr><b><font color=red>Temporary Address from "&objRS("TMP_ADDR_START_DT")&" to "&objRS("TMP_ADDR_END_DT")&"</font><br>"&objRS("TMP_ADDR_LINE_1")
							If Len(objRS("TMP_ADDR_LINE_2")) > 0 Then Response.Write "<br>"&objRS("TMP_ADDR_LINE_2")
							If Len(objRS("TMP_ADDR_LINE_3")) > 0 Then Response.Write "<br>"&objRS("TMP_ADDR_LINE_3")
							Response.Write "<br>"&objRS("TMP_CITY")&", "&objRS("TMP_STATE")&" "&objRS("TMP_ZIP")&"<hr></td></tr>"
						End If%>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Language</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" colspan="2">Guardian Salutation</td>
							<td width="2%"></td>
						</tr>
						<tr>
							<td colspan="2"><%=objRS("PrimLanguage")%> Interpreter needed?<% If objRS("Interpreter")=True Then Response.Write  " Yes" Else Response.Write " No"%>
								</td>

							<td width="2%"></td>
							<td nowrap><%=objRS("GuarSal")%></td>
							<td width="2%"></td>
						</tr>
					</table>
					<hr color="#191995">
					<table border="0" cellpadding="1" cellspacing="0" width="100%">
					<%If objRS1.EOF Then%>
					  <tr bgcolor="#dbdbdb"><td width=100%><a target=_blank href=<%=Session("max2Url")%>lung/default.aspx?tab=demog&MRN=U<%=Replace(objRS("HospitalNum"),"-","")%>&page=vbs/lung/patient/emergency.asp&ID=<%=RecordPatientID%>><font color=purple>Emergency Contacts</a></td></tr>
					<%Else%>
					  <tr bgcolor="#dbdbdb"><td width=40%>Emergency Contacts</td><td width=20%>Home</td><td width=20%>Work</td><td width=20%>Cell</td></tr>
					  <%Do Until objRS1.EOF
						Response.Write "<tr><td>"&objRS1("LastName")&", "&objRS1("FirstName")&" ("&objRS1("Relationship")&")</td><td>"&objRS1("HomePhone")&"</td><td>"&objRS1("WorkPhone")&"</td><td>"&objRS1("OtherPhone")&"</td></tr>"
						If Len(objRS1("Comments")) > 0 Then Response.Write "<tr><td></td><td colspan=3>"&objRS1("Comments")&"</td></tr>"
					    objRS1.MoveNext
					  Loop%>
					<%End If%>
					</table>
					<hr color="#191995">
					<table border="0" cellpadding="1" cellspacing="0" width="100%">
					<%If objRS4.EOF Then%>
					  <tr bgcolor="#dbdbdb"><td width=100%><a target=_blank href=<%=Session("max2Url")%>lung/default.aspx?tab=demog&MRN=U<%=Replace(objRS("HospitalNum"),"-","")%>&page=vbs/lung/patient/otherContacts.asp&ID=<%=RecordPatientID%>><font color=purple>Other Contacts</a></td></tr>
					<%Else%>
					  <tr bgcolor="#dbdbdb"><td width=40%>Other Contacts</td><td width=20%>Home</td><td width=20%>Work</td><td width=20%>Cell</td></tr>
					  <%Do Until objRS4.EOF
						Response.Write "<tr><td>"&objRS4("LastName")&", "&objRS4("FirstName")&" ("&objRS4("Relationship")&")</td><td>"&objRS4("HomePhone")&"</td><td>"&objRS4("WorkPhone")&"</td><td>"&objRS4("OtherPhone")&"</td></tr>"
						If Len(objRS4("Comments")) > 0 Then Response.Write "<tr><td></td><td colspan=3>"&objRS4("Comments")&"</td></tr>"
					    objRS4.MoveNext
					  Loop%>
					<%End If%>
					</table>
					<%If Not objRS2.EOF Then%>
					  <hr color="#191995">
					  <table border="0" cellpadding="1" cellspacing="0" width="100%">
					  <tr bgcolor="#dbdbdb"><td width=40%>PCP</td><td width=20%>Phone</td><td width=20%>Fax</td><td width=20%></td></tr>
					  <%Response.Write "<tr><td>"&objRS2("LName")&", "&objRS2("FName")&"</td><td>"&objRS2("Phone")&"</td><td>"&objRS2("Fax")&"</td></tr>"%>
					  </table>
					<%End If%>
					<%If Not objRS6.EOF Then%>
					  <hr color="#191995">
					  <table border="0" cellpadding="1" cellspacing="0" width="100%">
					  <tr bgcolor="#dbdbdb"><td width=40%>Pulmonologist</td><td width=20%>Phone</td><td width=20%>Fax</td><td width=20%></td></tr>
					  <%Do Until objRS6.EOF
						Response.Write "<tr><td>"&objRS6("LName")&", "&objRS6("FName")&"</td><td>"&objRS6("Phone")&"</td><td>"&objRS6("Fax")&"</td></tr>"
					    objRS6.MoveNext
					  Loop%>
					  </table>
					<%End If%>
					<hr color="#191995">
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" >Insurance Primary</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Insurance Secondary</td>
						</tr>
						<tr>
							<td  ><%if not objRS3.EOF then Response.Write objRS3("GroupName") %></td>
							<td width="2%"></td>
							<%if not objRS3.EOF then objRS3.MoveNext%>
							<td  ><%if not objRS3.EOF then Response.Write objRS3("GroupName") %></td>

						</tr>
						<tr>
							<td colspan="3" bgcolor="#dbdbdb" >Diagnosis</td>
						</tr>
						<tr>
							<td colspan="3"><%if Len(objRS("PrimDx"))>0 then Response.Write objRS("PrimDx")&","%>
											<%if Len(objRS("PrimDxSpecify"))>0 then Response.Write objRS("PrimDxSpecify")&","%>
								</td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >1. Lab</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">1. Pharmacy</td>
						</tr>
						<tr>
								<td  ><%=objRS("Laboratory")%></td>
								<td width="2%"></td>
								<td  ><%=objRS("Pharmacy")%></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >2. Lab</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">2. Pharmacy</td>
						</tr>
						<tr>
								<td  ><%=objRS("Laboratory2")%></td>
								<td width="2%"></td>
								<td  ><%=objRS("Pharmacy2")%></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >1. Other Medical Facility</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Home Infusion/VNS/O2 Co.</td>
						</tr>
						<tr>
								<td  ><%=objRS("MedFacility")%></td>
								<td width="2%"></td>
								<td  ><%=objRS("HomeInfusion")%></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >2. Other Medical Facility</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb"></td>
						</tr>
						<tr>
								<td  ><%=objRS("MedFacility2")%></td>
								<td width="2%"></td>
								<td  ></td>
						</tr>
					</table>
					<%
					objRS.Close
					Set objRS = Nothing
					objRS1.Close
					Set objRS1 = Nothing
					objRS2.Close
					Set objRS2 = Nothing
					objRS3.Close
					Set objRS3 = Nothing
					objRS4.Close
					Set objRS4 = Nothing
					objRS6.Close
					Set objRS6 = Nothing
					objRSTx.Close
					Set objRSTx = Nothing
					objRSDate.Close
					Set objRSdate = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
					objConn.Close
					Set objConn = Nothing
			%>
			<form action="updateDemo.asp" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					<input type="hidden" name="ID" value='<%=RecordPatientID%>'>
					<%If FullAccess then%>
						<input type=submit name=btnSubmit value="Edit">&nbsp;&nbsp;
					<%End If%>
			</form>
			</p>
			</td>
			</tr>
		</table>
	</body>
</html>