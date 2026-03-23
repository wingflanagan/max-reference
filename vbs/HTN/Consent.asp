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
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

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
								<b><%If objRS2("RenalPatient")=True then response.Write "Hypertension Patient"%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
			<%


' *******************************************************************************************************
' * Step1: Display the Med History data of a selected patient
' *******************************************************************************************************
			
			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE HTNInitial SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", Consented = '" &Cstr(Request.Form("txtConsented")) & "'"
					strSQL = strSQL & ", ConsentInComputer = '" &Cstr(Request.Form("txtConsentInComputer")) & "'"
					strSQL = strSQL & ", ConsentFutureResearch = '"& Cstr(Request.Form("txtConsentFutureResearch")) & "'"
					If Len(Request.Form("txtConsentDate"))>0 then
					strSQL = strSQL & ", ConsentDate = '" &Cstr(Request.Form("txtConsentDate")) & "'"
					Else
					strSQL = strSQL & ", ConsentDate = Null "
					End If
					strSQL = strSQL & ", ConsentComment = '"& Cstr(Request.Form("txtConsentComment")) & "'"
					
					

					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "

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
					objRS.Open "Select * from HTNInitial Where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3
					
					%>
			
						<form action="consent.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
								<td width="12%"><font face="Arial Black">Consent</font></td>
								<td bgcolor="#dbdbdb">1. Is Patient consented? <font color="Red">*</font></td>
								<td><input type=radio name=txtConsented value=1 <% If objRS("Consented")="True" Then Response.Write "CHECKED"%> ID="Radio3"> Yes
									<input type=radio name=txtConsented value=0 <% If objRS("Consented")="False" Then Response.Write "CHECKED"%> ID="Radio4"> No
									Date of Consent<font color="Red">*</font>: <input type=text name=txtConsentDate onBlur="validate_date(this,'Consent Date')" maxlength=10 size=10 value=<%=objRS("ConsentDate")%> ></td> 

						</tr>
						<tr></tr>
						<tr>
								<td></td>
								<td width="38%" bgcolor="#dbdbdb">2. Enter info into computer database?</td>
								<td width="50%"><input type=radio name=txtConsentInComputer value=1 <% If objRS("ConsentInComputer")="True" Then Response.Write "CHECKED"%> ID="Radio1"> Yes
										<input type=radio name=txtConsentInComputer value=0 <% If objRS("ConsentInComputer")="False" Then Response.Write "CHECKED"%> ID="Radio2"> No</td>
						</tr>
						<tr></tr>
						
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb">3. Re-contact me about further research projects?</td>
								<td><input type=radio name=txtConsentFutureResearch value=1 <% If objRS("ConsentFutureResearch")="True" Then Response.Write "CHECKED"%> ID="Radio7"> Yes
									<input type=radio name=txtConsentFutureResearch value=0 <% If objRS("ConsentFutureResearch")="False" Then Response.Write "CHECKED"%> ID="Radio8"> No</td> </tr>
						<tr></tr>
						
						
						<tr>
								<td></td>
								<td bgcolor="#dbdbdb" colspan="2" >4. Comment:
								<input type=text name=txtConsentComment size=70 value="<%=objRS("ConsentComment")%>" ID="Text2"></td> 

						</tr>
						</table>
						
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td>
								
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								
								</form></td>
						</tr>
					</table>
				
				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					
	

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

