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
			

		<% 'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRSTx
					Dim objRSDate
					Dim objRS2
					Dim objRS3
					Dim objCmd
					Dim objParm
					Dim objConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim strSQL2
					Dim strSQL3
					Dim adCmdText
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim blnCriticalError
					Dim blnFirstParameter

			If Request.Form("Action") = "Update" Then
' *******************************************************************************************************
' * Step1: Display the summary of a selected patient from summary.asp
' *******************************************************************************************************
					%>
				<tr>
				
				<td valign="top" width="597">

					<p>

					<%
					'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")


					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL = "Select * from qSummary Where PatientID =" & Request.QueryString ("ID") &" "
					'Open the recordset getting the patient details
					objRS.Open strSQL, objConn,1 , 3

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL1 = "Select * from EmergencyContacts Where PatientID =" & Request.QueryString ("ID") &" and Relationship<>'Guarantor' "
					'Open the recordset getting the patient details
					objRS1.Open strSQL1, objConn,1 , 3

					Set objRS2 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select * from qPhysicians Where PatientID =" & Request.QueryString ("ID") &" "
					'Open the recordset getting the patient details
					objRS2.Open strSQL2, objConn,1 , 3

					Set objRS3 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL3 = "Select * from Insurance Where PatientID =" & Request.QueryString ("ID") &" and Inactive=0 Order by OrderNum "
					'Open the recordset getting the patient details
					objRS3.Open strSQL3, objConn,1 , 3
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
		<%	Set objRSTx = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL = "Select TxDate from Transplants Where PatientID =" & Request.QueryString ("ID") &" order by TxDate desc "
					'Open the recordset getting the patient details
					objRSTx.Open strSQL, objConn,1 , 3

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
					objParm.Value = Request.QueryString("ID")
					objCmd.Parameters.Append objParm

					Set objRSDate = objCmd.Execute		%>
			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
							<td align="left" width="45%">
							<Font color="#191995"  size=2>
								<%If not objRSDate.EOF then
								Response.Write("Last contact: ")
									If ISNull(objRSDate("ComDate")) and ISNull(objRSDate("LabDate")) and ISNull(objRSDate("EventDate")) then
										Response.Write objRSDate("EventDate")
									ElseIf ISNull(objRSDate("ComDate")) and Len(objRSDate("LabDate"))>0 and ISNull(objRSDate("EventDate")) then
										Response.Write objRSDate("LabDate")
									ElseIf Len(objRSDate("ComDate"))>0 and ISNull(objRSDate("LabDate")) and ISNull(objRSDate("EventDate")) then
										Response.Write objRSDate("ComDate")
									ElseIf Len(objRSDate("ComDate"))>0 and Len(objRSDate("LabDate"))>0 and ISNull(objRSDate("EventDate")) then
										If objRSDate("ComDate")>=objRSDate("LabDate") then
										Response.Write objRSDate("ComDate")
										Else
										Response.Write objRSDate("LabDate")
										End If
									ElseIf ISNull(objRSDate("ComDate")) and Len(objRSDate("LabDate"))>0 and Len(objRSDate("EventDate"))>0 then
										If objRSDate("EventDate")>=objRSDate("LabDate") then
										Response.Write objRSDate("EventDate")
										Else
										Response.Write objRSDate("LabDate")
										End If
									ElseIf Len(objRSDate("ComDate"))>0 and ISNull(objRSDate("LabDate")) and Len(objRSDate("EventDate"))>0 then
										If objRSDate("EventDate")>=objRSDate("ComDate") then
										Response.Write objRSDate("EventDate")
										Else
										Response.Write objRSDate("ComDate")
										End If
									ElseIf objRSDate("ComDate")>=objRSDate("LabDate") then
										If objRSDate("ComDate")<=objRSDate("EventDate") and objRSDate("EventDate")>=objRSDate("LabDate") then
										Response.Write objRSDate("EventDate")
										Else
										Response.Write objRSDate("ComDate")
										End If
									ElseIf objRSDate("ComDate")<objRSDate("LabDate") then
										If objRSDate("ComDate")<=objRSDate("EventDate") and objRSDate("EventDate")>=objRSDate("LabDate") then
										Response.Write objRSDate("EventDate")
										Else
										Response.Write objRSDate("LabDate")
										End If
									Else
									Response.Write objRS("ReferralDate")
									End If

								End If%>
								</Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%If not objRSTx.EOF then Response.write objRSTx("TxDate")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientStatus")%></b></Font></td>
							</tr>
			</table>
			<hr>
				<table border="0" cellpadding="0" cellspacing="0" width="100%">
					<form onsubmit="return formvalidation(this)" action="summary.asp?ID=<%=Request.Form("ID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					 <input type="hidden" name="ID" value=<%=Request.Form("ID")%>>
						<tr>
							<td width="8%" bgcolor="#dbdbdb">SSN#:</td>
							<td width="14%" ><input type=text name=txtSSN# onBlur="SSNValidation(this)" maxlength=11 size=10
									value=<%=objRS("SSN")%>></td>
							<td width="10%" bgcolor="#dbdbdb">Gender:</td>
							<td width="34%"><input type=radio name=txtGender
									value=F <% If objRS("Gender")="F" Then Response.Write "CHECKED"%>> Female
											<input type=radio name=txtGender
									value=M <% If objRS("Gender")="M" Then Response.Write "CHECKED"%>> Male
									</td>
							<td width="14%" bgcolor="#dbdbdb">Organ type:</td>
							<td width="20%"><Select name=txtOrgan >
											<Option value="" <% If objRS("Organ")="" Then Response.Write "Selected"%>>
											<Option value="Kidney" <% If objRS("Organ")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option value="Pancreas" <% If objRS("Organ")="Pancreas" Then Response.Write "Selected"%>>Pancreas
											<Option value="Liver" <% If objRS("Organ")="Liver" Then Response.Write "Selected"%>>Liver
											<Option value="Pancreas Islet" <% If objRS("Organ")="Pancreas Islet" Then Response.Write "Selected"%>>Islet
											<Option value="Kidney&Pancreas" <% If objRS("Organ")="Kidney&Pancreas" Then Response.Write "Selected"%>>Kidney&Pancreas
											<Option value="Kidney&Pancreas Islet" <% If objRS("Organ")="Kidney&Pancreas Islet" Then Response.Write "Selected"%>>Kidney&Islet
											</Select></td>
						</tr>
				</table>

					<hr color="#191995">
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Address</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Home Phone</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Emergency Contact 1</td>
						</tr>
						<tr>
							<td  colspan="2" rowspan="2"><%=objRS("Address")%></td>
							<td width="2%"></td>
							<td><%=objRS("HomePhone")%></td>
							<td width="2%"></td>
							<%If objRS1.EOF then%>
							<td rowspan="3"></td>
							<%Else%>
							<td rowspan="3"><%=objRS1("FirstName")&" "&objRS1("LastName")&" ("&objRS1("Relationship")&") <br>"&"Home:"&objRS1("HomePhone")&" Work:"&objRS1("WorkPhone")&"<br>"&objRS1("Comments")%></td>
							<%ENd If%>
						</tr>
						<tr>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td ></td>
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
							<td width="28%" bgcolor="#dbdbdb">Emergency Contact 2</td>
						</tr>
						<tr>
							<td><%=objRS("State")%></td>
							<td><%=objRS("Zip")%>- <%=objRS("Zipext")%></td>
							<td width="2%"></td>
							<td><%=objRS("CellPhone")%></td>
							<td></td>
							<%if not objRS1.EOF then objRS1.MoveNext
							If objRS1.EOF then%>
							<td rowspan="3"></td>
							<%Else%>
							<td rowspan="3"><%=objRS1("FirstName")&" "&objRS1("LastName")&" ("&objRS1("Relationship")&") <br>"&"Home:"&objRS1("HomePhone")&" Work:"&objRS1("WorkPhone")&"<br>"&objRS1("Comments")%></td>
							<%ENd If%>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Country</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Pager</td>
							<td width="2%"></td>
						</tr>
						<tr>
							<td colspan="2"><%=objRS("Country")%></td>
							<td width="2%"></td>
							<td><%=objRS("Pager")%></td>
							<td width="2%"></td>
						</tr>
					</table>

					<hr color="#191995">
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="17%" bgcolor="#dbdbdb">Referring MD1:</td>
							<td width="33%" ><%If not objRS2.EOF then Response.write objRS2("FName")&" "&objRS2("LName")%></td>
							<td width="17%" bgcolor="#dbdbdb">Phone MD1:</td>
							<td width="33%"><%If not objRS2.EOF then Response.write objRS2("Phone")%></td>
						</tr>
						<tr></tr>
						<tr><%If not objRS2.EOF then objRS2.MoveNext%>
							<td bgcolor="#dbdbdb">Referring MD2:</td>
							<td width="33%" ><%If not objRS2.EOF then Response.write objRS2("FName")&" "&objRS2("LName")%></td>
							<td  bgcolor="#dbdbdb">Phone MD2:</td>
							<td width="33%"><%If not objRS2.EOF then Response.write objRS2("Phone")%></td>

						</tr>
						<tr></tr>
						<tr><%If not objRS2.EOF then objRS2.MoveNext%>
							<td bgcolor="#dbdbdb">Referring MD3:</td>
							<td width="33%" ><%If not objRS2.EOF then Response.write objRS2("FName")&" "&objRS2("LName")%></td>
							<td  bgcolor="#dbdbdb">Phone MD3:</td>
							<td width="33%"><%If not objRS2.EOF then Response.write objRS2("Phone")%></td>

						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Dialysis Center:</td>
							<td  ><%=objRS("ShortName")%></td>
							<td  bgcolor="#dbdbdb">Dialysis Phone:</td>
							<td ><%=objRS("Phone")%></td>
						</tr>
				</table>
				<hr color="#191995">
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" >Insurance 1</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Insurance 2</td>
						</tr>
						<tr>
							<td  ><%if not objRS3.EOF then Response.Write objRS3("Type")&": "&objRS3("GroupName") %></td>
							<td width="2%"></td>
							<%if not objRS3.EOF then objRS3.MoveNext%>
							<td  ><%if not objRS3.EOF then Response.Write objRS3("Type")&": "&objRS3("GroupName") %></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >Allergies</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Risk Factors</td>
						</tr>
						<tr>
							<td  ><%=objRS("Allergies")%></td>
							<td width="2%"></td>
							<td><%If objRS("PsychoRisk")="Yes" Then Response.Write"Psychosocial, "%>
							<%If objRS("ExhVAccess")="Yes" Then Response.Write"Exhausted vascular access, "%>
							<%If objRS("ExhPAccess")="Yes" Then Response.Write"Exhausted peritoneal access, "%>
							<%If objRS("Nephropathy")="Yes" Then Response.Write"Nephropathy, "%>
							<%If objRS("Retinopathy")="Yes" Then Response.Write"Retinopathy, "%>
							<%If objRS("Blindness")="Yes" Then Response.Write"Blindness, "%>
							<%If objRS("Neuropathy")="Yes" Then Response.Write"Neuropathy, "%>
							<%If objRS("Amputation")="Yes" Then Response.Write"Amputation, "%>
							<%If objRS("Gastroparesis")="Yes" Then Response.Write"Gastroparesis, "%>
							<%If objRS("Encephalopathy")="Yes"  Then response.write"Grade III or IV Encephalopathy, "%>
							<%If objRS("Creatinine")="Yes"  Then response.write"Creatinine => 2.0 mg/dl, "%>
							<%If objRS("MarkMusWasting")="Yes"  Then response.write"Marked muscle wasting,"%>
							<%If objRS("Ascites")="Yes"  Then response.write"Ascites,"%>
							<%If objRS("PrevAbdSurg")="Yes"  Then response.write"Previous Upper Abdominal Surgery,"%>
							<%If objRS("BactPeritonitis")="Yes"  Then response.write"Spontaneous Bacterial Peritonitis,"%>
							<%If objRS("PortalVein")="Yes"  Then response.write"Portal Vein Thrombosis,"%>
							<%If objRS("TIPSS")="Yes"  Then response.write"TIPSS"%>
							<%=objRS("OtherFactors")%>
							</td>
						</tr>

					</table>


					<%
					'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					objRS1.Close
					Set objRS1 = Nothing
					objRS2.Close
					Set objRS2 = Nothing
					objRS3.Close
					Set objRS3 = Nothing
					objRSTx.Close
					Set objRSTx = Nothing
					objRSDate.Close
					Set objRSdate = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
					objConn.Close
					Set objConn = Nothing



			End If%>

			<form action="updateSummary.asp" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					<input type="hidden" name="ID" value='<%=Request.QueryString ("ID")%>'>
					<input type=submit name=btnSubmit value="Update info">
					</form>

					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

