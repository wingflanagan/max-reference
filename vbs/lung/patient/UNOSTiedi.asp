<%Option Explicit%>
<html>
	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
	<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim MRN
					Dim objCmd2
					Dim objRS1
					Dim objCmd3
					Dim objCmd
					Dim objRS4
					Dim objParm2
					Dim ObjRS2
					Dim objParm
					Dim strInsert
					Dim strValues
					Dim ObjRS
					Dim Counter
					Dim strSQL,vaInd

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

			        Set objRS = oConn.Execute("SELECT Via FROM WorkupLung WHERE PatientID = " & Request.QueryString("ID") & " ORDER BY ReferralDate desc")
			        If objRS("Via") = "VA" Then vaInd = "<font color=red>VA "
					objRS.Close
					Set objRS = Nothing

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute

					MRN = "U" & Replace(objRS2("HospitalNum"),"-","")

					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					%>
			<tr>

				<td valign="top" width="597">
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=vaInd%><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
<%

If Request.Form("Action") = "Update" Then

				'Set required variables
				adCmdText = 1

				If Len(Request.Form("txtNewVisitDate"))>0 Then

							'Start building the SQL string
							strInsert = "Insert into LungFUVisits (PatientID"
							strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

							strInsert = strInsert & ", VisitDate"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewVisitDate"))&"' "

							strInsert = strInsert & ", VisitType"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewVisitType"))&"' "

							strInsert = strInsert & ", Program"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewProgram"))&"' "
							strInsert = strInsert & ", Center"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewCenter"))&"' "

							strInsert = strInsert & ", FunctionStatus "
							strValues = strValues &", '" &Cstr(Request.Form("txtFunctionStatus")) & "' "

                            If Len(Request.Form("cboProviderID"))>0 Then
                            strInsert = strInsert & ", PhysicianID"
                            strValues = strValues &", "&CInt(Request.Form("cboProviderID"))& " "
							End If


							'Create the command object
							Set objCmd = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd.ActiveConnection = oConn
							objCmd.CommandText = strInsert &") "& strValues &")"
							objCmd.CommandType = adCmdText

							'Execute the command
							objCmd.Execute

							'Close and dereference database objects
							Set objCmd = Nothing
                    End If
    End If

    If Request.Form("Action") = "Edit" Then

				'Set required variables
				adCmdText = 1

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from LungFUVisits where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

				Do While not objRS1.EOF

				    If Request.Form("btnSubmit"&objRS1("VisitID"))="Save"  then

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE LungFUVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					strSQL = strSQL & ", VisitType = '"& Cstr(Request.Form("txtVisitType"&objRS1("VisitID")))&"'"
                    strSQL = strSQL & ", PhysicianID = '"& Cstr(Request.Form("cboProviderID"&objRS1("VisitID")))&"'"
					strSQL = strSQL & ", Program = 'Lung'"
                    strSQL = strSQL & ", Center = '"& Cstr(Request.Form("txtCenter"&objRS1("VisitID")))&"'"
                    strSQL = strSQL & ", FunctionStatus = '"& Cstr(Request.Form("txtFunctionStatus"&objRS1("VisitID")))&"'"

					'Set the Where clause
					strSQL = strSQL & " Where (VisitID =" & objRS1("VisitID")&") "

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

					objRS1.MoveNext
					Loop

				objRS1.Close
				Set objRS1 = Nothing

				End If


' *******************************************************************************************************
' * Step1: Display UNOS reports of a selected Recipient
' *******************************************************************************************************
			If objRS2("PatientType") <> "Outside Tx" Then%>

			<font face="Arial Black">TCR - Transplant Candidate Registration</font>

			<%Set objRS =  Server.CreateObject("ADODB.Recordset")
			objRS.Open "Select ReferralDate, ReferralID, Status from WorkupLung where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate desc", Oconn, 1, 3
			%>
							<Table border=1 cellpadding="2" cellspacing="0">
							<tr>
							<td bgcolor="#dbdbdb" align="center">Referred</td>
							<td bgcolor="#dbdbdb" align="center">Status</td>
							</tr>
							<%Do While not objRS.EOF%>
								<TR>
								<TD align="center"><a href=<%=Session("max2Url")%>lung/unosTiediTCR.aspx?MRN=<%=MRN%>&ID=<%=objRS2("PatientID")%>&Referral=<%=objRS("ReferralID")%>><%=objRS("ReferralDate")%></a></TD>
								<TD align="center"><%=objRS("Status")%> &nbsp;</TD>
								</TR>
								<%objRS.MoveNext
							Loop%>
							</table>

			<%'Close and dereference database objects
				objRS.Close
				Set objRS = Nothing %>


					 <br>
					 <font face="Arial Black">TRR - Transplant Recipient Registration</font>

					<%Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "SELECT t.ReferralID,t.TxDate,t.TxID,w.Status" & _
					" from LungTransplants t,WorkupLung w" & _
					" WHERE t.PatientID = " & Request.QueryString("ID") & _
					" AND t.ReferralID = w.ReferralID" & _
					" ORDER BY t.TxDate desc", Oconn, 1, 3
					%>
							<Table border=1 cellpadding="2" cellspacing="0">
							<tr>
							<td bgcolor="#dbdbdb" align="center">Tx</td>
							<td bgcolor="#dbdbdb" align="center">Status</td>
							</tr>
							<%If Not objRS.EOF Then%>
							  	<TR>
							  	<TD align="center"><a href=<%=Session("max2Url")%>lung/unosTiediTRR.aspx?MRN=<%=MRN%>&ID=<%=objRS2("PatientID")%>&Tx=<%=objRS("TxID")%>&Referral=<%=objRS("ReferralID")%>><%=objRS("TxDate")%></a></TD>
							  	<TD align="center"><%=objRS("Status")%> &nbsp;</TD>
							  	</TR>
								<%
							End If%>
							</table>

			<%'Close and dereference database objects
				objRS.Close
				Set objRS = Nothing %>


		   <br>
		   <font face="Arial Black">TRF - Transplant Recipient Follow-up</font>

		   <%
		   Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qLungFUVisit"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDPatient"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					objRS.Close
					Set objRS = Nothing

					Set objRS = Server.CreateObject("ADODB.recordset")
					Set objRS = objCmd3.Execute %>

		   <form  onsubmit="return formvalidation(this)" action="UNOSTiedi.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
						<Table border=1 cellpadding="2" cellspacing="0">
						<TR>
							<td bgcolor="#dbdbdb" align="center">Visit Date</td>
							<td bgcolor="#dbdbdb" align="center">Type</td>
							<td bgcolor="#dbdbdb" align="center">Care Provider</td>
							<td bgcolor="#dbdbdb" align="center">Physician</td>
							<td bgcolor="#dbdbdb" align="center">Functional Status</td>
							<td bgcolor="#dbdbdb" ></td>
						</TR>
						<TR>
							<TD align="center"><input type=text name=txtNewVisitDate onBlur="validate_date(this,'Visit Date')" maxlength=10  size=9></TD>
							<TD align="center"><Select name=txtNewVisitType>
											<Option value="">
											<Option >6 Month
											<Option >1 Year
											<Option >2 Year
											<Option >3 Year
											<Option >4 Year
											<Option >5 Year
											<Option >Post 5 Year
											</Select></TD>
							<TD align="center"><Select name=txtNewCenter>
											<Option value="Transplant Center">Transplant Center
											<Option value="Non Transplant Center Specialty Physician">Non Transplant Center Specialty Physician
											<Option value="Primary Care Physician">Primary Care Physician
											<Option value="Other">Other
											</Select></TD>
							<td><select name=cboProviderID>
							<%Set objRS4 = oConn.Execute("SELECT a.FullName,p.PhysicianID" & _
							" FROM LungAttendings a,Physicians p" & _
							" WHERE a.Name in ('Altemeier','Kapnadak','Lease','Ramos','Tonelli')" & _
							" AND a.Inactive = 0" & _
							" AND a.NPI = p.NPI" & _
							" ORDER BY Replace(a.Name,'Lease','a')")
							Do While Not objRS4.EOF%>
								<option value="<%=objRS4("PhysicianID")%>"  >
								<%=objRS4("FullName")%></option>
								<%objRS4.MoveNext
							Loop
							objRS4.Close
							Set objRS4 = Nothing%>
							</select>
							</td>
							<td><Select name=txtFunctionStatus >
											<Option >
											<Option >100%-Normal, no complaints, no evidence of disease
											<Option >90%-Able to carry on normal activity: minor symptoms of disease
											<Option >80%-Normal activity with effort: some symptoms of disease
											<Option >70%-Cares for self: unable to carry on normal activity or active work
											<Option >60%-Requires occasional assistance but is able to care for needs
											<Option >50%-Requires considerable assistance and frequent medical care
											<Option >40%-Disabled: requires special care and assistance
											<Option >30%-Severely disabled: hospitalization is indicated, death not imminent
											<Option >20%-Very sick, hospitalization necessary: active treatment necessary
											<Option >10%-Moribund, fatal processes progressing rapidly
											<Option>Unknown
											</Select></td>
							<td align="center">
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save">
							<%end if %>
							</td>

							</TR>
						</form >
							<form  action="UNOSTiedi.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Edit">
							<%Do While not objRS.EOF%>
							<%If Request.Form("btnSubmit"&objRS("VisitID")) = "Edit" Then %>
							      <TR>
							  		<TD align="center"><a href=<%=Session("max2Url")%>lung/unosTiediTRF.aspx?MRN=<%=MRN%>&ID=<%=objRS2("PatientID")%>&VID=<%=objRS("VisitID")%>><%=objRS("VisitDate")%></a></TD>
							        <TD align="center"><Select name="txtVisitType<%=objRS("VisitID")%>">
											<option <% If objRS("VisitType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("VisitType")="6 Month" Then Response.Write "Selected"%>>6 Month
											<Option <% If objRS("VisitType")="1 Year" Then Response.Write "Selected"%>>1 Year
											<Option <% If objRS("VisitType")="2 Year" Then Response.Write "Selected"%>>2 Year
											<Option <% If objRS("VisitType")="3 Year" Then Response.Write "Selected"%>>3 Year
											<Option <% If objRS("VisitType")="4 Year" Then Response.Write "Selected"%>>4 Year
											<Option <% If objRS("VisitType")="5 Year" Then Response.Write "Selected"%>>5 Year
											<Option <% If objRS("VisitType")="Post 5 Year" Then Response.Write "Selected"%>>Post 5 Year
											</Select></TD>
						        	<TD align="center"><Select name="txtCenter<%=objRS("VisitID")%>">
											<Option <% If objRS("Center")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Center")="Transplant Center" Then Response.Write "Selected"%>>Transplant Center
											<Option <% If objRS("Center")="Non Transplant Center Specialty Physician" Then Response.Write "Selected"%>>Non Transplant Center Specialty Physician
											<Option <% If objRS("Center")="Primary Care Physician" Then Response.Write "Selected"%>>Primary Care Physician
											<Option <% If objRS("Center")="Other" Then Response.Write "Selected"%>>Other
											</Select></TD>
								            <td ><select name="cboProviderID<%=objRS("VisitID")%>">
							            <option></option>
										<%Set objRS4 = oConn.Execute("SELECT a.FullName,p.PhysicianID" & _
										" FROM LungAttendings a,Physicians p" & _
										" WHERE a.Name in ('Altemeier','Kapnadak','Lease','Ramos','Tonelli')" & _
										" AND a.Inactive = 0" & _
										" AND a.NPI = p.NPI" & _
										" ORDER BY a.Name")
							            Do While Not objRS4.EOF%>
							            	<option value="<%=objRS4("PhysicianID")%>" <% If objRS("PhysicianID")=objRS4("PhysicianID") Then Response.Write "Selected"%>>
							            	<%=objRS4("FullName")%></option>
							            	<%objRS4.MoveNext
							            Loop
							            objRS4.Close
							            Set objRS4 = Nothing%>
							            </select>
							            </td>
							            <td><Select name="txtFunctionStatus<%=objRS("VisitID")%>" >
											            <Option <% If objRS("FunctionStatus")="" Then Response.Write "Selected"%>>
											            <Option <% If objRS("FunctionStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "Selected"%>>100%-Normal, no complaints, no evidence of disease
											            <Option <% If objRS("FunctionStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "Selected"%>>90%-Able to carry on normal activity: minor symptoms of disease
											            <Option <% If objRS("FunctionStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "Selected"%>>80%-Normal activity with effort: some symptoms of disease
											            <Option <% If objRS("FunctionStatus")="70%-Cares for self: unable to carry on normal activity or active work" Then Response.Write "Selected"%>>70%-Cares for self: unable to carry on normal activity or active work
											            <Option <% If objRS("FunctionStatus")="60%-Requires occasional assistance but is able to care for needs" Then Response.Write "Selected"%>>60%-Requires occasional assistance but is able to care for needs
											            <Option <% If objRS("FunctionStatus")="50%-Requires considerable assistance and frequent medical care" Then Response.Write "Selected"%>>50%-Requires considerable assistance and frequent medical care
											            <Option <% If objRS("FunctionStatus")="40%-Disabled: requires special care and assistance" Then Response.Write "Selected"%>>40%-Disabled: requires special care and assistance
											            <Option <% If objRS("FunctionStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" Then Response.Write "Selected"%>>30%-Severely disabled: hospitalization is indicated, death not imminent
											            <Option <% If objRS("FunctionStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" Then Response.Write "Selected"%>>20%-Very sick, hospitalization necessary: active treatment necessary
											            <Option <% If objRS("FunctionStatus")="10%-Moribund, fatal processes progressing rapidly" Then Response.Write "Selected"%>>10%-Moribund, fatal processes progressing rapidly
											            <Option <% If objRS("FunctionStatus")="Unknown" Then Response.Write "Selected"%>>Unknown
											            </Select></td>
							                    <td>
							                    <%If FullAccess then%>
							                    <input type=submit name="btnSubmit<%=objRS("VisitID")%>" value="Save">
							                    <%end if %>
							                    </td>
							                    </TR>
							 <%else %>
							    <TR>
							  		<TD align="center"><a href=<%=Session("max2Url")%>lung/unosTiediTRF.aspx?MRN=<%=MRN%>&ID=<%=objRS2("PatientID")%>&VID=<%=objRS("VisitID")%>><%=objRS("VisitDate")%></a></TD>
							        <TD align="center"><%=objRS("VisitType")%>&nbsp; </TD>
							        <TD align="center"><%=objRS("Center")&" "&objRS("OtherCenter")%>&nbsp; </TD>
							        <TD align="center"><%=objRS("FName")&" "&objRS("LName")%>&nbsp; </TD>
							        <td align="center"><%=objRS("FunctionStatus")%>&nbsp;</td>
							        <td><input type=submit name="btnSubmit<%=objRS("VisitID")%>" value="Edit"></td>
							        </TR>
							 <%end if %>
							<%objRS.MoveNext
							Loop%>
							</form >
					</table>

					<%	'Close and dereference database objects
                    objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

' *******************************************************************************************************
' * Step3: Display UNOS report of a selected Outside Tx just follow-up at UWMC
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Outside Tx" Then

		   Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qLungFUVisit"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDPatient"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					objRS.Close
					Set objRS = Nothing

					Set objRS = Server.CreateObject("ADODB.recordset")
					Set objRS = objCmd3.Execute %>

		   <font face="Arial Black">TRF - Transplant Recipient Follow-up</font>
		   <form  onsubmit="return formvalidation(this)" action="UNOSTiedi.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
						<Table border=1 cellpadding="2" cellspacing="0">
						<TR>
							<td bgcolor="#dbdbdb" align="center">Visit Date</td>
							<td bgcolor="#dbdbdb" align="center">Type</td>
							<td bgcolor="#dbdbdb" align="center">Care Provider</td>
							<td bgcolor="#dbdbdb" align="center">Physician</td>
							<td bgcolor="#dbdbdb" align="center">Functional Status</td>
							<td bgcolor="#dbdbdb" ></td>
						</TR>
						<TR>
							<TD align="center"><input type=text name=txtNewVisitDate onBlur="validate_date(this,'Visit Date')" maxlength=10  size=9></TD>
							<TD align="center"><Select name=txtNewVisitType>
											<Option value="">
											<Option >6 Month
											<Option >1 Year
											<Option >2 Year
											<Option >3 Year
											<Option >4 Year
											<Option >5 Year
											<Option >Post 5 Year
											</Select></TD>
							<TD align="center"><Select name=txtNewCenter>
											<Option value="Transplant Center">Transplant Center
											<Option value="Non Transplant Center Specialty Physician">Non Transplant Center Specialty Physician
											<Option value="Primary Care Physician">Primary Care Physician
											<Option value="Other">Other
											</Select></TD>
							<td><select name=cboProviderID>
							<%Set objRS4 = oConn.Execute("SELECT a.FullName,p.PhysicianID" & _
							" FROM LungAttendings a,Physicians p" & _
							" WHERE a.Name in ('Altemeier','Kapnadak','Lease','Ramos','Tonelli')" & _
							" AND a.Inactive = 0" & _
							" AND a.NPI = p.NPI" & _
							" ORDER BY Replace(a.Name,'Lease','a')")
							Do While Not objRS4.EOF%>
								<option value="<%=objRS4("PhysicianID")%>"  >
								<%=objRS4("FullName")%></option>
								<%objRS4.MoveNext
							Loop
							objRS4.Close
							Set objRS4 = Nothing%>
							</select>
							</td>
							<td><Select name=txtFunctionStatus >
											<Option >
											<Option >100%-Normal, no complaints, no evidence of disease
											<Option >90%-Able to carry on normal activity: minor symptoms of disease
											<Option >80%-Normal activity with effort: some symptoms of disease
											<Option >70%-Cares for self: unable to carry on normal activity or active work
											<Option >60%-Requires occasional assistance but is able to care for needs
											<Option >50%-Requires considerable assistance and frequent medical care
											<Option >40%-Disabled: requires special care and assistance
											<Option >30%-Severely disabled: hospitalization is indicated, death not imminent
											<Option >20%-Very sick, hospitalization necessary: active treatment necessary
											<Option >10%-Moribund, fatal processes progressing rapidly
											<Option>Unknown
											</Select></td>
							<td align="center">
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save">
							<%end if %>
							</td>

							</TR>
						</form >
							<form  action="UNOSTiedi.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Edit">
							<%Do While not objRS.EOF%>
							<%If Request.Form("btnSubmit"&objRS("VisitID")) = "Edit" Then %>
							      <TR>
							  		<TD align="center"><a href=<%=Session("max2Url")%>lung/unosTiediTRF.aspx?MRN=<%=MRN%>&ID=<%=objRS2("PatientID")%>&VID=<%=objRS("VisitID")%>><%=objRS("VisitDate")%></a></TD>
							        <TD align="center"><Select name="txtVisitType<%=objRS("VisitID")%>">
											<option <% If objRS("VisitType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("VisitType")="6 Month" Then Response.Write "Selected"%>>6 Month
											<Option <% If objRS("VisitType")="1 Year" Then Response.Write "Selected"%>>1 Year
											<Option <% If objRS("VisitType")="2 Year" Then Response.Write "Selected"%>>2 Year
											<Option <% If objRS("VisitType")="3 Year" Then Response.Write "Selected"%>>3 Year
											<Option <% If objRS("VisitType")="4 Year" Then Response.Write "Selected"%>>4 Year
											<Option <% If objRS("VisitType")="5 Year" Then Response.Write "Selected"%>>5 Year
											<Option <% If objRS("VisitType")="Post 5 Year" Then Response.Write "Selected"%>>Post 5 Year
											</Select></TD>
						        	<TD align="center"><Select name="txtCenter<%=objRS("VisitID")%>">
											<Option <% If objRS("Center")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Center")="Transplant Center" Then Response.Write "Selected"%>>Transplant Center
											<Option <% If objRS("Center")="Non Transplant Center Specialty Physician" Then Response.Write "Selected"%>>Non Transplant Center Specialty Physician
											<Option <% If objRS("Center")="Primary Care Physician" Then Response.Write "Selected"%>>Primary Care Physician
											<Option <% If objRS("Center")="Other" Then Response.Write "Selected"%>>Other
										</Select></TD>
								        <td><select name="cboProviderID<%=objRS("VisitID")%>">
							            <option></option>
										<%Set objRS4 = oConn.Execute("SELECT a.FullName,p.PhysicianID" & _
										" FROM LungAttendings a,Physicians p" & _
										" WHERE a.Name in ('Altemeier','Kapnadak','Lease','Ramos','Tonelli')" & _
										" AND a.Inactive = 0" & _
										" AND a.NPI = p.NPI" & _
										" ORDER BY a.Name")
										Do While Not objRS4.EOF%>
											<option value="<%=objRS4("PhysicianID")%>" <% If objRS("PhysicianID")=objRS4("PhysicianID") Then Response.Write "Selected"%>>
							    			<%=objRS4("FullName")%></option>
							    			<%objRS4.MoveNext
										Loop
										objRS4.Close
										Set objRS4 = Nothing%>
							            </select>
							            </td>
							            <td><Select name="txtFunctionStatus<%=objRS("VisitID")%>" >
											            <Option <% If objRS("FunctionStatus")="" Then Response.Write "Selected"%>>
											            <Option <% If objRS("FunctionStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "Selected"%>>100%-Normal, no complaints, no evidence of disease
											            <Option <% If objRS("FunctionStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "Selected"%>>90%-Able to carry on normal activity: minor symptoms of disease
											            <Option <% If objRS("FunctionStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "Selected"%>>80%-Normal activity with effort: some symptoms of disease
											            <Option <% If objRS("FunctionStatus")="70%-Cares for self: unable to carry on normal activity or active work" Then Response.Write "Selected"%>>70%-Cares for self: unable to carry on normal activity or active work
											            <Option <% If objRS("FunctionStatus")="60%-Requires occasional assistance but is able to care for needs" Then Response.Write "Selected"%>>60%-Requires occasional assistance but is able to care for needs
											            <Option <% If objRS("FunctionStatus")="50%-Requires considerable assistance and frequent medical care" Then Response.Write "Selected"%>>50%-Requires considerable assistance and frequent medical care
											            <Option <% If objRS("FunctionStatus")="40%-Disabled: requires special care and assistance" Then Response.Write "Selected"%>>40%-Disabled: requires special care and assistance
											            <Option <% If objRS("FunctionStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" Then Response.Write "Selected"%>>30%-Severely disabled: hospitalization is indicated, death not imminent
											            <Option <% If objRS("FunctionStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" Then Response.Write "Selected"%>>20%-Very sick, hospitalization necessary: active treatment necessary
											            <Option <% If objRS("FunctionStatus")="10%-Moribund, fatal processes progressing rapidly" Then Response.Write "Selected"%>>10%-Moribund, fatal processes progressing rapidly
											            <Option <% If objRS("FunctionStatus")="Unknown" Then Response.Write "Selected"%>>Unknown
											            </Select></td>
							                    <td>
							                    <%If FullAccess then%>
							                    <input type=submit name="btnSubmit<%=objRS("VisitID")%>" value="Save">
							                    <%end if %>
							                    </td>
							                    </TR>
							 <%else %>
							    <TR>
							  		<TD align="center"><a href=<%=Session("max2Url")%>lung/unosTiediTRF.aspx?MRN=<%=MRN%>&ID=<%=objRS2("PatientID")%>&VID=<%=objRS("VisitID")%>><%=objRS("VisitDate")%></a></TD>
							        <TD align="center"><%=objRS("VisitType")%>&nbsp; </TD>
							        <TD align="center"><%=objRS("Center")&" "&objRS("OtherCenter")%>&nbsp; </TD>
							        <TD align="center"><%=objRS("FName")&" "&objRS("LName")%>&nbsp; </TD>
							        <td align="center"><%=objRS("FunctionStatus")%>&nbsp;</td>
							        <td><input type=submit name="btnSubmit<%=objRS("VisitID")%>" value="Edit"></td>
							        </TR>
							 <%end if %>
							<%objRS.MoveNext
							Loop%>
							</form >
					</table>

					<%	'Close and dereference database objects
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
					Set oConn = Nothing%>
					</td>
			</tr>
		</table>
	</body>

</html>

