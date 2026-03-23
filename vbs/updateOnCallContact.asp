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

					Dim objRS
					Dim objRS1
					Dim objConn
					Dim strInsert
					Dim strValues
					Dim strSQL
					Dim objCmd
					Dim adCmdText
					Dim blnFirstParameter
					Dim oConn
					Dim FullAccess
					Dim UserRS
					Dim objRS3
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

		



		' ***************************************************************************************************************
		' *  If an update physician was requested from physician.asp file, display the form to be updated
		' ***************************************************************************************************************
		If Request.Form("btnSubmit") = "Submit" Then
					
				If 	Len(Request.Form("txtName"))=0 Then
					Response.Write "<p>You must enter a Contact Name</p>"
				Else


					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strSQL = "UPDATE OnCall SET"

					
					'Add the value to the SQL string
					strSQL = strSQL & " Name = '" &Cstr(newstr(Request.Form("txtName"))) & "'"
					
					strSQL = strSQL & ", Address = '"
					strSQL = strSQL &Cstr(newstr(Request.Form("txtAddress"))) & "'"
					
					strSQL = strSQL & ", WPhone = '"
					strSQL = strSQL &Cstr(Request.Form("txtWPhone")) & "'"
					
					strSQL = strSQL & ", HPhone = '"
					strSQL = strSQL &Cstr(Request.Form("txtHPhone")) & "'"
					
					strSQL = strSQL & ", Pager = '"
					strSQL = strSQL &Cstr(Request.Form("txtPager")) & "'"
					
					strSQL = strSQL & ", CellPhone = '"
					strSQL = strSQL &Cstr(Request.Form("txtCellPhone")) & "'"
					
					strSQL = strSQL & ", Fax = '"
					strSQL = strSQL &Cstr(Request.Form("txtFax")) & "'"
					
					strSQL = strSQL & ", Email = '"
					strSQL = strSQL &Cstr(Request.Form("txtEmail")) & "'"
					
					strSQL = strSQL & ", Info = '"
					strSQL = strSQL &Cstr(newstr(Request.Form("txtInfo"))) & "'"
					
					'Set the Where clause
					strSQL = strSQL & " Where CallID =" & Request.QueryString("CallID") &" "

					
					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strSQL
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Close and dereference database objects
					Set objCmd = Nothing

			'Set the SQL string
					Set objRS= Server.CreateObject("ADODB.recordset")
					strSQL = "Select * from OnCall Where CallID =" & Request.QueryString ("callID") &" "
					'Open the recordset getting the contact details
					objRS.Open strSQL, oConn, 1, 3%>
					<p>Contact information</p>
					<form action="updateOnCallContact.asp?callID=<%=Request.QueryString ("callID")%>" method="post" name=frmUpdate>
					<Input type="hidden" name="CallList" value="<%=objRS("OnCallList")%>">

					<table border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" colspan="3" >Contact Name <font color="Red">*</font></td>
							
						</tr>
						<tr>
							<td colspan="3"><input type=text name=txtName size=93 maxlength=150
									value="<%=objRS("Name")%>"></td>
							
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="3" >Address</td>
							
						</tr>
						<tr>
							<td colspan="3"><input type=text name=txtAddress size=93  maxlength=500 value="<%=objRS("Address")%>" ></td>
						</tr>
						
						<tr>
							<td bgcolor="#dbdbdb" width="33%">Work Phone</td>
							<td  bgcolor="#dbdbdb" width="33%">Home Phone</td>
							<td  bgcolor="#dbdbdb" width="34%">Pager</td>
						</tr>
						<tr>	
							<td ><input type=text name=txtWPhone size=28 maxlength=50 value="<%=objRS("WPhone")%>" ></td>
							<td ><input type=text name=txtHPhone size=28 maxlength=50 value="<%=objRS("HPhone")%>" ></td>
							<td ><input type=text name=txtPager size=28 maxlength=50 value="<%=objRS("Pager")%>" ></td>
						</tr>

						<tr>
							<td bgcolor="#dbdbdb">Cell Phone</td>
							<td  bgcolor="#dbdbdb">Fax</td>
							<td  bgcolor="#dbdbdb">Email</td>
						</tr>
						<tr>	
							<td ><input type=text name=txtCellPhone size=28 maxlength=50 value="<%=objRS("CellPhone")%>" ></td>
							<td ><input type=text name=txtFax size=28 maxlength=50 value="<%=objRS("Fax")%>" ></td>
							<td ><input type=text name=txtEmail size=28 maxlength=50 value="<%=objRS("Email")%>" ></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="3">Information</td>

						</tr>

						<tr>
							<td colspan="3"><input type=text name=txtInfo size=93 maxlength=500
									value="<%=objRS("Info")%>"></td>
						</tr>
				</table>

				<%'Verify user access rights
					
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
					<p><Input  Type=button name=btnDelete Value=Delete></p>
					
					<%End If%>
					</Form>
				<script Language=vbscript>
				Sub btnDelete_OnClick()
				'Prompt the user to ensure they want to delete the antigen
				lngRC=MsgBox("Deleting the contact is irreversible." & vbCRLF & _
				"Are you sure you want to delete ?", vbOKCANCEL, "Confirm Action Delete")

				'If the user chose OK then proceed
				If lngRC=vbOK then
				call frmUpdate.submit()
				End If
				End Sub
				</script>
					

	
					<%
					'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					

			End If
		

' ***************************************************************************************************************
' *  If an delete contact was requested
' ***************************************************************************************************************
		
		ElseIf Len(Request.Form("CallList"))>0  Then
				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * from OnCall where (callID = " & Request.QueryString("CallID")&") " , Oconn, 1, 3

				objRS1.Delete

				'Close and dereference database objects
				objRS1.Close
				Set objRS1 = Nothing

			%>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td><font color="#191995" size=3><b><%=Request.Form("CallList")%> Call List</b></font></td>
					</tr>
					</table>
						<hr>							
			<%IF Request.Form("CallList")="Transportation" then 

						Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from OnCall where OnCallList='"&Request.Form("CallList")&"' order by Name asc"
						'Open the recordset getting the details
						objRS.Open strSQL, Oconn, 1, 3%>

					<Table border=1 >
						<th  bgcolor="#dbdbdb" align="center">Name<font color="Red">*</font></th>
						<th bgcolor="#dbdbdb" align="center">Address</th>
						<th bgcolor="#dbdbdb" align="center">Work Phone</th>
						
					
					<%Do While not objRS.EOF%>
						<tr>
						
						<TD align="center"><a href="updateOnCallContact.asp?callID=<%=objRS("CallID")%>">
								 <%=objRS("Name")%>&nbsp;</a></TD>
						<TD align="center"><%=objRS("Address")%>&nbsp; </TD>
						<TD align="center"><%=objRS("WPhone")%>&nbsp; </TD>
						</tr>
						<%objRS.MoveNext
					
						Loop%>
					</table>

						
						
					<%objRS.Close
					Set objRS = Nothing
			Else

					Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from OnCall where OnCallList='"&Request.Form("CallList")&"' order by Name asc"
						'Open the recordset getting the details
						objRS.Open strSQL, Oconn, 1, 3%>

					<Table border=1 >
						<th  bgcolor="#dbdbdb" align="center">Name<font color="Red">*</font></th>
						<th bgcolor="#dbdbdb" align="center">Work Phone</th>
						<th bgcolor="#dbdbdb" align="center">Home Phone</th>
						<th bgcolor="#dbdbdb" align="center">Pager</th>
						<th bgcolor="#dbdbdb" align="center">Cell Phone</th>
					
					<%Do While not objRS.EOF%>
						<tr>
						
						<TD align="center"><a href="updateOnCallContact.asp?callID=<%=objRS("CallID")%>">
								 <%=objRS("Name")%>&nbsp;</a></TD>
						<TD align="center"><%=objRS("Wphone")%>&nbsp; </TD>
						<TD align="center"><%=objRS("HPhone")%>&nbsp; </TD>
						<TD align="center"><%=objRS("Pager")%>&nbsp; </TD>
						<TD align="center"><%=objRS("CellPhone")%>&nbsp; </TD>
						</tr>
						<%objRS.MoveNext
					
						Loop%>
					</table>

						
						
					<%objRS.Close
					Set objRS = Nothing

			End IF%>
				<%'Verify user access rights
					
					
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing

					If FullAccess then%>

					<Form Method="post" Action="AddOnCallContact.asp">
					<Input type="hidden" name="Action" value="<%=Request.Form("btnSubmit")%>">
					<Input  Type="submit" Value="Add New Contact"></Form>
						
					<%End If
					



		Else




		


' ***************************************************************************************************************
' *  display the form to be updated
' ***************************************************************************************************************

					
					'Set the SQL string
					Set objRS= Server.CreateObject("ADODB.recordset")
					strSQL = "Select * from OnCall Where CallID =" & Request.QueryString ("callID") &" "
					'Open the recordset getting the contact details
					objRS.Open strSQL, oConn, 1, 3%>
					<p>Contact information</p>
					<form action="updateOnCallContact.asp?callID=<%=Request.QueryString ("callID")%>" method="post" name=frmUpdate>
					<Input type="hidden" name="CallList" value="<%=objRS("OnCallList")%>">

					<table border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" colspan="3" >Contact Name <font color="Red">*</font></td>
							
						</tr>
						<tr>
							<td colspan="3"><input type=text name=txtName size=93 maxlength=150
									value="<%=objRS("Name")%>"></td>
							
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="3" >Address</td>
							
						</tr>
						<tr>
							<td colspan="3"><input type=text name=txtAddress size=93  maxlength=500 value="<%=objRS("Address")%>" ></td>
						</tr>
						
						<tr>
							<td bgcolor="#dbdbdb" width="33%">Work Phone</td>
							<td  bgcolor="#dbdbdb" width="33%">Home Phone</td>
							<td  bgcolor="#dbdbdb" width="34%">Pager</td>
						</tr>
						<tr>	
							<td ><input type=text name=txtWPhone size=28 maxlength=50 value="<%=objRS("WPhone")%>" ></td>
							<td ><input type=text name=txtHPhone size=28 maxlength=50 value="<%=objRS("HPhone")%>" ></td>
							<td ><input type=text name=txtPager size=28 maxlength=50 value="<%=objRS("Pager")%>" ></td>
						</tr>

						<tr>
							<td bgcolor="#dbdbdb">Cell Phone</td>
							<td  bgcolor="#dbdbdb">Fax</td>
							<td  bgcolor="#dbdbdb">Email</td>
						</tr>
						<tr>	
							<td ><input type=text name=txtCellPhone size=28 maxlength=50 value="<%=objRS("CellPhone")%>" ></td>
							<td ><input type=text name=txtFax size=28 maxlength=50 value="<%=objRS("Fax")%>" ></td>
							<td ><input type=text name=txtEmail size=28 maxlength=50 value="<%=objRS("Email")%>" ></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="3">Information</td>

						</tr>

						<tr>
							<td colspan="3"><input type=text name=txtInfo size=93 maxlength=500
									value="<%=objRS("Info")%>"></td>
						</tr>
				</table>

				<%'Verify user access rights
					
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
					<p><Input  Type=button name=btnDelete Value="Delete this Contact"></p>
					
					<%End If%>
					</Form>
		<script Language=vbscript>
		Sub btnDelete_OnClick()
		'Prompt the user to ensure they want to delete the antigen
		lngRC=MsgBox("Deleting the contact is irreversible." & vbCRLF & _
		"Are you sure you want to delete ?", vbOKCANCEL, "Confirm Action Delete")

		'If the user chose OK then proceed
		If lngRC=vbOK then
		call frmUpdate.submit()
		End If
		End Sub
		</script>
					

	
					<%
					'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing

		End If
					oConn.Close
					Set oConn = Nothing

 %>
					</p>
					</td>
			</tr>
		</table>
	</body>

</html>

