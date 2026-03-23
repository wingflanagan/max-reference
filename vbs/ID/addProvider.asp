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
			
			<tr>
				
				<td valign="top" width="597"><%
					Dim oConn
					Dim objRS
					Dim objCmd
					Dim objParm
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
					objParm.Value = Request.Form("ID")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute

					%>
					<table border="0" cellpadding="0" cellspacing="0" width="100%"  ID="Table3">
						<tr><td colspan="3" align=center><Font color="#191995" face="Arial Black" >INFECTIOUS DISEASE CLINIC</td></tr>
						<tr bgcolor="#dbdbdb" align="right">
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
					<%objRS.Close
					Set objRS = Nothing

					 Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select LName, FName, PhysicianID from Physicians order by LName, FName", oConn, 1, 3
					%>
					<form action="providers.asp?ID=<%=Request.Form("ID")%>" method=post name=frmDisplay>
					<input type=hidden name=Action value=AddExisting>

					<table>
					<tr>
					<td colspan=2><p>Select a care provider to add</p><br></td>
					</tr>
					<tr>
					<td>Physician Name</td>
					<td><select name=cboProviderID>
					<option></option>
					<%
					'Loop through the recordset adding each physician to the combo box
					Do While Not objRS.EOF
					%>
					<option value="<%=objRS("PhysicianID")%>">
					<%=objRS("LName")%>, <%=objRS("FName")%></option>
					<%
					objRS.MoveNext
					Loop

					'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					oConn.Close
					Set oConn = Nothing
					%>
					</select></td>
					</tr>
					<tr>
					<td height=60><input type=submit name=btnSubmit value=Submit>
								<input type=hidden name=ID value=<%=Request.Form("ID")%>>
					</td>
					</tr>
					</table>
					</form>
					<hr>
					<p>Add a new care provider for the patient<br>
					<form action="providers.asp?ID=<%=Request.Form("ID")%>" method="post" name="frmAdd">
					<input type="hidden" name="Action" value="AddNew">
					<table border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" width="28%">Last Name <font color="Red">*</font></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" colspan="2">First Name <font color="Red">*</font></td>
							<td  width="2%"></td>
							<td bgcolor="#dbdbdb" width="15%">Prefixe</td>
							<td  width="2%"></td>
							<td bgcolor="#dbdbdb" width="15%">UPIN</td>
						</tr>
						<tr>
							<td ><input type=text name=txtLName size=22 maxlength=50></td>
							<td ></td>
							<td colspan="2"><input type=text name=txtFName size=28 maxlength=50></td>
							<td></td>
							<td ><Select name=txtPrefixe >
											<Option>MD
											<Option>DO
											<Option>RN
											<Option>ARNP
											<Option>PA
											<Option>
											</Select></td>
							<td></td>
							<td ><input type=text name=txtUPIN size=10 maxlength=6></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="4">Address1</td>
							<td ></td>
							<td bgcolor="#dbdbdb" colspan="3">NPI</td>
						</tr>
						<tr>
							<td colspan="4"><input type=text name=txtAddress1 size=54  maxlength=250></td>
							<td ></td>
							<td colspan="3"><input type=text name=txtNPI size=15 maxlength=10></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="4">Address2</td>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="3">Specialty</td>

						</tr>
						<tr>
							<td colspan="4"><input type=text name=txtAddress2 size=54  maxlength=250></td>
							<td ></td>
							<td colspan="3">
								<Select name=txtSpecialty >
											<Option>
											<Option>Nephrologist
											<Option>Hepatologist
											<Option>Surgeon
											<Option>Gastroenterologist
											<Option>Gynecologist
											<Option>Endocrinologist
											<Option>Anesthesiologist
											<Option>Internal Med
											<Option>Family Practice
											<Option>Other
											<Option>Unknown
											</Select></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb">City</td>
							<td ></td>
							<td  bgcolor="#dbdbdb"  width="18%">State</td>
							<td  bgcolor="#dbdbdb"  width="18%">Zip/Postal Code</td>
							<td ></td>
							<td bgcolor="#dbdbdb"  colspan="3">Country</td>
						</tr>
						<tr>
							<td ><input type=text name=txtCity size=22  maxlength=50></td>
							<td ></td>
							<td ><input type=text name=txtState size=13 maxlength=50></td>
							<td ><input type=text name=txtZip size=13 maxlength=10></td>
							<td ></td>
							<td  colspan="3"><input type=text name=txtCountry size=25  maxlength=50 value=US></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Phone</td>
							<td ></td>
							<td  bgcolor="#dbdbdb">Fax</td>
							<td  bgcolor="#dbdbdb"  colspan="5">Email</td>
						</tr>
						<tr>
							<td ><input type=text name=txtPhone size=22 maxlength=17></td>
							<td ></td>
							<td ><input type=text name=txtFax size=13 maxlength=17></td>
							<td   colspan="5"><input type=text name=txtEmail size=42 maxlength=50></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="8">Comments</td>

						</tr>
						<tr>
							<td colspan="8"><input type=text name=txtComments size=83  maxlength=250></td>
						</tr>
				</table>
					<hr color="#191995">
					</p>
					<p height="60"><input type="submit" name="btnSubmit" value="Submit">
								<input type="hidden" name="ID" value='<%=Request.Form("ID")%>'>
								<input type="reset" value="Reset"></p>
					<p>
					</form>
					</p>
					</td>
			</tr>
		</table>
	</body>

</html>

