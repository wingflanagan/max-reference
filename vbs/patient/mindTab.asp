<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">


<SCRIPT LANGUAGE="JavaScript">
	function UValidation(num) {
		var ssn = num.value;
		var matchArr = ssn.match(/^(\d{1})-?\d{2}-?\d{2}-?\d{2}$/);
		var numDashes = ssn.split('-').length - 1;
		if (!ssn)
  		return true;
		if (matchArr == null || numDashes == 1) {

		alert('Invalid U#. Must be 7 digits or in the form N-NN-NN-NN.');
		num.focus();

		}
		}

	</script>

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
					Dim objRS4
					Dim objCmd
					Dim objParm
					Dim objConn
					Dim strValues
					Dim strSQL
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
					Dim patientUNumber
' *******************************************************************************************************
			'patientUNumber = pass here the U####### from Mind
			'here is an example
			patientUNumber = Request.QueryString ("UNum")
			'patientUNumber = "U1170233"

' *******************************************************************************************************



' *******************************************************************************************************
' * Step1: Display the summary of a selected patient
' *******************************************************************************************************
					'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")


					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL = "Select * from qSummary Where HospitalNum ='" &Mid(patientUNumber,2,1)&"-"&Mid(patientUNumber,3,2)&"-"&Mid(patientUNumber,5,2)&"-"&Mid(patientUNumber,7,2) &"' "
					'Open the recordset getting the patient detail
					objRS.Open strSQL, objConn,1 , 3

' *******************************************************************************************************
' * Step2: if the patient is not a MAX patient, show the find sceen
' *******************************************************************************************************
				If objRS.EOF then%>
				<tr>
				
				<td valign="top" width="597">

				<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td><font color="#191995" size=3><b>Search for a new Patient</b></font></td>
					</tr>
				</table>
					<h2>Enter information on Patient</h2>
					<Form Method="post" Action="../findPatientResponse.asp">

					<p>Or Enter U Number: <Input size=9 maxlength=10 onBlur="UValidation(this)" Type="text" Name="UNumber"> #-##-##-##</p>
					<p> Or Enter Last Name: <Input Type="text" maxlength=50 Name="LName">
					Or/And First Name: <Input Type="text" maxlength=50 Name="FName"></p>

					<p><Input  Type="submit" Value="Submit">
					<Input Type="reset" Value="Reset"></p>
					</Form>
			<%


				Else
' *******************************************************************************************************
' * Step3: Patient is a MAX patient
' *******************************************************************************************************

%>
				<tr>
				
				<td valign="top" width="597">

					<p>

					<%

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL1 = "Select * from EmergencyContacts Where PatientID =" & objRS("PatientID") &" and Relationship<>'Guarantor' order by PriorityNumber "
					'Open the recordset getting the patient details
					objRS1.Open strSQL1, objConn,1 , 3

					Set objRS2 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select * from qPhysicians Where PatientID =" & objRS("PatientID") &" "
					'Open the recordset getting the patient details
					objRS2.Open strSQL2, objConn,1 , 3

					Set objRS3 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL3 = "Select * from Insurance Where PatientID =" & objRS("PatientID") &" and Inactive=0 Order by OrderNum "
					'Open the recordset getting the patient details
					objRS3.Open strSQL3, objConn,1 , 3

					Set objRS4 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL4 = "Select * from Physicians Where UPIN ='" &objRS("SurgeonUPIN") &"' and LName= '"&objRS("Name")&"' "
					'Open the recordset getting the patient details
					objRS4.Open strSQL4, objConn,1 , 3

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
					strSQL = "Select TxDate from Transplants Where PatientID =" & objRS("PatientID") &" order by TxDate desc "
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
					objParm.Value = objRS("PatientID")
					objCmd.Parameters.Append objParm

					Set objRSDate = objCmd.Execute		%>
			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
							<td align="left" >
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
							<%If objRS("FlagStartDate")<=Now() and objRS("FlagEndDate")>=Now() then%>
							<td align="right">
							<Font color="red"  size=3><b><%=objRS("Flag")%></b></Font></td>

							<%End IF%>
							<td align="left" >
							<Font color="#191995"  size=3>
								<b><%If not objRSTx.EOF then Response.write objRSTx("TxDate")%></b></Font></td>

							<td align="right">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientStatus")%></b></Font></td>
							</tr>
			</table>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
			<tr>
			<td><form action="medicalEvent.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="ID" value='<%=objRS("PatientID")%>'>
					<input type=submit name=btnSubmit value="Events">
					</form></td>
			<td><form action="labValue.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="ID" value='<%=objRS("PatientID")%>'>
					<input type=submit name=btnSubmit value="Labs">
					</form></td>
			<td><form action="medication.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="ID" value='<%=objRS("PatientID")%>'>
					<input type=submit name=btnSubmit value="Meds">
					</form></td>
			<td><form action="../follow-up/followup.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="ID" value='<%=objRS("PatientID")%>'>
					<input type=submit name=btnSubmit value="Followup">
					</form></td>
			<td><form action="communicationLog.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="ID" value='<%=objRS("PatientID")%>'>
					<input type=submit name=btnSubmit value="Communications">
					</form></td>
			<td><form action="reminderLog.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="ID" value='<%=objRS("PatientID")%>'>
					<input type=submit name=btnSubmit value="Reminders">
					</form></td>
			</tr>
			</table>
				<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="8%" bgcolor="#dbdbdb">SSN#:</td>
							<td width="14%" ><%=objRS("SSN")%></td>
							<td width="10%" bgcolor="#dbdbdb">Gender:</td>
							<td width="14%"><% If objRS("Gender")="F" Then Response.Write "Female" Else Response.Write "Male"%></td>
							<td width="6%" bgcolor="#dbdbdb">Age:</td>
							<td width="14%"><%=Round((Date()-objRS("DOB"))/365.25,0)%>yrs</td>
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
							<td bgcolor="#dbdbdb">Emergency Contact 1</td>
						</tr>
						<tr>
							<td  colspan="2" rowspan="2"><%=objRS("Address")%></td>
							<td width="2%"></td>
							<td><%=objRS("HomePhone")%></td>
							<td width="2%"></td>
							<%If objRS1.EOF then%>
							<td rowspan="4"></td>
							<%Else%>
							<td rowspan="4"><%=objRS1("FirstName")&" "&objRS1("LastName")&" ("&objRS1("Relationship")&") <br>"&"Home:"&objRS1("HomePhone")&"<br>"&"Work:"&objRS1("WorkPhone")&" Cell:"&objRS1("OtherPhone")&"<br>"&objRS1("Comments")%></td>
							<%ENd If%>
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
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Language</td>
							<td width="2%"></td>
							<td ></td>
							<td width="2%"></td>
						</tr>

						<tr>
							<td colspan="2"><%=objRS("PrimLanguage")%> Interpreter needed?<% If objRS("Interpreter")=True Then Response.Write  " Yes" Else Response.Write " No"%>
								</td>

							<td width="2%"></td>
							<td></td>
							<td width="2%"></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Lab. Address/Phone:</td>
							<td width="2%"></td>
							<td ></td>
							<td width="2%"></td>
						</tr>

						<tr>
							<td colspan="2"><%=objRS("Laboratory")%></td>
							<td width="2%"></td>
							<td></td>
							<td width="2%"></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Pharmacy Address/Phone:</td>
							<td width="2%"></td>
							<td ></td>
							<td width="2%"></td>
						</tr>

						<tr>
							<td colspan="2"><%=objRS("Pharmacy")%></td>
							<td width="2%"></td>
							<td></td>
							<td width="2%"></td>
						</tr>


					</table>

					<hr color="#191995">
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="17%" bgcolor="#dbdbdb">Referring MD1:</td>
							<td width="33%" ><%If not objRS2.EOF then Response.write objRS2("FName")&" "&objRS2("LName")&", "&objRS2("Address1")&", "&objRS2("Address2")&", "&objRS2("City")&", "&objRS2("State")&", "&objRS2("Zip")&", FAX: "&objRS2("Fax")%></td>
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
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">UW Attending:</td>
							<td  ><%If not objRS4.EOF then response.write objRS4("FName")&" "&objRS4("LName")%></td>
							<td  bgcolor="#dbdbdb">Attending Phone:</td>
							<td ><%If not objRS4.EOF then response.write objRS4("Phone")%></td>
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
						<tr>
							<td colspan="3" bgcolor="#dbdbdb" >Diagnosis</td>
						</tr>
						<tr>
							<td colspan="3"><%if Len(objRS("PrimDx"))>0 then Response.Write objRS("PrimDx")&","%>
											<%if Len(objRS("PrimDxSpecify"))>0 then Response.Write objRS("PrimDxSpecify")&","%>
											<%if Len(objRS("SecDx"))>0 then Response.Write objRS("SecDx")&","%>
											<%if Len(objRS("SecDxSpecify"))>0 then Response.Write objRS("SecDxSpecify")&","%>
											<%if Len(objRS("OtherDx"))>0 then Response.Write objRS("OtherDx")&","%>
											<%if Len(objRS("KPrimDx"))>0 then Response.Write objRS("KPrimDx")&","%>
											<%if Len(objRS("KPrimDxSpecify"))>0 then Response.Write objRS("KPrimDxSpecify")&","%>
											<%if Len(objRS("PPrimDx"))>0 then Response.Write objRS("PPrimDx")&","%>
											<%if Len(objRS("PPrimDxSpecify"))>0 then Response.Write objRS("PPrimDxSpecify")&","%>
											<%if Len(objRS("OtherKDx"))>0 then Response.Write objRS("OtherKDx")&","%>
							</td>
						</tr>

					</table>


					<%
					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = objConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing


					%>

			<form action="updateDemo.asp" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					<input type="hidden" name="ID" value='<%=objRS("PatientID")%>'>
					<%If FullAccess then%>
					<input type=submit name=btnSubmit value="Update info">
					<%End If%>
					</form>

		<%'Close and dereference database objects


					objRS1.Close
					Set objRS1 = Nothing
					objRS2.Close
					Set objRS2 = Nothing
					objRS3.Close
					Set objRS3 = Nothing
					objRS4.Close
					Set objRS4 = Nothing

					objRSTx.Close
					Set objRSTx = Nothing
					objRSDate.Close
					Set objRSdate = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing

		End If

					objRS.Close
					Set objRS = Nothing
					objConn.Close
					Set objConn = Nothing				%>
			</p>

					</td>
			</tr>
		</table>
	</body>

</html>

