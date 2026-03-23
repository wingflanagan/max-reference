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

		<tr>

				<td valign="top" width="597">

					<p>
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

			<%	'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("DonorFullAccess")
					UserRS.Close
					Set UserRS=Nothing

		If not FullAccess then%>
				<font color=red>YOU ARE NOT AUTHORIZED TO VIEW THIS PAGE</font>
		<%Else

' *******************************************************************************************************
' * Step1: Display the list of donors of a selected Recipient Patient from scroll bar
' *******************************************************************************************************
			If objRS("PatientType")="Tx Patient" Then
				If Request.Form("Action") = "AddDonor" Then
					If 	Len(Request.Form("cboDonorID"))=0 or Len(Request.Form("txtOrgan"))=0 Then
					Response.Write "<p>You didn't select a new donor or a organ type"

					Else
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into LivingDonors (PatientID, DonorPatientID, Organ, ReUnrelated, Specify, Eligible, Donated,Creator, Updator) "&_
					"Values (" &CStr(Request.Form("ID")) & "," &CStr(Request.Form("cboDonorID"))&",'" &CStr(Request.Form("txtOrgan"))&"','" &CStr(Request.Form("txtRelated"))&"',"&_
					"'" &CStr(Request.Form("txtRelation"))&"','" &CStr(Request.Form("txtEligible"))&"','" &CStr(Request.Form("txtDonated"))&"','" &Session("user_id")& "' ,'" &Session("user_id")& "' )"


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

					End If
				End If

				If Request.Form("Action") = "AddCompatibleLiverDonor" Then
					Set objRS2 =  Server.CreateObject("ADODB.Recordset")
					objRS2.Open "Select * from LivingDonors Where (PatientID=" & Request.QueryString("ID") &") And (DonorPatientID=" & Request.Form("DonorPatientID") &") And (Organ='Liver')", oConn, 1, 3
						If not objRS2.EOF Then%>
						<p>The selected Donor is already a Potential Donor for the Recipient</p>

						<%Else

						'Set required variables
						adCmdText = 1

						'Start building the SQL string
						strInsert = "Insert into LivingDonors (PatientID, DonorPatientID, Organ, Creator, Updator) "&_
						"Values (" &CStr(Request.Form("ID")) & "," &CStr(Request.Form("DonorID"))&", 'Liver', '" &Session("user_id")& "', '" &Session("user_id")& "')"


						'Create the command object
						Set objCmd2 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd2.ActiveConnection = oConn
						objCmd2.CommandText = strInsert
						objCmd2.CommandType = adCmdText

						'Execute the command
						objCmd2.Execute

						'Close and dereference database objects
						Set objCmd2 = Nothing
					End If

					objRS2.Close
					Set objRS2 = Nothing
				End If

				If Request.Form("Action") = "AddCompatibleKidneyDonor" Then
					Set objRS2 =  Server.CreateObject("ADODB.Recordset")
					objRS2.Open "Select * from LivingDonors Where (PatientID=" & Request.QueryString("ID") &") And (DonorPatientID=" & Request.Form("DonorID") &") And (Organ='Kidney')", oConn, 1, 3
						If not objRS2.EOF Then%>
						<p>The selected Donor is already a Potential Donor for the Recipient</p>

						<%Else

						'Set required variables
						adCmdText = 1

						'Start building the SQL string
						strInsert = "Insert into LivingDonors (PatientID, DonorPatientID, Organ, Creator, Updator) "&_
						"Values (" &CStr(Request.Form("ID")) & "," &CStr(Request.Form("DonorID"))&", 'Kidney','" &Session("user_id")& "', '" &Session("user_id")& "')"


						'Create the command object
						Set objCmd2 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd2.ActiveConnection = oConn
						objCmd2.CommandText = strInsert
						objCmd2.CommandType = adCmdText

						'Execute the command
						objCmd2.Execute

						'Close and dereference database objects
						Set objCmd2 = Nothing
					End If

					objRS2.Close
					Set objRS2 = Nothing
				End If


				If Request.Form("Action") = "UpdateDonor" Then
					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE LivingDonors SET "

					'Add the value to the SQL string
					strSQL = strSQL & " ReUnrelated = '" & Cstr(Request.Form("txtRelated")) & "'"

					'Add the value to the SQL strings
					strSQL = strSQL & ", Specify = '"& Cstr(Request.Form("txtRelation")) & "'"
					strSQL = strSQL & ", Organ = '"& Cstr(Request.Form("txtOrgan")) & "'"
					strSQL = strSQL & ", Eligible = '" &Cstr(Request.Form("txtEligible")) & "' "
					strSQL = strSQL & ", Donated = '" &Cstr(Request.Form("txtDonated")) & "'"
					strSQL = strSQL & ", Updator = '" &Cstr(Session("user_id")) & "'"


					'Set the Where clause
					strSQL = strSQL & " Where LivingDonorID =" & Request.Form("LivingDonorID") &"  "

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
					
					if Request.Form("deleteDonor") then
					        Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				            objRS1.Open "Select * from LivingDonors where (LivingDonorID =" & Request.Form("LivingDonorID") &" ) " , Oconn, 1, 3

				            objRS1.Delete

				            'Close and dereference database objects
				            objRS1.Close
				            Set objRS1 = Nothing
					End If

				End If

					Set objCmd1 = Server.CreateObject("ADODB.command")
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

					Set objRS1 = objCmd1.Execute	%>
					<p><font face="Arial Black">Potential Donor information</font>
					<br>(The background of the row turns gray when donor died or not eligible for the patient)</p>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						<td width="23%" bgcolor="#dbdbdb" align="center">Potential  Donor  Name <font color="Red">*</font></td>
						
						<td width="13%" bgcolor="#dbdbdb" align="center">Organ</td>
						<td width="16%" bgcolor="#dbdbdb" align="center">Relationship</td>
						<td width="17%" bgcolor="#dbdbdb" align="center">Specify</td>
						<td width="10%" bgcolor="#dbdbdb" align="center">Eligible</td>
						<td width="10%" bgcolor="#dbdbdb" align="center">Donated to <%=objRS("LastName")%>, <%=objRS("FirstName")%></td>
						<td width="11%" bgcolor="#dbdbdb" align="center">Remove</td>
						<td width="11%"></td>
						</tr>

						<%Do While not objRS1.EOF%>
						<TR>
						<form action=donorRecipient.asp?ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay>
						<input type="hidden" name="Action" value="UpdateDonor">
						<Input type="hidden" name="LivingDonorID" value="<%=objRS1("LivingDonorID")%>">
						<Input type="hidden" name="DonorID" value="<%=objRS1("DonorPatientID")%>">
						<TD align="center" <%If objRS1("PatientStatus")="Withdrew" or objRS1("PatientStatus")="Not a Donor" or objRS1("PatientStatus")="Denied" or objRS1("Eligible")="No" or not Len(objRS1("DeathDate"))=0 Then Response.Write "bgcolor=#dbdbdb"%>><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=demog&page=vbs/patient/summary.asp&donor=Y&ID=<%=objRS1("DonorPatientID")%>&MRN=U<%=objRS1("HospitalNum")%>><%=objRS1("LastName")%>, <%=objRS1("FirstName")%> (<%=objRS1("PatientStatus")%>)</a></TD>
						
						<td align="center" <%If objRS1("PatientStatus")="Withdrew" or objRS1("PatientStatus")="Not a Donor" or objRS1("PatientStatus")="Denied" or objRS1("Eligible")="No" or not Len(objRS1("DeathDate"))=0 Then Response.Write "bgcolor=#dbdbdb"%>><Select name=txtOrgan >
											<Option <% If objRS1("Organ")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Organ")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <% If objRS1("Organ")="Liver" Then Response.Write "Selected"%>>Liver
										
											</Select> &nbsp;</td>
						<TD align="center" <%If objRS1("PatientStatus")="Withdrew" or objRS1("PatientStatus")="Not a Donor" or objRS1("PatientStatus")="Denied" or objRS1("Eligible")="No" or not Len(objRS1("DeathDate"))=0 Then Response.Write "bgcolor=#dbdbdb"%>>
						<Select name=txtRelated >
											<Option <% If objRS1("ReUnrelated")="" Then Response.Write "Selected"%>>
							<Option <% If objRS1("ReUnrelated")="Parent" Then Response.Write "Selected"%>>Parent
							<Option <% If objRS1("ReUnrelated")="Child" Then Response.Write "Selected"%>>Child
							<Option <% If  objRS1("ReUnrelated")="Sibling" Then Response.Write "Selected"%>>Sibling
							<Option <% If  objRS1("ReUnrelated")="Half Sibling" Then Response.Write "Selected"%>>Half Sibling
							<Option <% If  objRS1("ReUnrelated")="Other blood relative" Then Response.Write "Selected"%>>Other blood relative
							<Option <% If  objRS1("ReUnrelated")="Spouse/S.O." Then Response.Write "Selected"%>>Spouse/S.O.
							<Option <% If objRS1("ReUnrelated")="Non-blood relative" Then Response.Write "Selected"%>>Non-blood relative
							<Option <% If objRS1("ReUnrelated")="Unrelated (friend/colleague)" Then Response.Write "Selected"%>>Unrelated (friend/colleague)
							<Option <% If objRS1("ReUnrelated")="Non-directed" Then Response.Write "Selected"%>>Non-directed
							<Option <% If objRS1("ReUnrelated")="Altruistic, directed" Then Response.Write "Selected"%>>Altruistic, directed
							<Option <% If objRS1("ReUnrelated")="Altruistic, non-directed" Then Response.Write "Selected"%>>Altruistic, non-directed			
							
							</Select> &nbsp;</TD>
						<TD align="center" <%If objRS1("PatientStatus")="Withdrew" or objRS1("PatientStatus")="Not a Donor" or objRS1("PatientStatus")="Denied" or objRS1("Eligible")="No" or not Len(objRS1("DeathDate"))=0 Then Response.Write "bgcolor=#dbdbdb"%>> <input type=text name=txtRelation size=21  maxlength=50
									value="<%=objRS1("Specify")%>"> &nbsp;</TD>
						<TD align="center" <%If objRS1("PatientStatus")="Withdrew" or objRS1("PatientStatus")="Not a Donor" or objRS1("PatientStatus")="Denied" or objRS1("Eligible")="No" or not Len(objRS1("DeathDate"))=0 Then Response.Write "bgcolor=#dbdbdb"%>> <Select name=txtEligible >
											<Option <% If objRS1("Eligible")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Eligible")="Yes" Then Response.Write "Selected"%>>Yes
											<Option <% If objRS1("Eligible")="No" Then Response.Write "Selected"%>>No
											</Select> &nbsp;</TD>
						<TD align="center" <%If objRS1("PatientStatus")="Withdrew" or objRS1("PatientStatus")="Not a Donor" or objRS1("PatientStatus")="Denied" or objRS1("Eligible")="No" or not Len(objRS1("DeathDate"))=0 Then Response.Write "bgcolor=#dbdbdb"%>> <Select name=txtDonated >
											<Option <% If objRS1("Donated")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Donated")="Yes" Then Response.Write "Selected"%>>Yes
											<Option <% If objRS1("Donated")="No" Then Response.Write "Selected"%>>No
											</Select> &nbsp;</TD>
						<td  align="center">
							<%If FullAccess then%>
							<input type=checkbox name="deleteDonor" value=1 >
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
							<%end if%>
						</td>
						<td  align="center">
							<%If FullAccess then%>
						
							<input type=submit name=btnSubmit value="Save">
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
							<%end if%>
						</td></form>
						</TR>
							<%objRS1.MoveNext
						Loop%>


					<%objRS1.Close
					Set objRS1 = Nothing
					Set objParm1 = Nothing
					Set objCmd1 = Nothing

		If Len(Request.QueryString("AddID"))>0 then

					Set objRS2 =  Server.CreateObject("ADODB.Recordset")
					objRS2.Open "Select* from qDonors order by LastName, FirstName", oConn, 1, 3%>
					<form action=donorRecipient.asp?ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay>
					<input type=hidden name=Action value=AddDonor>
					<tr>

					<td align="center"><select name=cboDonorID>
					<option></option>
					<%
					'Loop through the recordset adding each donor to the combo box
					Do While Not objRS2.EOF
					%>
					<option value="<%=objRS2("PatientID")%>">
					<%=objRS2("LastName")%>, <%=objRS2("FirstName")&" "&objRS2("MiddleName")%></option>
					<%
					objRS2.MoveNext
					Loop
					%>
					</select></td>
					<td align="center"><Select name=txtOrgan>
											<Option>
											<Option>Kidney
											<Option>Liver
											
											</Select></td>
					<td align="center"><Select name=txtRelated >
											<Option >
							<Option value="Parent" >Parent
							<Option value="Child" >Child
							<Option value="Sibling" >Sibling
							<Option value="Half Sibling" >Half Sibling
							<Option value="Other blood relative" >Other blood relative
							<Option value="Spouse/S.O." >Spouse/S.O.
							<Option value="Non-blood relative">Non-blood relative
							<Option value="Unrelated (friend/colleague)">Unrelated (friend/colleague)
							<Option value="Non-directed" >Non-directed
							<Option >Altruistic, directed
							<Option >Altruistic, non-directed			
							
							
																				
									</Select></td>
					<td align="center"><input type=text name=txtRelation size=11  maxlength=50></td>
					<td align="center"><Select name=txtEligible>
											<Option>
											<Option>Yes
											<Option>No
											</Select></td>
					<td align="center"><Select name=txtDonated>
											<Option>
											<Option>Yes
											<Option>No
											</Select></td>
					<td></td>
					<td  align="center">
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
								<Input type="hidden" name="PatientDonorID" value=cboDonorID>
								<%End If%>
					</td>
					</tr></form>


			<%'Close and dereference database objects
					objRS2.Close
					Set objRS2 = Nothing
			Else%>

			<tr><td align="center"><a href="donorRecipient.asp?ID=<%=Request.QueryString("ID")%>&AddID=1"><br /><br />ADD from Pick List<br />________________________________</a></td></tr>

			<%end if%>

					</table>


					<p>If the Donor Name is not in the list, add as a <a href="../patient/addContact.asp" >New Donor</a> to the database and Refresh/Reload this screen to add the donor to the pick list.</p>
					

					<%


' *******************************************************************************************************
' * Step2: Display the list of recipients of a selected Donor Patient from scroll bar
' *******************************************************************************************************

		ElseIf objRS("PatientType")="Donor" Then
			If Request.Form("Action") = "AddRecipient" Then
					If 	Len(Request.Form("cboRecipientID"))=0 or Len(Request.Form("txtOrgan"))=0 Then
					Response.Write "<p>You didn't select a new recipient or a organ type"

					Else
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into LivingDonors (PatientID, DonorPatientID, Organ, ReUnrelated, Specify, Eligible, Donated, Creator, Updator) "&_
					"Values (" &CStr(Request.Form("cboRecipientID")) & "," &CStr(Request.Form("ID"))&",'" &CStr(Request.Form("txtOrgan"))&"',"&_
					"'" &CStr(Request.Form("txtRelated"))&"','" &CStr(Request.Form("txtRelation"))&"','" &CStr(Request.Form("txtEligible"))&"','" &CStr(Request.Form("txtDonated"))&"', '" &Session("user_id")& "','" &Session("user_id")& "')"


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

					End If
				End If

				If Request.Form("Action") = "AddCompatibleKidneyRecipient" Then
					Set objRS2 =  Server.CreateObject("ADODB.Recordset")
					objRS2.Open "Select * from LivingDonors Where (DonorPatientID=" & Request.QueryString("ID") &") And (PatientID=" & Request.Form("RecipientID") &") And (Organ='Kidney') ", oConn, 1, 3
						If not objRS2.EOF Then%>
						<p>The selected Recipient is already a Potential Recipient for the Donor</p>

						<%Else

						'Set required variables
						adCmdText = 1

						'Start building the SQL string
						strInsert = "Insert into LivingDonors (DonorPatientID, PatientID, Organ, Creator, Updator) "&_
						"Values (" &CStr(Request.Form("ID")) & "," &CStr(Request.Form("RecipientID"))&", 'Kidney', '" &Session("user_id")& "', '" &Session("user_id")& "')"


						'Create the command object
						Set objCmd2 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd2.ActiveConnection = oConn
						objCmd2.CommandText = strInsert
						objCmd2.CommandType = adCmdText

						'Execute the command
						objCmd2.Execute

						'Close and dereference database objects
						Set objCmd2 = Nothing
					End If

					objRS2.Close
					Set objRS2 = Nothing
				End If

				If Request.Form("Action") = "AddCompatibleLiverRecipient" Then
					Set objRS2 =  Server.CreateObject("ADODB.Recordset")
					objRS2.Open "Select * from LivingDonors Where (DonorPatientID=" & Request.QueryString("ID") &") And (PatientID=" & Request.Form("RecipientID") &") And (Organ='Liver') ", oConn, 1, 3
						If not objRS2.EOF Then%>
						<p>The selected Recipient is already a Potential Recipient for the Donor</p>

						<%Else

						'Set required variables
						adCmdText = 1

						'Start building the SQL string
						strInsert = "Insert into LivingDonors (DonorPatientID, PatientID, Organ, Creator, Updator) "&_
						"Values (" &CStr(Request.Form("ID")) & "," &CStr(Request.Form("RecipientID"))&", 'Liver', '" &Session("user_id")& "', '" &Session("user_id")& "')"


						'Create the command object
						Set objCmd2 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd2.ActiveConnection = oConn
						objCmd2.CommandText = strInsert
						objCmd2.CommandType = adCmdText

						'Execute the command
						objCmd2.Execute

						'Close and dereference database objects
						Set objCmd2 = Nothing
					End If

					objRS2.Close
					Set objRS2 = Nothing
				End If

				If Request.Form("Action") = "UpdateRecipient" Then
					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE LivingDonors SET "

					'Add the value to the SQL string
					strSQL = strSQL & " ReUnrelated = '" & Cstr(Request.Form("txtRelated")) & "'"
					strSQL = strSQL & ", Specify = '"& Cstr(Request.Form("txtRelation")) & "'"
					strSQL = strSQL & ", Organ = '"& Cstr(Request.Form("txtOrgan")) & "'"
					strSQL = strSQL & ", Eligible = '" &Cstr(Request.Form("txtEligible")) & "' "
					strSQL = strSQL & ", Donated = '" &Cstr(Request.Form("txtDonated")) & "'"
					strSQL = strSQL & ", Updator = '" &Cstr(Session("user_id")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where   LivingDonorID=" &Request.Form("LivingDonorID") &"  "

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
					
					if Request.Form("deleteRecipient") then
					
					
					        Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				            objRS1.Open "Select * from LivingDonors where (LivingDonorID=" &Request.Form("LivingDonorID") &") " , Oconn, 1, 3

				            objRS1.Delete

				            'Close and dereference database objects
				            objRS1.Close
				            Set objRS1 = Nothing
					End If


				End If

					Set objCmd1 = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = "qCandidatesRecipient"
					objCmd1.CommandType = adCmdStoredProc

					objParm1.Name = "ID"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("ID")
					objCmd1.Parameters.Append objParm1

					Set objRS1 = objCmd1.Execute

					Set objRS2 =  Server.CreateObject("ADODB.Recordset")
					objRS2.Open "Select ChildRecName from DonorClinical where DonorPatientID = " & Request.QueryString("ID")&" and Len(ChildRecName)>0 order by referralID desc", oConn, 1, 3%>

					<p><font face="Arial Black">Potential Recipient information</font>
					<br>(The background of the row turns gray when recipient died or not eligible for the donor)</p>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						<td width="23%" bgcolor="#dbdbdb" align="center">Potential Recipient Name <font color="Red">*</font></td>
						<td width="13%" bgcolor="#dbdbdb" align="center">Organ</td>
						<td width="16%" bgcolor="#dbdbdb" align="center">Relationship</td>
						<td width="17%" bgcolor="#dbdbdb" align="center">Specify</td>
						<td width="10%" bgcolor="#dbdbdb" align="center">Eligible</td>
						<td width="10%" bgcolor="#dbdbdb" align="center">Received from <%=objRS("LastName")%>, <%=objRS("FirstName")%></td>
						<td width="11%" bgcolor="#dbdbdb" align="center">Remove</td>
						<td width="11%"></td>
						</tr>

						<%Do While not objRS1.EOF%>
						<TR>
						<form action=donorRecipient.asp?ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay>
						<input type="hidden" name="Action" value="UpdateRecipient">
						<Input type="hidden" name="LivingDonorID" value="<%=objRS1("LivingDonorID")%>">
						<Input type="hidden" name="RecipientID" value="<%=objRS1("PatientID")%>" >
						<TD align="center" <%If  objRS1("Eligible")="No" or not Len(objRS1("DeathDate"))=0 Then Response.Write "bgcolor=#dbdbdb"%>><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=demog&page=vbs/patient/summary.asp&donor=N&ID=<%=objRS1("PatientID")%>&MRN=U<%=Replace(objRS1("HospitalNum"),"-","")%>><%=objRS1("LastName")%>, <%=objRS1("FirstName")%> (<%=objRS1("PatientStatus")%> <%if not objRS2.EOF then response.write objRS2("ChildRecName")%>)</a></TD>
						<td align="center" <%If  objRS1("Eligible")="No" or not Len(objRS1("DeathDate"))=0 Then Response.Write "bgcolor=#dbdbdb"%>><Select name=txtOrgan >
											<Option <% If objRS1("Organ")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Organ")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <% If objRS1("Organ")="Liver" Then Response.Write "Selected"%>>Liver
											<Option <% If objRS1("Organ")="Lung" Then Response.Write "Selected"%>>Lung
											</Select> &nbsp;</td>
						<TD align="center" <%If objRS1("Eligible")="No" or not Len(objRS1("DeathDate"))=0 Then Response.Write "bgcolor=#dbdbdb"%>>
						<Select name=txtRelated >
											<Option <% If objRS1("ReUnrelated")="" Then Response.Write "Selected"%>>
							<Option <% If objRS1("ReUnrelated")="Parent" Then Response.Write "Selected"%>>Parent
							<Option <% If objRS1("ReUnrelated")="Child" Then Response.Write "Selected"%>>Child
							<Option <% If  objRS1("ReUnrelated")="Sibling" Then Response.Write "Selected"%>>Sibling
							<Option <% If  objRS1("ReUnrelated")="Half Sibling" Then Response.Write "Selected"%>>Half Sibling
							<Option <% If  objRS1("ReUnrelated")="Other blood relative" Then Response.Write "Selected"%>>Other blood relative
							<Option <% If  objRS1("ReUnrelated")="Spouse/S.O." Then Response.Write "Selected"%>>Spouse/S.O.
							<Option <% If objRS1("ReUnrelated")="Non-blood relative" Then Response.Write "Selected"%>>Non-blood relative
							<Option <% If objRS1("ReUnrelated")="Unrelated (friend/colleague)" Then Response.Write "Selected"%>>Unrelated (friend/colleague)
							<Option <% If objRS1("ReUnrelated")="Non-directed" Then Response.Write "Selected"%>>Non-directed
							<Option <% If objRS1("ReUnrelated")="Altruistic, directed" Then Response.Write "Selected"%>>Altruistic, directed
							<Option <% If objRS1("ReUnrelated")="Altruistic, non-directed" Then Response.Write "Selected"%>>Altruistic, non-directed			
							
							</Select> &nbsp;</TD>
						<TD align="center" <%If  objRS1("Eligible")="No" or not Len(objRS1("DeathDate"))=0 Then Response.Write "bgcolor=#dbdbdb"%>> <input type=text name=txtRelation size=21  maxlength=50
									value="<%=objRS1("Specify")%>"> &nbsp;</TD>
						<TD align="center" <%If objRS1("Eligible")="No" or not Len(objRS1("DeathDate"))=0 Then Response.Write "bgcolor=#dbdbdb"%>> <Select name=txtEligible >
											<Option <% If objRS1("Eligible")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Eligible")="Yes" Then Response.Write "Selected"%>>Yes
											<Option <% If objRS1("Eligible")="No" Then Response.Write "Selected"%>>No
											</Select> &nbsp;</TD>
						<TD align="center" <%If objRS1("Eligible")="No" or not Len(objRS1("DeathDate"))=0 Then Response.Write "bgcolor=#dbdbdb"%>> <Select name=txtDonated >
											<Option <% If objRS1("Donated")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Donated")="Yes" Then Response.Write "Selected"%>>Yes
											<Option <% If objRS1("Donated")="No" Then Response.Write "Selected"%>>No
											</Select> &nbsp;</TD>
						<td  align="center">
							<%If FullAccess then%>
							<input type=checkbox name="deleteRecipient" value=1 >
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
							<%end if%>
						</td>
						<td  align="center">
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save">
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
							<%End If%>
						</td></form>
						</TR>
							<%objRS1.MoveNext
						Loop%>

					<%objRS2.Close
					Set objRS2 = Nothing
					%>



			<%If Len(Request.QueryString("AddID"))>0 then

					Set objRS2 =  Server.CreateObject("ADODB.Recordset")
					objRS2.Open "Select* from qRecipients order by LastName, FirstName", oConn, 1, 3%>
					<form action=donorRecipient.asp?ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay>
					<input type=hidden name=Action value=AddRecipient>
					<tr>

					<td align="center"><select name=cboRecipientID>
					<option></option>
					<option value="8082">Children's Recipient</option>
					<%
					'Loop through the recordset adding each recipient to the combo box
					Do While Not objRS2.EOF
					%>
					<option value="<%=objRS2("PatientID")%>">
					<%=objRS2("LastName")%>, <%=objRS2("FirstName")&" "&objRS2("MiddleName")%></option>
					<%
					objRS2.MoveNext
					Loop
					%>
					</select></td>
					<td align="center"><Select name=txtOrgan>
											<Option>
											<Option>Kidney
											<Option>Liver
											<Option>Lung
											</Select></td>
					<td align="center"><Select name=txtRelated >
											<Option >
							<Option value="Parent" >Parent
							<Option value="Child" >Child
							<Option value="Sibling" >Sibling
							<Option value="Half Sibling" >Half Sibling
							<Option value="Other blood relative" >Other blood relative
							<Option value="Spouse/S.O." >Spouse/S.O.
							<Option value="Non-blood relative">Non-blood relative
							<Option value="Unrelated (friend/colleague)">Unrelated (friend/colleague)
							<Option value="Non-directed" >Non-directed
							<Option >Altruistic, directed
							<Option >Altruistic, non-directed			
							
							</Select></td>
					<td align="center"><input type=text name=txtRelation size=11  maxlength=50></td>

					<td align="center"><Select name=txtEligible>
											<Option>
											<Option>Yes
											<Option>No
											</Select></td>
					<td align="center"><Select name=txtDonated>
											<Option>
											<Option>Yes
											<Option>No
											</Select></td>
					<td></td>
					<td  align="center">
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
								<%End If%>
					</td>
					</tr></form>

			<%	'Close and dereference database objects
					objRS2.Close
					Set objRS2 = Nothing

			Else%>

			<tr><td align="center"><a href="donorRecipient.asp?ID=<%=Request.QueryString("ID")%>&AddID=1"><br /><br />ADD from Pick List<br />________________________________</a></td></tr>

			<%end if%>

					</table>



					<p>If the Recipient Name is not in the list, add as a <a href="../patient/addContact.asp">new patient</a> to the database and Refresh/Reload this screen to add the recipient to the pick list.</p>
					
					<%	objRS1.Close
					Set objRS1 = Nothing
					Set objParm1 = Nothing
					Set objCmd1 = Nothing



' *******************************************************************************************************
' * Step3: Display a message when no Patient Type specify
' *******************************************************************************************************

		Else%>
		<p>No Donors/Recipients data for this Type of Patient</p>
	<%End If

	End IF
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

