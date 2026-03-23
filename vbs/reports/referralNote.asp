<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="75" bottommargin="150" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objParm2
					Dim objCmd3
					Dim objCmd1
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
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



' *******************************************************************************************************
' * Step1: Display the referral report for recipient
' *******************************************************************************************************

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "reportReferral"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "RefID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.form("txtRefID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>


						<p><font face="Arial Black" color="#191995" >Transplant Referral Report</font></font>
						</p>
						<p><hr color="#191995"></p>
						<p><font face="Arial Black">Patient Information</font>
							<br><%=objRS("FirstName")&" "& objRS("LastName")%>,
											U#: <%=objRS("HospitalNum")%>,
											DOB: <%=objRS("DOB")%>,
											Age: <%=objRS("RecipientAge")%> years,
											SSN#: <%=objRS("SSN")%>,
											Race: <%=objRS("Race")%>,
											Sex: <%=objRS("Gender")%>
							<br>Blood type: <%=objRS("ABO")&" rhesus "&objRS("Rh")%>, Height: <%=objRS("ftHeight")&"ft. "&objRS("inHeight")&"in."%> Weight: <%=objRS("lbsWeight")%>lbs.
							<br>Address: <%=objRS("Address")&" "& objRS("Address2")&" "& objRS("City")&", "& objRS("State")&" "& objRS("Zip")&" "& objRS("Zipext")%>
							<br>Phones:
							<% if Len(objRS("HomePhone"))>0 then response.write"home "& objRS("HomePhone")%>
							<% if Len(objRS("CellPhone"))>0 then response.write" cell "& objRS("CellPhone")%>
							<% if Len(objRS("WorkPhone"))>0 then response.write" work "& objRS("WorkPhone")%>
							<% if Len(objRS("AltPhone"))>0 then response.write" alternative "& objRS("AltPhone")%>
							<br>Fax: <%=objRS("Fax")%>
							<br>Pager: <%=objRS("Pager")%>
							<br>Email: <%=objRS("email")%>
							<br>Employment status: <%=objRS("EmploymentStatus")%>
							<br>Emergency contact:
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From EmergencyContacts Where PatientID="&Request.QueryString("ID")&"" , oConn, 1, 3%>
							<%If objRS1.EOF then response.write"<br>None"%>
							<%Do While Not objRS1.EOF%>
							<br><%=objRS1("Relationship")&": "&objRS1("FirstName")&" "&objRS1("LastName")&", address: "&objRS("Address")&" "& objRS("City")&", "& objRS("State")&" "& objRS("Zip")%>
							<br>Phones:
							<% if Len(objRS1("HomePhone"))>0 then response.write"home "& objRS1("HomePhone")%>
							<% if Len(objRS1("WorkPhone"))>0 then response.write" work "& objRS1("WorkPhone")%>
							<% if Len(objRS1("OtherPhone"))>0 then response.write" other "& objRS1("OtherPhone")%>
							<br>Comments: <%=objRS1("Comments")%><br>
							<%objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
						</p>
						<p><font face="Arial Black">Referral Reason</font>
						<br>Referral date: <%=objRS("ReferralDate")%>
						<% if objRS("DirectRef")="Yes" then response.write" directed to Dr."& objRS("Name")%>
						<br>Nurse coordinator: <%=objRS("EmployFName")&" "&objRS("EmployLName")%>
						<br>Reason: <%=objRS("Organ")&" "&objRS("PatientType")%>
						<%If objRS("Organ")="Liver" then%>
						<table>
							<tr><td><p>Diagnosis:</p></td>
								<td><%=objRS("PrimDx")&" "& objRS("PrimDxSpecify")%></td>
							</tr>
							<tr><td></td>
								<td><%=objRS("SecDx")&" "& objRS("SecDxSpecify")%></td>
							</tr>
							<tr><td></td>
								<td><%If Len(objRS("OtherDx"))>0  Then%>
										<br> <%=objRS("OtherDx")%>
										<%End If%></td>
							</tr>
							</table>
						<%Else%>
						<table>
							<tr><td><p>Diagnosis:</p></td>
								<td><%=objRS("KPrimDx")&" "& objRS("KPrimDxSpecify")%></td>
							</tr>
							<tr><td></td>
								<td><%If Len(objRS("OtherDx"))>0  Then%>
										<%=objRS("OtherDx")%>
										<%End If%></td>
							</tr>
							<tr><td></td>
								<td><%=objRS("PPrimDx")&" "& objRS("PPrimDxSpecify")%></td>
							</tr>
							</table>
						<%End If%>
						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qCandidatesLvgDonor"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute%>
							<table>
							<%Do While Not objRS1.EOF%>
							<%If objRS1("Eligible")="No" Then%>
							<%Else%>

							<tr>
							<td><p>Potential <%=objRS1("Organ")%> donor: </p></td>
							<td><p><%=objRS1("ReUnrelated")&", "&objRS1("Specify")&", Name: "&objRS1("FirstName")&" "&objRS1("LastName")%></p></td>
							</tr>
							<%End If%>

							<%objRS1.MoveNext
							Loop%>
							</table>

							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>
						</p>
						<p><font face="Arial Black">Physicians Information</font>

						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute
							If objRS1.EOF then response.write"<br>None"%>
							<table>
							<%Do While Not objRS1.EOF%>

							<%if objRS1("Referring")="True" and objRS1("Inactive")="False" then%>
							<tr>
							<td>Referring physician: </td>
							<td><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%></td>
							</tr>
							<tr><td></td>
							<td>Address: <%=objRS1("Address1")&" "& objRS1("Address2")&" "& objRS1("City")&", "& objRS1("State")&" "& objRS1("Zip")%> </td>
							</tr>
							<tr><td></td>
							<td>Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%> Email: <%=objRS1("Email")%></td>
							</tr>
								<%if Len(objRS1("RecordsReq"))>0 then%>
									<tr><td></td>
									<td>Records requested on: <%=objRS1("RecordsReq")%>, received on: <%=objRS1("RecordsRec")%></td>
									</tr>
								<%End If%>
							<%End If%>
							<%if objRS1("PCP")="True" and objRS1("Inactive")="False" then%>
							<tr>
							<td>Primary care physician: </td>
							<td><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%></td>
							</tr>
							<tr><td></td>
							<td>Address: <%=objRS1("Address1")&" "& objRS1("Address2")&" "& objRS1("City")&", "& objRS1("State")&" "& objRS1("Zip")%> </td>
							</tr>
							<tr><td></td>
							<td>Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%> Email: <%=objRS1("Email")%></td>
							</tr>
								<%if Len(objRS1("RecordsReq"))>0 then%>
									<tr><td></td>
									<td>Records requested on: <%=objRS1("RecordsReq")%>, received on: <%=objRS1("RecordsRec")%></td>
									</tr>
								<%End If%>
							<%End If%>
							<%if objRS1("Referring")="False" and objRS1("PCP")="False" and objRS1("Inactive")="False" then%>
							<tr>
							<td>Other physician: </td>
							<td><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%></td>
							</tr>
							<tr><td></td>
							<td>Address: <%=objRS1("Address1")&" "& objRS1("Address2")&" "& objRS1("City")&", "& objRS1("State")&" "& objRS1("Zip")%> </td>
							</tr>
							<tr><td></td>
							<td>Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%> Email: <%=objRS1("Email")%></td>
							</tr>
								<%if Len(objRS1("RecordsReq"))>0 then%>
									<tr><td></td>
									<td>Records requested on: <%=objRS1("RecordsReq")%>, received on: <%=objRS1("RecordsRec")%></td>
									</tr>
								<%End If%>
							<%End If%>
							<%objRS1.MoveNext


							Loop%>
							</table>

							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>
						<%If Len(objRS("DialysisCenter"))>0  then%>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From DialysisCenters Where ShortName='"&objRS("DialysisCenter")&"' " , oConn, 1, 3%>

						<table>
						<tr >
							<td>Dialysis Center: </td>
							<td><%=objRS1("Center")%></td>
						</tr>
						<tr><td></td>
							<td>Address: <%=objRS1("Address")&" "& objRS1("City")&", "& objRS1("State")&" "& objRS1("Zip")%> </td>
						</tr>
						<tr><td></td>
							<td>Phone: <%=objRS1("Phone")%> </td>
						</tr>
						</table>
						<%
						'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
						End If	%>
						</p>
						<p><font face="Arial Black">Insurance Information</font>
						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objParm2 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qInsurance"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")
							objCmd1.Parameters.Append objParm1

							objParm2.Name = "Order"
							objParm2.Type = adInteger
							objParm2.Direction = adParamInput
							objParm2.Value = 1
							objCmd1.Parameters.Append objParm2

							Set objRS1 = objCmd1.Execute%>

							<%If Not objRS1.EOF Then%>
							<br>First Insurance: <%=objRS1("Type")%>

							<%If objRS1("Type")="Medicare" Then%>
							<br>Medicare#: <%=objRS1("MedicareNum")%>
							<br>PartA Effective Date: <%=objRS1("PartA")%>
							<br>PartB Effective Date: <%=objRS1("PartB")%>
							<br>Effective Date: <%=objRS1("EffectDate")%>
							<br>Covers Living Related Donor: W/U <%=objRS1("LRDwu")%>, Tx <%=objRS1("LRDproc")%>
							<br>Covers Living Unrelated Donor: W/U <%=objRS1("LURDwu")%>, Tx <%=objRS1("LURDproc")%>
							<br>Is Referral Auth. Needed? <%=objRS1("ReferralNeeded")%>
							<%If objRS1("ReferralNeeded")="Yes" then%>
							<br>Referral Auth.#: <%=objRS1("AuthNum")%>
							<br>Authorization Information: <%=objRS1("AuthInfo")%>
								<%End If%>
							<br>Phones: benefits <%=objRS1("BenPhone")%>, pre-auth. <%=objRS1("AuthPhone")%>
							<br>Notes: <%=objRS1("Notes")%>

							<%ElseIf objRS1("Type")="Medicaid" Then%>
							<br>Medicaid PIC#: <%=objRS1("MedicaidNum")%>
							<br>Case#: <%=objRS1("CaseNum")%>
							<br>Eligibility Date: <%=objRS1("EligibleDate")%>
							<br>Outside State Medicaid Address: <%=objRS1("Address")%> <%=objRS1("OutStatePhone")%>
							<br>Effective Date: <%=objRS1("EffectDate")%>
							<br>Covers Living Related Donor: W/U <%=objRS1("LRDwu")%>, Tx <%=objRS1("LRDproc")%>
							<br>Covers Living Unrelated Donor: W/U <%=objRS1("LURDwu")%>, Tx <%=objRS1("LURDproc")%>
							<br>Is Referral Auth. Needed? <%=objRS1("ReferralNeeded")%>
							<%If objRS1("ReferralNeeded")="Yes" then%>
							<br>Referral Auth.#: <%=objRS1("AuthNum")%>
							<br>Authorization Information: <%=objRS1("AuthInfo")%>
								<%End If%>
							<br>Phones: benefits <%=objRS1("BenPhone")%>, pre-auth. <%=objRS1("AuthPhone")%>
							<br>Notes: <%=objRS1("Notes")%>

							<%ElseIf objRS1("Type")="Self" or objRS1("Type")="Donation" or objRS1("Type")="Free Care" Then%>
							<br>Notes: <%=objRS1("Notes")%>

							<%ElseIf objRS1("Type")="Pending" Then%>
							<br>Applied For: <%=objRS1("AppliedFor")%> on <%=objRS1("AppliedDate")%>
							<br>Caseworker Name: <%=objRS1("CaseWorker")%>
							<br>Notes: <%=objRS1("Notes")%>

							<%Else%>
							<br>Insurance Co. Name: <%=objRS1("GroupName")%>
							<br>Group ID#: <%=objRS1("GroupID")%>
							<br>Eligibility Date: <%=objRS1("EligibleDate")%>
							<br>Has Coverage for OP? <%=objRS1("OPCov")%>, for IP? <%=objRS1("IPCov")%>
							<br>Covers Living Related Donor: W/U <%=objRS1("LRDwu")%>, Tx <%=objRS1("LRDproc")%>
							<br>Covers Living Unrelated Donor: W/U <%=objRS1("LURDwu")%>, Tx <%=objRS1("LURDproc")%>
							<br>Is Referral Auth. Needed? <%=objRS1("ReferralNeeded")%>
							<%If objRS1("ReferralNeeded")="Yes" then%>
									<br>Referral Auth.#: <%=objRS1("AuthNum")%> starts on <%=objRS1("AuthStartDate")%>, ends on <%=objRS1("AuthEndDate")%>
									<br>Authorization Information: <%=objRS1("AuthInfo")%>
									<%End If%>
							<br>Phones: benefits <%=objRS1("BenPhone")%>, pre-auth. <%=objRS1("AuthPhone")%>
							<br>Notes: <%=objRS1("Notes")%>

							<%End If%>

							<%End If%>
							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objParm2 = Nothing
							Set objCmd1 = Nothing	%>

						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objParm2 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qInsurance"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")
							objCmd1.Parameters.Append objParm1

							objParm2.Name = "Order"
							objParm2.Type = adInteger
							objParm2.Direction = adParamInput
							objParm2.Value = 2
							objCmd1.Parameters.Append objParm2

							Set objRS1 = objCmd1.Execute%>

							<%If Not objRS1.EOF Then%>
							<br><br>Second Insurance: <%=objRS1("Type")%>

							<%If objRS1("Type")="Medicare" Then%>
							<br>Medicare#: <%=objRS1("MedicareNum")%>
							<br>PartA Effective Date: <%=objRS1("PartA")%>
							<br>PartB Effective Date: <%=objRS1("PartB")%>
							<br>Effective Date: <%=objRS1("EffectDate")%>
							<br>Covers Living Related Donor: W/U <%=objRS1("LRDwu")%>, Tx <%=objRS1("LRDproc")%>
							<br>Covers Living Unrelated Donor: W/U <%=objRS1("LURDwu")%>, Tx <%=objRS1("LURDproc")%>
							<br>Is Referral Auth. Needed? <%=objRS1("ReferralNeeded")%>
							<%If objRS1("ReferralNeeded")="Yes" then%>
							<br>Referral Auth.#: <%=objRS1("AuthNum")%>
							<br>Authorization Information: <%=objRS1("AuthInfo")%>
								<%End If%>
							<br>Phones: benefits <%=objRS1("BenPhone")%>, pre-auth. <%=objRS1("AuthPhone")%>
							<br>Notes: <%=objRS1("Notes")%>

							<%ElseIf objRS1("Type")="Medicaid" Then%>
							<br>Medicaid PIC#: <%=objRS1("MedicaidNum")%>
							<br>Case#: <%=objRS1("CaseNum")%>
							<br>Eligibility Date: <%=objRS1("EligibleDate")%>
							<br>Outside State Medicaid Address: <%=objRS1("Address")%> <%=objRS1("OutStatePhone")%>
							<br>Effective Date: <%=objRS1("EffectDate")%>
							<br>Covers Living Related Donor: W/U <%=objRS1("LRDwu")%>, Tx <%=objRS1("LRDproc")%>
							<br>Covers Living Unrelated Donor: W/U <%=objRS1("LURDwu")%>, Tx <%=objRS1("LURDproc")%>
							<br>Is Referral Auth. Needed? <%=objRS1("ReferralNeeded")%>
							<%If objRS1("ReferralNeeded")="Yes" then%>
							<br>Referral Auth.#: <%=objRS1("AuthNum")%>
							<br>Authorization Information: <%=objRS1("AuthInfo")%>
								<%End If%>
							<br>Phones: benefits <%=objRS1("BenPhone")%>, pre-auth. <%=objRS1("AuthPhone")%>
							<br>Notes: <%=objRS1("Notes")%>

							<%ElseIf objRS1("Type")="Self" or objRS1("Type")="Donation" or objRS1("Type")="Free Care" Then%>
							<br>Notes: <%=objRS1("Notes")%>

							<%ElseIf objRS1("Type")="Pending" Then%>
							<br>Applied For: <%=objRS1("AppliedFor")%> on <%=objRS1("AppliedDate")%>
							<br>Caseworker Name: <%=objRS1("CaseWorker")%>
							<br>Notes: <%=objRS1("Notes")%>

							<%Else%>
							<br>Insurance Co. Name: <%=objRS1("GroupName")%>
							<br>Group ID#: <%=objRS1("GroupID")%>
							<br>Eligibility Date: <%=objRS1("EligibleDate")%>
							<br>Has Coverage for OP? <%=objRS1("OPCov")%>, for IP? <%=objRS1("IPCov")%>
							<br>Covers Living Related Donor: W/U <%=objRS1("LRDwu")%>, Tx <%=objRS1("LRDproc")%>
							<br>Covers Living Unrelated Donor: W/U <%=objRS1("LURDwu")%>, Tx <%=objRS1("LURDproc")%>
							<br>Is Referral Auth. Needed? <%=objRS1("ReferralNeeded")%>
							<%If objRS1("ReferralNeeded")="Yes" then%>
									<br>Referral Auth.#: <%=objRS1("AuthNum")%> starts on <%=objRS1("AuthStartDate")%>, ends on <%=objRS1("AuthEndDate")%>
									<br>Authorization Information: <%=objRS1("AuthInfo")%>
									<%End If%>
							<br>Phones: benefits <%=objRS1("BenPhone")%>, pre-auth. <%=objRS1("AuthPhone")%>
							<br>Notes: <%=objRS1("Notes")%>

							<%End If%>

							<%End If%>
							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objParm2 = Nothing
							Set objCmd1 = Nothing	%>
						</p>
				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
