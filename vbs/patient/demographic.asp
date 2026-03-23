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


		<% 'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS4
					Dim UserSSN
					Dim ViewSSN
					Dim objCmd
					Dim objCmd3
					Dim objCmd1
					Dim objConn
					Dim strValues
					Dim strSQL
					Dim UserRS
					Dim FullAccess
					Dim strSQL1
					Dim strSQL2
					Dim strSQL4
					Dim adCmdText
					Dim myMail
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim MRN
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function





			If Len(Request.Form("Action")) = 0 Then
' *******************************************************************************************************
' * Step1: Display the demography of a selected patient from findPatientResponse.asp
' *******************************************************************************************************
					%>
				<%
					'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")


					Set UserSSN=Server.CreateObject("ADODB.recordset")
					Set UserSSN = objConn.Execute("SELECT SSNAccess FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
					If UserSSN.EOF then
					ViewSSN=FALSE
					Else
					If UserSSN("SSNAccess")=TRUE then
						ViewSSN=TRUE
					Else
						ViewSSN=FALSE
					End If
					End If

					UserSSN.Close
					Set UserSSN=Nothing


					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL = "Select * from PatientDemographic Where PatientID =" & Request.QueryString ("ID") &" "
					'Open the recordset getting the patient details
					objRS.Open strSQL, objConn,1 , 3
					%>
				<tr>
				<td valign="top" width="597">
					<p>
					<!-- #include file="demoDisplay.inc" -->
					<%'Verify user access rights
					
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = objConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing

					If FullAccess then%>

					<form action="updateDemo.asp" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					<input type="hidden" name="ID" value='<%=Request.QueryString ("ID")%>'>
					<input type=submit name=btnSubmit value="Edit">
					</form>

					<%End If%>
					<%
					'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					objConn.Close
					Set objConn = Nothing


' *******************************************************************************************************
' * Step2: Display the updated demography of a selected patient from updateDemo.asp
' *******************************************************************************************************
		ElseIf Request.Form("Action") = "Update" Then
					%>
				<tr>

				<td valign="top" width="597">

					<p>
				<%
				If 	Len(Request.Form("txtLName"))=0 or Len(Request.Form("txtFName"))=0 or Len(Request.Form("txtHospitalNum"))=0 Then
					Response.Write "<p>You must enter a Last Name, a First Name, a U# if existing and a Patient Type"
					Response.Write "<BR> Click Back</p>"
				Else

					'Set required variables
					adCmdText = 1

					'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")


                    Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = objConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					
					

					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select * from PatientDemographic Where PatientID =" & Request.Form("ID") &" "
					'Open the recordset getting the patient details
					objRS.Open strSQL2, objConn, 1, 3


				If Len(Request.Form("txtDeathDate"))>0 Then
					strSQL4 = "Select Organ, Status from Workup  INNER JOIN  Transplants ON Workup.ReferralID = Transplants.ReferralID Where Workup.PatientID =" & Request.Form("ID") &" and KidneyType<>'Null'  "
					Set objRS4 = Server.CreateObject("ADODB.Recordset")
					objRS4.Open strSQL4, objConn, 1, 3

					If not objRS4.EOF then


					'Add a reminder if death reported for the first time on post-tx kidney patient
					If (objRS4("organ")="Kidney&Pancreas" or objRS4("organ")="Kidney" or objRS4("organ")="Pancreas")  and IsNull(objRS("DeathDate"))=True Then


						'Set required variables
						adCmdText = 1

						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, ReminderFor2, Reminder"
						strValues = "Values (" &Request.Form("ID")& _
									",'"&Date + 1& _
									"','Cheryl Colden','Colette Haviland', 'Report to Northwest Renal Network death of patient'"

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

					End If

					strSQL1 = "UPDATE Workup SET Status = 'Died' Where PatientID =" & Request.Form("ID") &" "
					'Create the command object
					Set objCmd1 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd1.ActiveConnection = objConn
					objCmd1.CommandText = strSQL1
					objCmd1.CommandType = adCmdText

					'Execute the command
					objCmd1.Execute

					'Close and dereference database objects
					Set objCmd1 = Nothing

					End If

					objRS4.Close
					Set objRS4 = Nothing





				End If
				
				'If KP recipient has living donors and the patient status changed, notify Kami by email
				
				 If objRS("PatientStatus")<>Request.Form("txtPatientStatus") and Request.Form("txtPatientStatus")="Cleared for Living Donor"  then
				
				    'Sent notification email

						Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Recent Patient Status Update"
							myMail.From=Session("user_id")&"@u.washington.edu"
							

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update
					
							myMail.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" changed status from "&objRS("PatientStatus")&" to "&Request.Form("txtPatientStatus")
										
							myMail.To="kamis@u.washington.edu"
							myMail.Send

							
							set myMail=nothing
							
				    End If
				
				
				strSQL4 = "Select * from qLivingDonors Where PatientID =" & Request.Form("ID") &" and organ = 'Kidney' and PatientStatus <> 'Withdrew' and PatientStatus <> 'Denied' and PatientStatus <> 'Post-donation'"
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, objConn, 1, 3
				
				If not objRS4.EOF then
				
				    If objRS("PatientStatus")<>Request.Form("txtPatientStatus") then
				
				    'Sent notification email

						Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Recent Patient Status Update"
							myMail.From=Session("user_id")&"@u.washington.edu"
							

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update
					
							myMail.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" changed status from "&objRS("PatientStatus")&" to "&Request.Form("txtPatientStatus")
										
							myMail.To="kamis@u.washington.edu"
							myMail.Send

							
							set myMail=nothing
							
				    End If
				    				
				End if
				
				objRS4.Close
				Set objRS4 = Nothing

                    If Request.Form("chkEmailConsent")=1 Then
                        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.Form("ID")) &",'Email Correspondence Consent Form','"&Date&"', '"& Cstr(UserRS("UserName"))&"'  "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = objConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing
                    
                    End If

                    UserRS.Close
					Set UserRS=Nothing

					'Start building the SQL string
					strSQL = "UPDATE PatientDemographic SET"

					'Set the first parameter flag to true
					blnFirstParameter = True

					'Add the value to the SQL string
					strSQL = strSQL & " LastName = '" & Cstr(newstr(Request.Form("txtLName"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " FirstName = '"
					Else
					strSQL = strSQL & ", FirstName = '"
					End If
					strSQL = strSQL &	 Cstr(newstr(Request.Form("txtFName"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " PatientType = '"
					Else
					strSQL = strSQL & ", PatientType = '"
					End If
					strSQL = strSQL &	 Cstr(Request.Form("txtType")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value if checked to the SQL string
					If Request.Form("chkSpokane")=1 Then
						If blnFirstParameter Then
						strSQL = strSQL & " SeenSpokane = 1"
						Else
						strSQL = strSQL & ", SeenSpokane = 1"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					Else
						If blnFirstParameter Then
						strSQL = strSQL & " SeenSpokane = 0"
						Else
						strSQL = strSQL & ", SeenSpokane = 0"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					End If
					
					

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " MiddleName = '"
					Else
					strSQL = strSQL & ", MiddleName = '"
					End If
					strSQL = strSQL &	Cstr(newstr(Request.Form("txtMName"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " MaidenName = '"
					Else
					strSQL = strSQL & ", MaidenName = '"
					End If
					strSQL = strSQL &	Cstr(newstr(Request.Form("txtMaidenName"))) &"'"
					'Set the first parameter flag to false
					blnFirstParameter = False


					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " AKA = '"
					Else
					strSQL = strSQL & ", AKA = '"
					End If
					strSQL = strSQL &	Cstr(newstr(Request.Form("txtAKA"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " HospitalNum = '"
					Else
					strSQL = strSQL & ", HospitalNum = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtHospitalNum")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " SSN = '"
					Else
					strSQL = strSQL & ", SSN = '"
					End If
					strSQL = strSQL &	Cstr(Request.Form("txtSSN#")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False
					
					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " AltSSN = '"
					Else
					strSQL = strSQL & ", AltSSN = '"
					End If
					strSQL = strSQL &	Cstr(Request.Form("txtAltSSN#")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					If Len(Request.Form("txtDOBNum"))=0 Then
						'Add the value to the SQL string
						If blnFirstParameter Then
						strSQL = strSQL & " DOB = Null"
						Else
						strSQL = strSQL & ", DOB = Null"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					Else If blnFirstParameter Then
						strSQL = strSQL & " DOB = '"
						Else
						strSQL = strSQL & ", DOB = '"
						End If
						strSQL = strSQL & Cstr(Request.Form("txtDOBNum")) & "'"
						'Set the first parameter flag to false
						blnFirstParameter = False
					End If

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Gender = '"
					Else
					strSQL = strSQL & ", Gender = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtGender")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					If Len(Request.Form("txtDeathDate"))=0 Then
						'Add the value to the SQL string
						If blnFirstParameter Then
						strSQL = strSQL & " DeathDate = Null"
						Else
						strSQL = strSQL & ", DeathDate = Null"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					Else If blnFirstParameter Then
						strSQL = strSQL & " DeathDate = '"
						Else
						strSQL = strSQL & ", DeathDate = '"
						End If
						strSQL = strSQL & Cstr(Request.Form("txtDeathDate")) & "'"
						'Set the first parameter flag to false
						blnFirstParameter = False
					End If

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " CauseDeath = '"
					Else
					strSQL = strSQL & ", CauseDeath = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtCauseDeath")) & "' "
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " PatientStatus = '"
					Else
					strSQL = strSQL & ", PatientStatus = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtPatientStatus")) & "' "
					'Set the first parameter flag to false
					blnFirstParameter = False


					If objRS("PatientStatus")<>Request.Form("txtPatientStatus") then
					If blnFirstParameter Then
					strSQL = strSQL & " PatientStatusUpdator = '"
					Else
					strSQL = strSQL & ", PatientStatusUpdator = '"
					End If
					strSQL = strSQL &Cstr(Session("user_id")) & "' "
					'Set the first parameter flag to false
					blnFirstParameter = False

					End If

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " DeathSpec = '"
					Else
					strSQL = strSQL & ", DeathSpec = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtDeathSpec")) & "' "
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Address = '"
					Else
					strSQL = strSQL & ", Address = '"
					End If
					strSQL = strSQL &Cstr(newstr(Request.Form("txtAddress"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " LocalAddress = '"
					Else
					strSQL = strSQL & ", LocalAddress = '"
					End If
					strSQL = strSQL &Cstr(newstr(Request.Form("txtLocalAddress"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " HomePhone = '"
					Else
					strSQL = strSQL & ", HomePhone = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtHPhone")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " email = '"
					Else
					strSQL = strSQL & ", email = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtemail")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False
					
					
					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " ContactMethods = '"
					Else
					strSQL = strSQL & ", ContactMethods = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtContactMethods")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False


					'Add the value if checked to the SQL string
					If Request.Form("chkEmailConsent")=1 Then
						If blnFirstParameter Then
						strSQL = strSQL & " EmailConsent = 1"
						Else
						strSQL = strSQL & ", EmailConsent = 1"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					
					End If

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " City = '"
					Else
					strSQL = strSQL & ", City = '"
					End If
					strSQL = strSQL &Cstr(newstr(Request.Form("txtCity"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " WorkPhone = '"
					Else
					strSQL = strSQL & ", WorkPhone = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtWPhone")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False


					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " TravelTime = '"
					Else
					strSQL = strSQL & ", TravelTime = '"
					End If
					strSQL = strSQL &Cstr(newstr(Request.Form("txtTravelTime"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Pager = '"
					Else
					strSQL = strSQL & ", Pager = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtPager")) & "'"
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
					strSQL = strSQL & " Zipext = '"
					Else
					strSQL = strSQL & ", Zipext = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtZipExt")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " CellPhone = '"
					Else
					strSQL = strSQL & ", CellPhone = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtCellPhone")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Race = '"
					Else
					strSQL = strSQL & ", Race = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtRace")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Ethnicity = '"
					Else
					strSQL = strSQL & ", Ethnicity = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtEthni")) & "'"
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
					strSQL = strSQL & " AltPhone = '"
					Else
					strSQL = strSQL & ", AltPhone = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtAPhone")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Citizenship = '"
					Else
					strSQL = strSQL & ", Citizenship = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtCitizenship")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " YearEntrytoUS = '"
					Else
					strSQL = strSQL & ", YearEntrytoUS = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtYearEntrytoUS")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Education = '"
					Else
					strSQL = strSQL & ", Education = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtEducation")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " PrimLanguage = '"
					Else
					strSQL = strSQL & ", PrimLanguage = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtPrimLanguage")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value if checked to the SQL string
					If Request.Form("chkInterpreter")=1 Then
						If blnFirstParameter Then
						strSQL = strSQL & " Interpreter = 1"
						Else
						strSQL = strSQL & ", Interpreter = 1"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					Else
						If blnFirstParameter Then
						strSQL = strSQL & " Interpreter = 0"
						Else
						strSQL = strSQL & ", Interpreter = 0"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					End If
					
					
					'Add the value if checked to the SQL string
					If Request.Form("chkEPICLabOrders")=1 Then
						If blnFirstParameter Then
						strSQL = strSQL & " EPICLabOrders = 1"
						Else
						strSQL = strSQL & ", EPICLabOrders = 1"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					Else
						If blnFirstParameter Then
						strSQL = strSQL & " EPICLabOrders = 0"
						Else
						strSQL = strSQL & ", EPICLabOrders = 0"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					End If
					
					'Add the value if checked to the SQL string
					If Request.Form("chkLocalLabOrders")=1 Then
						If blnFirstParameter Then
						strSQL = strSQL & " LocalLabOrders = 1"
						Else
						strSQL = strSQL & ", LocalLabOrders = 1"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					Else
						If blnFirstParameter Then
						strSQL = strSQL & " LocalLabOrders = 0"
						Else
						strSQL = strSQL & ", LocalLabOrders = 0"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					End If
					
					
					If Request.Form("chkLocalLabOrdersEnd")=1 Then
						If blnFirstParameter Then
						strSQL = strSQL & " LocalLabOrdersEnd = 1"
						Else
						strSQL = strSQL & ", LocalLabOrdersEnd = 1"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					Else
						If blnFirstParameter Then
						strSQL = strSQL & " LocalLabOrdersEnd = 0"
						Else
						strSQL = strSQL & ", LocalLabOrdersEnd = 0"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					End If
					
					
					If Len(Request.Form("txtEPICLabOrdersDate"))=0 Then
						'Add the value to the SQL string
						If blnFirstParameter Then
						strSQL = strSQL & " EPICLabOrdersDate = Null"
						Else
						strSQL = strSQL & ", EPICLabOrdersDate = Null"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					Else If blnFirstParameter Then
						strSQL = strSQL & " EPICLabOrdersDate = '"
						Else
						strSQL = strSQL & ", EPICLabOrdersDate = '"
						End If
						strSQL = strSQL & Cstr(Request.Form("txtEPICLabOrdersDate")) & "'"
						'Set the first parameter flag to false
						blnFirstParameter = False
					End If
					
					If Len(Request.Form("txtLocalLabOrdersDate"))=0 Then
						'Add the value to the SQL string
						If blnFirstParameter Then
						strSQL = strSQL & " LocalLabOrdersDate = Null"
						Else
						strSQL = strSQL & ", LocalLabOrdersDate = Null"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					Else If blnFirstParameter Then
						strSQL = strSQL & " LocalLabOrdersDate = '"
						Else
						strSQL = strSQL & ", LocalLabOrdersDate = '"
						End If
						strSQL = strSQL & Cstr(Request.Form("txtLocalLabOrdersDate")) & "'"
						'Set the first parameter flag to false
						blnFirstParameter = False
					End If
					
					
					
					If Len(Request.Form("txtLocalLabOrdersDateEnd"))=0 Then
						'Add the value to the SQL string
						If blnFirstParameter Then
						strSQL = strSQL & " LocalLabOrdersDateEnd = Null"
						Else
						strSQL = strSQL & ", LocalLabOrdersDateEnd = Null"
						End If
						'Set the first parameter flag to false
						blnFirstParameter = False
					Else If blnFirstParameter Then
						strSQL = strSQL & " LocalLabOrdersDateEnd = '"
						Else
						strSQL = strSQL & ", LocalLabOrdersDateEnd = '"
						End If
						strSQL = strSQL & Cstr(Request.Form("txtLocalLabOrdersDateEnd")) & "'"
						'Set the first parameter flag to false
						blnFirstParameter = False
					End If


                    'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " EPICLabOrdersDetail = '"
					Else
					strSQL = strSQL & ", EPICLabOrdersDetail = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtEPICLabOrdersDetail")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False
					
					
					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " LocalLabOrdersDetail = '"
					Else
					strSQL = strSQL & ", LocalLabOrdersDetail = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtLocalLabOrdersDetail")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False
					
					
					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " LocalLabOrdersDetailEnd = '"
					Else
					strSQL = strSQL & ", LocalLabOrdersDetailEnd = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtLocalLabOrdersDetailEnd")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " HomeCountry = '"
					Else
					strSQL = strSQL & ", HomeCountry = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtHomeCountry")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Working = '"
					Else
					strSQL = strSQL & ", Working = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtWorking")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " IsWaitingZip = '"
					Else
					strSQL = strSQL & ", IsWaitingZip = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtIsWaitingZip")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False
					
					
					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " TelemedCap = '"
					Else
					strSQL = strSQL & ", TelemedCap = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtTelemedCap")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False
					
					
					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " SignECare = '"
					Else
					strSQL = strSQL & ", SignECare = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtSignECare")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False



					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " EmploymentStatus = '"
					Else
					strSQL = strSQL & ", EmploymentStatus = '"
					End If
					strSQL = strSQL &Cstr(Request.Form("txtEmplStatus")) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False


					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Pharmacy = '"
					Else
					strSQL = strSQL & ", Pharmacy = '"
					End If
					strSQL = strSQL &Cstr(newstr(Request.Form("txtPharmacy"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False
					
					
					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " KPCheckoutInfo = '"
					Else
					strSQL = strSQL & ", KPCheckoutInfo = '"
					End If
					strSQL = strSQL &Cstr(newstr(Request.Form("txtKPCheckoutInfo"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False
					
					

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Laboratory = '"
					Else
					strSQL = strSQL & ", Laboratory = '"
					End If
					strSQL = strSQL &Cstr(newstr(Request.Form("txtLaboratory"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False
					
					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Pharmacy2 = '"
					Else
					strSQL = strSQL & ", Pharmacy2 = '"
					End If
					strSQL = strSQL &Cstr(newstr(Request.Form("txtPharmacy2"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False

					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " Laboratory2 = '"
					Else
					strSQL = strSQL & ", Laboratory2 = '"
					End If
					strSQL = strSQL &Cstr(newstr(Request.Form("txtLaboratory2"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False
					
					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " MedFacility = '"
					Else
					strSQL = strSQL & ", MedFacility = '"
					End If
					strSQL = strSQL &Cstr(newstr(Request.Form("txtMedFacility"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False
					
					'Add the value to the SQL string
					If blnFirstParameter Then
					strSQL = strSQL & " MedFacility2 = '"
					Else
					strSQL = strSQL & ", MedFacility2 = '"
					End If
					strSQL = strSQL &Cstr(newstr(Request.Form("txtMedFacility2"))) & "'"
					'Set the first parameter flag to false
					blnFirstParameter = False



					'Set the Where clause
					strSQL = strSQL & " Where PatientID =" & Request.Form("ID") &" "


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

					objRS.requery


					Set UserSSN=Server.CreateObject("ADODB.recordset")
					Set UserSSN = objConn.Execute("SELECT SSNAccess FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
					If UserSSN.EOF then
					ViewSSN=FALSE
					Else
					If UserSSN("SSNAccess")=TRUE then
						ViewSSN=TRUE
					Else
						ViewSSN=FALSE
					End If
					End IF
					UserSSN.Close
					Set UserSSN=Nothing
					%>
					<script language=javascript>
					  top.location.href='<%=Session("max2Url")%>default.aspx?tab=demog&MRN=U<%=Replace(Request.Form("txtHospitalNum"),"#","")%>&page=vbs/patient/demographic.asp&ID=<%=Request.Form("ID")%>';
					</script>
					<!-- #include file="demoDisplay.inc" -->
					<form action="updateDemo.asp" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					<input type="hidden" name="ID" value='<%=Request.Form("ID")%>'>
					<input type=submit name=btnSubmit value="Edit">
					</form>
					<%
					'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing

					objConn.Close
					Set objConn = Nothing
			End If
' *******************************************************************************************************
' * Step3: Display the  demography of a new patient from addDemo.html
' *******************************************************************************************************
		ElseIf Request.Form("Action") = "Add" Then
				MRN = CStr(Request.Form("txtHospitalNum1"))&"-"&CStr(Request.Form("txtHospitalNum2"))&"-"&CStr(Request.Form("txtHospitalNum3"))&"-"&CStr(Request.Form("txtHospitalNum4"))

				If Len(Request.Form("txtLName"))=0 or Len(Request.Form("txtFName"))=0 or Len(Request.Form("txtHospitalNum1"))=0 or Len(Request.Form("txtHospitalNum2"))=0 or Len(Request.Form("txtHospitalNum3"))=0 or Len(Request.Form("txtHospitalNum4"))=0 or Len(Request.Form("txtType"))=0 Then
				%>
				<tr>

				<td valign="top" width="597">

					<p>	You must enter a Last Name, a First Name, a U# if existing and a Patient Type
					<BR> Click Back</p>
				<%
				Else
					'Set required variables
					adCmdText = 1
					
					'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")
					
					'check if the patient has living donor listed in qLivingDonorAwaitingRec view
					'Email Paige if the lastname is appearing in ReferralReason field
					 
		             'strSQL4 = "Select * from max_adm.qLivingDonorAwaitingRec where ReferralReason like '%"&Request.Form("txtLName")&"%' "
					'Set objRS4 = Server.CreateObject("ADODB.Recordset")
					'objRS4.Open strSQL4, objConn, 1, 3
					
					'If not objRS4.EOF then
					
					'Sent notification email

					    	'Set myMail=CreateObject("CDO.Message")
							'myMail.Subject="MAX: Recent Patient Update"
							'myMail.From=Session("user_id")&"@u.washington.edu"
							

							'myMail.Configuration.Fields.Item _
							'("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							'myMail.Configuration.Fields.Item _
							'("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							'myMail.Configuration.Fields.Item _
							'("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							'myMail.Configuration.Fields.Update
					
							'myMail.TextBody=Request.Form("txtLName")&", "&Request.Form("txtFName")&" U"&MRN&", recently added to MAX, might have potential living donor  "&objRS4("Lastname")&", "&objRS4("Firstname")
										
							'myMail.To="kzeiss@u.washington.edu"
							'myMail.Send

							
							'set myMail=nothing

                    'End If
                    'objRS4.Close
					'Set objRS4 = Nothing   

					'Start building the SQL string
					strInsert = "Insert into PatientDemographic (LastName, FirstName, HospitalNum"
					strValues = "Values ('" &CStr(newstr(Request.Form("txtLName"))) & _
								"','" &CStr(newstr(Request.Form("txtFName")) )&_
									"','" & MRN & "'"

					'Add the value if present
					If Len(Request.Form("txtMName"))>0 Then
					strInsert = strInsert & ", MiddleName"
					strValues = strValues &", '"& Cstr(Request.Form("txtMName")) & "'"
					End If

					strInsert = strInsert & ", KPLPatient"
					strValues = strValues &", '1'"

					'Add the value if present
					If Len(Request.Form("txtMaidenName"))>0 Then
					strInsert = strInsert & ", MaidenName"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtMaidenName"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtType"))>0 Then
					strInsert = strInsert & ", PatientType"
					strValues = strValues &", '"& Cstr(Request.Form("txtType")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAKA"))>0 Then
					strInsert = strInsert & ", AKA"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtAKA"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAddress"))>0 Then
					strInsert = strInsert & ", Address"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtAddress"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtLocalAddress"))>0 Then
					strInsert = strInsert & ", LocalAddress"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtLocalAddress"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtSSN#"))>0 Then
					strInsert = strInsert & ", SSN"
					strValues = strValues &", '"& Cstr(Request.Form("txtSSN#")) & "'"
					End If
					
					'Add the value if present
					If Len(Request.Form("txtAltSSN#"))>0 Then
					strInsert = strInsert & ", AltSSN"
					strValues = strValues &", '"& Cstr(Request.Form("txtAltSSN#")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtDOBNum"))>0 Then
					strInsert = strInsert & ", DOB"
					strValues = strValues &", '"& Cstr(Request.Form("txtDOBNum")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtGender"))>0 Then
					strInsert = strInsert & ", Gender"
					strValues = strValues &", '"& Cstr(Request.Form("txtGender")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtDeathDate"))>0 Then
					strInsert = strInsert & ", DeathDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtDeathDate")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCauseDeath"))>0 Then
					strInsert = strInsert & ", CauseDeath"
					strValues = strValues &", '"& Cstr(Request.Form("txtCauseDeath")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtPatientStatus"))>0 Then
					strInsert = strInsert & ", PatientStatus"
					strValues = strValues &", '"& Cstr(Request.Form("txtPatientStatus")) & "'"
					End If
					
					'Add the value if checked to the SQL string
					If Request.Form("chkSpokane")=1 Then
					strInsert = strInsert & ", SeenSpokane"
					strValues = strValues &", '1'"
					End If

					'Add the value if present
					If Len(Request.Form("txtHPhone"))>0 Then
					strInsert = strInsert & ", HomePhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtHPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtemail"))>0 Then
					strInsert = strInsert & ", email"
					strValues = strValues &", '"& Cstr(Request.Form("txtemail")) & "'"
					End If

					'Add the value if present
					If Request.Form("chkEmailConsent")=1 Then
					strInsert = strInsert & ", EmailConsent"
					strValues = strValues &", '1'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCity"))>0 Then
					strInsert = strInsert & ", City"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtCity"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtWPhone"))>0 Then
					strInsert = strInsert & ", WorkPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtWPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtTravelTime"))>0 Then
					strInsert = strInsert & ", TravelTime"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtTravelTime"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtPager"))>0 Then
					strInsert = strInsert & ", Pager"
					strValues = strValues &", '"& Cstr(Request.Form("txtPager")) & "'"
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
					If Len(Request.Form("txtZipExt"))>0 Then
					strInsert = strInsert & ", Zipext"
					strValues = strValues &", '"& Cstr(Request.Form("txtZipExt")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCellPhone"))>0 Then
					strInsert = strInsert & ", CellPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtCellPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtRace"))>0 Then
					strInsert = strInsert & ", Race"
					strValues = strValues &", '"& Cstr(Request.Form("txtRace")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtEthni"))>0 Then
					strInsert = strInsert & ", Ethnicity"
					strValues = strValues &", '"& Cstr(Request.Form("txtEthni")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCountry"))>0 Then
					strInsert = strInsert & ", Country"
					strValues = strValues &", '"& Cstr(Request.Form("txtCountry")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAPhone"))>0 Then
					strInsert = strInsert & ", AltPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtAPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCitizenship"))>0 Then
					strInsert = strInsert & ", Citizenship"
					strValues = strValues &", '"& Cstr(Request.Form("txtCitizenship")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtEducation"))>0 Then
					strInsert = strInsert & ", Education"
					strValues = strValues &", '"& Cstr(Request.Form("txtEducation")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtPrimLanguage"))>0 Then
					strInsert = strInsert & ", PrimLanguage"
					strValues = strValues &", '"& Cstr(Request.Form("txtPrimLanguage")) & "'"
					End If

					'Add the value if present
					If Request.Form("chkInterpreter")=1 Then
					strInsert = strInsert & ", Interpreter"
					strValues = strValues &", 1"
					Else
					strInsert = strInsert & ", Interpreter"
					strValues = strValues &", 0"
					End If


					'Add the value if present
					If Len(Request.Form("txtHomeCountry"))>0 Then
					strInsert = strInsert & ", HomeCountry"
					strValues = strValues &", '"& Cstr(Request.Form("txtHomeCountry")) & "'"
					End If

					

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
					strSQL="SELECT Max(PatientID) AS maxnum FROM PatientDemographic"
					Set objRS1 = objConn.Execute(strSQL)
					maxnum = objRS1("maxnum").Value
					'Set objRS1 = Nothing

					'Close and dereference database objects
					Set objCmd = Nothing

					
		            If len(Request.Form("txtRefDate"))>0 then

						strInsert = "Insert into Workup (PatientID, Status, ReferralDate, Organ"
						strValues = "Values ("&maxnum&", 'In Workup','"& Cstr(Request.Form("txtRefDate")) & "' , 'Kidney'"

						'Add the value if present
						If Len(Request.Form("txtReason"))>0 Then
						strInsert = strInsert & ", ReferralReason"
						strValues = strValues &", '"& Cstr(newstr(Request.Form("txtReason"))) & "'"
						End If

						If Request.Form("txtType")="Nephrology" Then
						strInsert = strInsert & ", NephrologyOnly"
						strValues = strValues &", 1 "
						End If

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

					End If		
					
					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select * from PatientDemographic Where PatientID =" & maxnum &" "
					'Open the recordset getting the patient details
					objRS.Open strSQL2, objConn, 1, 3


                    Set UserSSN=Server.CreateObject("ADODB.recordset")
					Set UserSSN = objConn.Execute("SELECT SSNAccess FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
					If UserSSN.EOF then
					ViewSSN=FALSE
					Else

					If UserSSN("SSNAccess")=TRUE then
						ViewSSN=TRUE
					Else
						ViewSSN=FALSE
					End If
					End IF
					UserSSN.Close
					Set UserSSN=Nothing
					
				%>
				<tr>
				<td valign="top" width="597">
					<p>
					<script language=javascript>
					  top.location.href='<%=Session("max2Url")%>default.aspx?tab=demog&MRN=U<%=Replace(MRN,"#","")%>&page=vbs/patient/demographic.asp&ID=<%=maxnum%>';
					</script>
					<!-- #include file="demoDisplay.inc" -->
					<form action="updateDemo.asp" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					<input type="hidden" name="ID" value='<%=maxnum%>'>
					<input type=submit name=btnSubmit value="Edit">
					</form>
					<%
					'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing
					objRS.Close
					Set objRS = Nothing
					objConn.Close
					Set objConn = Nothing
			End If

' *******************************************************************************************************
' * Step4: Display the  demography of a new patient from addDemo.html
' *******************************************************************************************************
		ElseIf Request.Form("Action") = "AddRenal" Then
				MRN = CStr(Request.Form("txtHospitalNum1"))&"-"&CStr(Request.Form("txtHospitalNum2"))&"-"&CStr(Request.Form("txtHospitalNum3"))&"-"&CStr(Request.Form("txtHospitalNum4"))

				If 	Len(Request.Form("txtLName"))=0 or Len(Request.Form("txtFName"))=0 or Len(Request.Form("txtHospitalNum1"))=0 or Len(Request.Form("txtHospitalNum2"))=0 or Len(Request.Form("txtHospitalNum3"))=0 or Len(Request.Form("txtHospitalNum4"))=0 or Len(Request.Form("txtType"))=0 Then
				%>
				<tr>
				<td valign="top" width="597">

					<p>	You must enter a Last Name, a First Name, a U# if existing and a Patient Type
					<BR> Click Back</p>
				<%
				Else
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into PatientDemographic (LastName, FirstName, RenalPatient, HospitalNum"
					strValues = "Values ('" &CStr(newstr(Request.Form("txtLName"))) & _
								"','" &CStr(newstr(Request.Form("txtFName")) )&_
									"',1,'" & MRN & "'"

					'Add the value if present
					If Len(Request.Form("txtMName"))>0 Then
					strInsert = strInsert & ", MiddleName"
					strValues = strValues &", '"& Cstr(Request.Form("txtMName")) & "'"
					End If

					strInsert = strInsert & ", KPLPatient"
					strValues = strValues &", '1'"

					'Add the value if present
					If Len(Request.Form("txtMaidenName"))>0 Then
					strInsert = strInsert & ", MaidenName"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtMaidenName"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtType"))>0 Then
					strInsert = strInsert & ", PatientType"
					strValues = strValues &", '"& Cstr(Request.Form("txtType")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAKA"))>0 Then
					strInsert = strInsert & ", AKA"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtAKA"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAddress"))>0 Then
					strInsert = strInsert & ", Address"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtAddress"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtLocalAddress"))>0 Then
					strInsert = strInsert & ", LocalAddress"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtLocalAddress"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtSSN#"))>0 Then
					strInsert = strInsert & ", SSN"
					strValues = strValues &", '"& Cstr(Request.Form("txtSSN#")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtDOBNum"))>0 Then
					strInsert = strInsert & ", DOB"
					strValues = strValues &", '"& Cstr(Request.Form("txtDOBNum")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtGender"))>0 Then
					strInsert = strInsert & ", Gender"
					strValues = strValues &", '"& Cstr(Request.Form("txtGender")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtDeathDate"))>0 Then
					strInsert = strInsert & ", DeathDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtDeathDate")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCauseDeath"))>0 Then
					strInsert = strInsert & ", CauseDeath"
					strValues = strValues &", '"& Cstr(Request.Form("txtCauseDeath")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtPatientStatus"))>0 Then
					strInsert = strInsert & ", PatientStatus"
					strValues = strValues &", '"& Cstr(Request.Form("txtPatientStatus")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtHPhone"))>0 Then
					strInsert = strInsert & ", HomePhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtHPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtemail"))>0 Then
					strInsert = strInsert & ", email"
					strValues = strValues &", '"& Cstr(Request.Form("txtemail")) & "'"
					End If

					'Add the value if present
					If Request.Form("chkEmailConsent")=1 Then
					strInsert = strInsert & ", EmailConsent"
					strValues = strValues &", '1'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCity"))>0 Then
					strInsert = strInsert & ", City"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtCity"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtWPhone"))>0 Then
					strInsert = strInsert & ", WorkPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtWPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtTravelTime"))>0 Then
					strInsert = strInsert & ", TravelTime"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtTravelTime"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtPager"))>0 Then
					strInsert = strInsert & ", Pager"
					strValues = strValues &", '"& Cstr(Request.Form("txtPager")) & "'"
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
					If Len(Request.Form("txtZipExt"))>0 Then
					strInsert = strInsert & ", Zipext"
					strValues = strValues &", '"& Cstr(Request.Form("txtZipExt")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCellPhone"))>0 Then
					strInsert = strInsert & ", CellPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtCellPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtRace"))>0 Then
					strInsert = strInsert & ", Race"
					strValues = strValues &", '"& Cstr(Request.Form("txtRace")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtEthni"))>0 Then
					strInsert = strInsert & ", Ethnicity"
					strValues = strValues &", '"& Cstr(Request.Form("txtEthni")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCountry"))>0 Then
					strInsert = strInsert & ", Country"
					strValues = strValues &", '"& Cstr(Request.Form("txtCountry")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAPhone"))>0 Then
					strInsert = strInsert & ", AltPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtAPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCitizenship"))>0 Then
					strInsert = strInsert & ", Citizenship"
					strValues = strValues &", '"& Cstr(Request.Form("txtCitizenship")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtEducation"))>0 Then
					strInsert = strInsert & ", Education"
					strValues = strValues &", '"& Cstr(Request.Form("txtEducation")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtPrimLanguage"))>0 Then
					strInsert = strInsert & ", PrimLanguage"
					strValues = strValues &", '"& Cstr(Request.Form("txtPrimLanguage")) & "'"
					End If

					'Add the value if present
					If Request.Form("chkInterpreter")=1 Then
					strInsert = strInsert & ", Interpreter"
					strValues = strValues &", 1"
					Else
					strInsert = strInsert & ", Interpreter"
					strValues = strValues &", 0"
					End If


					'Add the value if present
					If Len(Request.Form("txtHomeCountry"))>0 Then
					strInsert = strInsert & ", HomeCountry"
					strValues = strValues &", '"& Cstr(Request.Form("txtHomeCountry")) & "'"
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


					'Get autonumber field value of record just inserted
					strSQL="SELECT Max(PatientID) AS maxnum FROM PatientDemographic"
					Set objRS1 = objConn.Execute(strSQL)
					maxnum = objRS1("maxnum").Value
					'Set objRS1 = Nothing

					'Close and dereference database objects
					Set objCmd = Nothing

					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select * from PatientDemographic Where PatientID =" & maxnum &" "
					'Open the recordset getting the patient details
					objRS.Open strSQL2, objConn, 1, 3

					Set UserSSN=Server.CreateObject("ADODB.recordset")
					Set UserSSN = objConn.Execute("SELECT SSNAccess FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
					If UserSSN.EOF then
					ViewSSN=FALSE
					Else
					If UserSSN("SSNAccess")=TRUE then
						ViewSSN=TRUE
					Else
						ViewSSN=FALSE
					End If
					End IF
					UserSSN.Close
					Set UserSSN=Nothing
				%>
				<tr>
				<td valign="top" width="597">
					<p>
					<script language=javascript>
					  top.location.href='<%=Session("max2Url")%>default.aspx?tab=demog&MRN=U<%=Replace(MRN,"#","")%>&page=vbs/patient/demographic.asp&ID=<%=maxnum%>';
					</script>
					<!-- #include file="demoDisplay.inc" -->
					<form action="updateDemo.asp" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					<input type="hidden" name="ID" value='<%=maxnum%>'>
					<input type=submit name=btnSubmit value="Edit">
					</form>
					<%
					'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing

					objRS.Close
					Set objRS = Nothing
					objConn.Close
					Set objConn = Nothing
			End If

' *******************************************************************************************************
' * Step4: Display the  demography of a new patient from addDemo.html
' *******************************************************************************************************
		ElseIf Request.Form("Action") = "AddID" Then
				MRN = CStr(Request.Form("txtHospitalNum1"))&"-"&CStr(Request.Form("txtHospitalNum2"))&"-"&CStr(Request.Form("txtHospitalNum3"))&"-"&CStr(Request.Form("txtHospitalNum4"))

				If 	Len(Request.Form("txtLName"))=0 or Len(Request.Form("txtFName"))=0 or Len(Request.Form("txtHospitalNum1"))=0 or Len(Request.Form("txtHospitalNum2"))=0 or Len(Request.Form("txtHospitalNum3"))=0 or Len(Request.Form("txtHospitalNum4"))=0 or Len(Request.Form("txtType"))=0 Then
				%>
				<tr>
				<td valign="top" width="597">

					<p>	You must enter a Last Name, a First Name, a U# if existing and a Patient Type
					<BR> Click Back</p>
				<%
				Else
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into PatientDemographic (LastName, FirstName, IDPatient, HospitalNum"
					strValues = "Values ('" &CStr(newstr(Request.Form("txtLName"))) & _
								"','" &CStr(newstr(Request.Form("txtFName")) )&_
									"',1,'" & MRN & "'"

					'Add the value if present
					If Len(Request.Form("txtMName"))>0 Then
					strInsert = strInsert & ", MiddleName"
					strValues = strValues &", '"& Cstr(Request.Form("txtMName")) & "'"
					End If

					

					'Add the value if present
					If Len(Request.Form("txtMaidenName"))>0 Then
					strInsert = strInsert & ", MaidenName"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtMaidenName"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtType"))>0 Then
					strInsert = strInsert & ", PatientType"
					strValues = strValues &", '"& Cstr(Request.Form("txtType")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAKA"))>0 Then
					strInsert = strInsert & ", AKA"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtAKA"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAddress"))>0 Then
					strInsert = strInsert & ", Address"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtAddress"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtLocalAddress"))>0 Then
					strInsert = strInsert & ", LocalAddress"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtLocalAddress"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtSSN#"))>0 Then
					strInsert = strInsert & ", SSN"
					strValues = strValues &", '"& Cstr(Request.Form("txtSSN#")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtDOBNum"))>0 Then
					strInsert = strInsert & ", DOB"
					strValues = strValues &", '"& Cstr(Request.Form("txtDOBNum")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtGender"))>0 Then
					strInsert = strInsert & ", Gender"
					strValues = strValues &", '"& Cstr(Request.Form("txtGender")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtDeathDate"))>0 Then
					strInsert = strInsert & ", DeathDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtDeathDate")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCauseDeath"))>0 Then
					strInsert = strInsert & ", CauseDeath"
					strValues = strValues &", '"& Cstr(Request.Form("txtCauseDeath")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtPatientStatus"))>0 Then
					strInsert = strInsert & ", PatientStatus"
					strValues = strValues &", '"& Cstr(Request.Form("txtPatientStatus")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtHPhone"))>0 Then
					strInsert = strInsert & ", HomePhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtHPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtemail"))>0 Then
					strInsert = strInsert & ", email"
					strValues = strValues &", '"& Cstr(Request.Form("txtemail")) & "'"
					End If

					'Add the value if present
					If Request.Form("chkEmailConsent")=1 Then
					strInsert = strInsert & ", EmailConsent"
					strValues = strValues &", '1'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCity"))>0 Then
					strInsert = strInsert & ", City"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtCity"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtWPhone"))>0 Then
					strInsert = strInsert & ", WorkPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtWPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtTravelTime"))>0 Then
					strInsert = strInsert & ", TravelTime"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtTravelTime"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtPager"))>0 Then
					strInsert = strInsert & ", Pager"
					strValues = strValues &", '"& Cstr(Request.Form("txtPager")) & "'"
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
					If Len(Request.Form("txtZipExt"))>0 Then
					strInsert = strInsert & ", Zipext"
					strValues = strValues &", '"& Cstr(Request.Form("txtZipExt")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCellPhone"))>0 Then
					strInsert = strInsert & ", CellPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtCellPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtRace"))>0 Then
					strInsert = strInsert & ", Race"
					strValues = strValues &", '"& Cstr(Request.Form("txtRace")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtEthni"))>0 Then
					strInsert = strInsert & ", Ethnicity"
					strValues = strValues &", '"& Cstr(Request.Form("txtEthni")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCountry"))>0 Then
					strInsert = strInsert & ", Country"
					strValues = strValues &", '"& Cstr(Request.Form("txtCountry")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAPhone"))>0 Then
					strInsert = strInsert & ", AltPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtAPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCitizenship"))>0 Then
					strInsert = strInsert & ", Citizenship"
					strValues = strValues &", '"& Cstr(Request.Form("txtCitizenship")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtEducation"))>0 Then
					strInsert = strInsert & ", Education"
					strValues = strValues &", '"& Cstr(Request.Form("txtEducation")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtPrimLanguage"))>0 Then
					strInsert = strInsert & ", PrimLanguage"
					strValues = strValues &", '"& Cstr(Request.Form("txtPrimLanguage")) & "'"
					End If

					'Add the value if present
					If Request.Form("chkInterpreter")=1 Then
					strInsert = strInsert & ", Interpreter"
					strValues = strValues &", 1"
					Else
					strInsert = strInsert & ", Interpreter"
					strValues = strValues &", 0"
					End If


					'Add the value if present
					If Len(Request.Form("txtHomeCountry"))>0 Then
					strInsert = strInsert & ", HomeCountry"
					strValues = strValues &", '"& Cstr(Request.Form("txtHomeCountry")) & "'"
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


					'Get autonumber field value of record just inserted
					strSQL="SELECT Max(PatientID) AS maxnum FROM PatientDemographic"
					Set objRS1 = objConn.Execute(strSQL)
					maxnum = objRS1("maxnum").Value
					'Set objRS1 = Nothing

					'Close and dereference database objects
					Set objCmd = Nothing

					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select * from PatientDemographic Where PatientID =" & maxnum &" "
					'Open the recordset getting the patient details
					objRS.Open strSQL2, objConn, 1, 3

					Set UserSSN=Server.CreateObject("ADODB.recordset")
					Set UserSSN = objConn.Execute("SELECT SSNAccess FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
					If UserSSN.EOF then
					ViewSSN=FALSE
					Else
					If UserSSN("SSNAccess")=TRUE then
						ViewSSN=TRUE
					Else
						ViewSSN=FALSE
					End If
					End IF
					UserSSN.Close
					Set UserSSN=Nothing
				%>
				<tr>
				<td valign="top" width="597">
					<p>
					<script language=javascript>
					  top.location.href='<%=Session("max2Url")%>default.aspx?tab=demog&MRN=U<%=Replace(MRN,"#","")%>&page=vbs/patient/demographic.asp&ID=<%=maxnum%>';
					</script>
					<!-- #include file="demoDisplay.inc" -->
					<form action="updateDemo.asp" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					<input type="hidden" name="ID" value='<%=maxnum%>'>
					<input type=submit name=btnSubmit value="Edit">
					</form>
					<%
					'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing

					objRS.Close
					Set objRS = Nothing
					objConn.Close
					Set objConn = Nothing
			End If
			
' *******************************************************************************************************
' * Step5: Display the  demography of a new patient from addDemo.html
' *******************************************************************************************************
		ElseIf Request.Form("Action") = "AddLiverTumor" Then
				MRN = CStr(Request.Form("txtHospitalNum1"))&"-"&CStr(Request.Form("txtHospitalNum2"))&"-"&CStr(Request.Form("txtHospitalNum3"))&"-"&CStr(Request.Form("txtHospitalNum4"))

				If 	Len(Request.Form("txtLName"))=0 or Len(Request.Form("txtFName"))=0 or Len(Request.Form("txtHospitalNum1"))=0 or Len(Request.Form("txtHospitalNum2"))=0 or Len(Request.Form("txtHospitalNum3"))=0 or Len(Request.Form("txtHospitalNum4"))=0 or Len(Request.Form("txtType"))=0 Then
				%>
				<tr>
				<td valign="top" width="597">

					<p>	You must enter a Last Name, a First Name, a U# if existing and a Patient Type
					<BR> Click Back</p>
				<%
				Else
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into PatientDemographic (LastName, FirstName, LiverTumorPatient, PatientStatus, HospitalNum"
					strValues = "Values ('" &CStr(newstr(Request.Form("txtLName"))) & _
								"','" &CStr(newstr(Request.Form("txtFName")) )&_
									"',1,'New Referral','" & MRN & "'"

					'Add the value if present
					If Len(Request.Form("txtMName"))>0 Then
					strInsert = strInsert & ", MiddleName"
					strValues = strValues &", '"& Cstr(Request.Form("txtMName")) & "'"
					End If

					

					'Add the value if present
					If Len(Request.Form("txtMaidenName"))>0 Then
					strInsert = strInsert & ", MaidenName"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtMaidenName"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtType"))>0 Then
					strInsert = strInsert & ", PatientType"
					strValues = strValues &", '"& Cstr(Request.Form("txtType")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAKA"))>0 Then
					strInsert = strInsert & ", AKA"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtAKA"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAddress"))>0 Then
					strInsert = strInsert & ", Address"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtAddress"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtLocalAddress"))>0 Then
					strInsert = strInsert & ", LocalAddress"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtLocalAddress"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtSSN#"))>0 Then
					strInsert = strInsert & ", SSN"
					strValues = strValues &", '"& Cstr(Request.Form("txtSSN#")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtDOBNum"))>0 Then
					strInsert = strInsert & ", DOB"
					strValues = strValues &", '"& Cstr(Request.Form("txtDOBNum")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtGender"))>0 Then
					strInsert = strInsert & ", Gender"
					strValues = strValues &", '"& Cstr(Request.Form("txtGender")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtDeathDate"))>0 Then
					strInsert = strInsert & ", DeathDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtDeathDate")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCauseDeath"))>0 Then
					strInsert = strInsert & ", CauseDeath"
					strValues = strValues &", '"& Cstr(Request.Form("txtCauseDeath")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtPatientStatus"))>0 Then
					strInsert = strInsert & ", PatientStatus"
					strValues = strValues &", 'New Referral'"
					End If
					
					'Add the value if checked to the SQL string
					If Request.Form("chkSpokane")=1 Then
					strInsert = strInsert & ", SeenSpokane"
					strValues = strValues &", '1'"
					End If

					'Add the value if present
					If Len(Request.Form("txtHPhone"))>0 Then
					strInsert = strInsert & ", HomePhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtHPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtemail"))>0 Then
					strInsert = strInsert & ", email"
					strValues = strValues &", '"& Cstr(Request.Form("txtemail")) & "'"
					End If

					'Add the value if present
					If Request.Form("chkEmailConsent")=1 Then
					strInsert = strInsert & ", EmailConsent"
					strValues = strValues &", '1'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCity"))>0 Then
					strInsert = strInsert & ", City"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtCity"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtWPhone"))>0 Then
					strInsert = strInsert & ", WorkPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtWPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtTravelTime"))>0 Then
					strInsert = strInsert & ", TravelTime"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtTravelTime"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtPager"))>0 Then
					strInsert = strInsert & ", Pager"
					strValues = strValues &", '"& Cstr(Request.Form("txtPager")) & "'"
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
					If Len(Request.Form("txtZipExt"))>0 Then
					strInsert = strInsert & ", Zipext"
					strValues = strValues &", '"& Cstr(Request.Form("txtZipExt")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCellPhone"))>0 Then
					strInsert = strInsert & ", CellPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtCellPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtRace"))>0 Then
					strInsert = strInsert & ", Race"
					strValues = strValues &", '"& Cstr(Request.Form("txtRace")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtEthni"))>0 Then
					strInsert = strInsert & ", Ethnicity"
					strValues = strValues &", '"& Cstr(Request.Form("txtEthni")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCountry"))>0 Then
					strInsert = strInsert & ", Country"
					strValues = strValues &", '"& Cstr(Request.Form("txtCountry")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAPhone"))>0 Then
					strInsert = strInsert & ", AltPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtAPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCitizenship"))>0 Then
					strInsert = strInsert & ", Citizenship"
					strValues = strValues &", '"& Cstr(Request.Form("txtCitizenship")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtEducation"))>0 Then
					strInsert = strInsert & ", Education"
					strValues = strValues &", '"& Cstr(Request.Form("txtEducation")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtPrimLanguage"))>0 Then
					strInsert = strInsert & ", PrimLanguage"
					strValues = strValues &", '"& Cstr(Request.Form("txtPrimLanguage")) & "'"
					End If

					'Add the value if present
					If Request.Form("chkInterpreter")=1 Then
					strInsert = strInsert & ", Interpreter"
					strValues = strValues &", 1"
					Else
					strInsert = strInsert & ", Interpreter"
					strValues = strValues &", 0"
					End If


					'Add the value if present
					If Len(Request.Form("txtHomeCountry"))>0 Then
					strInsert = strInsert & ", HomeCountry"
					strValues = strValues &", '"& Cstr(Request.Form("txtHomeCountry")) & "'"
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


					'Get autonumber field value of record just inserted
					strSQL="SELECT Max(PatientID) AS maxnum FROM PatientDemographic"
					Set objRS1 = objConn.Execute(strSQL)
					maxnum = objRS1("maxnum").Value
					'Set objRS1 = Nothing

					'Close and dereference database objects
					Set objCmd = Nothing

					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select * from PatientDemographic Where PatientID =" & maxnum &" "
					'Open the recordset getting the patient details
					objRS.Open strSQL2, objConn, 1, 3

					Set UserSSN=Server.CreateObject("ADODB.recordset")
					Set UserSSN = objConn.Execute("SELECT SSNAccess FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
					If UserSSN.EOF then
					ViewSSN=FALSE
					Else
					If UserSSN("SSNAccess")=TRUE then
						ViewSSN=TRUE
					Else
						ViewSSN=FALSE
					End If
					End IF
					UserSSN.Close
					Set UserSSN=Nothing
				%>
				<tr>
				<td valign="top" width="597">
					<p>
					<script language=javascript>
					  top.location.href='<%=Session("max2Url")%>default.aspx?tab=demog&MRN=U<%=Replace(MRN,"#","")%>&page=vbs/patient/demographic.asp&ID=<%=maxnum%>';
					</script>
					<!-- #include file="demoDisplay.inc" -->
					<form action="updateDemo.asp" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					<input type="hidden" name="ID" value='<%=maxnum%>'>
					<input type=submit name=btnSubmit value="Edit">
					</form>
					<%
					'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing

					objRS.Close
					Set objRS = Nothing
					objConn.Close
					Set objConn = Nothing
			End If


			End If
					%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

