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

' ***************************************************************************************************************
' *  If an Update was requested from providers.asp file, display the form to be updated
' ***************************************************************************************************************
					If Request.Form("Action") = "UpdatePhy" Then

					Dim objRS
					Dim oConn
					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					'Set the SQL string
					Set objRS= Server.CreateObject("ADODB.recordset")
					strSQL = "Select * from Physicians Where PhysicianID =" & Request.Form ("PhyID") &" "
					'Open the recordset getting the patient details
					objRS.Open strSQL, oConn, 1, 3%>
					<p>Care Provider to be updated</p>
					<form action="providers.asp?ID=<%=Request.Form("ID")%>" method="post" name="frmUpdate">
					<Input type="hidden" name="Action" value="UpdatePhy">

					<table border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" width="28%">Last Name <font color="Red">*</font></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" colspan="2">First Name <font color="Red">*</font></td>
							<td  width="2%"></td>
							<td bgcolor="#dbdbdb" width="15%">Prefixe</td>
							<td  width="2%"></td>
							<td bgcolor="#dbdbdb" width="15%">UPIN <font color="Red">*</font></td>
						</tr>
						<tr>
							<td ><input type=text name=txtLName size=22 maxlength=50
									value=<%=objRS("LName")%>></td>
							<td ></td>
							<td colspan="2"><input type=text name=txtFName size=28 maxlength=50
									value=<%=objRS("FName")%>></td>
							<td></td>
							<td ><Select name=txtPrefixe >
											<Option <% If objRS("Prefixe")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Prefixe")="MD" Then Response.Write "Selected"%>>MD
											<Option <% If objRS("Prefixe")="DO" Then Response.Write "Selected"%>>DO
											<Option <% If objRS("Prefixe")="RN" Then Response.Write "Selected"%>>RN
											<Option <% If objRS("Prefixe")="ARNP" Then Response.Write "Selected"%>>ARNP
											<Option <% If objRS("Prefixe")="PA" Then Response.Write "Selected"%>>PA
											</Select></td>
							<td></td>
							<td ><input type=text name=txtUPIN size=10 maxlength=6
									value=<%=objRS("UPIN")%>></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="4">Address1</td>
							<td ></td>
							<td bgcolor="#dbdbdb" colspan="3">Specialty</td>
						</tr>
						<tr>
							<td colspan="4"><textarea cols=46 rows=1 name=txtAddress1><%=objRS("Address1")%></textarea></td>
							<td ></td>
							<td colspan="3">
								<Select name=txtSpecialty >
											<Option <% If objRS("Specialty")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Specialty")="Nephrologist" Then Response.Write "Selected"%>>Nephrologist
											<Option <% If objRS("Specialty")="Hepatologist" Then Response.Write "Selected"%>>Hepatologist
											<Option <% If objRS("Specialty")="Surgeon" Then Response.Write "Selected"%>>Surgeon
											<Option <% If objRS("Specialty")="Gastroenterologist" Then Response.Write "Selected"%>>Gastroenterologist
											<Option <% If objRS("Specialty")="Endocrinologist" Then Response.Write "Selected"%>>Endocrinologist
											<Option <% If objRS("Specialty")="Anesthesiologist" Then Response.Write "Selected"%>>Anesthesiologist
											<Option <% If objRS("Specialty")="Internal Med" Then Response.Write "Selected"%>>Internal Med
											<Option <% If objRS("Specialty")="Family Practice" Then Response.Write "Selected"%>>Family Practice
											<Option <% If objRS("Specialty")="Other" Then Response.Write "Selected"%>>Other
											<Option <% If objRS("Specialty")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="4">Address2</td>
							<td></td>
							<td ></td>
							<td ></td>
							<td ></td>
						</tr>
						<tr>
							<td colspan="4"><textarea rows=1 name=txtAddress2 cols=46><%=objRS("Address2")%></textarea></td>
							<td ></td>
							<td ></td>
							<td ></td>
							<td ></td>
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
							<td ><input type=text name=txtCity size=22 maxlength=50
									value=<%=objRS("City")%>></td>
							<td ></td>
							<td ><input type=text name=txtState size=13 maxlength=50
									value=<%=objRS("State")%>></td>
							<td ><input type=text name=txtZip size=13 maxlength=10
									value=<%=objRS("Zip")%>></td>
							<td ></td>
							<td  colspan="3"><input type=text name=txtCountry size=25 maxlength=50
									value=<%=objRS("Country")%>></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Phone</td>
							<td ></td>
							<td  bgcolor="#dbdbdb">Fax</td>
							<td  bgcolor="#dbdbdb"  colspan="5">Email</td>
						</tr>
						<tr>
							<td ><input type=text name=txtPhone size=22 maxlength=17
									value=<%=objRS("Phone")%>></td>
							<td ></td>
							<td ><input type=text name=txtFax size=13 maxlength=17
									value=<%=objRS("Fax")%>></td>
							<td   colspan="5"><input type=text name=txtEmail size=42 maxlength=50
									value=<%=objRS("Email")%>></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="8">Comments</td>

						</tr>
						<tr>
							<td colspan="8"><input type=text name=txtComments size=83 maxlength=250
									value=<%=objRS("Comments")%>></td>
						</tr>
				</table>
					<p height=60><Input type=submit name=btnSubmit value=Submit>
								<Input Type="reset" Value="Reset">
								 <Input type="hidden" name="ID" value=<%=Request.Form ("ID")%>>
								<Input type="hidden" name="PhyID" value=<%=Request.Form ("PhyID")%>></p>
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

