<%Option Explicit%>
<html>
	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
		<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
	</head>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
					<%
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
					Dim objRSNC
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
					Dim TxOrgan
					Dim myMail
					Dim MRN
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Dim conn_mind
					Dim conn_mindh
					Dim PatientID,sql,rs
					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")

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

					MRN = "U" & Replace(objRS2("HospitalNum"),"-","")
					PatientID = Request.QueryString("ID")

					if Len(Request.QueryString ("Referral"))>0 then%>
				<tr>

				<td valign="top" width="800">


					<%Else%>

			<tr>

				<td valign="top" width="800">

			<%End If%>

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
				<%'Verify user access rights
					Dim UserRS
					Dim UserRS1
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
                    Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")



' *******************************************************************************************************
' * Step1: Display the ID data of a selected recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" Then

			If Request.Form("btnSubmit") = "Update and Email" Then
			        adCmdText = 1

			        'Start building the SQL string to update insurance table
					strSQL = "UPDATE IDClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"

					strSQL = strSQL & ", TxClearanceComment = '"& Cstr(newstr(Request.Form("txtTxClearanceComment"))) & "'"
					strSQL = strSQL & ", TxClearance = '"& Cstr(Request.Form("txtUpdateTxClearance")) & "'"
					strSQL = strSQL & ", TxClearanceBy =  '"& Cstr(UserRS("UserName"))&"'"
					strSQL = strSQL & ", TxClearanceOn =  '"&Cstr(Date)&"'"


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

					'Email NC for updated tx clearance from ID
					Set objRSNC =  Server.CreateObject("ADODB.Recordset")
							        objRSNC.Open "Select Email from qNurseEmail where PatientID ="& Request.QueryString("ID")&" Order by ReferralDate DESC", Oconn, 1, 3


							        Set myMail=CreateObject("CDO.Message")
							        myMail.Subject="You have a message from MAX"
							        myMail.From=userRS1("Email")
							        myMail.Cc=userRS1("Email")&"; kbritten@uw.edu"

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							myMail.TextBody="ID tx clearance updated for patient "&newstr(objRS2("Firstname"))&" "&objRS2("Lastname")&" U"&Replace(Replace(objRS2("HospitalNum"), "#", "''"), CHR(34), "&pound;")&". "&Request.Form("txtTxClearanceComment")


							If Len(objRSNC("Email"))>0 then
							myMail.To=objRSNC("Email")
							Else
							myMail.To=""
							End If

							myMail.Send
							set myMail=nothing
							objRSNC.Close
							Set objRSNC = Nothing

							'Set required variables
					        adCmdText = 1

					        'Insert a communication
					        'Start building the SQL string
					        strInsert = "Insert into Communication (PatientID "
					        strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					        'Add the value if present
					        strInsert = strInsert & ", ComDate"
					        strValues = strValues &", '"&Date() & "' "

					        strInsert = strInsert & ", EmployeeID"
					        strValues = strValues &", '"& Cstr(UserRS1("EmployeeID")) & "' "

					        strInsert = strInsert & ", Type"
					        strValues = strValues &", 'Medical Info' "

					        if Request.Form("txtUpdateTxClearance")="Yes"  then
					        strInsert = strInsert & ", Message"
					        strValues = strValues &", 'Patient CLEARED by Tx Infectious Disease team. "&Request.Form("txtTxClearanceComment")&"' "
					        else
					        strInsert = strInsert & ", Message"
					         strValues = strValues &", 'Patient NOT CLEARED by Tx Infectious Disease team. "&Request.Form("txtTxClearanceComment")&"' "
				            End If

					        'Create the command object
					        Set objCmd1 = Server.CreateObject("ADODB.Command")

					        'Set the command object properties
					        Set objCmd1.ActiveConnection = oConn
					        objCmd1.CommandText = strInsert &") "& strValues &")"
					        objCmd1.CommandType = adCmdText

					        'Execute the command
					        objCmd1.Execute

					        'Close and dereference database objects
					        Set objCmd1 = Nothing


			End If

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1



					If Request.Form("txtEBVPostTxTreat") = "Yes" and Len(Request.Form("txtEBVTxID")) > 0 Then

					Set objRS4 =  Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where TxID='" &Request.Form("txtEBVTxID")&"' ", Oconn, 1, 3

							If Len(objRS4("LiverType"))>0 then TxOrgan="Liver"
							If Len(objRS4("KidneyType"))>0 then TxOrgan="Kidney"
							If Len(objRS4("PancreasType"))>0 then TxOrgan="Pancreas"
							If Len(objRS4("KidneyType"))>0 and Len(objRS4("PancreasType"))>0 then TxOrgan="Kidney/Pancreas"


					   Set objRS1 = oConn.Execute("Select * from IDReviewEBVProtocol where PatientID = " & Request.QueryString("ID") & " and organ<>'Lung' and organ<>'Heart' and TxID = " & Request.Form("txtEBVTxID"))
						If objRS1.EOF Then
							oConn.Execute("Insert into IDReviewEBVProtocol (PatientID,TxID,Organ,TxDate,Week2DueDate,Week4DueDate,Week6DueDate,Week8DueDate,Week10DueDate,Month3DueDate,Month4DueDate,Month5DueDate,Month6DueDate,Month9DueDate,Month12DueDate,Done)" & _
							" Values (" & Request.QueryString("ID") & "," & Request.Form("txtEBVTxID") & ",'"&TxOrgan&"','" &objRS4("TxDate")& "','" & objRS4("TxDate")+14& "','" &DateAdd("d",28,objRS4("TxDate"))&"','" &DateAdd("d",42,objRS4("TxDate"))&"','" &DateAdd("d",56,objRS4("TxDate"))&"','" &DateAdd("d",70,objRS4("TxDate"))&"','" &DateAdd("m",3,objRS4("TxDate"))&"','" &DateAdd("m",4,objRS4("TxDate"))&"','" &DateAdd("m",5,objRS4("TxDate"))&"','" &DateAdd("m",6,objRS4("TxDate"))&"','" &DateAdd("m",9,objRS4("TxDate"))&"','" &DateAdd("m",12,objRS4("TxDate"))&"',0)")
						ElseIf objRS1("Done") Then
							oConn.Execute("UPDATE IDReviewEBVProtocol SET Done = 0 Where PatientID = " & Request.QueryString("ID") & " and organ<>'Lung' and organ<>'Heart' And TxID = " & Request.Form("txtEBVTxID"))
						End If

					objRS4.Close
					Set objRS4 = Nothing
					End If
					If Request.Form("txtEBVPostTxTreat") = "No" Then
						oConn.Execute("UPDATE IDReviewEBVProtocol SET Done = 1 WHERE PatientID = '"& Request.QueryString("ID") &"' and organ<>'Lung' and organ<>'Heart' And TxID = '"&Request.Form("txtEBVTxID")&"' ")
					End If

					If Request.Form("txtHighRiskDonorViral")="Yes" and Len(Request.Form("txtTxID"))>0 then

					        Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select* from IDReviewHighRiskDonors where PatientID = " & Request.QueryString("ID")&" and TxID = "&Request.Form("txtTxID")&"  ", oConn, 1, 3

							Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where TxID=" &Request.Form("txtTxID")&" ", Oconn, 1, 3
							If Len(objRS4("LiverType")) then TxOrgan="Liver"
							If Len(objRS4("KidneyType")) then TxOrgan="Kidney"
							If Len(objRS4("PancreasType")) then TxOrgan="Pancreas"

							if objRS1.EOF  then


							'Start building the SQL string
							strInsert = "Insert into IDReviewHighRiskDonors (PatientID, TxID,  Organ, TxDate, Removed"
							strValues = "Values (" &Request.QueryString("ID")& _
									"," & Request.Form("txtTxID")&", '"&TxOrgan&"','"&objRS4("TxDate")&"', '0'"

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

							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '1 month high risk post-transplant labs due','"&DateAdd("m",1,objRS4("TxDate"))&"'"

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

							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '1-3 months high risk post-transplant labs due','"&DateAdd("m",3,objRS4("TxDate"))&"'"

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

							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '12 months high risk post-transplant labs due','"&DateAdd("m",12,objRS4("TxDate"))&"'"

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

							Elseif objRS1("Removed")  then

							'Start building the SQL string to update table
					        strSQL = "UPDATE IDReviewHighRiskDonors SET "

					        'Add the value to the SQL string
					        strSQL = strSQL & " Removed = '0'"
                            strSQL = strSQL & ", RemovalUser = ''"

					        'Set the Where clause
				        	strSQL = strSQL & " Where (TxID =" & Request.Form("txtTxID")&") "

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

							End IF
							objRS1.Close
					        Set objRS1 = Nothing

					        objRS4.Close
					        Set objRS4 = Nothing


					End If


					If Request.Form("txtHepDonorViral")="Yes" and Len(Request.Form("txtHepTxID"))>0 then

					        Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select* from IDReviewHepCDonors where PatientID = " & Request.QueryString("ID")&" and TxID = "&Request.Form("txtHepTxID")&"  ", oConn, 1, 3

							Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where TxID=" &Request.Form("txtHepTxID")&" ", Oconn, 1, 3
							If Len(objRS4("LiverType")) then TxOrgan="Liver"
							If Len(objRS4("KidneyType")) then TxOrgan="Kidney"
							If Len(objRS4("PancreasType")) then TxOrgan="Pancreas"

							if objRS1.EOF  then


							'Start building the SQL string
							strInsert = "Insert into IDReviewHepCDonors (PatientID, TxID,  Organ, TxDate, Removed"
							strValues = "Values (" &Request.QueryString("ID")& _
									"," & Request.Form("txtHepTxID")&", '"&TxOrgan&"','"&objRS4("TxDate")&"', '0'"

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

							'Start building the SQL string
							strInsert = "Insert into Reminder (PatientID,   Reminder, ReminderDate"
							strValues = "Values (" &Request.QueryString("ID")& _
									", '1 month high risk post-transplant labs due','"&DateAdd("m",1,objRS4("TxDate"))&"'"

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



							Elseif objRS1("Removed")  then

							'Start building the SQL string to update table
					        strSQL = "UPDATE IDReviewHepCDonors SET "

					        'Add the value to the SQL string
					        strSQL = strSQL & " Removed = '0'"
					        strSQL = strSQL & ", RemovalUser = ''"


					        'Set the Where clause
				        	strSQL = strSQL & " Where (TxID =" & Request.Form("txtHepTxID")&") "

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

							End IF
							objRS1.Close
					        Set objRS1 = Nothing

					        objRS4.Close
					        Set objRS4 = Nothing


					End If

					If Request.Form("txtHighRiskDonorViral")="No"  then

					        Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select* from IDReviewHighRiskDonors where PatientID = " & Request.QueryString("ID")&" and Removed ='0' ", oConn, 1, 3


							if not objRS1.EOF then


							'Start building the SQL string to update table
					        strSQL = "UPDATE IDReviewHighRiskDonors SET "

					        'Add the value to the SQL string
					        strSQL = strSQL & " Removed = '1'"
                            strSQL = strSQL & ", RemovalUser = '"& Cstr(UserRS("UserName"))&" "&Date&"'"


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


							End IF
							objRS1.Close
					        Set objRS1 = Nothing




					End If


					If Request.Form("txtHepDonorViral")="No"  then

					        Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select* from IDReviewHepCDonors where PatientID = " & Request.QueryString("ID")&" and Removed ='0' ", oConn, 1, 3


							if not objRS1.EOF then


							'Start building the SQL string to update table
					        strSQL = "UPDATE IDReviewHepCDonors SET "

					        'Add the value to the SQL string
					        strSQL = strSQL & " Removed = '1'"
                            strSQL = strSQL & ", RemovalUser = '"& Cstr(UserRS("UserName"))&" "&Date&"'"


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


							End IF
							objRS1.Close
					        Set objRS1 = Nothing




					End If

					'If ID Tx Clearance entered
					If len(Request.Form("txtTxClearance"))>0 then


					'Send Email to NC
					Set objRSNC =  Server.CreateObject("ADODB.Recordset")
							        objRSNC.Open "Select Email from qNurseEmail where PatientID ="& Request.QueryString("ID")&" Order by ReferralDate DESC", Oconn, 1, 3


							        Set myMail=CreateObject("CDO.Message")
							        myMail.Subject="You have a message from MAX"
							        myMail.From=userRS1("Email")
							        myMail.Cc=userRS1("Email")&"; kbritten@uw.edu"

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							if Request.Form("txtTxClearance")="Yes" then
							myMail.TextBody="ID tx CLEARED patient "&newstr(objRS2("Firstname"))&" "&objRS2("Lastname")&" U"&Replace(Replace(objRS2("HospitalNum"), "#", "''"), CHR(34), "&pound;")&". "&Request.Form("txtTxClearanceComment")
							Else
							myMail.TextBody="ID tx DID NOT CLEAR patient "&newstr(objRS2("Firstname"))&" "&objRS2("Lastname")&" U"&Replace(Replace(objRS2("HospitalNum"), "#", "''"), CHR(34), "&pound;")&". "&Request.Form("txtTxClearanceComment")
							End If

							If Len(objRSNC("Email"))>0 then
							myMail.To=objRSNC("Email")
							Else
							myMail.To=""
							End If

							myMail.Send
							set myMail=nothing
							objRSNC.Close
							Set objRSNC = Nothing


					'Insert Communication
					'Start building the SQL string
					        strInsert = "Insert into Communication (PatientID "
					        strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					        'Add the value if present
					        strInsert = strInsert & ", ComDate"
					        strValues = strValues &", '"&Date() & "' "

					        strInsert = strInsert & ", EmployeeID"
					        strValues = strValues &", '"& Cstr(UserRS1("EmployeeID")) & "' "

					        strInsert = strInsert & ", Type"
					        strValues = strValues &", 'Medical Info' "

					        if Request.Form("txtTxClearance")="Yes"  then
					        strInsert = strInsert & ", Message"
					        strValues = strValues &", 'Patient CLEARED by Tx Infectious Disease team. "&Request.Form("txtTxClearanceComment")&"' "
					        else
					        strInsert = strInsert & ", Message"
					         strValues = strValues &", 'Patient NOT CLEARED by Tx Infectious Disease team. "&Request.Form("txtTxClearanceComment")&"' "
				            End If

					        'Create the command object
					        Set objCmd1 = Server.CreateObject("ADODB.Command")

					        'Set the command object properties
					        Set objCmd1.ActiveConnection = oConn
					        objCmd1.CommandText = strInsert &") "& strValues &")"
					        objCmd1.CommandType = adCmdText

					        'Execute the command
					        objCmd1.Execute

					        'Close and dereference database objects
					        Set objCmd1 = Nothing


					End If



					'Start building the SQL string to update insurance table
					strSQL = "UPDATE IDClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"


					strSQL = strSQL & ", TxClearanceComment = '"& Cstr(newstr(Request.Form("txtTxClearanceComment"))) & "'"
					If len(Request.Form("txtTxClearance"))>0 then
					strSQL = strSQL & ", TxClearance = '"& Cstr(Request.Form("txtTxClearance")) & "'"
					strSQL = strSQL & ", TxClearanceBy =  '"& Cstr(UserRS("UserName"))&"'"
					strSQL = strSQL & ", TxClearanceOn =  '"&Cstr(Date)&"'"
					End If
					strSQL = strSQL & ", TBDx = '"& Cstr(Request.Form("txtTBDx")) & "'"
					strSQL = strSQL & ", TBDxDetail = '"& Cstr(newstr(Request.Form("txtTBDxDetail"))) & "'"
					strSQL = strSQL & ", TBTreatment = '"& Cstr(Request.Form("txtTBTreatment")) & "'"
					strSQL = strSQL & ", TBTreatmentDetail = '"& Cstr(newstr(Request.Form("txtTBTreatmentDetail"))) & "'"
					strSQL = strSQL & ", TBPositive = '"& Cstr(Request.Form("txtTBPositive")) & "'"
					strSQL = strSQL & ", TBPositiveDetail = '"& Cstr(newstr(Request.Form("txtTBPositiveDetail"))) & "'"
					strSQL = strSQL & ", Granulomatous = '"& Cstr(Request.Form("txtGranulomatous")) & "'"
					strSQL = strSQL & ", HxInfections = '"& Cstr(Request.Form("txtHxInfections")) & "'"
					strSQL = strSQL & ", ToInfectLocation = '"& Cstr(Request.Form("txtToInfectLocation")) & "'"
					strSQL = strSQL & ", GranulomatousDetail = '"& Cstr(newstr(Request.Form("txtGranulomatousDetail"))) & "'"
					strSQL = strSQL & ", HxInfectionsDetail = '"& Cstr(newstr(Request.Form("txtHxInfectionsDetail"))) & "'"
					strSQL = strSQL & ", ToInfectLocationDetail = '"& Cstr(newstr(Request.Form("txtToInfectLocationDetail"))) & "'"
					If len(Request.Form("txtTxIDVaccineAssessmt"))>0 then
					strSQL = strSQL & ", TxIDVaccineAssessmt = '"& Cstr(Request.Form("txtTxIDVaccineAssessmt")) & "'"
					End If
					strSQL = strSQL & ", TBExpose = '"& Cstr(Request.Form("txtTBExpose")) & "'"
					strSQL = strSQL & ", TBExposeDetail = '"& Cstr(newstr(Request.Form("txtTBExposeDetail"))) & "'"
					strSQL = strSQL & ", TBPostTxTreat = '"& Cstr(Request.Form("txtTBPostTxTreat")) & "'"
					strSQL = strSQL & ", EBVPostTxTreat = '"& Cstr(Request.Form("txtEBVPostTxTreat")) & "'"


					strSQL = strSQL & ", PPDSkin = '"& Cstr(Request.Form("txtPPDSkin")) & "'"
					If Len(Request.Form("txtPPDSkinDate"))=0 Then
						strSQL = strSQL & ", PPDSkinDate = Null"
					Else
						strSQL = strSQL & ", PPDSkinDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtPPDSkinDate")) & "'"
					End If
					strSQL = strSQL & ", PPDSkinResult = '"& Cstr(Request.Form("txtPPDSkinResult")) & "'"
					strSQL = strSQL & ", PPDSkinDetail = '"& Cstr(Request.Form("txtPPDSkinDetail")) & "'"


					strSQL = strSQL & ", OtherID = '"& Cstr(Request.Form("txtOtherID")) & "'"
					strSQL = strSQL & ", Quantiferon = '"& Cstr(Request.Form("txtQuantiferon")) & "'"
					strSQL = strSQL & ", TSpotTB = '"& Cstr(Request.Form("txtTSpotTB")) & "'"

					If Len(Request.Form("txtSerologyDate"))=0 Then
						strSQL = strSQL & ", SerologyDate = Null"
					Else
						strSQL = strSQL & ", SerologyDate = '"& Cstr(Request.Form("txtSerologyDate")) & "'"
					End If

					strSQL = strSQL & ", HIVScreening = '" & Cstr(Request.Form("txtHIVScreening")) & "'"
					strSQL = strSQL & ", HIVWBlot = '"& Cstr(Request.Form("txtHIVWBlot")) & "'"
					strSQL = strSQL & ", HIVRNA = '"& Cstr(Request.Form("txtHIVRNA")) & "'"
					strSQL = strSQL & ", CMVAb = '"& Cstr(Request.Form("txtCMVAb")) & "'"
					strSQL = strSQL & ", CMVIgG = '"& Cstr(Request.Form("txtCMVIgG")) & "'"
					strSQL = strSQL & ", CMVIgM = '" &Cstr(Request.Form("txtCMVIgM")) & "' "
					strSQL = strSQL & ", HAV = '" &Cstr(Request.Form("txtHAV")) & "'"
					strSQL = strSQL & ", COVIDAb = '" &Cstr(Request.Form("txtCOVIDAb")) & "'"
					strSQL = strSQL & ", COVIDPCR = '" &Cstr(Request.Form("txtCOVIDPCR")) & "'"
					strSQL = strSQL & ", HBcAb = '" &Cstr(Request.Form("txtHBcAb")) & "'"
					strSQL = strSQL & ", HBsAg = '" &Cstr(Request.Form("txtHBsAg")) & "'"
					strSQL = strSQL & ", HBsAb = '" &Cstr(Request.Form("txtHBsAb")) & "'"
					strSQL = strSQL & ", HBaT = '" &Cstr(Request.Form("txtHBaT")) & "'"
					strSQL = strSQL & ", HBeAg = '" &Cstr(Request.Form("txtHBeAg")) & "'"
					strSQL = strSQL & ", HBPCR = '" &Cstr(Request.Form("txtHBPCR")) & "'"
					strSQL = strSQL & ", HCAb = '" &Cstr(Request.Form("txtHCAb")) & "'"
					strSQL = strSQL & ", HCVRNA = '" &Cstr(Request.Form("txtHCVRNA")) & "'"
					strSQL = strSQL & ", EBVIgG = '" &Cstr(Request.Form("txtEBVIgG")) & "'"
					strSQL = strSQL & ", EBVIgM = '" &Cstr(Request.Form("txtEBVIgM")) & "'"
					strSQL = strSQL & ", EBVNA = '" &Cstr(Request.Form("txtEBVNA")) & "'"
					strSQL = strSQL & ", HSV1 = '" &Cstr(Request.Form("txtHSV1")) & "'"
					strSQL = strSQL & ", HSV2 = '" &Cstr(Request.Form("txtHSV2")) & "'"
					strSQL = strSQL & ", RPR = '" &Cstr(Request.Form("txtRPR")) & "'"
					strSQL = strSQL & ", SyphEIA = '" &Cstr(Request.Form("txtSyphEIA")) & "'"
					strSQL = strSQL & ", SyphT = '" &Cstr(Request.Form("txtSyphT")) & "'"
					strSQL = strSQL & ", VDRL = '" &Cstr(Request.Form("txtVDRL")) & "'"
					strSQL = strSQL & ", VDRLT = '" &Cstr(Request.Form("txtVDRLT")) & "'"
					strSQL = strSQL & ", VZV = '" &Cstr(Request.Form("txtVZV")) & "'"
					strSQL = strSQL & ", Rubella = '" &Cstr(Request.Form("txtRubella")) & "'"
					strSQL = strSQL & ", Mumps = '" &Cstr(Request.Form("txtMumps")) & "'"
					strSQL = strSQL & ", Rubeola = '" &Cstr(Request.Form("txtRubeola")) & "'"
					strSQL = strSQL & ", Toxoplasma = '" &Cstr(Request.Form("txtToxoplasma")) & "'"
					strSQL = strSQL & ", CoccidiCF = '" &Cstr(Request.Form("txtCoccidiCF")) & "'"
					strSQL = strSQL & ", CoccidiID = '" &Cstr(Request.Form("txtCoccidiID")) & "'"
					strSQL = strSQL & ", HTLV = '" &Cstr(Request.Form("txtHTLV")) & "'"
					strSQL = strSQL & ", StrongylAb = '" &Cstr(Request.Form("txtStrongylAb")) & "'"
					If Len(Request.Form("txtHIVScreeningDate"))=0 Then
						strSQL = strSQL & ", HIVScreeningDate = Null"
					Else
						strSQL = strSQL & ", HIVScreeningDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHIVScreeningDate")) & "'"
					End If
					If Len(Request.Form("txtHIVConfDate"))=0 Then
						strSQL = strSQL & ", HIVConfDate = Null"
					Else
						strSQL = strSQL & ", HIVConfDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHIVConfDate")) & "'"
					End If

					If Len(Request.Form("txtHIVRNADate"))=0 Then
						strSQL = strSQL & ", HIVRNADate = Null"
					Else
						strSQL = strSQL & ", HIVRNADate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHIVRNADate")) & "'"
					End If

					If Len(Request.Form("txtHDVDate"))=0 Then
						strSQL = strSQL & ", HDVDate = Null"
					Else
						strSQL = strSQL & ", HDVDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHDVDate")) & "'"
					End If
					If Len(Request.Form("txtCMVAbDate"))=0 Then
						strSQL = strSQL & ", CMVAbDate = Null"
					Else
						strSQL = strSQL & ", CMVAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCMVAbDate")) & "'"
					End If
					If Len(Request.Form("txtCMVIgGDate"))=0 Then
						strSQL = strSQL & ", CMVIgGDate = Null"
					Else
						strSQL = strSQL & ", CMVIgGDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCMVIgGDate")) & "'"
					End If
					If Len(Request.Form("txtCMVIgMDate"))=0 Then
						strSQL = strSQL & ", CMVIgMDate = Null"
					Else
						strSQL = strSQL & ", CMVIgMDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCMVIgMDate")) & "'"
					End If
					If Len(Request.Form("txtHBcAbDate"))=0 Then
						strSQL = strSQL & ", HBcAbDate = Null"
					Else
						strSQL = strSQL & ", HBcAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBcAbDate")) & "'"
					End If
					If Len(Request.Form("txtHBsAgDate"))=0 Then
						strSQL = strSQL & ", HBsAgDate = Null"
					Else
						strSQL = strSQL & ", HBsAgDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBsAgDate")) & "'"
					End If
					If Len(Request.Form("txtHBsAbDate"))=0 Then
						strSQL = strSQL & ", HBsAbDate = Null"
					Else
						strSQL = strSQL & ", HBsAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBsAbDate")) & "'"
					End If
					If Len(Request.Form("txtHBVDNADate"))=0 Then
						strSQL = strSQL & ", HBVDNADate = Null"
					Else
						strSQL = strSQL & ", HBVDNADate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBVDNADate")) & "'"
					End If
					If Len(Request.Form("txtHCAbDate"))=0 Then
						strSQL = strSQL & ", HCAbDate = Null"
					Else
						strSQL = strSQL & ", HCAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHCAbDate")) & "'"
					End If
					If Len(Request.Form("txtHCVRNADate"))=0 Then
						strSQL = strSQL & ", HCVRNADate = Null"
					Else
						strSQL = strSQL & ", HCVRNADate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHCVRNADate")) & "'"
					End If
					If Len(Request.Form("txtEBVIgGDate"))=0 Then
						strSQL = strSQL & ", EBVIgGDate = Null"
					Else
						strSQL = strSQL & ", EBVIgGDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtEBVIgGDate")) & "'"
					End If
					If Len(Request.Form("txtEBVIgMDate"))=0 Then
						strSQL = strSQL & ", EBVIgMDate = Null"
					Else
						strSQL = strSQL & ", EBVIgMDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtEBVIgMDate")) & "'"
					End If
					If Len(Request.Form("txtEBVDNADate"))=0 Then
						strSQL = strSQL & ", EBVDNADate = Null"
					Else
						strSQL = strSQL & ", EBVDNADate = '"
						strSQL = strSQL & Cstr(Request.Form("txtEBVDNADate")) & "'"
					End If
					If Len(Request.Form("txtHAVDate"))=0 Then
						strSQL = strSQL & ", HAVDate = Null"
					Else
						strSQL = strSQL & ", HAVDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHAVDate")) & "'"
					End If
					If Len(Request.Form("txtCOVIDAbDate"))=0 Then
						strSQL = strSQL & ", COVIDAbDate = Null"
					Else
						strSQL = strSQL & ", COVIDAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCOVIDAbDate")) & "'"
					End If
					If Len(Request.Form("txtCOVIDPCRDate"))=0 Then
						strSQL = strSQL & ", COVIDPCRDate = Null"
					Else
						strSQL = strSQL & ", COVIDPCRDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCOVIDPCRDate")) & "'"
					End If
					
					
					If Len(Request.Form("txtHSV1Date"))=0 Then
						strSQL = strSQL & ", HSV1Date = Null"
					Else
						strSQL = strSQL & ", HSV1Date = '"
						strSQL = strSQL & Cstr(Request.Form("txtHSV1Date")) & "'"
					End If
					If Len(Request.Form("txtHSV2Date"))=0 Then
						strSQL = strSQL & ", HSV2Date = Null"
					Else
						strSQL = strSQL & ", HSV2Date = '"
						strSQL = strSQL & Cstr(Request.Form("txtHSV2Date")) & "'"
					End If
					If Len(Request.Form("txtVZVDate"))=0 Then
						strSQL = strSQL & ", VZVDate = Null"
					Else
						strSQL = strSQL & ", VZVDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtVZVDate")) & "'"
					End If
					If Len(Request.Form("txtRPRDate"))=0 Then
						strSQL = strSQL & ", RPRDate = Null"
					Else
						strSQL = strSQL & ", RPRDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtRPRDate")) & "'"
					End If
					If Len(Request.Form("txtHTLVDate"))=0 Then
						strSQL = strSQL & ", HTLVDate = Null"
					Else
						strSQL = strSQL & ", HTLVDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHTLVDate")) & "'"
					End If
					If Len(Request.Form("txtHTLV2Date"))=0 Then
						strSQL = strSQL & ", HTLV2Date = Null"
					Else
						strSQL = strSQL & ", HTLV2Date = '"
						strSQL = strSQL & Cstr(Request.Form("txtHTLV2Date")) & "'"
					End If
					If Len(Request.Form("txtHTLV1Date"))=0 Then
						strSQL = strSQL & ", HTLV1Date = Null"
					Else
						strSQL = strSQL & ", HTLV1Date = '"
						strSQL = strSQL & Cstr(Request.Form("txtHTLV1Date")) & "'"
					End If
					If Len(Request.Form("txtHIVWBlotDate"))=0 Then
						strSQL = strSQL & ", HIVWBlotDate = Null"
					Else
						strSQL = strSQL & ", HIVWBlotDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHIVWBlotDate")) & "'"
					End If
					If Len(Request.Form("txtSyphEIADate"))=0 Then
						strSQL = strSQL & ", SyphEIADate = Null"
					Else
						strSQL = strSQL & ", SyphEIADate = '"
						strSQL = strSQL & Cstr(Request.Form("txtSyphEIADate")) & "'"
					End If
					If Len(Request.Form("txtSyphTDate"))=0 Then
						strSQL = strSQL & ", SyphTDate = Null"
					Else
						strSQL = strSQL & ", SyphTDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtSyphTDate")) & "'"
					End If
					If Len(Request.Form("txtHIVNATDate"))=0 Then
						strSQL = strSQL & ", HIVNATDate = Null"
					Else
						strSQL = strSQL & ", HIVNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHIVNATDate")) & "'"
					End If
					If Len(Request.Form("txtHBVNATDate"))=0 Then
						strSQL = strSQL & ", HBVNATDate = Null"
					Else
						strSQL = strSQL & ", HBVNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBVNATDate")) & "'"
					End If
					If Len(Request.Form("txtHCVNATDate"))=0 Then
						strSQL = strSQL & ", HCVNATDate = Null"
					Else
						strSQL = strSQL & ", HCVNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHCVNATDate")) & "'"
					End If
					If Len(Request.Form("txtQuantiferonDate"))=0 Then
						strSQL = strSQL & ", QuantiferonDate = Null"
					Else
						strSQL = strSQL & ", QuantiferonDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtQuantiferonDate")) & "'"
					End If
					If Len(Request.Form("txtTSpotTBDate"))=0 Then
						strSQL = strSQL & ", TSpotTBDate = Null"
					Else
						strSQL = strSQL & ", TSpotTBDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtTSpotTBDate")) & "'"
					End If
					If Len(Request.Form("txtHBaTDate"))=0 Then
						strSQL = strSQL & ", HBaTDate = Null"
					Else
						strSQL = strSQL & ", HBaTDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBaTDate")) & "'"
					End If
					If Len(Request.Form("txtHBeAgDate"))=0 Then
						strSQL = strSQL & ", HBeAgDate = Null"
					Else
						strSQL = strSQL & ", HBeAgDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBeAgDate")) & "'"
					End If
					If Len(Request.Form("txtHBPCRDate"))=0 Then
						strSQL = strSQL & ", HBPCRDate = Null"
					Else
						strSQL = strSQL & ", HBPCRDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBPCRDate")) & "'"
					End If
					If Len(Request.Form("txtEBVNADate"))=0 Then
						strSQL = strSQL & ", EBVNADate = Null"
					Else
						strSQL = strSQL & ", EBVNADate = '"
						strSQL = strSQL & Cstr(Request.Form("txtEBVNADate")) & "'"
					End If
					If Len(Request.Form("txtVDRLDate"))=0 Then
						strSQL = strSQL & ", VDRLDate = Null"
					Else
						strSQL = strSQL & ", VDRLDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtVDRLDate")) & "'"
					End If
					If Len(Request.Form("txtVDRLTDate"))=0 Then
						strSQL = strSQL & ", VDRLTDate = Null"
					Else
						strSQL = strSQL & ", VDRLTDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtVDRLTDate")) & "'"
					End If
					If Len(Request.Form("txtMumpsDate"))=0 Then
						strSQL = strSQL & ", MumpsDate = Null"
					Else
						strSQL = strSQL & ", MumpsDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtMumpsDate")) & "'"
					End If
					If Len(Request.Form("txtRubeolaDate"))=0 Then
						strSQL = strSQL & ", RubeolaDate = Null"
					Else
						strSQL = strSQL & ", RubeolaDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtRubeolaDate")) & "'"
					End If
					If Len(Request.Form("txtRubellaDate"))=0 Then
						strSQL = strSQL & ", RubellaDate = Null"
					Else
						strSQL = strSQL & ", RubellaDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtRubellaDate")) & "'"
					End If
					If Len(Request.Form("txtToxoplasmaDate"))=0 Then
						strSQL = strSQL & ", ToxoplasmaDate = Null"
					Else
						strSQL = strSQL & ", ToxoplasmaDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtToxoplasmaDate")) & "'"
					End If
					If Len(Request.Form("txtStrongylAbDate"))=0 Then
						strSQL = strSQL & ", StrongylAbDate = Null"
					Else
						strSQL = strSQL & ", StrongylAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtStrongylAbDate")) & "'"
					End If

					If Len(Request.Form("txtCoccidiCFDate"))=0 Then
						strSQL = strSQL & ", CoccidiCFDate = Null"
					Else
						strSQL = strSQL & ", CoccidiCFDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCoccidiCFDate")) & "'"
					End If

					If Len(Request.Form("txtCoccidiIDDate"))=0 Then
						strSQL = strSQL & ", CoccidiIDDate = Null"
					Else
						strSQL = strSQL & ", CoccidiIDDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCoccidiIDDate")) & "'"
					End If

					strSQL = strSQL & ", DonorSerology = '"& Cstr(newstr(Request.Form("txtDonorSerology")))&"'"


					strSQL = strSQL & ", VaccHepA = '" &Cstr(Request.Form("txtVaccHepA")) & "'"
					If Len(Request.Form("txtVaccHepADose1"))=0 Then
						strSQL = strSQL & ", VaccHepADose1 = Null"
					Else
						strSQL = strSQL & ", VaccHepADose1 = '"&Cstr(Request.Form("txtVaccHepADose1")) & "'"
					End If
					If Len(Request.Form("txtVaccHepADose2"))=0 Then
						strSQL = strSQL & ", VaccHepADose2 = Null"
					Else
						strSQL = strSQL & ", VaccHepADose2 = '"&Cstr(Request.Form("txtVaccHepADose2")) & "'"
					End If
					If Len(Request.Form("txtVaccHepADose3"))=0 Then
						strSQL = strSQL & ", VaccHepADose3 = Null"
					Else
						strSQL = strSQL & ", VaccHepADose3 = '"&Cstr(Request.Form("txtVaccHepADose3")) & "'"
					End If

					
					strSQL = strSQL & ", VaccHeplisav = '" &Cstr(Request.Form("txtVaccHeplisav")) & "'"
					
					If Len(Request.Form("txtVaccHeplisavDose1"))=0 Then
						strSQL = strSQL & ", VaccHeplisavDose1 = Null"
					Else
						strSQL = strSQL & ", VaccHeplisavDose1 = '"&Cstr(Request.Form("txtVaccHeplisavDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccHeplisavDose2"))=0 Then
						strSQL = strSQL & ", VaccHeplisavDose2 = Null"
					Else
						strSQL = strSQL & ", VaccHeplisavDose2 = '"&Cstr(Request.Form("txtVaccHeplisavDose2")) & "'"
					End If
					strSQL = strSQL & ", VaccHepB = '" &Cstr(Request.Form("txtVaccHepB")) & "'"
					strSQL = strSQL & ", VaccHepBComment = '" &Cstr(Request.Form("txtVaccHepBComment")) & "'"
					If Len(Request.Form("txtVaccHepBDose1"))=0 Then
						strSQL = strSQL & ", VaccHepBDose1 = Null"
					Else
						strSQL = strSQL & ", VaccHepBDose1 = '"&Cstr(Request.Form("txtVaccHepBDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccHepBDose2"))=0 Then
						strSQL = strSQL & ", VaccHepBDose2 = Null"
					Else
						strSQL = strSQL & ", VaccHepBDose2 = '"&Cstr(Request.Form("txtVaccHepBDose2")) & "'"
					End If
					If Len(Request.Form("txtVaccHepBDose3"))=0 Then
						strSQL = strSQL & ", VaccHepBDose3 = Null"
					Else
						strSQL = strSQL & ", VaccHepBDose3 = '"&Cstr(Request.Form("txtVaccHepBDose3")) & "'"
					End If
					If Len(Request.Form("txtVaccHepBDose4"))=0 Then
						strSQL = strSQL & ", VaccHepBDose4 = Null"
					Else
						strSQL = strSQL & ", VaccHepBDose4 = '"&Cstr(Request.Form("txtVaccHepBDose4")) & "'"
					End If
					
					strSQL = strSQL & ", VaccMeninBex = '" &Cstr(Request.Form("txtVaccMeninBex")) & "'"
					If Len(Request.Form("txtVaccMeninBexDose1"))=0 Then
						strSQL = strSQL & ", VaccMeninBexDose1 = Null"
					Else
						strSQL = strSQL & ", VaccMeninBexDose1 = '"&Cstr(Request.Form("txtVaccMeninBexDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccMeninBexDose2"))=0 Then
						strSQL = strSQL & ", VaccMeninBexDose2 = Null"
					Else
						strSQL = strSQL & ", VaccMeninBexDose2 = '"&Cstr(Request.Form("txtVaccMeninBexDose2")) & "'"
					End If
					
					strSQL = strSQL & ", VaccMeninMen = '" &Cstr(Request.Form("txtVaccMeninMen")) & "'"
					If Len(Request.Form("txtVaccMeninMenDose1"))=0 Then
						strSQL = strSQL & ", VaccMeninMenDose1 = Null"
					Else
						strSQL = strSQL & ", VaccMeninMenDose1 = '"&Cstr(Request.Form("txtVaccMeninMenDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccMeninMenDose2"))=0 Then
						strSQL = strSQL & ", VaccMeninMenDose2 = Null"
					Else
						strSQL = strSQL & ", VaccMeninMenDose2 = '"&Cstr(Request.Form("txtVaccMeninMenDose2")) & "'"
					End If
					If Len(Request.Form("txtVaccMeninMenDose3"))=0 Then
						strSQL = strSQL & ", VaccMeninMenDose3 = Null"
					Else
						strSQL = strSQL & ", VaccMeninMenDose3 = '"&Cstr(Request.Form("txtVaccMeninMenDose3")) & "'"
					End If
					If Len(Request.Form("txtVaccMeninMenDose4"))=0 Then
						strSQL = strSQL & ", VaccMeninMenDose4 = Null"
					Else
						strSQL = strSQL & ", VaccMeninMenDose4 = '"&Cstr(Request.Form("txtVaccMeninMenDose4")) & "'"
					End If
					

                    strSQL = strSQL & ", VaccHPV = '" &Cstr(Request.Form("txtVaccHPV")) & "'"
					If Len(Request.Form("txtVaccHPVDose1"))=0 Then
						strSQL = strSQL & ", VaccHPVDose1 = Null"
					Else
						strSQL = strSQL & ", VaccHPVDose1 = '"&Cstr(Request.Form("txtVaccHPVDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccHPVDose2"))=0 Then
						strSQL = strSQL & ", VaccHPVDose2 = Null"
					Else
						strSQL = strSQL & ", VaccHPVDose2 = '"&Cstr(Request.Form("txtVaccHPVDose2")) & "'"
					End If
					If Len(Request.Form("txtVaccHPVDose3"))=0 Then
						strSQL = strSQL & ", VaccHPVDose3 = Null"
					Else
						strSQL = strSQL & ", VaccHPVDose3 = '"&Cstr(Request.Form("txtVaccHPVDose3")) & "'"
					End If
					
					strSQL = strSQL & ", VaccHib = '" &Cstr(Request.Form("txtVaccHib")) & "'"
					If Len(Request.Form("txtVaccHibDose1"))=0 Then
						strSQL = strSQL & ", VaccHibDose1 = Null"
					Else
						strSQL = strSQL & ", VaccHibDose1 = '"&Cstr(Request.Form("txtVaccHibDose1")) & "'"
					End If


					strSQL = strSQL & ", VaccFlu = '" &Cstr(Request.Form("txtVaccFlu")) & "'"
					If Len(Request.Form("txtVaccFluDose1"))=0 Then
						strSQL = strSQL & ", VaccFluDose1 = Null"
					Else
						strSQL = strSQL & ", VaccFluDose1 = '"&Cstr(Request.Form("txtVaccFluDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccFluDose2"))=0 Then
						strSQL = strSQL & ", VaccFluDose2 = Null"
					Else
						strSQL = strSQL & ", VaccFluDose2 = '"&Cstr(Request.Form("txtVaccFluDose2")) & "'"
					End If
					If Len(Request.Form("txtVaccFluDose3"))=0 Then
						strSQL = strSQL & ", VaccFluDose3 = Null"
					Else
						strSQL = strSQL & ", VaccFluDose3 = '"&Cstr(Request.Form("txtVaccFluDose3")) & "'"
					End If
					If Len(Request.Form("txtVaccFluDose4"))=0 Then
						strSQL = strSQL & ", VaccFluDose4 = Null"
					Else
						strSQL = strSQL & ", VaccFluDose4 = '"&Cstr(Request.Form("txtVaccFluDose4")) & "'"
					End If



					strSQL = strSQL & ", VaccMumps = '" &Cstr(Request.Form("txtVaccMumps")) & "'"
					If Len(Request.Form("txtVaccMumpsDose1"))=0 Then
						strSQL = strSQL & ", VaccMumpsDose1 = Null"
					Else
						strSQL = strSQL & ", VaccMumpsDose1 = '"&Cstr(Request.Form("txtVaccMumpsDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccMumpsDose2"))=0 Then
						strSQL = strSQL & ", VaccMumpsDose2 = Null"
					Else
						strSQL = strSQL & ", VaccMumpsDose2 = '"&Cstr(Request.Form("txtVaccMumpsDose2")) & "'"
					End If
					If Len(Request.Form("txtVaccMumpsDose3"))=0 Then
						strSQL = strSQL & ", VaccMumpsDose3 = Null"
					Else
						strSQL = strSQL & ", VaccMumpsDose3 = '"&Cstr(Request.Form("txtVaccMumpsDose3")) & "'"
					End If




					strSQL = strSQL & ", VaccPneumovax = '" &Cstr(Request.Form("txtVaccPneumovax")) & "'"
					If Len(Request.Form("txtVaccPneumovaxDose1"))=0 Then
						strSQL = strSQL & ", VaccPneumovaxDose1 = Null"
					Else
						strSQL = strSQL & ", VaccPneumovaxDose1 = '"&Cstr(Request.Form("txtVaccPneumovaxDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccPneumovaxDose2"))=0 Then
						strSQL = strSQL & ", VaccPneumovaxDose2 = Null"
					Else
						strSQL = strSQL & ", VaccPneumovaxDose2 = '"&Cstr(Request.Form("txtVaccPneumovaxDose2")) & "'"
					End If
					If Len(Request.Form("txtVaccPneumovaxDose3"))=0 Then
						strSQL = strSQL & ", VaccPneumovaxDose3 = Null"
					Else
						strSQL = strSQL & ", VaccPneumovaxDose3 = '"&Cstr(Request.Form("txtVaccPneumovaxDose3")) & "'"
					End If

					strSQL = strSQL & ", VaccPrevnar = '" &Cstr(Request.Form("txtVaccPrevnar")) & "'"
					If Len(Request.Form("txtVaccPrevnarDose1"))=0 Then
						strSQL = strSQL & ", VaccPrevnarDose1 = Null"
					Else
						strSQL = strSQL & ", VaccPrevnarDose1 = '"&Cstr(Request.Form("txtVaccPrevnarDose1")) & "'"
					End If

					strSQL = strSQL & ", VaccTetDiph = '" &Cstr(Request.Form("txtVaccTetDiph")) & "'"
					If Len(Request.Form("txtVaccTetDiphDose1"))=0 Then
						strSQL = strSQL & ", VaccTetDiphDose1 = Null"
					Else
						strSQL = strSQL & ", VaccTetDiphDose1 = '"&Cstr(Request.Form("txtVaccTetDiphDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccTetDiphDose2"))=0 Then
						strSQL = strSQL & ", VaccTetDiphDose2 = Null"
					Else
						strSQL = strSQL & ", VaccTetDiphDose2 = '"&Cstr(Request.Form("txtVaccTetDiphDose2")) & "'"
					End If
					If Len(Request.Form("txtVaccTetDiphDose3"))=0 Then
						strSQL = strSQL & ", VaccTetDiphDose3 = Null"
					Else
						strSQL = strSQL & ", VaccTetDiphDose3 = '"&Cstr(Request.Form("txtVaccTetDiphDose3")) & "'"
					End If

					strSQL = strSQL & ", VaccTwinrix = '" &Cstr(Request.Form("txtVaccTwinrix")) & "'"
					If Len(Request.Form("txtVaccTwinrixDose1"))=0 Then
						strSQL = strSQL & ", VaccTwinrixDose1 = Null"
					Else
						strSQL = strSQL & ", VaccTwinrixDose1 = '"&Cstr(Request.Form("txtVaccTwinrixDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccTwinrixDose2"))=0 Then
						strSQL = strSQL & ", VaccTwinrixDose2 = Null"
					Else
						strSQL = strSQL & ", VaccTwinrixDose2 = '"&Cstr(Request.Form("txtVaccTwinrixDose2")) & "'"
					End If
					If Len(Request.Form("txtVaccTwinrixDose3"))=0 Then
						strSQL = strSQL & ", VaccTwinrixDose3 = Null"
					Else
						strSQL = strSQL & ", VaccTwinrixDose3 = '"&Cstr(Request.Form("txtVaccTwinrixDose3")) & "'"
					End If
					If Len(Request.Form("txtVaccTwinrixDose4"))=0 Then
						strSQL = strSQL & ", VaccTwinrixDose4 = Null"
					Else
						strSQL = strSQL & ", VaccTwinrixDose4 = '"&Cstr(Request.Form("txtVaccTwinrixDose4")) & "'"
					End If

					strSQL = strSQL & ", VaccVaricella = '" &Cstr(Request.Form("txtVaccVaricella")) & "'"
					If Len(Request.Form("txtVaccVaricellaDose1"))=0 Then
						strSQL = strSQL & ", VaccVaricellaDose1 = Null"
					Else
						strSQL = strSQL & ", VaccVaricellaDose1 = '"&Cstr(Request.Form("txtVaccVaricellaDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccVaricellaDose2"))=0 Then
						strSQL = strSQL & ", VaccVaricellaDose2 = Null"
					Else
						strSQL = strSQL & ", VaccVaricellaDose2 = '"&Cstr(Request.Form("txtVaccVaricellaDose2")) & "'"
					End If

					strSQL = strSQL & ", VaccOtherName = '" &Cstr(Request.Form("txtVaccOtherName")) & "'"
					strSQL = strSQL & ", VaccOther = '" &Cstr(Request.Form("txtVaccOther")) & "'"
					If Len(Request.Form("txtVaccOtherDose1"))=0 Then
						strSQL = strSQL & ", VaccOtherDose1 = Null"
					Else
						strSQL = strSQL & ", VaccOtherDose1 = '"&Cstr(Request.Form("txtVaccOtherDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccOtherDose2"))=0 Then
						strSQL = strSQL & ", VaccOtherDose2 = Null"
					Else
						strSQL = strSQL & ", VaccOtherDose2 = '"&Cstr(Request.Form("txtVaccOtherDose2")) & "'"
					End If
					If Len(Request.Form("txtVaccOtherDose3"))=0 Then
						strSQL = strSQL & ", VaccOtherDose3 = Null"
					Else
						strSQL = strSQL & ", VaccOtherDose3 = '"&Cstr(Request.Form("txtVaccOtherDose3")) & "'"
					End If

					strSQL = strSQL & ", VaccZoster = '" &Cstr(Request.Form("txtVaccZoster")) & "'"
					If Len(Request.Form("txtVaccZosterDose1"))=0 Then
						strSQL = strSQL & ", VaccZosterDose1 = Null"
					Else
						strSQL = strSQL & ", VaccZosterDose1 = '"&Cstr(Request.Form("txtVaccZosterDose1")) & "'"
					End If

                    strSQL = strSQL & ", VaccShingrix = '" &Cstr(Request.Form("txtVaccShingrix")) & "'"
					If Len(Request.Form("txtVaccShingrixDose1"))=0 Then
						strSQL = strSQL & ", VaccShingrixDose1 = Null"
					Else
						strSQL = strSQL & ", VaccShingrixDose1 = '"&Cstr(Request.Form("txtVaccShingrixDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccShingrixDose2"))=0 Then
						strSQL = strSQL & ", VaccShingrixDose2 = Null"
					Else
						strSQL = strSQL & ", VaccShingrixDose2 = '"&Cstr(Request.Form("txtVaccShingrixDose2")) & "'"
					End If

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


				'Update PreTxClinical if record exists

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from PreTxClinical where (PatientID =" & Request.QueryString("ID")&")  ", oConn, 1, 3

					If not objRS1.EOF then


					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtSerologyDate"))=0 Then
						strSQL = strSQL & ", SerologyDate = Null"
					Else
						strSQL = strSQL & ", SerologyDate = '"& Cstr(Request.Form("txtSerologyDate")) & "'"
					End If
					strSQL = strSQL & ", HIVScreening = '" & Cstr(Request.Form("txtHIVScreening")) & "'"
					strSQL = strSQL & ", CMVAb = '"& Cstr(Request.Form("txtCMVAb")) & "'"
					strSQL = strSQL & ", CMVIgG = '"& Cstr(Request.Form("txtCMVIgG")) & "'"
					strSQL = strSQL & ", CMVIgM = '" &Cstr(Request.Form("txtCMVIgM")) & "' "
					strSQL = strSQL & ", HAV = '" &Cstr(Request.Form("txtHAV")) & "'"
					strSQL = strSQL & ", HBcAb = '" &Cstr(Request.Form("txtHBcAb")) & "'"
					strSQL = strSQL & ", HBsAg = '" &Cstr(Request.Form("txtHBsAg")) & "'"
					strSQL = strSQL & ", HBsAb = '" &Cstr(Request.Form("txtHBsAb")) & "'"
					strSQL = strSQL & ", HBaT = '" &Cstr(Request.Form("txtHBaT")) & "'"
					strSQL = strSQL & ", HBeAg = '" &Cstr(Request.Form("txtHBeAg")) & "'"
					strSQL = strSQL & ", HBPCR = '" &Cstr(Request.Form("txtHBPCR")) & "'"
					strSQL = strSQL & ", HCAb = '" &Cstr(Request.Form("txtHCAb")) & "'"
					strSQL = strSQL & ", HCVRNA = '" &Cstr(Request.Form("txtHCVRNA")) & "'"
					strSQL = strSQL & ", EBVIgG = '" &Cstr(Request.Form("txtEBVIgG")) & "'"
					strSQL = strSQL & ", EBVIgM = '" &Cstr(Request.Form("txtEBVIgM")) & "'"
					strSQL = strSQL & ", HSV1 = '" &Cstr(Request.Form("txtHSV1")) & "'"
					strSQL = strSQL & ", HSV2 = '" &Cstr(Request.Form("txtHSV2")) & "'"
					strSQL = strSQL & ", RPR = '" &Cstr(Request.Form("txtRPR")) & "'"
					strSQL = strSQL & ", VZV = '" &Cstr(Request.Form("txtVZV")) & "'"
					strSQL = strSQL & ", Rubella = '" &Cstr(Request.Form("txtRubella")) & "'"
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

					objRS1.Close
					Set objRS1 = Nothing






					'Update Additonal Studies

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open	" SELECT  dbo.Workup.PatientID, dbo.AdditionalStudies.* FROM dbo.Workup INNER JOIN dbo.AdditionalStudies ON dbo.Workup.ReferralID = dbo.AdditionalStudies.ReferralID  where (PatientID =" &Request.QueryString("ID")&") and Study ='Vaccinations' ", oConn, 1, 3


					Do While not objRS1.EOF

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE AdditionalStudies SET "

						'Add the value to the SQL string
						strSQL = strSQL & " Study = '"& Cstr(Request.Form("txtStudy"&objRS1("StudyID")))&"'"

						If Len(Request.Form("txtDate"&objRS1("StudyID")))=0 Then
							strSQL = strSQL & ", StudyDate = Null"
						Else
							strSQL = strSQL & ", StudyDate = '"& Cstr(Request.Form("txtDate"&objRS1("StudyID")))&"'"
						End If

						strSQL = strSQL & ", Other = '"& Cstr(Request.Form("txtOther"&objRS1("StudyID")))&"'"
						strSQL = strSQL & ", Findings = '"& Cstr(newstr(Request.Form("txtFindings"&objRS1("StudyID"))))&"'"
						If Request.Form("txtAtUW"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", AtUW = 1 "
						Else strSQL = strSQL & ", AtUW = 0 "
						End If
						If Request.Form("txtCompleted"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", Completed = 1 "
						Else strSQL = strSQL & ", Completed = 0 "
						End If

						'Set the Where clause
						strSQL = strSQL & " Where (StudyID =" & objRS1("StudyID")&") "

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

						If Request.Form("txtDelete"&objRS1("StudyID"))=1 then
							Set objRS =  Server.CreateObject("ADODB.Recordset")
							objRS.Open "Select* from AdditionalStudies where (StudyID =" &objRS1("StudyID")&")", oConn, 1, 3
							objRS.Delete

							'Close and dereference database objects
							objRS.Close
							Set objRS = Nothing
						End IF


					objRS1.MoveNext
					Loop

						objRS1.Close
					Set objRS1 = Nothing


				End If

					'Set required variables
					adCmdText = 1

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qIDClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDPatient"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					if objRS.EOF then
						'Start building the SQL string
						strInsert = "Insert into IDClinical (PatientID"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & " "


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

					Set objRS = objCmd3.Execute

					End If
					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
							<td><form action="infectiousDisease.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
									<input type="hidden" name="Action" value="Update" ID="Hidden1">
							</td>
							<td>Last updated: <%=objRS("LastChange")%>
							<%if FullAccess then%>
							<input type="submit" name=btnSubmit value="Save" ID="Submit2">
								<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1">
								<%End if%>


							<%'If ID consult needed
							Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open	" SELECT  PatientID,HepatologyOnly,  Organ from dbo.Workup  where  (PatientID =" &Request.QueryString("ID")&") and (Status = 'In Workup' or Status ='Activated')   ", oConn, 1, 3

                            Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open	" SELECT  * from max_adm.qIDAdditionalStudy  where  (PatientID =" &Request.QueryString("ID")&")   ", oConn, 1, 3

								if not objRS1.EOF and objRS3.EOF then

									If  objRS1("Organ")="Intestine" or objRS("TBDx")="Yes" or objRS("TBExpose")="Yes" or objRS("TBTreatment")="Yes"  or objRS("TBPositive")="Yes" or objRS("PPDSkinResult")="Positive" or objRS("HXInfections")="Yes" or objRS("Granulomatous")="Yes" or objRS("ToInfectLocation")="Yes"  or objRS("Quantiferon")="Positive" or objRS("HIVScreening")="Positive" or objRS("HIVWBlot")="Positive" or objRS("HIVRNA")="Positive" or objRS("RPR")="Positive" or objRS("SyphT")="Positive" or objRS("SyphEIA")="Positive"  or objRS("SyphEIA")="Positive" or objRS("SyphT")="Positive" or objRS("VDRL")="Positive" or objRS("HTLV")="Positive" or objRS("StrongylAb")="Positive" or (objRS1("Organ")="Liver" and (objRS("Mumps")="Negative" or objRS("Rubeola")="Negative" or objRS("Rubella")="Negative")) then%>

									<a href="../patient/testSchedule.asp?ID=<%=Request.QueryString ("ID")%>" ><font color="red" size = "+1">ID CONSULT NEEDED</font></a>

								<%
								    If not objRS("NotifyIDConsult") or IsNull(objRS("NotifyIDConsult"))  then

								    'Send email  notification NC
								    Set objRSNC =  Server.CreateObject("ADODB.Recordset")
							        objRSNC.Open "Select Email from qNurseEmail where PatientID ="& Request.QueryString("ID")&" Order by ReferralDate DESC", Oconn, 1, 3


							        Set myMail=CreateObject("CDO.Message")
							        myMail.Subject="You have a message from MAX"
							        myMail.From=userRS1("Email")
							        myMail.Cc=userRS1("Email")

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							myMail.TextBody="Infectious Disease consult needed for patient "&newstr(objRS2("Firstname"))&" "&objRS2("Lastname")&" U"&Replace(Replace(objRS2("HospitalNum"), "#", "''"), CHR(34), "&pound;")


							If Len(objRSNC("Email"))>0 then
							myMail.To=objRSNC("Email")
							Else
							myMail.To=""
							End If

							myMail.Send
							set myMail=nothing
							objRSNC.Close
							Set objRSNC = Nothing

							'Set required variables
					        adCmdText = 1

					        'Start building the SQL string to update insurance table
					        strSQL = "UPDATE IDClinical SET "

					        'Add the value to the SQL string
					        strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					        strSQL = strSQL & ", NotifyIDConsult = 1"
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

								    End If
								end If

							objRS1.Close
							Set objRS1 = Nothing

							objRS3.Close
							Set objRS3 = Nothing%>


							<%'If ID Vaccine consult needed
							Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open	" SELECT  PatientID,HepatologyOnly,  Organ from dbo.Workup  where  (PatientID =" &Request.QueryString("ID")&") and (Status = 'In Workup' or Status ='Activated')   ", oConn, 1, 3

                            Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open	" SELECT  * from max_adm.qIDVaccineAssessment  where  (PatientID =" &Request.QueryString("ID")&")   ", oConn, 1, 3

								if not objRS1.EOF and objRS3.EOF then

									If  objRS("TxIDVaccineAssessmt")="Yes"  then%>

									<a href="../patient/testSchedule.asp?ID=<%=Request.QueryString ("ID")%>" ><font color="red" size = "+1">ID VACCINE ASSESSMENT NEEDED</font></a>

								<%
								    If not objRS("NotifyIDVaccine") or IsNull(objRS("NotifyIDVaccine"))  then

								    'Send email  notification NC
								    Set objRSNC =  Server.CreateObject("ADODB.Recordset")
							        objRSNC.Open "Select Email from qNurseEmail where PatientID ="& Request.QueryString("ID")&" Order by ReferralDate DESC", Oconn, 1, 3


							        Set myMail=CreateObject("CDO.Message")
							        myMail.Subject="You have a message from MAX"
							        myMail.From=userRS1("Email")
							        myMail.Cc=userRS1("Email")

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							myMail.TextBody="ID Vaccine Assessment needed for patient "&newstr(objRS2("Firstname"))&" "&objRS2("Lastname")&" U"&Replace(Replace(objRS2("HospitalNum"), "#", "''"), CHR(34), "&pound;")


							If Len(objRSNC("Email"))>0 then
							myMail.To=objRSNC("Email")
							Else
							myMail.To=""
							End If

							myMail.Send
							set myMail=nothing
							objRSNC.Close
							Set objRSNC = Nothing

							'Set required variables
					        adCmdText = 1

					        'Start building the SQL string to update insurance table
					        strSQL = "UPDATE IDClinical SET "

					        'Add the value to the SQL string
					        strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					        strSQL = strSQL & ", NotifyIDVaccine = 1"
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

								    End If
								end If

							objRS1.Close
							Set objRS1 = Nothing

							objRS3.Close
							Set objRS3 = Nothing%>


								</td>
								<td align="right"><input onclick = "window.print();" value="Print" type="button"/></td>

					</tr>
					</table>
					<hr color="#191995">
					<b>TRANSPLANT CLEARANCE</b>
					<%if len(objRS("TxClearance"))>0 then  %>
					<br /><input type=radio name=txtUpdateTxClearance value="Yes" <% If objRS("TxClearance")="Yes" Then Response.Write "CHECKED"%> >Yes
					<input type=radio name=txtUpdateTxClearance value="No" <% If objRS("TxClearance")="No" Then Response.Write "CHECKED"%> >No
					<i> By <%=objRS("TxClearanceBy") %> on <%=objRS("TxClearanceOn") %></i>
					<%if objRS("TxClearanceBy")=UserRS("UserName") then %>
					<input type="submit" name=btnSubmit value="Update and Email" >
					<%end if %>
					<%else %>
					<br /><input type=radio name=txtTxClearance value="Yes" <% If objRS("TxClearance")="Yes" Then Response.Write "CHECKED"%> >Yes
					<input type=radio name=txtTxClearance value="No" <% If objRS("TxClearance")="No" Then Response.Write "CHECKED"%> >No
					<%end if %>
					<br />Comments:<br><textarea rows=3 cols=70 name="txtTxClearanceComment" ID="Textarea5"><%=objRS("TxClearanceComment")%></textarea>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
                        <tr>
                        <td bgcolor="#dbdbdb" width="35%"><b>ID RISK FACTORS</b></td>
                        <td bgcolor="#dbdbdb" width="5%"></td>
                        <td bgcolor="#dbdbdb" width="8%"></td>
                        <td bgcolor="#dbdbdb" width="52%"><b>Comment</b></td>
                        </tr>
                        <tr>
                        <td>Have you ever had a positive TB test (PPD, Quantiferon)?</td>
                       <td ><input type=radio name=txtTBPositive value="Yes" <% If objRS("TBPositive")="Yes" Then Response.Write "CHECKED"%> ID="Radio68">Yes</td>
							<td> <input type=radio name=txtTBPositive value="No" <% If objRS("TBPositive")="No" Then Response.Write "CHECKED"%> ID="Radio69">No</td>
							<td ><textarea rows=2 cols=35 name="txtTBPositiveDetail" ><%=objRS("TBPositiveDetail")%></textarea></td>

                        </tr>
						<tr>
							<td bgcolor="#dbdbdb">Have you ever been previously diagnosed with TB?</td>
							<td bgcolor="#dbdbdb"><input type=radio name=txtTBDx value="Yes" <% If objRS("TBDx")="Yes" Then Response.Write "CHECKED"%> ID="Radio61">Yes</td>
							<td bgcolor="#dbdbdb"><input type=radio name=txtTBDx value="No" <% If objRS("TBDx")="No" Then Response.Write "CHECKED"%> ID="Radio62">No</td>
							<td bgcolor="#dbdbdb"><textarea rows=2 cols=35 name="txtTBDxDetail" ><%=objRS("TBDxDetail")%></textarea></td>

							</tr>
						<tr></tr>
						<tr>
							<td >Have you ever been previously treated for TB or had TB exposure?</td>
							<td ><input type=radio name=txtTBTreatment value="Yes" <% If objRS("TBTreatment")="Yes" Then Response.Write "CHECKED"%> ID="Radio21">Yes</td>
							<td ><input type=radio name=txtTBTreatment value="No" <% If objRS("TBTreatment")="No" Then Response.Write "CHECKED"%> ID="Radio24">No</td>
							<td><textarea rows=2 cols=35 name="txtTBTreatmentDetail" ><%=objRS("TBTreatmentDetail")%></textarea></td>

							</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Have you had close or prolonged contact with someone who was diagnosed with TB?</td>
							<td bgcolor="#dbdbdb"><input type=radio name=txtTBExpose value="Yes" <% If objRS("TBExpose")="Yes" Then Response.Write "CHECKED"%> ID="Radio4">Yes</td>
							<td bgcolor="#dbdbdb"><input type=radio name=txtTBExpose value="No" <% If objRS("TBExpose")="No" Then Response.Write "CHECKED"%> ID="Radio5">No</td>
							<td bgcolor="#dbdbdb"><textarea rows=2 cols=35 name="txtTBExposeDetail" ><%=objRS("TBExposeDetail")%></textarea></td>
							</tr>

						<tr>
							<td>PPD Skin Test done:</td>
							<td ><input type=radio name=txtPPDSkin value="Yes" <% If objRS("PPDSkin")="Yes" Then Response.Write "CHECKED"%> ID="Radio7">Yes</td>
							<td ><input type=radio name=txtPPDSkin value="No" <% If objRS("PPDSkin")="No" Then Response.Write "CHECKED"%> ID="Radio8">No</td>
							<td ><i>Date</i><br><input type=text name=txtPPDSkinDate onBlur="validate_date(this,'PPD Skin Date')" maxlength=10 size=9 value="<%=objRS("PPDSkinDate")%>" ID="Text2">
							<Select name=txtPPDSkinResult ID="Select2">
									<Option <% If objRS("PPDSkinResult")="" Then Response.Write "Selected"%>>
									<Option value="Positive" <% If objRS("PPDSkinResult")="Positive" Then Response.Write "Selected"%>>POS
									<Option value="Negative" <% If objRS("PPDSkinResult")="Negative" Then Response.Write "Selected"%>>NEG
									<Option value="Indeterminate" <% If objRS("PPDSkinResult")="Indeterminate" Then Response.Write "Selected"%>>IND
								</Select>
								<input type=text name=txtPPDSkinDetail maxlength=500 size=20 value="<%=objRS("PPDSkinDetail")%>" ID="Text1"></td>
						</tr>

                        <tr>
                        <td bgcolor="#dbdbdb">History of unusual, severe, or chronic infections.</td>
						<td bgcolor="#dbdbdb"><input type=radio name=txtHxInfections value="Yes" <% If objRS("HxInfections")="Yes" Then Response.Write "CHECKED"%> ID="Radio18">Yes</td>
						<td bgcolor="#dbdbdb"><input type=radio name=txtHxInfections value="No" <% If objRS("HxInfections")="No" Then Response.Write "CHECKED"%> ID="Radio26">No</td>
					    <td bgcolor="#dbdbdb"><textarea rows=2 cols=35 name="txtHxInfectionsDetail" ><%=objRS("HxInfectionsDetail")%></textarea></td>
					    </tr>
					    <tr><td >Radiology evidence of pulmonary nodule or granulomatous disease.</td>
						<td ><input type=radio name=txtGranulomatous value="Yes" <% If objRS("Granulomatous")="Yes" Then Response.Write "CHECKED"%> ID="Radio50">Yes</td>
						<td ><input type=radio name=txtGranulomatous value="No" <% If objRS("Granulomatous")="No" Then Response.Write "CHECKED"%> ID="Radio54">No</td>
						<td ><textarea rows=2 cols=35 name="txtGranulomatousDetail" ><%=objRS("GranulomatousDetail")%></textarea></td>
					</tr>
					<tr><td bgcolor="#dbdbdb">Were you born or have you traveled to Africa, Asian, Middle East, South or Central America?</td>
						<td bgcolor="#dbdbdb"><input type=radio name=txtToInfectLocation value="Yes" <% If objRS("ToInfectLocation")="Yes" Then Response.Write "CHECKED"%> ID="Radio57">Yes</td>
						<td bgcolor="#dbdbdb"><input type=radio name=txtToInfectLocation value="No" <% If objRS("ToInfectLocation")="No" Then Response.Write "CHECKED"%> ID="Radio60">No</td>
					    <td bgcolor="#dbdbdb"><textarea rows=2 cols=35 name="txtToInfectLocationDetail" ><%=objRS("ToInfectLocationDetail")%></textarea></td>
					</tr>
					<%if len(objRS("TxIDVaccineAssessmt"))>0 then %>
					<tr><td >Schedule patient for Vaccine Assessment with Transplant ID.</td>
						<td ><input type=radio name=txtTxIDVaccineAssessmt value="Yes" <% If objRS("TxIDVaccineAssessmt")="Yes" Then Response.Write "CHECKED"%> ID="Radio63">Yes</td>
						<td ><input type=radio name=txtTxIDVaccineAssessmt value="No" <% If objRS("TxIDVaccineAssessmt")="No" Then Response.Write "CHECKED"%> ID="Radio65">No</td>
						<td></td>
						</tr>
					<%end if %>



					</table>


					Comments:<br><textarea rows=3 cols=70 name="txtOtherID" ID="Textarea3"><%=objRS("OtherID")%></textarea>
					<hr>
					<table>
					<tr>
					<%
							Dim EBVDonorViral
							Dim EBVTransplantID

							Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select* from  IDReviewEBVProtocol where PatientID = " & Request.QueryString("ID")&" and Done = '0' and organ<>'Lung' and organ<>'Heart' ", oConn, 1, 3

							if objRS1.EOF then
							EBVDonorViral = "No"
							EBVTransplantID= 0
							Else
							EBVDonorViral="Yes"
							EBVTransplantID= objRS1("TxID")
							End If
							%>

							<td >Needs EBV monitoring post-tx:</td>
							<td><input type=radio name=txtEBVPostTxTreat value="Yes" <% If EBVDonorViral="Yes" Then Response.Write "CHECKED"%> ID="Radio10">Yes
								<input type=radio name=txtEBVPostTxTreat value="No" <% If EBVDonorViral="No" Then Response.Write "CHECKED"%> ID="Radio11">No
								for Transplant:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtEBVTxID >
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" <%If objRS4("TxID")=EBVTransplantID then Response.Write "Selected" %>>
							<%=objRS4("TxDate")&" for "%>
							<%If Len(objRS4("LiverType")) then response.write"L "%>
							<%If Len(objRS4("KidneyType")) then response.write"K "%>
							<%If Len(objRS4("PancreasType")) then response.write "P "%>
							tx</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing
							objRS1.Close
							Set objRS1 = Nothing%>
							</td>

							</tr>
					<tr>

							<td>Needs TB treatment post-tx:</td>
							<td><input type=radio name=txtTBPostTxTreat value="Yes" <% If objRS("TBPostTxTreat")="Yes" Then Response.Write "CHECKED"%> ID="Radio1">Yes
								<input type=radio name=txtTBPostTxTreat value="No" <% If objRS("TBPostTxTreat")="No" Then Response.Write "CHECKED"%> ID="Radio2">No</td>

							</tr>
					<tr>
							<td>Recipient of High Risk Donor:</td>

							<%
							Dim HighRiskDonorViral

							Dim TransplantID


							Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select* from IDReviewHighRiskDonors where PatientID = " & Request.QueryString("ID")&" and Removed = '0' ", oConn, 1, 3

							if objRS1.EOF then
							HighRiskDonorViral = "No"
							TransplantID= 0
							Else
							HighRiskDonorViral="Yes"
							TransplantID= objRS1("TxID")
							End If
							%>

							<td><input type=radio name=txtHighRiskDonorViral value=Yes <% If HighRiskDonorViral="Yes" Then Response.Write "CHECKED"%> >Yes
							<input type=radio name=txtHighRiskDonorViral value=No <% If HighRiskDonorViral="No" Then Response.Write "CHECKED"%> >No
							for Transplant:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtTxID >
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" <%If objRS4("TxID")=TransplantID then Response.Write "Selected" %>>
							<%=objRS4("TxDate")&" for "%>
							<%If Len(objRS4("LiverType")) then response.write"L "%>
							<%If Len(objRS4("KidneyType")) then response.write"K "%>
							<%If Len(objRS4("PancreasType")) then response.write "P "%>
							tx</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

                            objRS1.Close
							Set objRS1 = Nothing
							%>
							</select>
							</td>
					</tr>
					<tr>
							<td>Recipient of Hep C Ab+ Donor:</td>

							<%
							Dim HepDonorViral

							Dim HepTransplantID

							Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select* from IDReviewHepCDonors where PatientID = " & Request.QueryString("ID")&" and Removed = '0' ", oConn, 1, 3

							if objRS1.EOF then
							HepDonorViral = "No"
							HepTransplantID= 0
							Else
							HepDonorViral="Yes"
							HepTransplantID= objRS1("TxID")
							End If
							%>

							<td><input type=radio name=txtHepDonorViral value=Yes <% If HepDonorViral="Yes" Then Response.Write "CHECKED"%> >Yes
							<input type=radio name=txtHepDonorViral value=No <% If HepDonorViral="No" Then Response.Write "CHECKED"%> >No
							for Transplant:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", Oconn, 1, 3
								%>
							<select name=txtHepTxID >
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" <%If objRS4("TxID")=HepTransplantID then Response.Write "Selected" %>>
							<%=objRS4("TxDate")&" for "%>
							<%If Len(objRS4("LiverType")) then response.write"L "%>
							<%If Len(objRS4("KidneyType")) then response.write"K "%>
							<%If Len(objRS4("PancreasType")) then response.write "P "%>
							tx</option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

                            objRS1.Close
							Set objRS1 = Nothing
							%>
							</select>
							</td>
					</tr>
					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
					<tr>
						<td width="30%" align=center><font face="Arial Black">Serologies date:</font> <input type=text name=txtSerologyDate onBlur="validate_date(this,'Serology Date')" size=10 value=<%=objRS("SerologyDate")%>></td>
						<td width="10%">Value</td>
						<td width="15%">Date</td>
						<td width="45%">Lab Result</td>
					</tr>
					</table>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
					<tr>
							<td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table21">
									<tr>
									<td width="15%" align="center"><font face="Arial Black">COVID-19</font></td>
									<td width="15%" bgcolor="#dbdbdb">Antibody, IgG</td>
									<td width="10%">
								
										<Select name=txtCOVIDAb ID="Select38">
											<Option <% If objRS("COVIDAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("COVIDAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("COVIDAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("COVIDAb")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS("COVIDAb")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
										
										</td>
									<td width="15%"><input type=text name=txtCOVIDAbDate size=11 onBlur="validate_date(this,'COVIDAb Date')" maxlength=10 value=<%=objRS("COVIDAbDate")%>></td>
									<td width="45%"><%=GetLab("NCVIGR","237")%></td>
								</tr>
								<tr></tr>
								<tr>
									<td ></td>
									<td bgcolor="#dbdbdb">PCR</td>
									<td >
										<Select name=txtCOVIDPCR ID="Select40">
											<Option <% If objRS("COVIDPCR")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("COVIDPCR")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("COVIDPCR")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("COVIDPCR")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS("COVIDPCR")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
										
										</td>
									<td width="15%"><input type=text name=txtCOVIDPCRDate size=11 onBlur="validate_date(this,'COVIDPCR Date')" maxlength=10 value=<%=objRS("COVIDPCRDate")%>></td>
									<td width="45%"><%=GetLab("NCVRT","238")%></td>
								</tr>
								</Table>
							</td></tr>
					
					
						<tr>
						<td>  <Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table19">
								<tr>
									<td width="15%" align="center"><font face="Arial Black">TB Test</font></td>
									<td width="15%"  bgcolor="#dbdbdb">Quantiferon</td>
									<td width="10%">
										<%if objRS("Quantiferon")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtQuantiferon value=<%=objRS("Quantiferon")%> ID="Hidden8">
										<%Else%>
											<Select name=txtQuantiferon ID="Select29">
											<Option <% If objRS("Quantiferon")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("Quantiferon")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("Quantiferon")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("Quantiferon")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS("Quantiferon")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
											</Select>
										<%end If%>
											</td>
									<td width="15%"><input type=text name=txtQuantiferonDate size=11 onBlur="validate_date(this,'Quantiferon Date')" maxlength=10 value=<%=objRS("QuantiferonDate")%>></td>
									<td width="45%"><%=GetLab("QFINT,QFTINT","201")%></td>
								</tr>
								<tr></tr>
								<tr>
									<td ></td>
									<td bgcolor="#dbdbdb">TSpot</td>
									<td ><%if objRS("TSpotTB")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtTSpotTB value=<%=objRS("TSpotTB")%> ID="Hidden26">
										<%Else%>
										<Select name=txtTSpotTB ID="Select30">
											<Option <% If objRS("TSpotTB")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("TSpotTB")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("TSpotTB")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("TSpotTB")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS("TSpotTB")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtTSpotTBDate size=11 onBlur="validate_date(this,'TSpotTB Date')" maxlength=10 value=<%=objRS("TSpotTBDate")%>></td>
									<td width="45%" ></td>
								</tr>
								</Table>
							</td>
							</tr>
						<tr>
						<td>  <Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
								<tr>
									<td width="15%" align="center"><font face="Arial Black">HIV</font></td>
									<td width="15%"  bgcolor="#dbdbdb">HIV1&2 EIA</td>
									<td width="10%">
										<%if objRS("HIVScreening")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtHIVScreening value=<%=objRS("HIVScreening")%> >
										<%Else%>
											<Select name=txtHIVScreening ID="Select3">
											<Option <% If objRS("HIVScreening")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HIVScreening")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HIVScreening")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("HIVScreening")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS("HIVScreening")="UNK/Cannot Disclose" or objRS("HIVScreening")="Not Done" or objRS("HIVScreening")="Pending" or objRS("HIVScreening")="Unknown" or objRS("HIVScreening")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
											</Select>
										<%end If%>
											</td>
									<td width="15%"><input type=text name=txtHIVScreeningDate size=11 onBlur="validate_date(this,'HIVScreening Date')" maxlength=10 value=<%=objRS("HIVScreeningDate")%>></td>
									<td width="45%"><%=GetLab("H12ER,HAGAB","65")%></td>
								</tr>
								<tr></tr>
								<tr>
									<td ></td>
									<td bgcolor="#dbdbdb">Western Blot</td>
									<td ><%if objRS("HIVWBlot")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtHIVWBlot value=<%=objRS("HIVWBlot")%> ID="Hidden2">
										<%Else%>
										<Select name=txtHIVWBlot ID="Select1">
											<Option <% If objRS("HIVWBlot")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HIVWBlot")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HIVWBlot")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("HIVWBlot")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS("HIVWBlot")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtHIVWBlotDate size=11 onBlur="validate_date(this,'HIVWBlot Date')" maxlength=10 value=<%=objRS("HIVWBlotDate")%>></td>
									<td width="45%"><%=GetLab("H1WR","0")%></td>
									</tr>
								<tr></tr>
								<tr>
									<td ></td>
									<td bgcolor="#dbdbdb">RNA</td>
									<td ><%if objRS("HIVRNA")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtHIVRNA value=<%=objRS("HIVRNA")%> ID="Hidden27">
										<%Else%>
										<Select name=txtHIVRNA ID="Select31">
											<Option <% If objRS("HIVRNA")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HIVRNA")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HIVRNA")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("HIVRNA")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS("HIVRNA")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtHIVRNADate size=11 onBlur="validate_date(this,'HIVRNA Date')" maxlength=10 value=<%=objRS("HIVRNADate")%>></td>
									<td width="45%"><%=GetLab("HRRSLT","0")%></td>
									</tr>
								</Table>
							</td>
							</tr>
							<tr>
							<td>
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
								<tr>
									<td width="15%"  align="center"><font face="Arial Black">CMV</font></td>
									<td width="15%"   bgcolor="#dbdbdb">Antibody</td>
									<td  width="10%">
										<%if objRS("CMVAb")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtCMVAb value=<%=objRS("CMVAb")%> ID="Hidden3">
										<%Else%>
										<Select name=txtCMVAb ID="Select4">
											<Option <% If objRS("CMVAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("CMVAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("CMVAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("CMVAb")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS("CMVAb")="UNK/Cannot Disclose" or objRS("CMVAb")="Pending" or objRS("CMVAb")="Not Done" or objRS("CMVAb")="Unknown" or objRS("CMVAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
											</Select>
											<%end If%>
										</td>
									<td width="15%"><input type=text name=txtCMVAbDate size=11 onBlur="validate_date(this,'CMVAb Date')" maxlength=10 value=<%=objRS("CMVAbDate")%>></td>
									<td width="45%"><%=GetLab("CMVRES","59")%></td>
									</tr>
								<tr></tr>
								<tr>
									<td ></td>
									<td  bgcolor="#dbdbdb"><font color="Purple">IgG</td>
									<td><%if objRS("CMVIgG")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtCMVIgG value=<%=objRS("CMVIgG")%> ID="Hidden4">
										<%Else%>
										<Select name=txtCMVIgG ID="Select5">
											<Option <% If objRS("CMVIgG")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("CMVIgG")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("CMVIgG")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("CMVIgG")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS("CMVIgG")="UNK/Cannot Disclose" or objRS("CMVIgG")="Pending" or objRS("CMVIgG")="Not Done" or objRS("CMVIgG")="Unknown" or objRS("CMVIgG")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtCMVIgGDate size=11 onBlur="validate_date(this,'CMVIgG Date')" maxlength=10 value=<%=objRS("CMVIgGDate")%>></td>
									<td width="45%"><%=GetLab("CMVGR,RCMVG","164")%></td>
									</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb"><font color="Purple">IgM</td>
									<td><%if objRS("CMVIgM")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtCMVIgM value=<%=objRS("CMVIgM")%> ID="Hidden5">
										<%Else%>
										<Select name=txtCMVIgM ID="Select6">
											<Option <% If objRS("CMVIgM")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("CMVIgM")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("CMVIgM")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("CMVIgM")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS("CMVIgM")="UNK/Cannot Disclose" or objRS("CMVIgM")="Pending" or objRS("CMVIgM")="Not Done" or objRS("CMVIgM")="Unknown" or objRS("CMVIgM")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtCMVIgMDate size=11 onBlur="validate_date(this,'CMVIgM Date')" maxlength=10 value=<%=objRS("CMVIgMDate")%>></td>
									<td width="45%"><%=GetLab("CMVMR,RCMVM","163")%></td>
									</tr>
								</Table>
							</td>
							</tr>
							<tr>
							<td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
									<tr>
									<td width="15%" align="center"><font face="Arial Black">HAV</font></td>
									<td width="15%" bgcolor="#dbdbdb">Antibody</td>
									<td width="10%">
									<%if objRS("HAV")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtHAV value=<%=objRS("HAV")%> ID="Hidden6">
										<%Else%>
										<Select name=txtHAV ID="Select17">
											<Option <% If objRS("HAV")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HAV")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HAV")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("HAV")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS("HAV")="UNK/Cannot Disclose"  or objRS("HAV")="Cannot Disclose" or objRS("HAV")="Pending" or objRS("HAV")="Not Done" Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtHAVDate size=11 onBlur="validate_date(this,'HAV Date')" maxlength=10 value=<%=objRS("HAVDate")%>></td>
									<td width="45%"><%=GetLab("HA,HAGAR","64")%></td>
								</tr>
								</Table>
							</td></tr>
							<tr>
							<td>
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table8">
								<tr>
									<td width="15%" align="center"><font face="Arial Black">HBV</font></td>
									<td width="15%"  bgcolor="#dbdbdb"><font color="Purple">Core Antibody</td>
									<td width="10%">
										<%if objRS("HBcAb")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtHBcAb value=<%=objRS("HBcAb")%> ID="Hidden7">
										<%Else%>
										<Select name=txtHBcAb ID="Select7">
											<Option <% If objRS("HBcAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HBcAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HBcAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("HBcAb")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS("HBcAb")="UNK/Cannot Disclose" or objRS("HBcAb")="Pending" or objRS("HBcAb")="Not Done" or objRS("HBcAb")="Unknown" or objRS("HBcAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK

											</Select>
											<%end If%>
										</td>
									<td width="15%"><input type=text name=txtHBcAbDate size=11 onBlur="validate_date(this,'HBcAb Date')" maxlength=10 value=<%=objRS("HBcAbDate")%>></td>
									<td width="45%"><%=GetLab("BCAB","62")%></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb"><font color="Purple">Surface Antigen</td>
									<td>

										<Select name=txtHBsAg ID="Select8">
											<Option <% If objRS("HBsAg")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HBsAg")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HBsAg")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("HBsAg")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS("HBsAg")="UNK/Cannot Disclose" or objRS("HBsAg")="Pending" or objRS("HBsAg")="Not Done" or objRS("HBsAg")="Unknown" or objRS("HBsAg")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
											</Select>

										</td>
									<td width="15%"><input type=text name=txtHBsAgDate size=11 onBlur="validate_date(this,'HBsAg Date')" maxlength=10 value=<%=objRS("HBsAgDate")%>></td>
									<td width="45%"><%=GetLab("HBAG,HBAGX","60")%></td>
								</tr>
							<tr></tr>
								<tr>
									<td align="center"></td>
									<td bgcolor="#dbdbdb">Surface Antibody</td>
									<td>

									<Select name=txtHBsAb ID="Select9">
											<Option <% If objRS("HBsAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HBsAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HBsAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("HBsAb")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose"  <% If objRS("HBsAb")="UNK/Cannot Disclose" or objRS("HBsAb")="Pedning" or objRS("HBsAb")="Not Done" or objRS("HBsAb")="Unknown" or objRS("HBsAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtHBsAbDate size=11 onBlur="validate_date(this,'HBsAb Date')" maxlength=10 value=<%=objRS("HBsAbDate")%>></td>
									<td width="45%"><%=GetLab("BSAB","61")%></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Antibody Titer</td>
									<td><input type=text name=txtHBaT maxlength=50 size=5 value="<%=objRS("HBaT")%>" ID="Text49"></td>
									<td width="15%"><input type=text name=txtHBaTDate size=11 onBlur="validate_date(this,'HBaT Date')" maxlength=10 value=<%=objRS("HBaTDate")%>></td>
									<td width="45%"><%=GetLab("IUAB","109")%></td>
									</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">E Antigen</td>
									<td>
									<%if objRS("HBeAg")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtHBeAg value=<%=objRS("HBeAg")%> ID="Hidden11">
										<%Else%>
									<Select name=txtHBeAg ID="Select10">
											<Option <% If objRS("HBeAg")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HBeAg")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HBeAg")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("HBeAg")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS("HBeAg")="UNK/Cannot Disclose" or objRS("HBeAg")="Pending" or objRS("HBeAg")="Not Done" or objRS("HBeAg")="Unknown" or objRS("HBeAg")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtHBeAgDate size=11 onBlur="validate_date(this,'HBeAg Date')" maxlength=10 value=<%=objRS("HBeAgDate")%>></td>
									<td width="45%"><%=GetLab("HEAG","112")%></td>
									</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">PCR Quant</td>
									<td><input type=text name=txtHBPCR maxlength=50 size=5 value="<%=objRS("HBPCR")%>" ID="Text48"></td>
									<td width="15%"><input type=text name=txtHBPCRDate size=11 onBlur="validate_date(this,'HBPCR Date')" maxlength=10 value=<%=objRS("HBPCRDate")%>></td>
									<td width="45%"><%=GetLab("HBVPQR,HBVQR","113")%></td>
									</tr>
								</Table>
							</td>
							</tr>
							<tr>
							<td>
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table10">
								<tr>
									<td align="center" width="15%"><font face="Arial Black">HCV</font></td>
									<td width="15%" bgcolor="#dbdbdb"><font color="Purple">Antibody</td>
									<td width="10%">
									<%if objRS("HCAb")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtHCAb value=<%=objRS("HCAb")%> ID="Hidden12">
										<%Else%>
									<Select name=txtHCAb ID="Select12">
											<Option <% If objRS("HCAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HCAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HCAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("HCAb")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS("HCAb")="UNK/Cannot Disclose" or objRS("HCAb")="Not Done" or objRS("HCAb")="Pending"  or objRS("HCAb")="Unknown" or objRS("HCAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtHCAbDate size=11 onBlur="validate_date(this,'HCAb Date')" maxlength=10 value=<%=objRS("HCAbDate")%>></td>
									<td width="45%"><%=GetLab("HCABR,HCABRX","63")%></td>
									</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">HCV RNA</td>
									<td>

									<Select name=txtHCVRNA ID="Select13">
											<Option <% If objRS("HCVRNA")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HCVRNA")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HCVRNA")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("HCVRNA")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS("HCVRNA")="UNK/Cannot Disclose" or objRS("HCVRNA")="Not Done" or objRS("HCVRNA")="Pending" or objRS("HCVRNA")="Unknown" or objRS("HCVRNA")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtHCVRNADate size=11 onBlur="validate_date(this,'HCVRNA Date')" maxlength=10 value=<%=objRS("HCVRNADate")%>></td>
									<td width="45%"><%=GetLab("HCQNR","148")%></td>
									</tr>
								</Table>
							</td>
							</tr>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table12">
								<tr>
									<td width="15%" align="center"><font face="Arial Black">EBV</font></td>
									<td width="15%" bgcolor="#dbdbdb"><font color="Purple">IgG</td>
									<td width="10%">
									<%if objRS("EBVIgG")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtEBVIgG value=<%=objRS("EBVIgG")%> ID="Hidden14">
										<%Else%>
									<Select name=txtEBVIgG ID="Select15">
											<Option <% If objRS("EBVIgG")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("EBVIgG")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("EBVIgG")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("EBVIgG")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose"  <% If objRS("EBVIgG")="UNK/Cannot Disclose" or objRS("EBVIgG")="Pending" or objRS("EBVIgG")="Not Done" or objRS("EBVIgG")="Unknown" or objRS("EBVIgG")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtEBVIgGDate size=11 onBlur="validate_date(this,'EBVIgG Date')" maxlength=10 value=<%=objRS("EBVIgGDate")%>></td>
									<td width="45%"><%=GetLab("EBVIGG","71")%></td>
									</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">IgM</td>
									<td>
									<%if objRS("EBVIgM")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtEBVIgM value=<%=objRS("EBVIgM")%> ID="Hidden15">
										<%Else%>
									<Select name=txtEBVIgM ID="Select16">
											<Option <% If objRS("EBVIgM")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("EBVIgM")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("EBVIgM")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("EBVIgM")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose"  <% If objRS("EBVIgM")="UNK/Cannot Disclose" or objRS("EBVIgM")="Pending" or objRS("EBVIgM")="Not Done" or objRS("EBVIgM")="Cannot Disclose" or objRS("EBVIgM")="Unknown" Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtEBVIgMDate size=11 onBlur="validate_date(this,'EBVIgM Date')" maxlength=10 value=<%=objRS("EBVIgMDate")%>></td>
									<td width="45%"><%=GetLab("EBVIGM","72")%></td>
									</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Nuclear Antibody</td>
									<td>
									<%if objRS("EBVNA")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtEBVNA value=<%=objRS("EBVNA")%> ID="Hidden16">
										<%Else%>
									<Select name=txtEBVNA ID="Select3">
											<Option <% If objRS("EBVNA")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("EBVNA")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("EBVNA")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS("EBVNA")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose"  <% If objRS("EBVNA")="UNK/Cannot Disclose" then response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtEBVNADate size=11 onBlur="validate_date(this,'EBVNA Date')" maxlength=10 value=<%=objRS("EBVNADate")%>></td>
									<td width="45%"><%=GetLab("EBVNA","73")%></td>
									</tr>
								</Table>
							</td></tr>
							<tr>
							<td>
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table13">
								<tr>
									<td width="15%" align="center"><font face="Arial Black">HSV</font></td>
									<td width="15%" bgcolor="#dbdbdb">Type I</td>
									<td width="10%">
									<%if objRS("HSV1")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtHSV1 value=<%=objRS("HSV1")%> ID="Hidden17">
										<%Else%>
									<Select name=txtHSV1 ID="Select18">
											<Option <% If objRS("HSV1")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HSV1")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HSV1")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("HSV1")="Unknown" or objRS("HSV1")="Pending" or  objRS("HSV1")="Not Done" or objRS("HSV1")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										    <Option value="Indeterminate" <% If objRS("HSV1")="Indeterminate" Then Response.Write "Selected"%>>IND
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtHSV1Date size=11 onBlur="validate_date(this,'HSV1 Date')" maxlength=10 value=<%=objRS("HSV1Date")%>></td>
									<td width="45%"><%=GetLab("HSWBR,HSWRS1","69")%></td>
									</tr>
								<tr></tr>
								<tr>
									<td ></td>
									<td  bgcolor="#dbdbdb">Type II</td>
									<td >
									<%if objRS("HSV2")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtHSV2 value=<%=objRS("HSV2")%> ID="Hidden18">
										<%Else%>
									<Select name=txtHSV2 ID="Select19">
											<Option <% If objRS("HSV2")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HSV2")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HSV2")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("HSV2")="Unknown" or objRS("HSV2")="Pending" or objRS("HSV2")="Not Done" or objRS("HSV2")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										    <Option value="Indeterminate" <% If objRS("HSV2")="Indeterminate" Then Response.Write "Selected"%>>IND
										    </Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtHSV2Date size=11 onBlur="validate_date(this,'HSV2 Date')" maxlength=10 value=<%=objRS("HSV2Date")%>></td>
									<td width="45%"><%=GetLab("HSWBR,HSWRS2","222")%></td>
									</tr>
								</Table>
							</td></tr>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table14">
								<tr>
									<td width="15%" align="center"><font face="Arial Black">Syphilis</font></td>
									<td width="15%" bgcolor="#dbdbdb">RPR</td>
									<td width="10%">
									<%if objRS("RPR")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtRPR value=<%=objRS("RPR")%> ID="Hidden19">
										<%Else%>
									<Select name=txtRPR ID="Select20">
											<Option <% If objRS("RPR")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("RPR")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("RPR")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("RPR")="UNK/Cannot Disclose" or objRS("RPR")="Unknown" or objRS("RPR")="Pending" or objRS("RPR")="Indeterminate" or objRS("RPR")="Not Done" or objRS("RPR")="Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtRPRDate size=11 onBlur="validate_date(this,'RPR Date')" maxlength=10 value=<%=objRS("RPRDate")%>></td>
									<td width="45%"><%=GetLab("RPR,RPRSCB","194")%></td>
									</tr>
								</tr>
							<tr></tr>
								<tr>
									<td width="15%" ></td></td>
									<td width="15%" bgcolor="#dbdbdb">T. Pallidum</td>
									<td width="10%">
									<%if objRS("SyphT")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtSyphT value=<%=objRS("SyphT")%> ID="Hidden29">
										<%Else%>
									<Select name=txtSyphT ID="Select32">
											<Option <% If objRS("SyphT")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("SyphT")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("SyphT")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("SyphT")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtSyphTDate size=11 onBlur="validate_date(this,'SyphT Date')" maxlength=10 value=<%=objRS("SyphTDate")%>></td>
									<td width="45%"><%=GetLab("SYPHT","235")%></td>
									</tr>		
							<tr></tr>
								<tr>
									<td width="15%" ></td></td>
									<td width="15%" bgcolor="#dbdbdb">Antibody EIA</td>
									<td width="10%">
									<%if objRS("SyphEIA")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtSyphEIA value=<%=objRS("SyphEIA")%> ID="Hidden9">
										<%Else%>
									<Select name=txtSyphEIA ID="Select14">
											<Option <% If objRS("SyphEIA")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("SyphEIA")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("SyphEIA")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("SyphEIA")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtSyphEIADate size=11 onBlur="validate_date(this,'SyphEIA Date')" maxlength=10 value=<%=objRS("SyphEIADate")%>></td>
									<td width="45%"><%=GetLab("SYPHGI","195")%></td>
									</tr>
								
							<tr></tr>
								<tr>
									<td align="center"></td>
									<td bgcolor="#dbdbdb">VDRL</td>
									<td>

									<Select name=txtVDRL ID="Select27">
											<Option <% If objRS("VDRL")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("VDRL")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("VDRL")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose"  <% If objRS("VDRL")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtVDRLDate size=11 onBlur="validate_date(this,'VDRL Date')" maxlength=10 value=<%=objRS("VDRLDate")%>></td>
									<td width="45%"><%=GetLab("RCVDRL","0")%></td>

								</tr>
								<tr></tr>

								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">VDRL Titer</td>
									<td><input type=text name=txtVDRLT maxlength=50 size=5 value="<%=objRS("VDRLT")%>" ID="Text42"></td>
									<td width="15%"><input type=text name=txtVDRLTDate size=11 onBlur="validate_date(this,'VDRLT Date')" maxlength=10 value=<%=objRS("VDRLTDate")%>></td>
									<td width="45%" ></td>
								</tr>

								</tr>

								</table>
							</td></tr>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table15">
									<tr>
									<td width="15%" align="center"><font face="Arial Black">Varicella</font></td>
									<td width="15%" bgcolor="#dbdbdb">VZV</td>
									<td width="10%">
									<%if objRS("VZV")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtVZV value=<%=objRS("VZV")%> ID="Hidden20">
										<%Else%>
									<Select name=txtVZV ID="Select21">
											<Option <% If objRS("VZV")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("VZV")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("VZV")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("VZV")="UNK/Cannot Disclose" or objRS("VZV")="Unknown" or objRS("VZV")="Pending" or objRS("VZV")="Indeterminate" or objRS("VZV")="Not Done" or objRS("VZV")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtVZVDate size=11 onBlur="validate_date(this,'VZV Date')" maxlength=10 value=<%=objRS("VZVDate")%>></td>
									<td width="45%"><%=GetLab("VZS,IN15","70")%></td>
									</tr>
								</table>
							</td></tr>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table16">
								<tr>
									<td width="15%" align="center"><font face="Arial Black">MMR</font></td>
									<td width="15%" bgcolor="#dbdbdb">Mumps</td>
									<td width="10%" >
									<%if objRS("Mumps")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtMumps value=<%=objRS("Mumps")%> ID="Hidden22">
										<%Else%>
									<Select name=txtMumps ID="Select23">
											<Option <% If objRS("Mumps")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("Mumps")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("Mumps")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Equivocal" <% If objRS("Mumps")="Equivocal" Then Response.Write "Selected"%>>EQUI
											<Option value="UNK/Cannot Disclose" <% If objRS("Mumps")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtMumpsDate size=11 onBlur="validate_date(this,'Mumps Date')" maxlength=10 value=<%=objRS("MumpsDate")%>></td>
									<td width="45%"><%=GetLab("MPISR","200")%></td>
									</tr>
							<tr></tr>
									<tr>
									<td width="15%" ></td>
									<td width="15%" bgcolor="#dbdbdb">Measles(Rubeola)</td>
									<td width="10%">
									<%if objRS("Rubeola")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtRubeola value=<%=objRS("Rubeola")%> ID="Hidden21">
										<%Else%>
									<Select name=txtRubeola ID="Select22">
											<Option <% If objRS("Rubeola")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("Rubeola")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("Rubeola")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Equivocal" <% If objRS("Rubeola")="Equivocal" Then Response.Write "Selected"%>>EQUI
											<Option value="UNK/Cannot Disclose" <% If objRS("Rubeola")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtRubeolaDate size=11 onBlur="validate_date(this,'Rubeola Date')" maxlength=10 value=<%=objRS("RubeolaDate")%>></td>
									<td width="45%"><%=GetLab("RBISR","199")%></td>
									</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td width="15%" bgcolor="#dbdbdb">Rubella(German Measles)</td>
									<td width="10%">
									<%if objRS("Rubella")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtRubella value=<%=objRS("Rubella")%> ID="Hidden23">
										<%Else%>
									<Select name=txtRubella ID="Select24">
											<Option <% If objRS("Rubella")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("Rubella")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("Rubella")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Equivocal" <% If objRS("Rubella")="Equivocal" Then Response.Write "Selected"%>>EQUI
											<Option value="UNK/Cannot Disclose" <% If objRS("Rubella")="UNK/Cannot Disclose" or objRS("Rubella")="Unknown" or objRS("Rubella")="Pending" or objRS("Rubella")="Indeterminate" or objRS("Rubella")="Not Done" or objRS("Rubella")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtRubellaDate size=11 onBlur="validate_date(this,'Rubella Date')" maxlength=10 value=<%=objRS("RubellaDate")%>></td>
									<td width="45%"><%=GetLab("RUAS","68")%></td>
									</tr>
								</Table>
							</td></tr>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table11">
									<tr>
									<td width="15%" align="center"><font face="Arial Black">Toxoplasma</font></td>
									<td width="15%" bgcolor="#dbdbdb">IgG</td>
									<td width="10%">
									<%if objRS("Toxoplasma")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtToxoplasma value=<%=objRS("Toxoplasma")%> ID="Hidden24">
										<%Else%>
									<Select name=txtToxoplasma ID="Select25">
											<Option <% If objRS("Toxoplasma")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("Toxoplasma")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("Toxoplasma")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Equivocal" <% If objRS("Toxoplasma")="Equivocal" Then Response.Write "Selected"%>>EQUI
											<Option value="UNK/Cannot Disclose" <% If objRS("Toxoplasma")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtToxoplasmaDate size=11 onBlur="validate_date(this,'Toxoplasma Date')" maxlength=10 value=<%=objRS("ToxoplasmaDate")%>></td>
									<td width="45%"><%=GetLab("TXGE,TOXOGI,TXIS","66")%></td>
									</tr>
								</table>
							</td></tr>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table17">
									<tr>
									<td width="15%" align="center"><font face="Arial Black">HTLV</font></td>
									<td width="15%" bgcolor="#dbdbdb">Western Blot</td>
									<td width="10%">
									<%if objRS("HTLV")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtHTLV value=<%=objRS("HTLV")%> ID="Hidden25">
										<%Else%>
									<Select name=txtHTLV ID="Select26">
											<Option <% If objRS("HTLV")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HTLV")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HTLV")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Equivocal" <% If objRS("HTLV")="Equivocal" Then Response.Write "Selected"%>>EQUI
											<Option value="UNK/Cannot Disclose" <% If objRS("HTLV")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtHTLVDate size=11 onBlur="validate_date(this,'HTLV Date')" maxlength=10 value=<%=objRS("HTLVDate")%>></td>
									<td width="45%"><%=GetLab("RHTLVC","0")%></td>
									</tr>
								</table>
							</td></tr>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table18">
									<tr>
									<td width="15%" align="center"><font face="Arial Black">Strongyloides</font></td>
									<td width="15%" bgcolor="#dbdbdb">Antibody</td>
									<td width="10%">
									<%if objRS("StrongylAb")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtStrongylAb value=<%=objRS("StrongylAb")%> ID="Hidden10">
										<%Else%>
									<Select name=txtStrongylAb ID="Select28">
											<Option <% If objRS("StrongylAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("StrongylAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("StrongylAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Equivocal" <% If objRS("StrongylAb")="Equivocal" Then Response.Write "Selected"%>>EQUI
											<Option value="UNK/Cannot Disclose" <% If objRS("StrongylAb")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtStrongylAbDate size=11 onBlur="validate_date(this,'StrongylAb Date')" maxlength=10 value=<%=objRS("StrongylAbDate")%>></td>
									<td width="45%"><%=GetLab("RSTR2G,RSTR3G","219")%></td>
									</tr>
								</table>
							</td></tr>
							<tr>
							<td>
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table20">
								<tr>
									<tr>
									<td width="15%" align="center"><font face="Arial Black">Coccidioides</font></td>
									<td width="15%" bgcolor="#dbdbdb">Ab by CF</td>
									<td width="10%"><input type=text name=txtCoccidiCF maxlength=50 size=5 value="<%=objRS("CoccidiCF")%>" ID="Text43"></td>
									<td width="15%"><input type=text name=txtCoccidiCFDate size=11 onBlur="validate_date(this,'CoccidiCF Date')" maxlength=10 value=<%=objRS("CoccidiCFDate")%>></td>
									<td width="45%"><%=GetLab("RCOCCF","220")%></td>
									</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Ab by ID</td>
									<td>
									<%if objRS("CoccidiID")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtCoccidiID value=<%=objRS("CoccidiID")%> >
										<%Else%>
									<Select name=txtCoccidiID ID="Select33">
											<Option <% If objRS("CoccidiID")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("CoccidiID")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("CoccidiID")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Equivocal" <% If objRS("CoccidiID")="Equivocal" Then Response.Write "Selected"%>>EQUI
											<Option value="UNK/Cannot Disclose" <% If objRS("CoccidiID")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtCoccidiIDDate size=11 onBlur="validate_date(this,'CoccidiID Date')" maxlength=10 value=<%=objRS("CoccidiIDDate")%>></td>
									<td width="45%"><%=GetLab("RCOCID","221")%></td>
									</tr>
								</Table>
							</td>
							</tr>
						</table>
                        Deceased Donor Serology:<br><textarea rows=3 cols=70 name="txtDonorSerology" ID="Textarea2"><%=objRS("DonorSerology")%></textarea>

						<hr>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr><td colspan="3"><font face="Arial Black">Vaccinations </font><i> (not needed if grey)</i></td>
							<td ><i>Dose 1</i></td>
							<td ><i>Dose 2</i></td>
							<td ><i>Dose 3</i></td>
							<td ><i>Dose 4</i></td>
						</tr>
						<tr>
							<td width="10%"></td>
							<td width="22%" bgcolor="#dbdbdb">Hepatitis A:</td>
							<td width="23%" <%if objRS("HAV")="Positive" then response.Write "bgcolor=#dbdbdb" %> ><input type=radio name=txtVaccHepA value="Yes" <% If objRS("VaccHepA")="Yes" Then Response.Write "CHECKED"%> ID="Radio16">Yes
								<input type=radio name=txtVaccHepA value="No" <% If objRS("VaccHepA")="No" Then Response.Write "CHECKED"%> ID="Radio17">No
								</td>
							<td  width="15%" <%if objRS("HAV")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccHepADose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccHepADose1")%>" ID="Text8"></td>
							<td  width="15%" <%if objRS("HAV")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccHepADose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccHepADose2")%>" ID="Text10"></td>
							<td  width="15%" <%if objRS("HAV")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccHepADose3 maxlength=10 onBlur="validate_date(this,'Dose 3 Date')" size=9 value="<%=objRS("VaccHepADose3")%>" ID="Text13"></td>

						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Hepatitis B:</td>
							<td <%if  objRS("HBsAg")="Positive" or objRS("HBsAb")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=radio name=txtVaccHepB value="Yes" <% If objRS("VaccHepB")="Yes" Then Response.Write "CHECKED"%> ID="Radio19">Yes
								<input type=radio name=txtVaccHepB value="No" <% If objRS("VaccHepB")="No" Then Response.Write "CHECKED"%> ID="Radio20">No</td>
							<td <%if  objRS("HBsAg")="Positive" or objRS("HBsAb")="Positive"  then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccHepBDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccHepBDose1")%>" ID="Text11"></td>
							<td <%if  objRS("HBsAg")="Positive" or objRS("HBsAb")="Positive"  then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccHepBDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccHepBDose2")%>" ID="Text12"></td>
							<td <%if  objRS("HBsAg")="Positive" or objRS("HBsAb")="Positive"  then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccHepBDose3 maxlength=10 onBlur="validate_date(this,'Dose 3 Date')" size=9 value="<%=objRS("VaccHepBDose3")%>" ID="Text14"></td>
							<td <%if  objRS("HBsAg")="Positive" or objRS("HBsAb")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccHepBDose4 maxlength=10 onBlur="validate_date(this,'Dose 4 Date')" size=9 value="<%=objRS("VaccHepBDose4")%>" ID="Text9"></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Heplisav-B:</td>
							<td <%if  objRS("HBsAg")="Positive" or objRS("HBsAb")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=radio name=txtVaccHeplisav value="Yes" <% If objRS("VaccHeplisav")="Yes" Then Response.Write "CHECKED"%> ID="Radio48">Yes
								<input type=radio name=txtVaccHeplisav value="No" <% If objRS("VaccHeplisav")="No" Then Response.Write "CHECKED"%> ID="Radio49">No</td>
							<td <%if  objRS("HBsAg")="Positive" or objRS("HBsAb")="Positive"  then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccHeplisavDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccHeplisavDose1")%>" ID="Text27"></td>
							<td <%if  objRS("HBsAg")="Positive" or objRS("HBsAb")="Positive"  then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccHeplisavDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccHeplisavDose2")%>" ID="Text28"></td>
							<td></td>
							<td></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Twinrix:</td>
							<td ><input type=radio name=txtVaccTwinrix value="Yes" <% If objRS("VaccTwinrix")="Yes" Then Response.Write "CHECKED"%> ID="Radio52">Yes
								<input type=radio name=txtVaccTwinrix value="No" <% If objRS("VaccTwinrix")="No" Then Response.Write "CHECKED"%> ID="Radio53">No</td>
							<td ><input type=text name=txtVaccTwinrixDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccTwinrixDose1")%>" ID="Text36"></td>
							<td ><input type=text name=txtVaccTwinrixDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccTwinrixDose2")%>" ID="Text37"></td>
							<td ><input type=text name=txtVaccTwinrixDose3 maxlength=10 onBlur="validate_date(this,'Dose 3 Date')" size=9 value="<%=objRS("VaccTwinrixDose3")%>" ID="Text38"></td>
							<td ><input type=text name=txtVaccTwinrixDose4 maxlength=10 onBlur="validate_date(this,'Dose 4 Date')" size=9 value="<%=objRS("VaccTwinrixDose4")%>" ID="Text16"></td>
						</tr>
						<tr>
							<td ></td>
							<td ></td>
							<td ></td>
							<td colspan= "3" <%if objRS("HBcAb")="Positive" or objRS("HBsAg")="Positive" or objRS("HBsAb")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccHepBComment  size=40 value="<%=objRS("VaccHepBComment")%>" ID="Text3"></td>
							</tr>
						<tr></tr>

						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Influenza:</td>
							<td ><input type=radio name=txtVaccFlu value="Yes" <% If objRS("VaccFlu")="Yes" Then Response.Write "CHECKED"%> ID="Radio22">Yes
								<input type=radio name=txtVaccFlu value="No" <% If objRS("VaccFlu")="No" Then Response.Write "CHECKED"%> ID="Radio23">No</td>
							<td ><input type=text name=txtVaccFluDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccFluDose1")%>" ID="Text15"></td>
							<td ><input type=text name=txtVaccFluDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccFluDose2")%>" ID="Text19"></td>
							<td ><input type=text name=txtVaccFluDose3 maxlength=10 onBlur="validate_date(this,'Dose 3 Date')" size=9 value="<%=objRS("VaccFluDose3")%>" ID="Text20"></td>
							<td ><input type=text name=txtVaccFluDose4 maxlength=10 onBlur="validate_date(this,'Dose 4 Date')" size=9 value="<%=objRS("VaccFluDose4")%>" ID="Text23"></td>
						</tr>
                        <tr></tr>

						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">HPV:</td>
							<td ><input type=radio name=txtVaccHPV value="Yes" <% If objRS("VaccHPV")="Yes" Then Response.Write "CHECKED"%> ID="Radio51">Yes
								<input type=radio name=txtVaccHPV value="No" <% If objRS("VaccHPV")="No" Then Response.Write "CHECKED"%> ID="Radio64">No</td>
							<td ><input type=text name=txtVaccHPVDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccHPVDose1")%>" ID="Text34"></td>
							<td ><input type=text name=txtVaccHPVDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccHPVDose2")%>" ID="Text35"></td>
							<td ><input type=text name=txtVaccHPVDose3 maxlength=10 onBlur="validate_date(this,'Dose 3 Date')" size=9 value="<%=objRS("VaccHPVDose3")%>" ID="Text45"></td>
							<td ></td>
						</tr>
						<tr></tr>

						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">MMR:</td>
							<td <%if objRS("Mumps")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=radio name=txtVaccMumps value="Yes" <% If objRS("VaccMumps")="Yes" Then Response.Write "CHECKED"%> ID="Radio31">Yes
								<input type=radio name=txtVaccMumps value="No" <% If objRS("VaccMumps")="No" Then Response.Write "CHECKED"%> ID="Radio32">No</td>
							<td <%if objRS("Mumps")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccMumpsDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccMumpsDose1")%>" ID="Text24"></td>
							<td <%if objRS("Mumps")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccMumpsDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccMumpsDose2")%>" ID="Text25"></td>
							<td <%if objRS("Mumps")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccMumpsDose3 maxlength=10 onBlur="validate_date(this,'Dose 3 Date')" size=9 value="<%=objRS("VaccMumpsDose3")%>" ID="Text33"></td>

						</tr>

						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Pneumovax: </td>
							<td ><input type=radio name=txtVaccPneumovax value="Yes" <% If objRS("VaccPneumovax")="Yes" Then Response.Write "CHECKED"%> ID="Radio43">Yes
								<input type=radio name=txtVaccPneumovax value="No" <% If objRS("VaccPneumovax")="No" Then Response.Write "CHECKED"%> ID="Radio44">No</td>
							<td ><input type=text name=txtVaccPneumovaxDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccPneumovaxDose1")%>" ID="Text26"></td>
							<td ><input type=text name=txtVaccPneumovaxDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccPneumovaxDose2")%>" ID="Text29"></td>
							<td ><input type=text name=txtVaccPneumovaxDose3 maxlength=10 onBlur="validate_date(this,'Dose 3 Date')" size=9 value="<%=objRS("VaccPneumovaxDose3")%>" ID="Text17"></td>

						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Prevnar-13: </td>
							<td ><input type=radio name=txtVaccPrevnar value="Yes" <% If objRS("VaccPrevnar")="Yes" Then Response.Write "CHECKED"%> ID="Radio3">Yes
								<input type=radio name=txtVaccPrevnar value="No" <% If objRS("VaccPrevnar")="No" Then Response.Write "CHECKED"%> ID="Radio6">No</td>
							<td ><input type=text name=txtVaccPrevnarDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccPrevnarDose1")%>" ID="Text44"></td>
							<td ></td>
							<td ></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Tdap:</td>
							<td ><input type=radio name=txtVaccTetDiph value="Yes" <% If objRS("VaccTetDiph")="Yes" Then Response.Write "CHECKED"%> ID="Radio46">Yes
								<input type=radio name=txtVaccTetDiph value="No" <% If objRS("VaccTetDiph")="No" Then Response.Write "CHECKED"%> ID="Radio47">No</td>
							<td ><input type=text name=txtVaccTetDiphDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccTetDiphDose1")%>" ID="Text30"></td>
							<td ><input type=text name=txtVaccTetDiphDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccTetDiphDose2")%>" ID="Text31"></td>
							<td ><input type=text name=txtVaccTetDiphDose3 maxlength=10 onBlur="validate_date(this,'Dose 3 Date')" size=9 value="<%=objRS("VaccTetDiphDose3")%>" ID="Text32"></td>
						</tr>


						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Varicella:</td>
							<td <%if objRS("VZV")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=radio name=txtVaccVaricella value="Yes" <% If objRS("VaccVaricella")="Yes" Then Response.Write "CHECKED"%> ID="Radio55">Yes
								<input type=radio name=txtVaccVaricella value="No" <% If objRS("VaccVaricella")="No" Then Response.Write "CHECKED"%> ID="Radio56">No</td>
							<td <%if objRS("VZV")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccVaricellaDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccVaricellaDose1")%>" ID="Text39"></td>
							<td <%if objRS("VZV")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccVaricellaDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccVaricellaDose2")%>" ID="Text40"></td>
							<td <%if objRS("VZV")="Positive" then response.Write "bgcolor=#dbdbdb" %>></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Zoster:</td>
							<td ><input type=radio name=txtVaccZoster value="Yes" <% If objRS("VaccZoster")="Yes" Then Response.Write "CHECKED"%> ID="Radio58">Yes
								<input type=radio name=txtVaccZoster value="No" <% If objRS("VaccZoster")="No" Then Response.Write "CHECKED"%> ID="Radio59">No</td>
							<td ><input type=text name=txtVaccZosterDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccZosterDose1")%>" ID="Text41"></td>
							<td ></td>
							<td ></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Shingrix:</td>
							<td ><input type=radio name=txtVaccShingrix value="Yes" <% If objRS("VaccShingrix")="Yes" Then Response.Write "CHECKED"%> ID="Radio27">Yes
								<input type=radio name=txtVaccShingrix value="No" <% If objRS("VaccShingrix")="No" Then Response.Write "CHECKED"%> ID="Radio45">No</td>
							<td ><input type=text name=txtVaccShingrixDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccShingrixDose1")%>" ID="Text21"></td>
							<td ><input type=text name=txtVaccShingrixDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccShingrixDose2")%>" ID="Text22"></td>
							<td ></td>
						</tr>
						<tr></tr>
                        <tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Meningococcal (Menactra or Menveo):</td>
							<td ><input type=radio name=txtVaccMeninMen value="Yes" <% If objRS("VaccMeninMen")="Yes" Then Response.Write "CHECKED"%> ID="Radio70">Yes
								<input type=radio name=txtVaccMeninMen value="No" <% If objRS("VaccMeninMen")="No" Then Response.Write "CHECKED"%> ID="Radio71">No</td>
							<td ><input type=text name=txtVaccMeninMenDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccMeninMenDose1")%>" ID="Text47"></td>
							<td ><input type=text name=txtVaccMeninMenDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccMeninMenDose2")%>" ID="Text50"></td>
							<td ><input type=text name=txtVaccMeninMenDose3 maxlength=10 onBlur="validate_date(this,'Dose 3 Date')" size=9 value="<%=objRS("VaccMeninMenDose3")%>" ID="Text51"></td>
							<td ><input type=text name=txtVaccMeninMenDose4 maxlength=10 onBlur="validate_date(this,'Dose 4 Date')" size=9 value="<%=objRS("VaccMeninMenDose4")%>" ID="Text54"></td>
							
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Meningococcal (Bexero):</td>
							<td ><input type=radio name=txtVaccMeninBex value="Yes" <% If objRS("VaccMeninBex")="Yes" Then Response.Write "CHECKED"%> ID="Radio72">Yes
								<input type=radio name=txtVaccMeninBex value="No" <% If objRS("VaccMeninBex")="No" Then Response.Write "CHECKED"%> ID="Radio73">No</td>
							<td ><input type=text name=txtVaccMeninBexDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccMeninBexDose1")%>" ID="Text52"></td>
							<td ><input type=text name=txtVaccMeninBexDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccMeninBexDose2")%>" ID="Text53"></td>
							<td ></td>
							<td ></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Haemophilus influenza b (Hib):</td>
							<td ><input type=radio name=txtVaccHib value="Yes" <% If objRS("VaccHib")="Yes" Then Response.Write "CHECKED"%> ID="Radio66">Yes
								<input type=radio name=txtVaccHib value="No" <% If objRS("VaccHib")="No" Then Response.Write "CHECKED"%> ID="Radio67">No</td>
							<td ><input type=text name=txtVaccHibDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccHibDose1")%>" ID="Text46"></td>
							<td ></td>
							<td ></td>
							<td ></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Other:<input type=text name=txtVaccOtherName maxlength=50 size=11 value="<%=objRS("VaccOtherName")%>" ></td>
							<td ><input type=radio name=txtVaccOther value="Yes" <% If objRS("VaccOther")="Yes" Then Response.Write "CHECKED"%> ID="Radio9">Yes
								<input type=radio name=txtVaccOther value="No" <% If objRS("VaccOther")="No" Then Response.Write "CHECKED"%> ID="Radio25">No</td>
							<td ><input type=text name=txtVaccOtherDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccOtherDose1")%>" ID="Text4"></td>
							<td ><input type=text name=txtVaccOtherDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccOtherDose2")%>" ID="Text5"></td>
							<td ><input type=text name=txtVaccOtherDose3 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccOtherDose3")%>" ID="Text6"></td>

						</tr>
					</table>
				<font face="Arial Black">Additional Studies</font>
				<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")

					objRS4.Open	" SELECT  dbo.Workup.PatientID, dbo.AdditionalStudies.* FROM dbo.Workup INNER JOIN dbo.AdditionalStudies ON dbo.Workup.ReferralID = dbo.AdditionalStudies.ReferralID  where (PatientID =" &objRS("PatientID")&") and Study ='Vaccinations' ", oConn, 1, 3%>
				<table>
				<%If not objRS4.EOF then%>
				<tr><td bgcolor="#dbdbdb" width="2%" align="center">Delete</td>
								<td bgcolor="#dbdbdb" width="20%" align="center">Study <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="2%" align="center">At UW</td>
								<td bgcolor="#dbdbdb" width="18%" align="center">Study Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="2%" align="center">Completed</td>
								<td bgcolor="#dbdbdb" width="60%" align="center">Findings</td>
							</tr>
				<%end if%>
				<%Do While not objRS4.EOF%>
				<tr><td align="center"><input type=checkbox name="txtDelete<%=objRS4("StudyID")%>" value=1 ID="Checkbox7"></td>
								<td align="center"><Select name="txtStudy<%=objRS4("StudyID")%>" ID="Select11">
											<Option <% If objRS4("Study")="Vaccinations" Then Response.Write "Selected"%>>Vaccinations

											</Select>
										<input type=text name="txtOther<%=objRS4("StudyID")%>" maxlength=250 size=20 value="<%=objRS4("Other")%>" ID="Text7"></td>
								<td align="center"><input type=checkbox name="txtAtUW<%=objRS4("StudyID")%>" value=1 <% If objRS4("AtUW") Then Response.Write "CHECKED"%> ID="Checkbox1"></td>
								<td align="center"><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')" maxlength=10 value="<%=objRS4("StudyDate")%>" ID="Text18"></td>
								<td align="center"><input type=checkbox name="txtCompleted<%=objRS4("StudyID")%>" value=1 <% If objRS4("Completed") Then Response.Write "CHECKED"%> ID="Checkbox6"></td>
								<td align="center"><textarea rows=10 cols=60 name="txtFindings<%=objRS4("StudyID")%>" ID="Textarea1"><%=objRS4("Findings")%></textarea></td>

							</tr>
							<%objRS4.MoveNext
							Loop%>
						</table>
				<%objRS4.Close
				Set objRS4 = Nothing%>
					<hr>



				<%If FullAccess then%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>

						<tr>
							<td><input type="submit" name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset"></form></td>

                             <td><form target="report" action="OutVaccinesFax.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type=submit name=btnSubmit value="Outside Immunization FAX"></form></td>
						</tr>
					</table>
				<%Else%>
					</form>
				<%End If%>

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step2: Display the Serology data of a selected donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					If Len(Request.Form("txtHBVNAT"))>0 Then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'NAT Testing','"&Cstr(Request.Form("txtHBVNATDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					End If


					'Start building the SQL string to update insurance table
					strSQL = "UPDATE IDClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"

					strSQL = strSQL & ", TBDx = '"& Cstr(Request.Form("txtTBDx")) & "'"
					strSQL = strSQL & ", TBTreatment = '"& Cstr(Request.Form("txtTBTreatment")) & "'"
					strSQL = strSQL & ", TBTreatmentDetail = '"& Cstr(Request.Form("txtTBTreatmentDetail")) & "'"
					strSQL = strSQL & ", Granulomatous = '"& Cstr(Request.Form("txtGranulomatous")) & "'"
					strSQL = strSQL & ", HxInfections = '"& Cstr(Request.Form("txtHxInfections")) & "'"
					strSQL = strSQL & ", ToInfectLocation = '"& Cstr(Request.Form("txtToInfectLocation")) & "'"
					strSQL = strSQL & ", TBExpose = '"& Cstr(Request.Form("txtTBExpose")) & "'"

					strSQL = strSQL & ", OtherID = '"& Cstr(Request.Form("txtOtherID")) & "'"
					strSQL = strSQL & ", Quantiferon = '"& Cstr(Request.Form("txtQuantiferon")) & "'"

					If Len(Request.Form("txtSerologyDate"))=0 Then
						strSQL = strSQL & ", SerologyDate = Null"
					Else
						strSQL = strSQL & ", SerologyDate = '"& Cstr(Request.Form("txtSerologyDate")) & "'"
					End If

					strSQL = strSQL & ", HIVScreening = '" & Cstr(Request.Form("txtHIVScreening")) & "'"
					strSQL = strSQL & ", HIVWBlot = '"& Cstr(Request.Form("txtHIVWBlot")) & "'"

					If len(Request.Form("txtHIVNAT"))>0 then
					strSQL = strSQL & ", HIVNAT = '" &Cstr(Request.Form("txtHIVNAT")) & "'"
					End if
					strSQL = strSQL & ", CMVAb = '"& Cstr(Request.Form("txtCMVAb")) & "'"
					strSQL = strSQL & ", CMVIgG = '"& Cstr(Request.Form("txtCMVIgG")) & "'"
					strSQL = strSQL & ", CMVIgM = '" &Cstr(Request.Form("txtCMVIgM")) & "' "
					strSQL = strSQL & ", HAV = '" &Cstr(Request.Form("txtHAV")) & "'"
					strSQL = strSQL & ", COVIDAb = '" &Cstr(Request.Form("txtCOVIDAb")) & "'"
					strSQL = strSQL & ", COVIDPCR = '" &Cstr(Request.Form("txtCOVIDPCR")) & "'"
					
					strSQL = strSQL & ", HBcAb = '" &Cstr(Request.Form("txtHBcAb")) & "'"
					strSQL = strSQL & ", HBsAg = '" &Cstr(Request.Form("txtHBsAg")) & "'"
					strSQL = strSQL & ", HBsAb = '" &Cstr(Request.Form("txtHBsAb")) & "'"
					If len(Request.Form("txtHBVNAT"))>0 then
					strSQL = strSQL & ", HBVNAT = '" &Cstr(Request.Form("txtHBVNAT")) & "'"
					End If
					strSQL = strSQL & ", HCAb = '" &Cstr(Request.Form("txtHCAb")) & "'"
					strSQL = strSQL & ", HCVRNA = '" &Cstr(Request.Form("txtHCVRNA")) & "'"
					If Len(Request.Form("txtHCVNAT"))>0 then
					strSQL = strSQL & ", HCVNAT = '" &Cstr(Request.Form("txtHCVNAT")) & "'"
					End IF
					strSQL = strSQL & ", EBVIgG = '" &Cstr(Request.Form("txtEBVIgG")) & "'"
					strSQL = strSQL & ", EBVIgM = '" &Cstr(Request.Form("txtEBVIgM")) & "'"
					strSQL = strSQL & ", EBVNA = '" &Cstr(Request.Form("txtEBVNA")) & "'"
					strSQL = strSQL & ", HSV1 = '" &Cstr(Request.Form("txtHSV1")) & "'"
					strSQL = strSQL & ", HSV2 = '" &Cstr(Request.Form("txtHSV2")) & "'"
					strSQL = strSQL & ", RPR = '" &Cstr(Request.Form("txtRPR")) & "'"
					strSQL = strSQL & ", SyphEIA = '" &Cstr(Request.Form("txtSyphEIA")) & "'"
                    strSQL = strSQL & ", SyphT = '" &Cstr(Request.Form("txtSyphT")) & "'"
					strSQL = strSQL & ", VZV = '" &Cstr(Request.Form("txtVZV")) & "'"

					strSQL = strSQL & ", HTLV = '" &Cstr(Request.Form("txtHTLV")) & "'"
					strSQL = strSQL & ", HTLV1 = '" &Cstr(Request.Form("txtHTLV1")) & "'"
					strSQL = strSQL & ", HTLV2 = '" &Cstr(Request.Form("txtHTLV2")) & "'"
					strSQL = strSQL & ", WestNileNAT = '" &Cstr(Request.Form("txtWestNileNAT")) & "'"
					strSQL = strSQL & ", WestNileIgM = '" &Cstr(Request.Form("txtWestNileIgM")) & "'"
					strSQL = strSQL & ", WestNileIgG = '" &Cstr(Request.Form("txtWestNileIgG")) & "'"

					If Len(Request.Form("txtQuantiferonDate"))=0 Then
						strSQL = strSQL & ", QuantiferonDate = Null"
					Else
						strSQL = strSQL & ", QuantiferonDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtQuantiferonDate")) & "'"
					End If

					If Len(Request.Form("txtHIVScreeningDate"))=0 Then
						strSQL = strSQL & ", HIVScreeningDate = Null"
					Else
						strSQL = strSQL & ", HIVScreeningDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHIVScreeningDate")) & "'"
					End If
					If Len(Request.Form("txtHIVWBlotDate"))=0 Then
						strSQL = strSQL & ", HIVWBlotDate = Null"
					Else
						strSQL = strSQL & ", HIVWBlotDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHIVWBlotDate")) & "'"
					End If

					If Len(Request.Form("txtHIVNATDate"))=0 Then
						strSQL = strSQL & ", HIVNATDate = Null"
					Else
						strSQL = strSQL & ", HIVNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHIVNATDate")) & "'"
					End If


					If Len(Request.Form("txtCMVAbDate"))=0 Then
						strSQL = strSQL & ", CMVAbDate = Null"
					Else
						strSQL = strSQL & ", CMVAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCMVAbDate")) & "'"
					End If
					If Len(Request.Form("txtCMVIgGDate"))=0 Then
						strSQL = strSQL & ", CMVIgGDate = Null"
					Else
						strSQL = strSQL & ", CMVIgGDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCMVIgGDate")) & "'"
					End If
					If Len(Request.Form("txtCMVIgMDate"))=0 Then
						strSQL = strSQL & ", CMVIgMDate = Null"
					Else
						strSQL = strSQL & ", CMVIgMDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCMVIgMDate")) & "'"
					End If
					If Len(Request.Form("txtHAVDate"))=0 Then
						strSQL = strSQL & ", HAVDate = Null"
					Else
						strSQL = strSQL & ", HAVDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHAVDate")) & "'"
					End If
					If Len(Request.Form("txtCOVIDAbDate"))=0 Then
						strSQL = strSQL & ", COVIDAbDate = Null"
					Else
						strSQL = strSQL & ", COVIDAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCOVIDAbDate")) & "'"
					End If
					If Len(Request.Form("txtCOVIDPCRDate"))=0 Then
						strSQL = strSQL & ", COVIDPCRDate = Null"
					Else
						strSQL = strSQL & ", COVIDPCRDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCOVIDPCRDate")) & "'"
					End If

					If Len(Request.Form("txtHBcAbDate"))=0 Then
						strSQL = strSQL & ", HBcAbDate = Null"
					Else
						strSQL = strSQL & ", HBcAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBcAbDate")) & "'"
					End If
					If Len(Request.Form("txtHBsAgDate"))=0 Then
						strSQL = strSQL & ", HBsAgDate = Null"
					Else
						strSQL = strSQL & ", HBsAgDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBsAgDate")) & "'"
					End If
					If Len(Request.Form("txtHBsAbDate"))=0 Then
						strSQL = strSQL & ", HBsAbDate = Null"
					Else
						strSQL = strSQL & ", HBsAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBsAbDate")) & "'"
					End If
					If Len(Request.Form("txtHBVNATDate"))=0 Then
						strSQL = strSQL & ", HBVNATDate = Null"
					Else
						strSQL = strSQL & ", HBVNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBVNATDate")) & "'"
					End If

					If Len(Request.Form("txtHCAbDate"))=0 Then
						strSQL = strSQL & ", HCAbDate = Null"
					Else
						strSQL = strSQL & ", HCAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHCAbDate")) & "'"
					End If
					If Len(Request.Form("txtHCVRNADate"))=0 Then
						strSQL = strSQL & ", HCVRNADate = Null"
					Else
						strSQL = strSQL & ", HCVRNADate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHCVRNADate")) & "'"
					End If

					If Len(Request.Form("txtHCVNATDate"))=0 Then
						strSQL = strSQL & ", HCVNATDate = Null"
					Else
						strSQL = strSQL & ", HCVNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHCVNATDate")) & "'"
					End If

					If Len(Request.Form("txtEBVIgGDate"))=0 Then
						strSQL = strSQL & ", EBVIgGDate = Null"
					Else
						strSQL = strSQL & ", EBVIgGDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtEBVIgGDate")) & "'"
					End If
					If Len(Request.Form("txtEBVIgMDate"))=0 Then
						strSQL = strSQL & ", EBVIgMDate = Null"
					Else
						strSQL = strSQL & ", EBVIgMDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtEBVIgMDate")) & "'"
					End If
					If Len(Request.Form("txtEBVNADate"))=0 Then
						strSQL = strSQL & ", EBVNADate = Null"
					Else
						strSQL = strSQL & ", EBVNADate = '"
						strSQL = strSQL & Cstr(Request.Form("txtEBVNADate")) & "'"
					End If

					If Len(Request.Form("txtHSV1Date"))=0 Then
						strSQL = strSQL & ", HSV1Date = Null"
					Else
						strSQL = strSQL & ", HSV1Date = '"
						strSQL = strSQL & Cstr(Request.Form("txtHSV1Date")) & "'"
					End If
					If Len(Request.Form("txtHSV2Date"))=0 Then
						strSQL = strSQL & ", HSV2Date = Null"
					Else
						strSQL = strSQL & ", HSV2Date = '"
						strSQL = strSQL & Cstr(Request.Form("txtHSV2Date")) & "'"
					End If
					If Len(Request.Form("txtVZVDate"))=0 Then
						strSQL = strSQL & ", VZVDate = Null"
					Else
						strSQL = strSQL & ", VZVDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtVZVDate")) & "'"
					End If
					If Len(Request.Form("txtRPRDate"))=0 Then
						strSQL = strSQL & ", RPRDate = Null"
					Else
						strSQL = strSQL & ", RPRDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtRPRDate")) & "'"
					End If

					If Len(Request.Form("txtSyphEIADate"))=0 Then
						strSQL = strSQL & ", SyphEIADate = Null"
					Else
						strSQL = strSQL & ", SyphEIADate = '"
						strSQL = strSQL & Cstr(Request.Form("txtSyphEIADate")) & "'"
					End If
					
					If Len(Request.Form("txtSyphTDate"))=0 Then
						strSQL = strSQL & ", SyphTDate = Null"
					Else
						strSQL = strSQL & ", SyphTDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtSyphTDate")) & "'"
					End If

					If Len(Request.Form("txtHTLVDate"))=0 Then
						strSQL = strSQL & ", HTLVDate = Null"
					Else
						strSQL = strSQL & ", HTLVDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHTLVDate")) & "'"
					End If
					If Len(Request.Form("txtHTLV2Date"))=0 Then
						strSQL = strSQL & ", HTLV2Date = Null"
					Else
						strSQL = strSQL & ", HTLV2Date = '"
						strSQL = strSQL & Cstr(Request.Form("txtHTLV2Date")) & "'"
					End If
					If Len(Request.Form("txtHTLV1Date"))=0 Then
						strSQL = strSQL & ", HTLV1Date = Null"
					Else
						strSQL = strSQL & ", HTLV1Date = '"
						strSQL = strSQL & Cstr(Request.Form("txtHTLV1Date")) & "'"
					End If
					If Len(Request.Form("txtWestNileNATDate"))=0 Then
						strSQL = strSQL & ", WestNileNATDate = Null"
					Else
						strSQL = strSQL & ", WestNileNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtWestNileNATDate")) & "'"
					End If
                    If Len(Request.Form("txtWestNileIgMDate"))=0 Then
						strSQL = strSQL & ", WestNileIgMDate = Null"
					Else
						strSQL = strSQL & ", WestNileIgMDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtWestNileIgMDate")) & "'"
					End If
					If Len(Request.Form("txtWestNileIgGDate"))=0 Then
						strSQL = strSQL & ", WestNileIgGDate = Null"
					Else
						strSQL = strSQL & ", WestNileIgGDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtWestNileIgGDate")) & "'"
					End If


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

				'Update DonorClinical if record exists

				    Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select ReferralID, PatientID from Workup where (PatientID =" & Request.QueryString("ID")&" ) order by ReferralID desc  ", oConn, 1, 3


					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from DonorClinical where (ReferralID =" & objRS("ReferralID")&") ", oConn, 1, 3

					If objRS1.EOF then

					        'Start building the SQL string
						strInsert = "Insert into DonorClinical (ReferralID, DonorPatientID"
						strValues = "Values (" &CStr(objRS("ReferralID")) & ", " &CStr(Request.QueryString("ID")) & " "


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

					End IF

					objRS1.Close
					Set objRS1 = Nothing


					'Start building the SQL string to update insurance table
					strSQL = "UPDATE DonorClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtSerologyDate"))=0 Then
						strSQL = strSQL & ", SerologyDate = Null"
					Else
						strSQL = strSQL & ", SerologyDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtSerologyDate")) & "'"
					End If
					strSQL = strSQL & ", HIVScreening = '" & Cstr(Request.Form("txtHIVScreening")) & "'"
					If Len(Request.Form("txtHIVScreeningDate"))=0 Then
						strSQL = strSQL & ", HIVScreeningDate = Null"
					Else
						strSQL = strSQL & ", HIVScreeningDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHIVScreeningDate")) & "'"
					End If

					strSQL = strSQL & ", HIVWBlot = '" &Cstr(Request.Form("txtHIVWBlot")) & "'"
					If Len(Request.Form("txtHIVWBlotDate"))=0 Then
						strSQL = strSQL & ", HIVWBlotDate = Null"
					Else
						strSQL = strSQL & ", HIVWBlotDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHIVWBlotDate")) & "'"
					End If
					If len(Request.Form("txtHIVNAT"))>0 then
					strSQL = strSQL & ", HIVNAT = '" &Cstr(Request.Form("txtHIVNAT")) & "'"
					End if
					If Len(Request.Form("txtHIVNATDate"))=0 Then
						strSQL = strSQL & ", HIVNATDate = Null"
					Else
						strSQL = strSQL & ", HIVNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHIVNATDate")) & "'"
					End If


					strSQL = strSQL & ", CMVAb = '"& Cstr(Request.Form("txtCMVAb")) & "'"
					If Len(Request.Form("txtCMVAbDate"))=0 Then
						strSQL = strSQL & ", CMVAbDate = Null"
					Else
						strSQL = strSQL & ", CMVAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCMVAbDate")) & "'"
					End If
					strSQL = strSQL & ", CMVIgG = '"& Cstr(Request.Form("txtCMVIgG")) & "'"
					If Len(Request.Form("txtCMVIgGDate"))=0 Then
						strSQL = strSQL & ", CMVIgGDate = Null"
					Else
						strSQL = strSQL & ", CMVIgGDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCMVIgGDate")) & "'"
					End If
					strSQL = strSQL & ", CMVIgM = '" &Cstr(Request.Form("txtCMVIgM")) & "' "
					If Len(Request.Form("txtCMVIgMDate"))=0 Then
						strSQL = strSQL & ", CMVIgMDate = Null"
					Else
						strSQL = strSQL & ", CMVIgMDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCMVIgMDate")) & "'"
					End If
					strSQL = strSQL & ", HBcAb = '" &Cstr(Request.Form("txtHBcAb")) & "'"
					If Len(Request.Form("txtHBcAbDate"))=0 Then
						strSQL = strSQL & ", HBcAbDate = Null"
					Else
						strSQL = strSQL & ", HBcAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBcAbDate")) & "'"
					End If
					strSQL = strSQL & ", HBsAg = '" &Cstr(Request.Form("txtHBsAg")) & "'"
					If Len(Request.Form("txtHBsAgDate"))=0 Then
						strSQL = strSQL & ", HBsAgDate = Null"
					Else
						strSQL = strSQL & ", HBsAgDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBsAgDate")) & "'"
					End If
					strSQL = strSQL & ", HBsAb = '" &Cstr(Request.Form("txtHBsAb")) & "'"
					If Len(Request.Form("txtHBsAbDate"))=0 Then
						strSQL = strSQL & ", HBsAbDate = Null"
					Else
						strSQL = strSQL & ", HBsAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBsAbDate")) & "'"
					End If

					strSQL = strSQL & ", HCAb = '" &Cstr(Request.Form("txtHCAb")) & "'"
					If Len(Request.Form("txtHCAbDate"))=0 Then
						strSQL = strSQL & ", HCAbDate = Null"
					Else
						strSQL = strSQL & ", HCAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHCAbDate")) & "'"
					End If
					strSQL = strSQL & ", HCVRNA = '" &Cstr(Request.Form("txtHCVRNA")) & "'"
					If Len(Request.Form("txtHCVRNADate"))=0 Then
						strSQL = strSQL & ", HCVRNADate = Null"
					Else
						strSQL = strSQL & ", HCVRNADate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHCVRNADate")) & "'"
					End If
					strSQL = strSQL & ", EBVIgG = '" &Cstr(Request.Form("txtEBVIgG")) & "'"
					If Len(Request.Form("txtEBVIgGDate"))=0 Then
						strSQL = strSQL & ", EBVIgGDate = Null"
					Else
						strSQL = strSQL & ", EBVIgGDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtEBVIgGDate")) & "'"
					End If
					strSQL = strSQL & ", EBVIgM = '" &Cstr(Request.Form("txtEBVIgM")) & "'"
					If Len(Request.Form("txtEBVIgMDate"))=0 Then
						strSQL = strSQL & ", EBVIgMDate = Null"
					Else
						strSQL = strSQL & ", EBVIgMDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtEBVIgMDate")) & "'"
					End If
					strSQL = strSQL & ", EBVDNA = '" &Cstr(Request.Form("txtEBVNA")) & "'"
					If Len(Request.Form("txtEBVNADate"))=0 Then
						strSQL = strSQL & ", EBVDNADate = Null"
					Else
						strSQL = strSQL & ", EBVDNADate = '"
						strSQL = strSQL & Cstr(Request.Form("txtEBVNADate")) & "'"
					End If
					strSQL = strSQL & ", HAV = '" &Cstr(Request.Form("txtHAV")) & "'"
					If Len(Request.Form("txtHAVDate"))=0 Then
						strSQL = strSQL & ", HAVDate = Null"
					Else
						strSQL = strSQL & ", HAVDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHAVDate")) & "'"
					End If
					strSQL = strSQL & ", HSV1 = '" &Cstr(Request.Form("txtHSV1")) & "'"
					If Len(Request.Form("txtHSV1Date"))=0 Then
						strSQL = strSQL & ", HSV1Date = Null"
					Else
						strSQL = strSQL & ", HSV1Date = '"
						strSQL = strSQL & Cstr(Request.Form("txtHSV1Date")) & "'"
					End If
					strSQL = strSQL & ", HSV2 = '" &Cstr(Request.Form("txtHSV2")) & "'"
					If Len(Request.Form("txtHSV2Date"))=0 Then
						strSQL = strSQL & ", HSV2Date = Null"
					Else
						strSQL = strSQL & ", HSV2Date = '"
						strSQL = strSQL & Cstr(Request.Form("txtHSV2Date")) & "'"
					End If
					strSQL = strSQL & ", VZV = '" &Cstr(Request.Form("txtVZV")) & "'"
					If Len(Request.Form("txtVZVDate"))=0 Then
						strSQL = strSQL & ", VZVDate = Null"
					Else
						strSQL = strSQL & ", VZVDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtVZVDate")) & "'"
					End If
					strSQL = strSQL & ", RPR = '" &Cstr(Request.Form("txtRPR")) & "'"
					If Len(Request.Form("txtRPRDate"))=0 Then
						strSQL = strSQL & ", RPRDate = Null"
					Else
						strSQL = strSQL & ", RPRDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtRPRDate")) & "'"
					End If
					strSQL = strSQL & ", HTLV = '" &Cstr(Request.Form("txtHTLV")) & "'"
					If Len(Request.Form("txtHTLVDate"))=0 Then
						strSQL = strSQL & ", HTLVDate = Null"
					Else
						strSQL = strSQL & ", HTLVDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHTLVDate")) & "'"
					End If
					strSQL = strSQL & ", HTLV2 = '" &Cstr(Request.Form("txtHTLV2")) & "'"
					If Len(Request.Form("txtHTLV2Date"))=0 Then
						strSQL = strSQL & ", HTLV2Date = Null"
					Else
						strSQL = strSQL & ", HTLV2Date = '"
						strSQL = strSQL & Cstr(Request.Form("txtHTLV2Date")) & "'"
					End If
					strSQL = strSQL & ", HTLV1 = '" &Cstr(Request.Form("txtHTLV1")) & "'"
					If Len(Request.Form("txtHTLV1Date"))=0 Then
						strSQL = strSQL & ", HTLV1Date = Null"
					Else
						strSQL = strSQL & ", HTLV1Date = '"
						strSQL = strSQL & Cstr(Request.Form("txtHTLV1Date")) & "'"
					End If

					strSQL = strSQL & ", SyphEIA = '" &Cstr(Request.Form("txtSyphEIA")) & "'"
					If Len(Request.Form("txtSyphEIADate"))=0 Then
						strSQL = strSQL & ", SyphEIADate = Null"
					Else
						strSQL = strSQL & ", SyphEIADate = '"
						strSQL = strSQL & Cstr(Request.Form("txtSyphEIADate")) & "'"
					End If

					If len(Request.Form("txtHBVNAT"))>0 then
					strSQL = strSQL & ", HBVNAT = '" &Cstr(Request.Form("txtHBVNAT")) & "'"
					End If
					If Len(Request.Form("txtHBVNATDate"))=0 Then
						strSQL = strSQL & ", HBVNATDate = Null"
					Else
						strSQL = strSQL & ", HBVNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHBVNATDate")) & "'"
					End If
					If len(Request.Form("txtHCVNAT"))>0 then
					strSQL = strSQL & ", HCVNAT = '" &Cstr(Request.Form("txtHCVNAT")) & "'"
					End If
					If Len(Request.Form("txtHCVNATDate"))=0 Then
						strSQL = strSQL & ", HCVNATDate = Null"
					Else
						strSQL = strSQL & ", HCVNATDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtHCVNATDate")) & "'"
					End If

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID=" & objRS("ReferralID")  &") "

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

					objRS.Close
					Set objRS = Nothing

				End If

			    	'Set required variables
					adCmdText = 1

                    Set objCmd1 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = "qIDClinical"
					objCmd1.CommandType = adCmdStoredProc

					objParm.Name = "IDPatient"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")

					objCmd1.Parameters.Append objParm

					Set objRS1 = objCmd1.Execute

					if objRS1.EOF then
						'Start building the SQL string
						strInsert = "Insert into IDClinical (PatientID"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & " "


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

					Set objRS1 = objCmd1.Execute

					End If

					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table34">
						<tr>
							<td><form action="infectiousDisease.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
									<input type="hidden" name="Action" value="Update" ID="Hidden28">
							</td>
							<td>Last updated: <%=objRS1("LastChange")%>
							<%if FullAccess then%>
							<input type="submit" name=btnSubmit value="Save" ID="Submit1">
								<Input Type="reset" Value="Reset" ID="Reset2" NAME="Reset1">
								<%End if%>


							<%'If ID consult needed

                            Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open	" SELECT  * from max_adm.qIDAdditionalStudy  where  (PatientID =" &Request.QueryString("ID")&")   ", oConn, 1, 3

								if not objRS1.EOF and objRS3.EOF then

									If objRS1("TBDx")="Yes" or objRS1("TBExpose")="Yes" or objRS1("PPDSkinResult")="Positive" or objRS1("HXInfections")="Yes" or objRS1("Granulomatous")="Yes" or objRS1("ToInfectLocation")="Yes" or objRS1("Quantiferon")="Positive" or objRS1("Quantiferon")="Indeterminate" or  objRS1("HIVScreening")="Positive" or objRS1("HIVWBlot")="Positive" or objRS1("HIVRNA")="Positive" or objRS1("RPR")="Positive" or objRS1("SyphT")="Positive" or objRS1("SyphEIA")="Positive" or objRS1("VDRL")="Positive" or objRS1("HTLV")="Positive" or objRS1("StrongylAb")="Positive"  then%>

									<a href="../patient/testSchedule.asp?ID=<%=Request.QueryString ("ID")%>" ><font color="red" size = "+1">ID CONSULT NEEDED</font></a>

								<%
								    If not objRS1("NotifyIDConsult") or IsNull(objRS1("NotifyIDConsult"))  then

								    'Send email  notification NC
								    Set objRSNC =  Server.CreateObject("ADODB.Recordset")
							        objRSNC.Open "Select Email from qNurseEmail where PatientID ="& Request.QueryString("ID")&" Order by ReferralDate DESC", Oconn, 1, 3

							        Set myMail=CreateObject("CDO.Message")
							        myMail.Subject="You have a message from MAX"
							        myMail.From=userRS1("Email")
							        myMail.Cc=userRS1("Email")

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							myMail.TextBody="Infectious Disease consult needed for patient "&newstr(objRS2("Firstname"))&" "&objRS2("Lastname")&" U"&Replace(Replace(objRS2("HospitalNum"), "#", "''"), CHR(34), "&pound;")


							If Len(objRSNC("Email"))>0 then
							myMail.To=objRSNC("Email")
							Else
							myMail.To=""
							End If

							myMail.Send
							set myMail=nothing
							objRSNC.Close
							Set objRSNC = Nothing

							'Set required variables
					        adCmdText = 1

					        'Start building the SQL string to update insurance table
					        strSQL = "UPDATE IDClinical SET "

					        'Add the value to the SQL string
					        strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					        strSQL = strSQL & ", NotifyIDConsult = 1"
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

								    End If
								end If



							objRS3.Close
							Set objRS3 = Nothing%>

								</td>
								<td align="right"><input onclick = "window.print();" value="Print" type="button"/></td>

					</tr>
					</table>
					<hr color="#191995">
					<font face="Arial Black">TB Assessment</font>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table35">


						<tr>
							<td width="10%"></td>
							<td width="25%" bgcolor="#dbdbdb">a. History of Prior TB:</td>
							<td width="15%" colspan="2"><input type=radio name=txtTBDx value="Yes" <% If objRS1("TBDx")="Yes" Then Response.Write "CHECKED"%> ID="Radio12">Yes
								<input type=radio name=txtTBDx value="No" <% If objRS1("TBDx")="No" Then Response.Write "CHECKED"%> ID="Radio13">No
								<input type=radio name=txtTBDx value="Unk" <% If objRS1("TBDx")="Unk" Then Response.Write "CHECKED"%> ID="Radio39">Unk</td>
							</tr>
						<tr></tr>
						<tr>
							<td width="10%"></td>
							<td width="25%" bgcolor="#dbdbdb">b. History of TB Treatment:</td>
							<td width="15%" colspan="2"><input type=radio name=txtTBTreatment value="Yes" <% If objRS1("TBTreatment")="Yes" Then Response.Write "CHECKED"%> ID="Radio40">Yes
								<input type=radio name=txtTBTreatment value="No" <% If objRS1("TBTreatment")="No" Then Response.Write "CHECKED"%> ID="Radio41">No
								<input type=radio name=txtTBTreatment value="Unk" <% If objRS1("TBTreatment")="Unk" Then Response.Write "CHECKED"%> ID="Radio42">Unk
								<br />If yes, specify:<input type=text name=txtTBTreatmentDetail maxlength=500 size=40 value="<%=objRS1("TBTreatmentDetail")%>" ></td>
							</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">c. History of Exposure of TB in close contact:</td>
							<td ><input type=radio name=txtTBExpose value="Yes" <% If objRS1("TBExpose")="Yes" Then Response.Write "CHECKED"%> ID="Radio14">Yes
								<input type=radio name=txtTBExpose value="No" <% If objRS1("TBExpose")="No" Then Response.Write "CHECKED"%> ID="Radio15">No
								</td>
								<td width="50%"></td>
							</tr>

					</table>
					<hr>
					<table>
					<tr>
							<td ><font face="Arial Black">Other Infectious risks:</font></td>
							<td></td>
					</tr>
					<tr><td>2. History of unusual, severe, or chronic infections:</td>
						<td ><input type=radio name=txtHxInfections value="Yes" <% If objRS1("HxInfections")="Yes" Then Response.Write "CHECKED"%> ID="Radio28">Yes
								<input type=radio name=txtHxInfections value="No" <% If objRS1("HxInfections")="No" Then Response.Write "CHECKED"%> ID="Radio29">No
								<input type=radio name=txtHxInfections value="Unk" <% If objRS1("HxInfections")="Unk" Then Response.Write "CHECKED"%> ID="Radio30">Unk</td>
					</tr>
					<tr><td>3. Radiology evidence of pulmonary nodule or granulomatous disease:</td>
						<td ><input type=radio name=txtGranulomatous value="Yes" <% If objRS1("Granulomatous")="Yes" Then Response.Write "CHECKED"%> ID="Radio33">Yes
								<input type=radio name=txtGranulomatous value="No" <% If objRS1("Granulomatous")="No" Then Response.Write "CHECKED"%> ID="Radio34">No
								<input type=radio name=txtGranulomatous value="Unk" <% If objRS1("Granulomatous")="Unk" Then Response.Write "CHECKED"%> ID="Radio35">Unk</td>
					</tr>
					<tr><td>4. Birth and/or residence in Africa, Asian, Middle East, South or Central America:</td>
						<td ><input type=radio name=txtToInfectLocation value="Yes" <% If objRS1("ToInfectLocation")="Yes" Then Response.Write "CHECKED"%> ID="Radio36">Yes
								<input type=radio name=txtToInfectLocation value="No" <% If objRS1("ToInfectLocation")="No" Then Response.Write "CHECKED"%> ID="Radio37">No
								<input type=radio name=txtToInfectLocation value="Unk" <% If objRS1("ToInfectLocation")="Unk" Then Response.Write "CHECKED"%> ID="Radio38">Unk</td>
					</tr>
					<tr>
							<td colspan="2">Comments:<br><textarea rows=3 cols=70 name="txtOtherID" ID="Textarea4"><%=objRS1("OtherID")%></textarea></td>
					</tr>

					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
					<tr>
						<td width="30%" align=center><font face="Arial Black">Serologies date:</font> <input type=text name=txtSerologyDate onBlur="validate_date(this,'Serology Date')" size=10 value=<%=objRS1("SerologyDate")%>></td>
						<td width="10%">Value</td>
						<td width="15%">Date</td>
						<td width="45%">Lab Result</td>
					</tr>
					</table>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr>
							<td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table22">
									<tr>
									<td width="15%" align="center"><font face="Arial Black">COVID-19</font></td>
									<td width="15%" bgcolor="#dbdbdb">Antibody, IgG</td>
									<td width="10%">
										<Select name=txtCOVIDAb ID="Select39">
											<Option <% If objRS1("COVIDAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("COVIDAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("COVIDAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("COVIDAb")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS1("COVIDAb")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
										</td>
									<td width="15%"><input type=text name=txtCOVIDAbDate size=11 onBlur="validate_date(this,'COVIDAb Date')" maxlength=10 value=<%=objRS1("COVIDAbDate")%>></td>
									<td width="45%"><%=GetLab("NCVIGR","237")%></td>
								</tr>
								<tr></tr>
								<tr>
									<td ></td>
									<td bgcolor="#dbdbdb">PCR</td>
									<td >
										<Select name=txtCOVIDPCR ID="Select41">
											<Option <% If objRS1("COVIDPCR")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("COVIDPCR")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("COVIDPCR")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("COVIDPCR")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS1("COVIDPCR")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
										
										</td>
									<td width="15%"><input type=text name=txtCOVIDPCRDate size=11 onBlur="validate_date(this,'COVIDPCR Date')" maxlength=10 value=<%=objRS1("COVIDPCRDate")%>></td>
									<td width="45%"><%=GetLab("NCVRT","238")%></td>
								</tr>
								</Table>
							</td></tr>
						<tr>
						<td>  <Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table19">
								<tr>
									<td width="15%" align="center"><font face="Arial Black">TB Test</font></td>
									<td width="15%"  bgcolor="#dbdbdb">Quantiferon</td>
									<td width="10%">
										<%if objRS1("Quantiferon")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtQuantiferon value=<%=objRS1("Quantiferon")%> ID="Hidden8">
										<%Else%>
											<Select name=txtQuantiferon ID="Select29">
											<Option <% If objRS1("Quantiferon")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("Quantiferon")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("Quantiferon")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("Quantiferon")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS1("Quantiferon")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
											</Select>
										<%end If%>
											</td>
									<td width="15%"><input type=text name=txtQuantiferonDate size=11 onBlur="validate_date(this,'Quantiferon Date')" maxlength=10 value=<%=objRS1("QuantiferonDate")%>></td>
									<td width="45%"><%=GetLab("QFINT,QFTINT","201")%></td>
								</tr>
								</Table>
							</td>
							</tr>
						<tr>
						<td>  <Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
								<tr>
									<td width="15%" align="center"><font face="Arial Black">HIV</font></td>
									<td width="15%"  bgcolor="#dbdbdb">HIV1&2 EIA</td>
									<td width="10%">
											<Select name=txtHIVScreening ID="Select3">
											<Option <% If objRS1("HIVScreening")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HIVScreening")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HIVScreening")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("HIVScreening")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS1("HIVScreening")="UNK/Cannot Disclose" or objRS1("HIVScreening")="Not Done" or objRS1("HIVScreening")="Pending" or objRS1("HIVScreening")="Unknown" or objRS1("HIVScreening")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
											</Select>
											</td>
									<td width="15%"><input type=text name=txtHIVScreeningDate size=11 onBlur="validate_date(this,'HIVScreening Date')" maxlength=10 value=<%=objRS1("HIVScreeningDate")%>></td>
									<td width="45%"><%=GetLab("H12ER,HAGAB","65")%></td>
								</tr>
								<tr></tr>
								<tr>
									<td ></td>
									<td bgcolor="#dbdbdb">Western Blot</td>
									<td ><%if objRS1("HIVWBlot")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtHIVWBlot value=<%=objRS1("HIVWBlot")%> ID="Hidden2">
										<%Else%>
										<Select name=txtHIVWBlot ID="Select1">
											<Option <% If objRS1("HIVWBlot")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HIVWBlot")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HIVWBlot")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("HIVWBlot")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS1("HIVWBlot")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtHIVWBlotDate size=11 onBlur="validate_date(this,'HIVWBlot Date')" maxlength=10 value=<%=objRS1("HIVWBlotDate")%>></td>
									<td width="45%"><%=GetLab("H1WR","0")%></td>
								</tr>
								<tr></tr>
								<tr>
									<td ></td>
									<td bgcolor="#dbdbdb">NAT</td>
									<td >
									<%If len(objRS1("HIVNAT"))>0 then%>
									<%=Left(objRS1("HIVNAT"),3)%>
									<%else %>
										<Select name=txtHIVNAT ID="Select35">
											<Option <% If objRS1("HIVNAT")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HIVNAT")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HIVNAT")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HIVNAT")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									<%end If%>
										</td>
									<td>

									<input type=text name=txtHIVNATDate size=11 onBlur="validate_date(this,'HIVNAT Date')" maxlength=10 value=<%=objRS1("HIVNATDate")%>>

									</td>
									<td  ></td>
								</tr>
								</Table>
							</td>
							</tr>
							<tr>
							<td>
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
								<tr>
									<td width="15%"  align="center"><font face="Arial Black">CMV</font></td>
									<td width="15%"   bgcolor="#dbdbdb">Antibody</td>
									<td  width="10%">
										<Select name=txtCMVAb ID="Select4">
											<Option <% If objRS1("CMVAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("CMVAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("CMVAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("CMVAb")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS1("CMVAb")="UNK/Cannot Disclose" or objRS1("CMVAb")="Pending" or objRS1("CMVAb")="Not Done" or objRS1("CMVAb")="Unknown" or objRS1("CMVAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
											</Select>
										</td>
									<td width="15%"><input type=text name=txtCMVAbDate size=11 onBlur="validate_date(this,'CMVAb Date')" maxlength=10 value=<%=objRS1("CMVAbDate")%>></td>
									<td width="45%"><%=GetLab("CMVRES","59")%></td>
									</tr>
								<tr></tr>
								<tr>
									<td ></td>
									<td  bgcolor="#dbdbdb"><font color="Purple">IgG</td>
									<td><%if objRS1("CMVIgG")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtCMVIgG value=<%=objRS1("CMVIgG")%> ID="Hidden4">
										<%Else%>
										<Select name=txtCMVIgG ID="Select5">
											<Option <% If objRS1("CMVIgG")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("CMVIgG")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("CMVIgG")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("CMVIgG")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS1("CMVIgG")="UNK/Cannot Disclose" or objRS1("CMVIgG")="Pending" or objRS1("CMVIgG")="Not Done" or objRS1("CMVIgG")="Unknown" or objRS1("CMVIgG")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtCMVIgGDate size=11 onBlur="validate_date(this,'CMVIgG Date')" maxlength=10 value=<%=objRS1("CMVIgGDate")%>></td>
									<td width="45%"><%=GetLab("CMVGR,RCMVG","164")%></td>
									</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb"><font color="Purple">IgM</td>
									<td><%if objRS1("CMVIgM")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtCMVIgM value=<%=objRS1("CMVIgM")%> ID="Hidden5">
										<%Else%>
										<Select name=txtCMVIgM ID="Select6">
											<Option <% If objRS1("CMVIgM")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("CMVIgM")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("CMVIgM")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("CMVIgM")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS1("CMVIgM")="UNK/Cannot Disclose" or objRS1("CMVIgM")="Pending" or objRS1("CMVIgM")="Not Done" or objRS1("CMVIgM")="Unknown" or objRS1("CMVIgM")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtCMVIgMDate size=11 onBlur="validate_date(this,'CMVIgM Date')" maxlength=10 value=<%=objRS1("CMVIgMDate")%>></td>
									<td width="45%"><%=GetLab("CMVMR,RCMVM","163")%></td>
									</tr>
								</Table>
							</td>
							</tr>
							<tr>
							<td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
									<tr>
									<td width="15%" align="center"><font face="Arial Black">HAV</font></td>
									<td width="15%" bgcolor="#dbdbdb">Antibody</td>
									<td width="10%">
										<Select name=txtHAV ID="Select17">
											<Option <% If objRS1("HAV")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HAV")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HAV")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("HAV")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS1("HAV")="UNK/Cannot Disclose" or objRS1("HAV")="Cannot Disclose" or objRS1("HAV")="Pending" or objRS1("HAV")="Not Done" Then Response.Write "Selected"%>>UNK
										</Select>
										</td>
									<td width="15%"><input type=text name=txtHAVDate size=11 onBlur="validate_date(this,'HAV Date')" maxlength=10 value=<%=objRS1("HAVDate")%>></td>
									<td width="45%"><%=GetLab("HA,HAGAR","64")%></td>
								</tr>
								</Table>
							</td></tr>
							<tr>
							<td>
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table8">
								<tr>
									<td width="15%" align="center"><font face="Arial Black">HBV</font></td>
									<td width="15%"  bgcolor="#dbdbdb"><font color="Purple">Core Antibody</td>
									<td width="10%">
										<Select name=txtHBcAb ID="Select7">
											<Option <% If objRS1("HBcAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HBcAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HBcAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("HBcAb")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS1("HBcAb")="UNK/Cannot Disclose" or objRS1("HBcAb")="Pending" or objRS1("HBcAb")="Not Done" or objRS1("HBcAb")="Unknown" or objRS1("HBcAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
											</Select>
										</td>
									<td width="15%"><input type=text name=txtHBcAbDate size=11 onBlur="validate_date(this,'HBcAb Date')" maxlength=10 value=<%=objRS1("HBcAbDate")%>></td>
									<td width="45%"><%=GetLab("BCAB","62")%></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb"><font color="Purple">Surface Antigen</td>
									<td>

										<Select name=txtHBsAg ID="Select8">
											<Option <% If objRS1("HBsAg")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HBsAg")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HBsAg")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("HBsAg")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS1("HBsAg")="UNK/Cannot Disclose" or objRS1("HBsAg")="Pending" or objRS1("HBsAg")="Not Done" or objRS1("HBsAg")="Unknown" or objRS1("HBsAg")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
											</Select>

										</td>
									<td width="15%"><input type=text name=txtHBsAgDate size=11 onBlur="validate_date(this,'HBsAg Date')" maxlength=10 value=<%=objRS1("HBsAgDate")%>></td>
									<td width="45%"><%=GetLab("HBAG,HBAGX","60")%></td>
								</tr>
							<tr></tr>
								<tr>
									<td align="center"></td>
									<td bgcolor="#dbdbdb">Surface Antibody</td>
									<td>

									<Select name=txtHBsAb ID="Select9">
											<Option <% If objRS1("HBsAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HBsAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HBsAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("HBsAb")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose"  <% If objRS1("HBsAb")="UNK/Cannot Disclose" or objRS1("HBsAb")="Pedning" or objRS1("HBsAb")="Not Done" or objRS1("HBsAb")="Unknown" or objRS1("HBsAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtHBsAbDate size=11 onBlur="validate_date(this,'HBsAb Date')" maxlength=10 value=<%=objRS1("HBsAbDate")%>></td>
									<td width="45%"><%=GetLab("BSAB","61")%></td>
								</tr>
								<tr></tr>
								<tr>
									<td ></td>
									<td bgcolor="#dbdbdb">NAT</td>
									<td >
									<%if Len(objRS1("HBVNAT"))>0 then %>
									<%=Left(objRS1("HBVNAT"),3) %>
									<%else %>
										<Select name=txtHBVNAT ID="Select43">
											<Option <% If objRS1("HBVNAT")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HBVNAT")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HBVNAT")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HBVNAT")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									<%end if%>
										</td>

									<td width="15%"><input type=text name=txtHBVNATDate size=11 onBlur="validate_date(this,'HBVNAT Date')" maxlength=10 value=<%=objRS1("HBVNATDate")%>></td>

									<td width="45%" ></td>
								</tr>
								</Table>
							</td>
							</tr>
							<tr>
							<td>
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table10">
								<tr>
									<td align="center" width="15%"><font face="Arial Black">HCV</font></td>
									<td width="15%" bgcolor="#dbdbdb"><font color="Purple">Antibody</td>
									<td width="10%">
									<Select name=txtHCAb ID="Select12">
											<Option <% If objRS1("HCAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HCAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HCAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("HCAb")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS1("HCAb")="UNK/Cannot Disclose" or objRS1("HCAb")="Not Done" or objRS1("HCAb")="Pending"  or objRS1("HCAb")="Unknown" or objRS1("HCAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
										</td>
									<td width="15%"><input type=text name=txtHCAbDate size=11 onBlur="validate_date(this,'HCAb Date')" maxlength=10 value=<%=objRS1("HCAbDate")%>></td>
									<td width="45%"><%=GetLab("HCABR,HCABRX","63")%></td>
									</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">HCV RNA</td>
									<td>
									<%if objRS1("HCVRNA")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtHCVRNA value=<%=objRS1("HCVRNA")%> ID="Hidden13">
										<%Else%>
									<Select name=txtHCVRNA ID="Select13">
											<Option <% If objRS1("HCVRNA")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HCVRNA")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HCVRNA")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("HCVRNA")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose" <% If objRS1("HCVRNA")="UNK/Cannot Disclose" or objRS1("HCVRNA")="Not Done" or objRS1("HCVRNA")="Pending" or objRS1("HCVRNA")="Unknown" or objRS1("HCVRNA")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtHCVRNADate size=11 onBlur="validate_date(this,'HCVRNA Date')" maxlength=10 value=<%=objRS1("HCVRNADate")%>></td>
									<td width="45%"><%=GetLab("HCQNR","148")%></td>
								</tr>
								<tr></tr>
								<tr>
									<td ></td>
									<td bgcolor="#dbdbdb">NAT</td>
									<td >
									<%If len(objRS1("HCVNAT"))>0 then %>
									<%= Left(objRS1("HCVNAT"),3)%>
									<%else %>
										<Select name=txtHCVNAT ID="Select46">
											<Option <% If objRS1("HCVNAT")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HCVNAT")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HCVNAT")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HCVNAT")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									<%end if %>
										</td>
									<td width="15%"><input type=text name=txtHCVNATDate size=11 onBlur="validate_date(this,'HCVNAT Date')" maxlength=10 value=<%=objRS1("HCVNATDate")%>></td>
									<td width="45%" ></td>
								</tr>
								</Table>
							</td>
							</tr>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table12">
								<tr>
									<td width="15%" align="center"><font face="Arial Black">EBV</font></td>
									<td width="15%" bgcolor="#dbdbdb"><font color="Purple">IgG</td>
									<td width="10%">
									<Select name=txtEBVIgG ID="Select15">
											<Option <% If objRS1("EBVIgG")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("EBVIgG")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("EBVIgG")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("EBVIgG")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose"  <% If objRS1("EBVIgG")="UNK/Cannot Disclose" or objRS1("EBVIgG")="Pending" or objRS1("EBVIgG")="Not Done" or objRS1("EBVIgG")="Unknown" or objRS1("EBVIgG")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
										</td>
									<td width="15%"><input type=text name=txtEBVIgGDate size=11 onBlur="validate_date(this,'EBVIgG Date')" maxlength=10 value=<%=objRS1("EBVIgGDate")%>></td>
									<td width="45%"><%=GetLab("EBVIGG","71")%></td>
									</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">IgM</td>
									<td>
									<Select name=txtEBVIgM ID="Select16">
											<Option <% If objRS1("EBVIgM")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("EBVIgM")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("EBVIgM")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("EBVIgM")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose"  <% If objRS1("EBVIgM")="UNK/Cannot Disclose" or objRS1("EBVIgM")="Pending" or objRS1("EBVIgM")="Not Done" or objRS1("EBVIgM")="Cannot Disclose" or objRS1("EBVIgM")="Unknown" Then Response.Write "Selected"%>>UNK
										</Select>
										</td>
									<td width="15%"><input type=text name=txtEBVIgMDate size=11 onBlur="validate_date(this,'EBVIgM Date')" maxlength=10 value=<%=objRS1("EBVIgMDate")%>></td>
									<td width="45%"><%=GetLab("EBVIGM","72")%></td>
									</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Nuclear Antibody</td>
									<td>
									<%if objRS1("EBVNA")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtEBVNA value=<%=objRS1("EBVNA")%> ID="Hidden16">
										<%Else%>
									<Select name=txtEBVNA ID="Select3">
											<Option <% If objRS1("EBVNA")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("EBVNA")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("EBVNA")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Indeterminate" <% If objRS1("EBVNA")="Indeterminate" Then Response.Write "Selected"%>>IND
											<Option value="UNK/Cannot Disclose"  <% If objRS1("EBVNA")="UNK/Cannot Disclose" then response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtEBVNADate size=11 onBlur="validate_date(this,'EBVNA Date')" maxlength=10 value=<%=objRS1("EBVNADate")%>></td>
									<td width="45%"><%=GetLab("EBVNA","73")%></td>
									</tr>
								</Table>
							</td></tr>
							<tr>
							<td>
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table13">
								<tr>
									<td width="15%" align="center"><font face="Arial Black">HSV</font></td>
									<td width="15%" bgcolor="#dbdbdb">Type I</td>
									<td width="10%">
									<Select name=txtHSV1 ID="Select18">
											<Option <% If objRS1("HSV1")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HSV1")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HSV1")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HSV1")="Unknown" or objRS1("HSV1")="Pending" or  objRS1("HSV1")="Not Done" or objRS1("HSV1")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										    <Option value="Indeterminate" <% If objRS1("HSV1")="Indeterminate" Then Response.Write "Selected"%>>IND
										</Select>
										</td>
									<td width="15%"><input type=text name=txtHSV1Date size=11 onBlur="validate_date(this,'HSV1 Date')" maxlength=10 value=<%=objRS1("HSV1Date")%>></td>
									<td width="45%"><%=GetLab("HSWBR,HSWRS1","69")%></td>
									</tr>
								<tr></tr>
								<tr>
									<td ></td>
									<td  bgcolor="#dbdbdb">Type II</td>
									<td >
									<%if objRS1("HSV2")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtHSV2 value=<%=objRS1("HSV2")%> ID="Hidden18">
										<%Else%>
									<Select name=txtHSV2 ID="Select19">
											<Option <% If objRS1("HSV2")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HSV2")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HSV2")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HSV2")="Unknown" or objRS1("HSV2")="Pending" or objRS1("HSV2")="Not Done" or objRS1("HSV2")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										    <Option value="Indeterminate" <% If objRS1("HSV2")="Indeterminate" Then Response.Write "Selected"%>>IND
										    </Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtHSV2Date size=11 onBlur="validate_date(this,'HSV2 Date')" maxlength=10 value=<%=objRS1("HSV2Date")%>></td>
									<td width="45%"><%=GetLab("HSWBR,HSWRS2","222")%></td>
									</tr>
								</Table>
							</td></tr>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table14">
								<tr>
									<td width="15%" align="center"><font face="Arial Black">Syphilis</font></td>
									<td width="15%" bgcolor="#dbdbdb">RPR</td>
									<td width="10%">
									<%if objRS1("RPR")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtRPR value=<%=objRS1("RPR")%> ID="Hidden19">
										<%Else%>
									<Select name=txtRPR ID="Select20">
											<Option <% If objRS1("RPR")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("RPR")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("RPR")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("RPR")="UNK/Cannot Disclose" or objRS1("RPR")="Unknown" or objRS1("RPR")="Pending" or objRS1("RPR")="Indeterminate" or objRS1("RPR")="Not Done" or objRS1("RPR")="Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtRPRDate size=11 onBlur="validate_date(this,'RPR Date')" maxlength=10 value=<%=objRS1("RPRDate")%>></td>
									<td width="45%"><%=GetLab("RPR,RPRSCB","194")%></td>
									</tr>
								</tr>
							<tr></tr>
								<tr>
									<td width="15%" ></td></td>
									<td width="15%" bgcolor="#dbdbdb">T. Pallidum</td>
									<td width="10%">
									<Select name=txtSyphT ID="Select14">
											<Option <% If objRS1("SyphT")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("SyphT")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("SyphT")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("SyphT")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
										</td>
									<td width="15%"><input type=text name=txtSyphTDate size=11 onBlur="validate_date(this,'SyphT Date')" maxlength=10 value=<%=objRS1("SyphTDate")%>></td>
									<td width="45%"><%=GetLab("SYPHT","235")%></td>
									</tr>
								<tr></tr>
								<tr>
									<td width="15%" ></td></td>
									<td width="15%" bgcolor="#dbdbdb">Antibody EIA</td>
									<td width="10%">
									<Select name=txtSyphEIA ID="Select34">
											<Option <% If objRS1("SyphEIA")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("SyphEIA")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("SyphEIA")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("SyphEIA")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
										</td>
									<td width="15%"><input type=text name=txtSyphEIADate size=11 onBlur="validate_date(this,'SyphEIA Date')" maxlength=10 value=<%=objRS1("SyphEIADate")%>></td>
									<td width="45%"><%=GetLab("SYPHGI","195")%></td>
									</tr>	
									
								</table>
							</td></tr>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table15">
									<tr>
									<td width="15%" align="center"><font face="Arial Black">Varicella</font></td>
									<td width="15%" bgcolor="#dbdbdb">VZV</td>
									<td width="10%">
									<%if objRS1("VZV")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtVZV value=<%=objRS1("VZV")%> ID="Hidden20">
										<%Else%>
									<Select name=txtVZV ID="Select21">
											<Option <% If objRS1("VZV")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("VZV")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("VZV")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("VZV")="UNK/Cannot Disclose" or objRS1("VZV")="Unknown" or objRS1("VZV")="Pending" or objRS1("VZV")="Indeterminate" or objRS1("VZV")="Not Done" or objRS1("VZV")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtVZVDate size=11 onBlur="validate_date(this,'VZV Date')" maxlength=10 value=<%=objRS1("VZVDate")%>></td>
									<td width="45%"><%=GetLab("VZS,IN15","70")%></td>
									</tr>
								</table>
							</td></tr>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table17">
									<tr>
									<td width="15%" align="center"><font face="Arial Black">HTLV</font></td>
									<td width="15%" bgcolor="#dbdbdb">Western Blot</td>
									<td width="10%">
									<%if objRS1("HTLV")="Positive" then%>
											<font color=red>POS</font>
											<input type="hidden" name=txtHTLV value=<%=objRS1("HTLV")%> ID="Hidden25">
										<%Else%>
									<Select name=txtHTLV ID="Select26">
											<Option <% If objRS1("HTLV")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HTLV")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HTLV")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="Equivocal" <% If objRS1("HTLV")="Equivocal" Then Response.Write "Selected"%>>EQUI
											<Option value="UNK/Cannot Disclose" <% If objRS1("HTLV")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
										<%end If%>
										</td>
									<td width="15%"><input type=text name=txtHTLVDate size=11 onBlur="validate_date(this,'HTLV Date')" maxlength=10 value=<%=objRS1("HTLVDate")%>></td>
									<td width="45%"><%=GetLab("RHTLVC","0")%></td>
									</tr>
									<tr>
									<td width="15%" align="center"><font face="Arial Black"></font></td>
									<td width="15%" bgcolor="#dbdbdb">HTLV1</td>
									<td width="10%">

									<Select name=txtHTLV1 ID="Select56">
											<Option <% If objRS1("HTLV1")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HTLV1")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HTLV1")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HTLV1")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtHTLV1Date size=11 onBlur="validate_date(this,'HTLV1 Date')" maxlength=10 value=<%=objRS1("HTLV1Date")%>></td>
									<td width="45%"><%=GetLab("RSLT10,RH12AR","0")%></td>
									</tr>
									<tr>
									<td width="15%" align="center"><font face="Arial Black"></font></td>
									<td width="15%" bgcolor="#dbdbdb">HTLV2</td>
									<td width="10%">

									<Select name=txtHTLV2 ID="Select57">
											<Option <% If objRS1("HTLV2")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("HTLV2")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("HTLV2")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("HTLV2")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtHTLV2Date size=11 onBlur="validate_date(this,'HTLV2 Date')" maxlength=10 value=<%=objRS1("HTLV2Date")%>></td>
									<td width="45%" ></td>
									</tr>
								</table>
							</td></tr>
							<tr>
							<td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table38">
									<tr>

									<td width="15%" align="center"><font face="Arial Black">West Nile Virus</font></td>
									<td width="15%" bgcolor="#dbdbdb">NAT</td>
									<td width="10%">

										<Select name=txtWestNileNAT ID="Select59">
											<Option <% If objRS1("WestNileNAT")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("WestNileNAT")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("WestNileNAT")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("WestNileNAT")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtWestNileNATDate size=11 onBlur="validate_date(this,'WestNileNAT Date')" maxlength=10 value=<%=objRS1("WestNileNATDate")%>></td>
									<td width="45%"></td>
								</tr>
								<tr>

									<td width="15%" align="center"><font face="Arial Black"></font></td>
									<td width="15%" bgcolor="#dbdbdb">IgG</td>
									<td width="10%">

										<Select name=txtWestNileIgG ID="Select36">
											<Option <% If objRS1("WestNileIgG")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("WestNileIgG")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("WestNileIgG")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("WestNileIgG")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtWestNileIgGDate size=11 onBlur="validate_date(this,'WestNileIgG Date')" maxlength=10 value=<%=objRS1("WestNileIgGDate")%>></td>
									<td width="45%"></td>
								</tr>
								<tr>

									<td width="15%" align="center"><font face="Arial Black"></font></td>
									<td width="15%" bgcolor="#dbdbdb">IgM</td>
									<td width="10%">

										<Select name=txtWestNileIgM ID="Select37">
											<Option <% If objRS1("WestNileIgM")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS1("WestNileIgM")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS1("WestNileIgM")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS1("WestNileIgM")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>

										</td>
									<td width="15%"><input type=text name=txtWestNileIgMDate size=11 onBlur="validate_date(this,'WestNileIgM Date')" maxlength=10 value=<%=objRS1("WestNileIgMDate")%>></td>
									<td width="45%"></td>
								</tr>
								</Table>
							</td></tr>
						</table>
				<%If FullAccess then%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td><input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset"></form></td>

						</tr>
					</table>
				<%Else%>
					</form>
				<%End If
				objRS1.Close
				Set objRS1 = Nothing
				Set objParm = Nothing
				Set objCmd1 = Nothing
			End If

				Function GetLab(mcode,labnum)
					Dim mySql,resultu,resulth,resulte,labuDt,labhDt,labeDt
					labuDt = CDate("1/1/1900")
					labhDt = labuDt
					labeDt = labuDt
            		mySql = "SELECT DISTINCT b.collect_dttm,r.result,t.lab_result_txt, result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r left join lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no" & _
            		" AND b.result_status = 'F'" & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND t.lab_result_txt not like '%Duplicate%'" & _
            		" AND t.lab_result_txt not like '%Cancelled%'" & _
            		" AND t.lab_result_txt not like '%Reorder%'" & _
            		" AND t.lab_result_txt not like '%Canceled%'" & _
            		" AND t.lab_result_txt not like '%Please see patient%'" & _
            		" AND r.test_mcode_seq = m.mcode_seq" & _
            		" AND m.mcode in ('" & Replace(mcode,",","','") & "')" & _
            		" ORDER BY b.collect_dttm desc"
            		Set rs = conn_mind.Execute(mySql)
            		If Not rs.EOF Then
                		labuDt = CDate(rs("collect_dttm"))
                		resultu = rs("result")&" "&rs("lab_result_txt")
                   	End If
            		rs.Close
					Set rs = Nothing
            		Set rs = conn_mindh.Execute(mySql)
            		If Not rs.EOF Then
                		labhDt = CDate(rs("collect_dttm"))
                		resulth = rs("result")&" "&rs("lab_result_txt")
                	End If
            		rs.Close
					Set rs = Nothing
            		Set rs = oConn.Execute("SELECT DISTINCT LabDate,LabValue" & _
            		" FROM LabValues" & _
            		" WHERE PatientID = " & PatientID & _
            		" AND LabNum = " & labnum & _
            		" AND Len(LabValue) > 0" & _
            		" ORDER BY LabDate desc")
            		If Not rs.EOF Then
                		labeDt = CDate(rs(0))
                		resulte = rs(1)
                	End If
            		rs.Close
					Set rs = Nothing
            		If labuDt > labhDt And labuDt > labeDt Then
            			GetLab = labuDt & ": <i>" & resultu
            		ElseIf labhDt > labuDt And labhDt > labeDt Then
            			GetLab = labhDt & ": <i>" & resulth
            		ElseIf Len(resulte) > 0 Then
            			GetLab = labeDt & ": <i>" & resulte
            		Else
            			GetLab = "&nbsp;"
            		End If
				End Function

                UserRS.Close
				Set UserRS=Nothing
				UserRS1.Close
				Set UserRS1=Nothing
				objRS2.Close
				Set objRS2 = Nothing
				Set objParm2 = Nothing
				Set objCmd2 = Nothing
				conn_mind.Close
				Set conn_mind = Nothing
				conn_mindh.Close
				Set conn_mindh= Nothing
				oConn.Close
				Set oConn = Nothing
				%>
				</p>
				</td>
			</tr>
		</table>
	</body>
</html>