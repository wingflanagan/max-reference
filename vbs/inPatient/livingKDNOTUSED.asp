<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
	<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim oRS1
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

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpageInPatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IPID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("IPID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					%>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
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
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><p>Admit Date: <font color="Red"><%=objRS2("AdmitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td ><p>Admit Reason: <font color="Red"><%=objRS2("Reason")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">
				<%


	If Request.Form("Action") = "Update" Then

					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select InPatientID from KDonorProc Where (InPatientID =" & Request.QueryString("IPID")&")", oConn

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into KDonorProc (PatientID, InPatientID) Values (" &CStr(Request.QueryString("ID")) & ", " &CStr(Request.QueryString("IPID")) & ")"

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
					End If
					oRS1.Close
					Set oRS1 = Nothing

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE KDonorProc SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", Surgeon1ID = '" &Cstr(Request.Form("cboSurgeon1ID")) & "'"
					strSQL = strSQL & ", Surgeon2ID = '" &Cstr(Request.Form("cboSurgeon2ID")) & "'"
					strSQL = strSQL & ", ResidentName = '"& Cstr(Request.Form("txtResidentName")) & "'"
					strSQL = strSQL & ", OtherSurgeon = '"& Cstr(Request.Form("txtOtherSurgeon")) & "'"
					If Len(Request.Form("txtOpDate"))=0 Then
						strSQL = strSQL & ", OpDate = Null"
					Else
						strSQL = strSQL & ", OpDate = '"& Cstr(Request.Form("txtOpDate")) & "'"
					End If

					If Len(Request.Form("txtProc1"))=0 Then
						strSQL = strSQL & ", Proc1 = Null "
					Else strSQL = strSQL & ", Proc1 = " &Cstr(Request.Form("txtProc1")) & " "
					End If
					If Len(Request.Form("txtProc2"))=0 Then
						strSQL = strSQL & ", Proc2 = Null "
					Else strSQL = strSQL & ", Proc2 = " &Cstr(Request.Form("txtProc2")) & " "
					End If
					strSQL = strSQL & ", TypeOP= '"& Cstr(Request.Form("txtTypeOP")) & "'"

					If Len(Request.Form("txtStartTime"))=0 Then
						strSQL = strSQL & ", StartTime = Null"
					Else
						strSQL = strSQL & ", StartTime = '"
						strSQL = strSQL & Cstr(Request.Form("txtOpDate")& " "&Request.Form("txtStartTime")) & "'"

					End If
					If Len(Request.Form("txtEndTime"))=0 Then
						strSQL = strSQL & ", EndTime = Null"
					Else
						strSQL = strSQL & ", EndTime = '"
						strSQL = strSQL & Cstr(Request.Form("txtOpDate")& " "&Request.Form("txtEndTime")) & "'"
					End If
					strSQL = strSQL & ", Conversion = '" &Cstr(Request.Form("txtConversion")) & "' "
					strSQL = strSQL & ", UNOSID = '" &Cstr(Request.Form("txtUNOSID")) & "' "
					strSQL = strSQL & ", ReasonAborted = '" &Cstr(Request.Form("txtReasonAborted")) & "' "
					strSQL = strSQL & ", IncisionType = '" &Cstr(Request.Form("txtIncisionType")) & "' "
					strSQL = strSQL & ", SurgicalArea = '" &Cstr(Request.Form("txtSurgicalArea")) & "' "
					strSQL = strSQL & ", WhereRemoved = '" &Cstr(Request.Form("txtWhereRemoved")) & "' "
					strSQL = strSQL & ", RenalArtery = '" &Cstr(Request.Form("txtRenalArtery")) & "' "
					strSQL = strSQL & ", RenalVein = '" &Cstr(Request.Form("txtRenalVein")) & "' "
					strSQL = strSQL & ", Ureter = '" &Cstr(Request.Form("txtUreter")) & "' "
					If Len(Request.Form("txtBloodLoss"))=0 Then
						strSQL = strSQL & ", BloodLoss = Null"
					Else
						strSQL = strSQL & ", BloodLoss = "& Cint(Request.Form("txtBloodLoss"))
					End If
					strSQL = strSQL & ", Transfused = '"& Cstr(Request.Form("txtTransfused")) & "'"
					If Len(Request.Form("txtPRBC"))=0 Then
						strSQL = strSQL & ", PRBC = Null"
					Else
						strSQL = strSQL & ", PRBC = "& Cint(Request.Form("txtPRBC"))
					End If
					If Len(Request.Form("txtWholeBlood"))=0 Then
						strSQL = strSQL & ", WholeBlood = Null"
					Else
						strSQL = strSQL & ", WholeBlood = "& Cint(Request.Form("txtWholeBlood"))
					End If
					If Len(Request.Form("txtFFP"))=0 Then
						strSQL = strSQL & ", FFP = Null"
					Else
						strSQL = strSQL & ", FFP = "& Cint(Request.Form("txtFFP"))
					End If
					If Len(Request.Form("txtPlts"))=0 Then
						strSQL = strSQL & ", Plts = Null"
					Else
						strSQL = strSQL & ", Plts = "& Cint(Request.Form("txtPlts"))
					End If
					If Len(Request.Form("txtCellSaver"))=0 Then
						strSQL = strSQL & ", CellSaver = Null"
					Else
						strSQL = strSQL & ", CellSaver = "& Cint(Request.Form("txtCellSaver"))
					End If
					strSQL = strSQL & ", Condition = '"& Cstr(Request.Form("txtCondition")) & "'"
					strSQL = strSQL & ", Disposition = '"& Cstr(Request.Form("txtDisposition")) & "'"


					'Set the Where clause
					strSQL = strSQL & " Where (InPatientID =" & Request.QueryString("IPID")&") "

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
					objCmd3.CommandText = "qKDonorData"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IP"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("IPID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>

				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form action="livingKD.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
							<td ><p><font face="Arial Black">Operation</font></p></td>
							<td  bgcolor="#dbdbdb">Date:<input type=text name=txtOpDate size=10 value=<%=objRS("OpDate")%>></td>
							<td bgcolor="#dbdbdb" align="right">Start Time:<input type=text name=txtStartTime size=5 value=<%=objRS("StartTimeonly")%>>  End Time:</td>
							<td  bgcolor="#dbdbdb"><input type=text name=txtEndTime size=5 value=<%=objRS("EndTimeonly")%>> </td>
							<td>UNOS Donor ID<input type=text name=txtUNOSID size=9 value=<%=objRS("UNOSID")%>></td>
						</tr>

						<tr></tr>
						<tr><td width="23%"></td>
							<td width="22%" bgcolor="#dbdbdb">Type of Operation:</td>
							<td width="22%"><Select name=txtTypeOP>
											<Option <% If objRS("TypeOP")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TypeOP")="Transabdominal" or objRS("TypeOP")="Open" Then Response.Write "Selected"%>>Transabdominal
											<Option <% If objRS("TypeOP")="Flank(retroperitoneal)" Then Response.Write "Selected"%>>Flank(retroperitoneal)
											<Option <% If objRS("TypeOP")="Laparoscopic Not Hand-assisted" Then Response.Write "Selected"%>>Laparoscopic Not Hand-assisted
											<Option <% If objRS("TypeOP")="Laparoscopic Hand-assisted" or objRS("TypeOP")="Lap" Then Response.Write "Selected"%>>Laparoscopic Hand-assisted
											<Option <% If objRS("TypeOP")="Lap converted to Open" Then Response.Write "Selected"%>>Lap converted to Open
											</Select></td>
							<td width="10%"  bgcolor="#dbdbdb">Kidney removed:</td>
							<td width="23%"><Select name=txtWhereRemoved>
											<Option <% If objRS("WhereRemoved")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("WhereRemoved")="Left Kidney" or objRS("WhereRemoved")="Left" Then Response.Write "Selected"%>>Left Kidney
											<Option <% If objRS("WhereRemoved")="Right Kidney" or objRS("WhereRemoved")="Right" Then Response.Write "Selected"%>>Right Kidney
											<Option <% If objRS("WhereRemoved")="En-Bloc" Then Response.Write "Selected"%>>En-Bloc
											<Option <% If objRS("WhereRemoved")="Bilateral Sequential Kidney" Then Response.Write "Selected"%>>Bilateral Sequential Kidney
											<Option <% If objRS("WhereRemoved")="Hemi-Renal" Then Response.Write "Selected"%>>Hemi-Renal
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" colspan="2">Conversion from Laparoscopic to Open:
							<input type=radio name=txtConversion value="Yes" <% If objRS("Conversion")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtConversion value="No" <% If objRS("Conversion")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td bgcolor="#dbdbdb">Reason aborted:</td>
							<td ><input type=text name="txtReasonAborted" size=30 value="<%=objRS("ReasonAborted")%>"></td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td  bgcolor="#dbdbdb">Type of Incision:</td>
							<td ><Select name=txtIncisionType>
											<Option <% If objRS("IncisionType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("IncisionType")="Flank" Then Response.Write "Selected"%>>Flank
											<Option <% If objRS("IncisionType")="Subcostal" Then Response.Write "Selected"%>>Subcostal
											<Option <% If objRS("IncisionType")="Midline" Then Response.Write "Selected"%>>Midline
											</Select></td>
							<td bgcolor="#dbdbdb">Surgical Area:</td>
							<td ><Select name=txtSurgicalArea>
											<Option <% If objRS("SurgicalArea")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("SurgicalArea")="Intraperitioneal" Then Response.Write "Selected"%>>Intraperitioneal
											<Option <% If objRS("SurgicalArea")="Extraperitoneal" Then Response.Write "Selected"%>>Extraperitoneal
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" >Other</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY Code", Oconn, 1, 3
								%>
							<td colspan="3"><select name=txtProc1>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Code")%>" <% If objRS("Proc1")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" >Procedures:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY Code", Oconn, 1, 3
								%>
							<td colspan="3"><select name=txtProc2>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Code")%>" <% If objRS("Proc2")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="20%"><p><font face="Arial Black">Surgical Team</font></p></td>
							<td width="18%" bgcolor="#dbdbdb">Primary Surgeon</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
								%>
							<td width="22%"><select name=cboSurgeon1ID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Surgeon1ID")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td width="20%" bgcolor="#dbdbdb">Secondary Surgeon</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
								%>
							<td width="20%"><select name=cboSurgeon2ID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Surgeon2ID")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Resident Name</td>
							<td><input type=text name="txtResidentName" size=15 value="<%=objRS("ResidentName")%>"></td>
							<td bgcolor="#dbdbdb">Other Name</td>
							<td><input type=text name="txtOtherSurgeon" size=15 value="<%=objRS("OtherSurgeon")%>"></td>
						</tr>

					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td width="20%"><p><font face="Arial Black">Surgical Management</font></p></td>
							<td width="13%" bgcolor="#dbdbdb">Renal Artery</td>
							<td width="13%"><Select name=txtRenalArtery>
											<Option <% If objRS("RenalArtery")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("RenalArtery")="Single" Then Response.Write "Selected"%>>Single
											<Option <% If objRS("RenalArtery")="Double" Then Response.Write "Selected"%>>Double
											<Option <% If objRS("RenalArtery")="Multiple" Then Response.Write "Selected"%>>Multiple
											</Select></td>
							<td width="15%" bgcolor="#dbdbdb">Renal Vein</td>
							<td width="11%"><Select name=txtRenalVein>
											<Option <% If objRS("RenalVein")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("RenalVein")="Single" Then Response.Write "Selected"%>>Single
											<Option <% If objRS("RenalVein")="Double" Then Response.Write "Selected"%>>Double
											<Option <% If objRS("RenalVein")="Multiple" Then Response.Write "Selected"%>>Multiple
											</Select></td>
							<td width="13%" bgcolor="#dbdbdb">Ureter</td>
							<td width="15%"><Select name=txtUreter>
											<Option <% If objRS("Ureter")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Ureter")="Single" Then Response.Write "Selected"%>>Single
											<Option <% If objRS("Ureter")="Double" Then Response.Write "Selected"%>>Double
											<Option <% If objRS("Ureter")="Multiple" Then Response.Write "Selected"%>>Multiple
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb">Estimated Blood Loss</td>
							<td  ><input type=text name="txtBloodLoss" size=2 value="<%=objRS("BloodLoss")%>"> ccs</td>
							<td colspan="2" bgcolor="#dbdbdb">Was blood transfused?</td>
							<td colspan="1">
							<input type=radio name=txtTransfused value="Yes" <% If objRS("Transfused")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtTransfused value="No" <% If objRS("Transfused")="No" Then Response.Write "CHECKED"%>>No
							</td>
					</tr>
						<tr><td></td>
							<td>If Yes,</td>
							<td colspan="5" >PRBC<input type=text name="txtPRBC" size=5 value="<%=objRS("PRBC")%>">ccs,
							whole blood<input type=text name="txtWholeBlood" size=5 value="<%=objRS("WholeBlood")%>">ccs,
							FFP<input type=text name="txtFFP" size=5 value="<%=objRS("FFP")%>">ccs,
							Plts<input type=text name="txtPlts" size=5 value="<%=objRS("Plts")%>">ccs,
							Cell-Saver Blood<input type=text name="txtCellSaver" size=5 value="<%=objRS("CellSaver")%>">ccs
							</td>
					</tr>

					<tr></tr>
						<tr><td></td>
							<td  bgcolor="#dbdbdb">Condition</td>
							<td colspan="2"><Select name=txtCondition>
											<Option <% If objRS("Condition")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Condition")="Stable" Then Response.Write "Selected"%>>Stable
											<Option <% If objRS("Condition")="Unstable" Then Response.Write "Selected"%>>Unstable
											</Select></td>
							<td  bgcolor="#dbdbdb">Disposition</td>
							<td colspan="2"><Select name=txtDisposition>
											<Option <% If objRS("Disposition")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Disposition")="ICU" Then Response.Write "Selected"%>>ICU
											<Option <% If objRS("Disposition")="Recovery room" Then Response.Write "Selected"%>>Recovery room
											<Option <% If objRS("Disposition")="Hospital room" Then Response.Write "Selected"%>>Hospital room
											</Select></td>
					</tr>
					</table>
					<hr color="#191995">

					<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing	%>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>

							<td >
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save">
							<Input Type="reset" Value="Reset">
							<%End if%>
							</form></td>

						</tr>
					</table>
					<br>


			<%


		'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing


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

