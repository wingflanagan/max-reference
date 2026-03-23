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
				
				<td valign="top" width="597">
					<%
					Dim strSQL
					Dim strSQL1

' ***************************************************************************************************************
' *  If an Update was requested from emergency.asp file, display the form to be updated
' ***************************************************************************************************************
					If Request.Form("Action") = "Update" Then

					Dim objRS1
					Dim oConn
					Dim objCmd
					Dim objParm
					Dim objRS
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
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qpagePatientInfo"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("ID")
					objCmd.Parameters.Append objParm

					Set objRS1 = objCmd.Execute

					'Set the SQL string
					Set objRS= Server.CreateObject("ADODB.recordset")
					strSQL = "Select * from EmergencyContacts Where EmergID =" & Request.Form ("RecordID") &" "
					'Open the recordset getting the patient details
					objRS.Open strSQL, oConn, 1, 3%>

					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS1("LastName")%>, <%=objRS1("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS1("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS1("HospitalNum")%>  DOB: <%=objRS1("DOB")%></b></Font></td>
							</tr>
					</table>
					<form action="emergency.asp?ID=<%=Request.Form("ID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					 <input type="hidden" name="ID" value=<%=Request.Form ("ID")%>>
					<input type="hidden" name="RecordID" value=<%=Request.Form ("RecordID")%>>

					<table border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" >Last Name <font color="Red">*</font></td>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2">First Name <font color="Red">*</font></td>
							<td ></td>
							<td bgcolor="#dbdbdb">Middle Name</td>
						</tr>
						<tr>
							<td ><input type=text name=txtLName size=22 maxlength=50
									value="<%=objRS("LastName")%>"></td>
							<td ></td>
							<td colspan="2"><input type=text name=txtFName size=22 maxlength=50
									value="<%=objRS("FirstName")%>"></td>
							<td></td>
							<td ><input type=text name=txtMName size=15 maxlength=50
									value="<%=objRS("MiddleName")%>"></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Relationship to Patient</td>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2">Address</td>
							<td ></td>
							<td bgcolor="#dbdbdb">Home Phone</td>
						</tr>
						<tr>
							<td ><Select name=txtRelation >
											<Option <% If objRS("Relationship")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Relationship")="Parent" Then Response.Write "Selected"%>>Parent
											<Option <% If objRS("Relationship")="Child" Then Response.Write "Selected"%>>Child
											<Option <% If objRS("Relationship")="Identical Twin" Then Response.Write "Selected"%>>Identical Twin
											<Option <% If objRS("Relationship")="Full Sibling" Then Response.Write "Selected"%>>Full Sibling
											<Option <% If objRS("Relationship")="Half Sibling" Then Response.Write "Selected"%>>Half Sibling
											<Option <% If objRS("Relationship")="Other Relative" Then Response.Write "Selected"%>>Other Relative
											<Option <% If objRS("Relationship")="Spouse" Then Response.Write "Selected"%>>Spouse
											<Option <% If objRS("Relationship")="Significant Other" Then Response.Write "Selected"%>>Significant Other
											<Option <% If objRS("Relationship")="Friend" Then Response.Write "Selected"%>>Friend
											<Option <% If objRS("Relationship")="Domestic Partner" Then Response.Write "Selected"%>>Domestic Partner
											<Option <% If objRS("Relationship")="Guarantor" Then Response.Write "Selected"%>>Guarantor
											<Option <% If objRS("Relationship")="Legal next of kin" Then Response.Write "Selected"%>>Legal next of kin
											<Option <% If objRS("Relationship")="Legal guardian" Then Response.Write "Selected"%>>Legal guardian
											<Option <% If objRS("Relationship")="Person to notify" Then Response.Write "Selected"%>>Person to notify
											<Option <% If objRS("Relationship")="Other" Then Response.Write "Selected"%>>Other
											</Select>
									</td>
							<td ></td>
							<td colspan="2"><textarea name=txtAddress cols=22><%=objRS("Address")%></textarea></td>
							<td ></td>
							<td><input type=text name=txtHPhone size=15 maxlength=17
									value="<%=objRS("HomePhone")%>"></td>
						</tr>
				  		<tr>
							<td bgcolor="#dbdbdb">Comments</td>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2">City</td>
							<td ></td>
							<td bgcolor="#dbdbdb">Work Phone</td>
						</tr>

						<tr>
							<td rowspan="2"><textarea rows=2 cols=17 name=txtComments><%=objRS("Comments")%></textarea></td>
							<td ></td>
							<td colspan="2"><input type=text name=txtCity size=21 maxlength=50
									value="<%=objRS("City")%>"></td>
							<td></td>
							<td><input type=text name=txtWPhone size=15 maxlength=23
									value="<%=objRS("WorkPhone")%>"></td>
						</tr>
						<tr>
							<td ></td>
							<td  bgcolor="#dbdbdb">State</td>
							<td  bgcolor="#dbdbdb">Zip/Postal Code</td>
							<td ></td>
							<td  bgcolor="#dbdbdb">Cell Phone</td>
						</tr>
						<tr>
							<td width="29%"></td>
							<td width="2%"></td>
							<td width="20%"><input type=text name=txtState size=8 maxlength=50
									value="<%=objRS("State")%>"></td>
							<td width="20%"><input type=text name=txtZip size=11 maxlength=10
									value="<%=objRS("Zip")%>"></td>
							<td width="2%"></td>
							<td width="27%"><input type=text name=txtOPhone size=15 maxlength=17
									value="<%=objRS("OtherPhone")%>"></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >Priority Order</td>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2">Country</td>
							<td ></td>
							<td  bgcolor="#dbdbdb">Email</td>
						</tr>
						<tr>
							<td ><input type=text name=txtPriorityNumber size=5 
									value="<%=objRS("PriorityNumber")%>"></td>
							<td></td>
							<td colspan="2"><input type=text name=txtCountry size=20 maxlength=50
									value="<%=objRS("Country")%>"></td>
							<td ></td>
							<td ><input type=text name="txtEmail" size=15 maxlength=50
									value="<%=objRS("Email")%>" ID="Text1"></td>
						</tr>
				</table>
					<hr color="#191995" >

					<p height=60><Input type=submit name=btnSubmit value=Submit>
								<Input Type="reset" Value="Reset"></p>
					</Form>

					<%
					'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					objRS1.Close
					Set objRS1 = Nothing
					Set strSQL=Nothing
					Set strSQL1=Nothing
					oConn.Close
					Set oConn = Nothing


					End If %>
					</p>
					</td>
			</tr>
		</table>
	</body>

</html>

