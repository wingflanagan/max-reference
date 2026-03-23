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
					Dim varLName
					Dim varFName
					Dim varU
					Dim oRS1
					Dim oRSNC
					Dim sqltext
					Dim objCmd
					Dim objParm
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Function newstr(str)
						newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
						End Function
						varLName = newstr(Request.Form("LastName"))
						varFName = Request.Form("FirstName")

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
					objParm.Value = Request.QueryString ("ID")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute

					%>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb">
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
					<%objRS.Close
					Set objRS = Nothing

					%>
					<% If Len(Request.Form("Action")) = 0 Then%>
					<p>Find a care provider to add</p>
					
					<Form Method="post" Action="addProvider.asp?ID=<%=Request.QueryString ("ID")%>&Referral=<%=Request.QueryString ("Referral")%>"  name=frmDisplay ID="Form1">
					
					<p> Enter Last Name: <Input Type="text" maxlength=50 Name="LastName" ID="Text2">
					Or/And First Name: <Input Type="text" maxlength=50 Name="FirstName" ID="Text3"></p>	
					<input type="hidden" name="Action" value="AddMD" ID="Hidden1">
					<p><Input  Type="submit" Value="Submit" ID="Submit1" NAME="Submit1">
					<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1"></p>
					</Form> 
					
					<%else%>
					<p>Response found</p>
					<%
					' When Last name and First name are specified
					If Len(varFName) > 0 And Len(varLName) > 0 Then

						Set oRS1=Server.CreateObject("ADODB.recordset")
						sqltext="Physicians "
						sqltext=sqltext & " Where (LName LIKE '" & varLName & "%' ) AND (FName LIKE '" & varFName & "%') order by LName, FName "

						oRS1.Open sqltext, oConn, 1, 3
						If oRS1.EOF then
							Response.Write "<FONT COLOR=red> No records were returned as a result of your search </FONT>"
						Else


						Response.Write "<Table Border=1>"
						Response.Write "<TH bgcolor=#dbdbdb>Physicians <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>NPI # <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>Specialty</TH><TH bgcolor=#dbdbdb>City</TH>"
						Do While not oRS1.EOF


							Response.Write "<TR><TD><a href=providers.asp?ID="&Request.QueryString ("ID")&"&Referral="&Request.QueryString ("Referral")&"&PhysID=" & oRS1 ("PhysicianID") & _
									"> "& oRS1 ("LName") & ", "& oRS1 ("FName") & "&nbsp;</a></TD>"

							Response.Write "<TD>" & oRS1 ("NPI") & "&nbsp;</TD>"
							Response.Write "<TD>" & oRS1 ("Specialty") & "&nbsp;</TD>"
							Response.Write "<TD>" & oRS1 ("City") & "&nbsp;</TD>"

							oRS1.MoveNext


						Loop
						Response.Write "</Table>"

						End If
						oRS1.Close
						Set oRS1=Nothing


					' When only Last name is specified
					ElseIf Len(varFName) = 0 And Len(varLName) > 0 Then
						Dim oRS2
						Set oRS2=Server.CreateObject("ADODB.recordset")
						sqltext="Physicians "
						sqltext=sqltext & " Where LName LIKE '" & varLName & "%' order by LName, FName "

						oRS2.Open sqltext, oConn, 1, 3
						If oRS2.EOF then
							Response.Write "<FONT COLOR=red> No records were returned as a result of your search </FONT>"
						Else


						Response.Write "<Table Border=1>"
						Response.Write "<TH bgcolor=#dbdbdb>Physicians <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>NPI # <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>Specialty</TH><TH bgcolor=#dbdbdb>City</TH>"
						Do While not oRS2.EOF

							Response.Write "<TR><TD><a href=providers.asp?ID="&Request.QueryString ("ID")&"&Referral="&Request.QueryString ("Referral")&"&PhysID=" & oRS2 ("PhysicianID") & _
									"> "& oRS2 ("LName") & ", "& oRS2 ("FName") & "&nbsp;</a></TD>"
							Response.Write "<TD>" & oRS2 ("NPI") & "&nbsp;</TD>"
							Response.Write "<TD>" & oRS2 ("Specialty") & "&nbsp;</TD>"
							Response.Write "<TD>" & oRS2 ("City") & "&nbsp;</TD>"


							oRS2.MoveNext

						Loop
						Response.Write "</Table>"

						End If
						oRS2.Close
						Set oRS2=Nothing


					' When only First name is specified
					ElseIf Len(varFName) > 0 And Len(varLName) = 0 Then
						Dim oRS3
						Set oRS3=Server.CreateObject("ADODB.recordset")
						sqltext="Physicians "
						sqltext=sqltext & " Where FName LIKE '" & varFName & "%' order by LName, FName "

						oRS3.Open sqltext, oConn, 1, 3
						If oRS3.EOF then
							Response.Write "<FONT COLOR=red> No records were returned as a result of your search </FONT>"
						Else


						Response.Write "<Table Border=1>"
						Response.Write "<TH bgcolor=#dbdbdb>Physicians <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>NPI # <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>Specialty</TH><TH bgcolor=#dbdbdb>City</TH>"
						Do While not oRS3.EOF


							Response.Write "<TR><TD><a href=providers.asp?ID="&Request.QueryString ("ID")&"&Referral="&Request.QueryString ("Referral")&"&PhysID=" & oRS3 ("PhysicianID") & _
									"> "& oRS3 ("LName") & ", "& oRS3 ("FName") & "&nbsp;</a></TD>"
							Response.Write "<TD>" & oRS3 ("NPI") & "&nbsp;</TD>"
							Response.Write "<TD>" & oRS3 ("Specialty") & "&nbsp;</TD>"
							Response.Write "<TD>" & oRS3 ("City") & "&nbsp;</TD>"


							oRS3.MoveNext

						Loop
						Response.Write "</Table>"

						End If
						oRS3.Close
						Set oRS3=Nothing
					End If
					
					%>
					
					<hr>
					<p>Add a new care provider<br>
					<form action="providers.asp?ID=<%=Request.QueryString ("ID")%>" method="post" name="frmAdd">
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
							<td bgcolor="#dbdbdb" colspan="3">Specialty</td>
						</tr>
						<tr>
							<td colspan="4"><input type=text name=txtAddress1 size=54  maxlength=250></td>
							<td ></td>
							<td colspan="3">
								<Select name=txtSpecialty >
											<Option>
											<Option>Anesthesiologist
											<Option>Cardiologist
											<Option>Endocrinologist
											<Option>Family Practice
											<Option>Gastroenterologist
											<Option>Hepatologist
											<Option>Internal Med
											<Option>Nephrologist
											<Option>Pulmonologist
											<Option>Surgeon
											<Option>Other
											<Option>Unknown
											</Select></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="4">Address2</td>
							<td></td>
							<td colspan="3" bgcolor="#dbdbdb">NPI</td>
						</tr>
						<tr>
							<td colspan="4"><input type=text name=txtAddress2 size=54  maxlength=250></td>
							<td ></td>
							<td colspan="3"><input type=text name=txtNPI size=12 maxlength=10 ID="Text1"></td>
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
								<input type="hidden" name="ID" value='<%=Request.QueryString ("ID")%>'>
								<input type="reset" value="Reset"></p>
					<p>
					</form>
					<%End If%>
					</p>
					</td>
			</tr>
		</table>
	</body>

</html>

