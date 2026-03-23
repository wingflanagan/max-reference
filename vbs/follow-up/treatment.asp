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
					objCmd2.CommandText = "qpagePatientFUVisit"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "VID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("VID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					%>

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
						<tr><td><p>Visit Date: <font color="Red"><%=objRS2("VisitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td ><p>Physician: <font color="Red"><%=objRS2("FName")&" "&objRS2("LName")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">
				<%


	If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE FUVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					strSQL = strSQL & ", AntiRejMed = '"& Cstr(Request.Form("txtAntiRejMed")) & "'"
					strSQL = strSQL & ", DiscontImmunosuppres = '"& Cstr(Request.Form("txtDiscontImmunosuppres")) & "'"
					strSQL = strSQL & ", Immunosuppres = '"& Cstr(Request.Form("txtImmunosuppres")) & "'"

					strSQL = strSQL & ", Photopheresis = "&Cstr(Request.Form("txtPhotopheresis"))&" "
					strSQL = strSQL & ", Plasmapheresis = "&Cstr(Request.Form("txtPlasmapheresis"))&" "
					strSQL = strSQL & ", TLI = "&Cstr(Request.Form("txtTLI"))&" "

					strSQL = strSQL & ", FluVaccine = '"& Cstr(Request.Form("txtFluVaccine")) & "'"
					strSQL = strSQL & ", OtherBioVaccine = '"& Cstr(Request.Form("txtOtherBioVaccine")) & "'"
					strSQL = strSQL & ", BioAntiViral = '"& Cstr(Request.Form("txtBioAntiViral")) & "'"


					'Set the Where clause
					strSQL = strSQL & " Where (VisitID =" & Request.QueryString("VID")&") "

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
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From FUVisits Where VisitID="&Request.QueryString("VID")&" " , oConn, 1, 3%>


				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr><form action="treatment.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">

						<td width="25%"><p><font face="Arial Black">Immunosuppressive Information</font></p></td>
							<td  bgcolor="#dbdbdb">Were any medications given during the follow-up period for maintenance or anti-rejection?</td>
							<td ></td>

					</tr>
					<tr><td ></td>
						<td ><Select name="txtAntiRejMed">
											<Option <% If objRS("AntiRejMed")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("AntiRejMed")="Yes, same as previous validated report" Then Response.Write "Selected"%>>Yes, same as previous validated report
											<Option <% If objRS("AntiRejMed")="Yes, but different than previous validated report" Then Response.Write "Selected"%>>Yes, but different than previous validated report
											<Option <% If objRS("AntiRejMed")="Yes" Then Response.Write "Selected"%>>Yes
											<Option <% If objRS("AntiRejMed")="No" or objRS("AntiRejMed")="None given" Then Response.Write "Selected"%>>None given

									</Select>
							</td>
						<td ></td>
					</tr>

					<tr><td ></td>
						<td width="55%" bgcolor="#dbdbdb">If no maintenance medications are currently given, did the physician discontinue all immunosuppressive medications?</td>
						<td width="20%" ><input type=radio name=txtDiscontImmunosuppres value="Yes" <% If objRS("DiscontImmunosuppres")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtDiscontImmunosuppres value="No" <% If objRS("DiscontImmunosuppres")="No" Then Response.Write "CHECKED"%>> No
											</td>
					</TR>
					<tr></tr>
					<tr><td ></td>
						<td bgcolor="#dbdbdb">Did the patient participate in any clinical research protocol for immunosuppressive medications?</td>
						<td ><input type=radio name=txtImmunosuppres value="Yes" <% If objRS("Immunosuppres")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtImmunosuppres value="No" <% If objRS("Immunosuppres")="No" Then Response.Write "CHECKED"%>> No
											</td>
					</TR>

					</table>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td><p><font face="Arial Black">Biological/Anti-viral Therapy</font></p></td>
							<td colspan="2"><input type=radio name=txtBioAntiViral value=Yes <% If objRS("BioAntiViral")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtBioAntiViral value=No <% If objRS("BioAntiViral")="No" Then Response.Write "CHECKED"%>> No
										<input type=radio name=txtBioAntiViral value="Unknown/Cannot disclose" <% If objRS("BioAntiViral")="Unknown/Cannot disclose" Then Response.Write "CHECKED"%>> Unknown/Cannot disclose</td>


					</tr>
					<tr></tr>
					<tr><td width="25%"></td>
							<td width="25%" bgcolor="#dbdbdb">Flu Vaccine</td>
							<td width="50%"><input type=radio name=txtFluVaccine value=Yes <% If objRS("FluVaccine")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtFluVaccine value=No <% If objRS("FluVaccine")="No" Then Response.Write "CHECKED"%>> No</td>

					</tr>
					<tr></tr>
					<tr>	<td></td>
							<td bgcolor="#dbdbdb">Other</td>
							<td><input type=text name=txtOtherBioVaccine size=30 maxlength=50 value="<%=objRS("OtherBioVaccine")%>"></td>

					</tr>
					</table>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td width="25%"><p><font face="Arial Black">Other therapy</font></p></td>
							<td width="40%" bgcolor="#dbdbdb">Photopheresis</td>
							<td width="35%"><input type=radio name=txtPhotopheresis value=1 <% If objRS("Photopheresis")="True" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtPhotopheresis value=0 <% If objRS("Photopheresis")="False" Then Response.Write "CHECKED"%>> No</td>

					</tr>
					<tr></tr>
					<tr>	<td></td>
							<td bgcolor="#dbdbdb">Plasmapheresis</td>
							<td><input type=radio name=txtPlasmapheresis value=1 <% If objRS("Plasmapheresis")="True" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtPlasmapheresis value=0 <% If objRS("Plasmapheresis")="False" Then Response.Write "CHECKED"%>> No</td>

					</tr>
					<tr></tr>
					<tr>	<td></td>
							<td bgcolor="#dbdbdb">Total Lymphoid Irradiation(TLI)</td>
							<td><input type=radio name=txtTLI value=1 <% If objRS("TLI")="True" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtTLI value=0 <% If objRS("TLI")="False" Then Response.Write "CHECKED"%>> No</td>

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
					Set UserRS=Nothing

					If FullAccess then%>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>

							<td ><input type=submit name=btnSubmit value="Save"></form></td>

						</tr>
						</table>
					<%End If%>
					<br>


			<%


		'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing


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

