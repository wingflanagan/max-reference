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


				<%  Dim strInsert
					Dim strValues
					Dim adCmdText
					Dim objCmd
					Dim objConn
					Dim objRS3
					Dim strSQL

				If 	Len(Request.Form("txtLName"))=0 or Len(Request.Form("txtFName"))=0 Then
					Response.Write "<p>You must enter a Last Name and a First Name"
					Response.Write "<BR> Click Back</p>"
				Else
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into Physicians (LName, FName"
					strValues = "Values ('" &CStr(Request.Form("txtLName")) & _
								"','" &CStr(Request.Form("txtFName") )&"'"

					'Add the value if present
					If Len(Request.Form("txtPrefixe"))>0 Then
					strInsert = strInsert & ", Prefixe"
					strValues = strValues &", '"& Cstr(Request.Form("txtPrefixe")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtUPIN"))>0 Then
					strInsert = strInsert & ", UPIN"
					strValues = strValues &", '"& Cstr(Request.Form("txtUPIN")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAddress1"))>0 Then
					strInsert = strInsert & ", Address1"
					strValues = strValues &", '"& Cstr(Request.Form("txtAddress1")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAddress2"))>0 Then
					strInsert = strInsert & ", Address2"
					strValues = strValues &", '"& Cstr(Request.Form("txtAddress2")) & "'"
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
					strValues = strValues &", '"& Cstr(Request.Form("txtComments")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCity"))>0 Then
					strInsert = strInsert & ", City"
					strValues = strValues &", '"& Cstr(Request.Form("txtCity")) & "'"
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


					'Close and dereference database objects
					Set objCmd = Nothing

				End If	%>
					<p>Close this window.
					<br>Go back to Initial Contact window and click Submit in order to save what you entered so far.
					<br>Select the new provider from the pick list and Submit again.</p>
					</td>
			</tr>
		</table>
	</body>

</html>

