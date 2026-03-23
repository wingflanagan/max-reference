<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body >
		

					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objCmd
					Dim objParm2
					Dim ObjRS2
					Dim objParm
					Dim ObjRS
					Dim ObjRS1
					Dim strSQL
					Dim strSQL1
					Dim strInsert
					Dim strValues
					Dim objUser
				
					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					Set objUser=Server.CreateObject("ADODB.recordset")
					Set objUser = oConn.Execute("SELECT EmployFName, EmployLName, Prefixe, Fax, Phone, Title  FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
					

			
If Request.QueryString("Type") = "1" Then
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into Reminder (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ReminderDate"
					strValues = strValues &", '"& Cstr(DateAdd("d", 7, date())) & "' "
				
					strInsert = strInsert & ", Reminder"
					strValues = strValues &", 'Try 2nd attempt to schedule patient new appointment' "
					
					strInsert = strInsert & ", ReminderFor"
					strValues = strValues &", 'Terry Way' "
					

					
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
Response.Write "REMINDER ADDED TO YOUR LIST"
				End If
				
	If Request.QueryString("Type") = "K1" Then
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into Reminder (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ReminderDate"
					strValues = strValues &", '"& Cstr(DateAdd("d", 3, date())) & "' "
				
					strInsert = strInsert & ", Reminder"
					strValues = strValues &", 'Try 2nd attempt to schedule patient new appointment' "
					
					strInsert = strInsert & ", ReminderFor"
					strValues = strValues &", '"&objUser("EmployFname")&" "&objUser("EmployLname")&"' "
					

					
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
Response.Write "REMINDER ADDED TO YOUR LIST"
				End If			
				
		If Request.QueryString("Type") = "2" Then
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into Reminder (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ReminderDate"
					strValues = strValues &", '"& Cstr(DateAdd("d", 7, date())) & "' "
				
					strInsert = strInsert & ", Reminder"
					strValues = strValues &", 'Fax to referring MD failed attempts to schedule patient new appointment' "
					
					strInsert = strInsert & ", ReminderFor"
					strValues = strValues &", 'Terry Way' "
					

					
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
					
					
			Response.Write "REMINDER ADDED TO YOUR LIST"		

				End If		
				
				
		If Request.QueryString("Type") = "K2" Then
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into Reminder (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ReminderDate"
					strValues = strValues &", '"& Cstr(DateAdd("d", 3, date())) & "' "
				
					strInsert = strInsert & ", Reminder"
					strValues = strValues &", 'Try 3rd attempt to schedule patient new appointment' "
					
					strInsert = strInsert & ", ReminderFor"
					strValues = strValues &", '"&objUser("EmployFname")&" "&objUser("EmployLname")&"' "
					

					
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
					
					
			Response.Write "REMINDER ADDED TO YOUR LIST"		

				End If		
				
		If Request.QueryString("Type") = "K3" Then
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into Reminder (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ReminderDate"
					strValues = strValues &", '"& Cstr(DateAdd("d", 7, date())) & "' "
				
					strInsert = strInsert & ", Reminder"
					strValues = strValues &", 'Close referral after letter send 7 days ago' "
					
					strInsert = strInsert & ", ReminderFor"
					strValues = strValues &", '"&objUser("EmployFname")&" "&objUser("EmployLname")&"' "
					

					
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
					
					
			Response.Write "REMINDER ADDED TO YOUR LIST"		

				End If				
				
				
		If Request.QueryString("Type") = "K4" Then
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into Reminder (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ReminderDate"
					strValues = strValues &", '"& Cstr(DateAdd("d", -2, Request.QueryString("AppDate"))) & "' "
				
					strInsert = strInsert & ", Reminder"
					strValues = strValues &", 'Call to remind patient of new appointment' "
					
					strInsert = strInsert & ", ReminderFor"
					strValues = strValues &", '"&objUser("EmployFname")&" "&objUser("EmployLname")&"' "
					

					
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
					
					
			Response.Write "REMINDER ADDED TO YOUR LIST"		

				End If								
			
                    objUSER.Close
					Set objUSER = Nothing
					
					oConn.Close
					Set oConn = Nothing%>
		
	</body>

</html>
