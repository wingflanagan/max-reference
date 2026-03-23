<%Option Explicit%>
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

				<td valign="top" width="597">
					<%

					Dim objRS
					Dim objConn
					Dim strInsert
					Dim strValues
					Dim strSQL
					Dim objCmd
					Dim adCmdText
					Dim blnFirstParameter
					Dim oConn
					Dim objRS3
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


' ***************************************************************************************************************
' *  If a new physician is added from addPhysician.asp file, display the form to be updated
' ***************************************************************************************************************


		If Request.Form("Action") = "AddNew" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into Physicians (LName, FName"
					strValues = "Values ('" &CStr(newstr(Request.Form("txtLName"))) & _
								"','" &CStr(Request.Form("txtFName") )&"'"

					'Add the value if present
					If Len(Request.Form("txtPrefixe"))>0 Then
					strInsert = strInsert & ", Prefixe"
					strValues = strValues &", '"& Cstr(Request.Form("txtPrefixe")) & "'"
					End If

					strInsert = strInsert & ", UPIN"
					strValues = strValues &", '*****'"

					'Add the value if present
					If Len(Request.Form("txtNPI"))>0 Then
					strInsert = strInsert & ", NPI"
					strValues = strValues &", '"& Cstr(Request.Form("txtNPI")) & "'"
					End If


					'Add the value if present
					If Len(Request.Form("txtAddress1"))>0 Then
					strInsert = strInsert & ", Address1"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtAddress1"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAddress2"))>0 Then
					strInsert = strInsert & ", Address2"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtAddress2"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtPhone"))>0 Then
					strInsert = strInsert & ", Phone"
					strValues = strValues &", '"& Cstr(Request.Form("txtPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtEmail"))>0 Then
					strInsert = strInsert & ", Email"
					strValues = strValues &", '"& Cstr(Request.Form("txtEmail")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtSpecialty"))>0 Then
					strInsert = strInsert & ", Specialty"
					strValues = strValues &", '"& Cstr(Request.Form("txtSpecialty")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtComments"))>0 Then
					strInsert = strInsert & ", Comments"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtComments"))) & "'"
					End If

					If Request.Form("txtCareEverywhere") = 1 Then
					strInsert = strInsert & ", CareEverywhere"
					strValues = strValues &", 1 "
					Else
					strInsert = strInsert & ", CareEverywhere"
					strValues = strValues &", 0  "
					End If

					'Add the value if present
					If Len(Request.Form("txtCity"))>0 Then
					strInsert = strInsert & ", City"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtCity"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtFax"))>0 Then
					strInsert = strInsert & ", Fax"
					strValues = strValues &", '"& Cstr(Request.Form("txtFax")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtState"))>0 Then
					strInsert = strInsert & ", State"
					strValues = strValues &", '"& Cstr(Request.Form("txtState")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtZip"))>0 Then
					strInsert = strInsert & ", Zip"
					strValues = strValues &", '"& Cstr(Request.Form("txtZip")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCountry"))>0 Then
					strInsert = strInsert & ", Country"
					strValues = strValues &", '"& Cstr(Request.Form("txtCountry")) & "'"
					End If

					'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = objConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					Dim maxnum
					'Get autonumber field value of record just inserted
					strSQL="SELECT Max(PhysicianID) AS maxnum FROM Physicians"
					Set objRS3 = objConn.Execute(strSQL)
					maxnum = objRS3("maxnum").Value

					'Close and dereference database objects
					Set objCmd = Nothing

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					'Set the SQL string
					Set objRS= Server.CreateObject("ADODB.recordset")
					strSQL = "Select * from Physicians Where PhysicianID =" &maxnum&" "
					'Open the recordset getting the physician details
					objRS.Open strSQL, oConn, 1, 3%>
					<p>Physician information</p>
					<form action="physician.asp?ID=<%=objRS("PhysicianID")%>" method="post" name="frmUpdate">
					<Input type="hidden" name="Action" value="UpdatePhy">

					<table border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" width="28%">Last Name <font color="Red">*</font></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" colspan="2">First Name <font color="Red">*</font></td>
							<td  width="2%"></td>
							<td bgcolor="#dbdbdb" width="15%">Degree</td>

						</tr>
						<tr>
							<td ><input type=text name=txtLName size=22 maxlength=50
									value="<%=objRS("LName")%>"></td>
							<td ></td>
							<td colspan="2"><input type=text name=txtFName size=28 maxlength=50
									value="<%=objRS("FName")%>"></td>
							<td></td>
							<td ><Select name=txtPrefixe >
											<Option <% If objRS("Prefixe")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Prefixe")="MD" Then Response.Write "Selected"%>>MD
											<Option <% If objRS("Prefixe")="DO" Then Response.Write "Selected"%>>DO
											<Option <% If objRS("Prefixe")="MD, PhD" Then Response.Write "Selected"%>>MD, PhD
											<Option <% If objRS("Prefixe")="RN" Then Response.Write "Selected"%>>RN
											<Option <% If objRS("Prefixe")="ARNP" Then Response.Write "Selected"%>>ARNP
											<Option <% If objRS("Prefixe")="PA" Then Response.Write "Selected"%>>PA
											</Select></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="4">Address1</td>
							<td ></td>
							<td bgcolor="#dbdbdb" >NPI</td>
						</tr>
						<tr>
							<td colspan="4"><textarea cols=46 rows=1 name=txtAddress1><%=objRS("Address1")%></textarea></td>
							<td ></td>
							<td ><input type=text name=txtNPI size=10 maxlength=10
									value=<%=objRS("NPI")%>></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="4">Address2</td>
							<td></td>
							<td bgcolor="#dbdbdb" >Specialty</td>
						</tr>
						<tr>
							<td colspan="4"><textarea rows=1 name=txtAddress2 cols=46><%=objRS("Address2")%></textarea></td>
							<td ></td>
							<td >
								<Select name=txtSpecialty >
											<Option <% If objRS("Specialty")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Specialty")="Anesthesiologist" Then Response.Write "Selected"%>>Anesthesiologist
											<Option <% If objRS("Specialty")="Cardiologist" Then Response.Write "Selected"%>>Cardiologist
											<Option <% If objRS("Specialty")="Clinical Psychology" Then Response.Write "Selected"%>>Clinical Psychology
											<Option <% If objRS("Specialty")="Dermatology" Then Response.Write "Selected"%>>Dermatology
											<Option <% If objRS("Specialty")="Endocrinologist" Then Response.Write "Selected"%>>Endocrinologist
											<Option <% If objRS("Specialty")="Family Practice" Then Response.Write "Selected"%>>Family Practice
											<Option <% If objRS("Specialty")="Gastroenterologist" Then Response.Write "Selected"%>>Gastroenterologist
											<Option <% If objRS("Specialty")="Gynecologist" Then Response.Write "Selected"%>>Gynecologist
											<Option <% If objRS("Specialty")="Hepatologist" Then Response.Write "Selected"%>>Hepatologist
											<Option <% If objRS("Specialty")="Internal Med" Then Response.Write "Selected"%>>Internal Med
											<Option <% If objRS("Specialty")="Nephrologist" Then Response.Write "Selected"%>>Nephrologist
											<Option <% If objRS("Specialty")="Oncology" Then Response.Write "Selected"%>>Oncology
											<Option <% If objRS("Specialty")="Ophthalmologist" Then Response.Write "Selected"%>>Ophthalmologist
											<Option <% If objRS("Specialty")="Pulmonologist" Then Response.Write "Selected"%>>Pulmonologist
											<Option <% If objRS("Specialty")="Rheumatologist" Then Response.Write "Selected"%>>Rheumatologist
											<Option <% If objRS("Specialty")="Surgeon" Then Response.Write "Selected"%>>Surgeon
											<Option <% If objRS("Specialty")="Urologist" Then Response.Write "Selected"%>>Urologist
											<Option <% If objRS("Specialty")="Other" Then Response.Write "Selected"%>>Other
											<Option <% If objRS("Specialty")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb">City</td>
							<td ></td>
							<td  bgcolor="#dbdbdb"  width="18%">State</td>
							<td  bgcolor="#dbdbdb"  width="18%">Zip/Postal Code</td>
							<td ></td>
							<td bgcolor="#dbdbdb"  >Country</td>
						</tr>
						<tr>
							<td ><input type=text name=txtCity size=22 maxlength=50
									value='<%=objRS("City")%>'></td>
							<td ></td>
							<td ><input type=text name=txtState size=13 maxlength=50
									value='<%=objRS("State")%>'></td>
							<td ><input type=text name=txtZip size=13 maxlength=10
									value='<%=objRS("Zip")%>'></td>
							<td ></td>
							<td  ><input type=text name=txtCountry size=25 maxlength=50
									value='<%=objRS("Country")%>'></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Phone</td>
							<td ></td>
							<td  bgcolor="#dbdbdb">Fax</td>
							<td  bgcolor="#dbdbdb"  colspan="3">Email</td>
						</tr>
						<tr>
							<td ><input type=text name=txtPhone size=22 maxlength=50
									value='<%=objRS("Phone")%>'></td>
							<td ></td>
							<td ><input type=text name=txtFax size=13 maxlength=50
									value='<%=objRS("Fax")%>'></td>
							<td   colspan="3"><input type=text name=txtEmail size=42 maxlength=50
									value='<%=objRS("Email")%>'></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="5">Comments</td>
							<td bgcolor="#dbdbdb">Use CareEverywhere</td>

						</tr>
						<tr>
							<td colspan="5"><input type=text name=txtComments size=83 maxlength=250
									value='<%=objRS("Comments")%>'></td>
							<td><input type=checkbox name="txtCareEverywhere" value=1 <%if objRS("CareEverywhere") then Response.Write "CHECKED"%>></td>
						</tr>
				</table>



					<p height=60><Input type=submit name=btnSubmit value=Submit>
								<Input Type="reset" Value="Reset">
								 <Input type="hidden" name="ID" value=<%=objRS("PhysicianID")%>>
						</p>

					</Form>

					<%
					'Close and dereference database objects
					objRS3.Close
					Set objRS3 = Nothing
					objRS.Close
					Set objRS = Nothing
					oConn.Close
					Set oConn = Nothing
					objConn.Close
					Set objConn = Nothing


Else
		' ***************************************************************************************************************
		' *  If an update physician was requested from physician.asp file, display the form to be updated
		' ***************************************************************************************************************
		If Request.Form("Action") = "UpdatePhy" Then
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strSQL = "UPDATE Physicians SET"

					'Set the first parameter flag to true
					blnFirstParameter = True

					'Add the value to the SQL string
					strSQL = strSQL & " LName = '" &Cstr(newstr(Request.Form("txtLName"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " FName = '"
					Else
					strSQL = strSQL & ", FName = '"
					End If
					strSQL = strSQL &	 Cstr(Request.Form("txtFName")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Prefixe = '"
					Else
					strSQL = strSQL & ", Prefixe = '"
					End If
					strSQL = strSQL &	Cstr(Request.Form("txtPrefixe")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False



					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " NPI = '"
					Else
					strSQL = strSQL & ", NPI = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtNPI")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False


					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Address1 = '"
					Else
					strSQL = strSQL & ", Address1 = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtAddress1")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Address2 = '"
					Else
					strSQL = strSQL & ", Address2 = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtAddress2")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Specialty = '"
					Else
					strSQL = strSQL & ", Specialty = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtSpecialty")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Phone = '"
					Else
					strSQL = strSQL & ", Phone = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtPhone")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " City = '"
					Else
					strSQL = strSQL & ", City = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtCity")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Fax = '"
					Else
					strSQL = strSQL & ", Fax = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtFax")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " State = '"
					Else
					strSQL = strSQL & ", State = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtState")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Zip = '"
					Else
					strSQL = strSQL & ", Zip = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtZip")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Email = '"
					Else
					strSQL = strSQL & ", Email = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtEmail")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Country = '"
					Else
					strSQL = strSQL & ", Country = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtCountry")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Comments = '"
					Else
					strSQL = strSQL & ", Comments = '"
					End If
					strSQL = strSQL &Cstr(newstr(Request.Form("txtComments"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " CareEverywhere = "
					Else
					strSQL = strSQL & ", CareEverywhere = "
					End If
					If Request.Form("txtCareEverywhere") = 1 Then
					strSQL = strSQL & " 1 "
					Else
					strSQL = strSQL & " 0 "
					End If

					'Set the Where clause
					strSQL = strSQL & " Where PhysicianID =" & Request.Form("ID") &" "

					'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = objConn
					objCmd.CommandText = strSQL
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Close and dereference database objects
					Set objCmd = Nothing
					objConn.Close
					Set objConn = Nothing
		ENd If
' ***************************************************************************************************************
' *  display the form to be updated
' ***************************************************************************************************************

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					'Set the SQL string
					Set objRS= Server.CreateObject("ADODB.recordset")
					strSQL = "Select * from Physicians Where PhysicianID =" & Request.QueryString ("ID") &" "
					'Open the recordset getting the physician details
					objRS.Open strSQL, oConn, 1, 3%>
					<p>Physician information</p>
					<form action="physician.asp?ID=<%=Request.QueryString ("ID")%>" method="post" name="frmUpdate">
					<Input type="hidden" name="Action" value="UpdatePhy">

					<table border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" width="28%">Last Name <font color="Red">*</font></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" colspan="2">First Name <font color="Red">*</font></td>
							<td  width="2%"></td>
							<td bgcolor="#dbdbdb" width="15%">Degree</td>

						</tr>
						<tr>
							<td ><input type=text name=txtLName size=22 maxlength=50
									value="<%=objRS("LName")%>"></td>
							<td ></td>
							<td colspan="2"><input type=text name=txtFName size=28 maxlength=50
									value="<%=objRS("FName")%>"></td>
							<td></td>
							<td ><Select name=txtPrefixe >
											<Option <% If objRS("Prefixe")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Prefixe")="MD" Then Response.Write "Selected"%>>MD
											<Option <% If objRS("Prefixe")="DO" Then Response.Write "Selected"%>>DO
											<Option <% If objRS("Prefixe")="MD, PhD" Then Response.Write "Selected"%>>MD, PhD
											<Option <% If objRS("Prefixe")="RN" Then Response.Write "Selected"%>>RN
											<Option <% If objRS("Prefixe")="ARNP" Then Response.Write "Selected"%>>ARNP
											<Option <% If objRS("Prefixe")="PA" Then Response.Write "Selected"%>>PA
											</Select></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="4">Address1</td>
							<td ></td>
							<td bgcolor="#dbdbdb" >NPI</td>
						</tr>
						<tr>
							<td colspan="4"><textarea cols=46 rows=1 name=txtAddress1><%=objRS("Address1")%></textarea></td>
							<td ></td>
							<td ><input type=text name=txtNPI size=10 maxlength=10
									value=<%=objRS("NPI")%>></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="4">Address2</td>
							<td></td>
							<td bgcolor="#dbdbdb" >Specialty</td>
						</tr>
						<tr>
							<td colspan="4"><textarea rows=1 name=txtAddress2 cols=46><%=objRS("Address2")%></textarea></td>
							<td ></td>
							<td >
								<Select name=txtSpecialty >
											<Option <% If objRS("Specialty")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Specialty")="Anesthesiologist" Then Response.Write "Selected"%>>Anesthesiologist
											<Option <% If objRS("Specialty")="Cardiologist" Then Response.Write "Selected"%>>Cardiologist
											<Option <% If objRS("Specialty")="Clinical Psychology" Then Response.Write "Selected"%>>Clinical Psychology
											<Option <% If objRS("Specialty")="Dermatology" Then Response.Write "Selected"%>>Dermatology
											<Option <% If objRS("Specialty")="Endocrinologist" Then Response.Write "Selected"%>>Endocrinologist
											<Option <% If objRS("Specialty")="Family Practice" Then Response.Write "Selected"%>>Family Practice
											<Option <% If objRS("Specialty")="Gastroenterologist" Then Response.Write "Selected"%>>Gastroenterologist
											<Option <% If objRS("Specialty")="Gynecologist" Then Response.Write "Selected"%>>Gynecologist
											<Option <% If objRS("Specialty")="Hepatologist" Then Response.Write "Selected"%>>Hepatologist
											<Option <% If objRS("Specialty")="Internal Med" Then Response.Write "Selected"%>>Internal Med
											<Option <% If objRS("Specialty")="Nephrologist" Then Response.Write "Selected"%>>Nephrologist
											<Option <% If objRS("Specialty")="Oncology" Then Response.Write "Selected"%>>Oncology
											<Option <% If objRS("Specialty")="Ophthalmologist" Then Response.Write "Selected"%>>Ophthalmologist
											<Option <% If objRS("Specialty")="Pulmonologist" Then Response.Write "Selected"%>>Pulmonologist
											<Option <% If objRS("Specialty")="Rheumatologist" Then Response.Write "Selected"%>>Rheumatologist
											<Option <% If objRS("Specialty")="Surgeon" Then Response.Write "Selected"%>>Surgeon
											<Option <% If objRS("Specialty")="Urologist" Then Response.Write "Selected"%>>Urologist
											<Option <% If objRS("Specialty")="Other" Then Response.Write "Selected"%>>Other
											<Option <% If objRS("Specialty")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb">City</td>
							<td ></td>
							<td  bgcolor="#dbdbdb"  width="18%">State</td>
							<td  bgcolor="#dbdbdb"  width="18%">Zip/Postal Code</td>
							<td ></td>
							<td bgcolor="#dbdbdb"  >Country</td>
						</tr>
						<tr>
							<td ><input type=text name=txtCity size=22 maxlength=50
									value='<%=objRS("City")%>'></td>
							<td ></td>
							<td ><input type=text name=txtState size=13 maxlength=50
									value='<%=objRS("State")%>'></td>
							<td ><input type=text name=txtZip size=13 maxlength=10
									value='<%=objRS("Zip")%>'></td>
							<td ></td>
							<td  ><input type=text name=txtCountry size=25 maxlength=50
									value='<%=objRS("Country")%>'></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Phone</td>
							<td ></td>
							<td  bgcolor="#dbdbdb">Fax</td>
							<td  bgcolor="#dbdbdb"  colspan="3">Email</td>
						</tr>
						<tr>
							<td ><input type=text name=txtPhone size=22 maxlength=50
									value='<%=objRS("Phone")%>'></td>
							<td ></td>
							<td ><input type=text name=txtFax size=13 maxlength=50
									value='<%=objRS("Fax")%>'></td>
							<td   colspan="3"><input type=text name=txtEmail size=42 maxlength=50
									value='<%=objRS("Email")%>'></td>
						</tr>

						<tr>
							<td bgcolor="#dbdbdb" colspan="5">Comments</td>
							<td bgcolor="#dbdbdb">Use CareEverywhere</td>

						</tr>
						<tr>
							<td colspan="5"><input type=text name=txtComments size=83 maxlength=250
									value='<%=objRS("Comments")%>'></td>
							<td><input type=checkbox name="txtCareEverywhere" value=1 <%if objRS("CareEverywhere") then Response.Write "CHECKED"%>></td>
						</tr>
				</table>

				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing

					If FullAccess then%>
						<p height=60><Input type=submit name=btnSubmit value=Submit>
						<Input Type="reset" Value="Reset">
						<Input type="hidden" name="ID" value=<%=Request.QueryString ("ID")%>>
						</p>
						<%If Request.Form("Action") = "AddNew" Or Request.Form("Action") = "UpdatePhy" Then Response.Write "<font color=purple><b>Save Successful!</b></font>"
					End If%>
					</Form>

					<%
					'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					oConn.Close
					Set oConn = Nothing

	End If %>
					</p>
					</td>
			</tr>
		</table>
	</body>

</html>

