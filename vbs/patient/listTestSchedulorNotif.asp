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

				<%'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objCmd
					Dim objCmd1
					Dim adVarChar
					Dim Schedulor
					Dim PreviousDate
					Dim note
					Dim adDate
					Dim objCmd2
					Dim objRSSW
					Dim objParm2
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim IDOfPatient
					Dim objRSPCC
					Dim strSQL1
					Dim adCmdText
					Dim objRS3
					Dim objREmploy
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim iReason
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					adCmdText = 1



					%>
			<tr>


				<td valign="top" width="597">

				<%

				'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")

					Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open  "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3


					UserRS.Close
					Set UserRS=Nothing

						If Request.Form("btnSubmit")="Create Pre-L Reminder"  then
' *******************************************************************************************************
' * Step1: Sent add Reminder
' ******************************************************************************************************


				Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000

        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50

        				objRS1.Fields.Append "PatientID", adInteger, 20


						'Open the recordset
						objRS1.Open



				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qTestToSchedule where (ReminderSent=0  ) and  LetterNotNeeded=0 and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where (ReminderSent=0 ) and  LetterNotNeeded=0 and DateScheduled IS NOT NULL and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF


					If Request.Form("txtReminderSent"&objRS("ScheduleID"))=1 Then

						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))
								objRS1("Appointment") = objRS("TestName")&" "&objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If


				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing

				objRS1.Sort = "AppointDate  "


				Set objREmploy =  Server.CreateObject("ADODB.Recordset")
				objREmploy.Open  "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3



				Do While Not objRS1.EOF
				    Set objRSSW =  Server.CreateObject("ADODB.Recordset")
				objRSSW.Open "Select * from qNurseEmail where PatientID ="&objRS1("PatientID")&" and (Organ='Liver' or Organ='Intestine') and Status<>'Inactive' order by ReferralDate desc ", Oconn, 1, 3


					PreviousDate=objRS1("AppointDate")
					note = ""

					Do While objRS1("AppointDate")=PreviousDate

					note = note&objRS1("Appointment")&"/"
					PreviousDate=objRS1("AppointDate")
					IDOfPatient=objRS1("PatientID")
					objRS1.MoveNext
					If  objRS1.EOF then
					Exit Do
					End IF

					Loop

					'Start building the SQL string
					strInsert = "Insert into Reminder (PatientID "
					strValues = "Values (" &CStr(IDOfPatient) &" "

					'Add the value if present
					strInsert = strInsert & ", ReminderDate"
					strValues = strValues &", '"&Cstr(PreviousDate) & "' "

					strInsert = strInsert & ", ReminderFor"
					strValues = strValues &", '" &objRSSW("EmployFName")&" "&objRSSW("EmployLName")& "' "

					If objRSSW("Status")="In Workup" then
					strInsert = strInsert & ", ReminderFor2"
					strValues = strValues &", 'Kushi Silva' "
					End If

					strInsert = strInsert & ", Reminder"
					strValues = strValues &", 'Appoint made "&note&"' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing


				    'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(IDOfPatient) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date() & "' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objRS3("EmployeeID")) & "' "


					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Medical info' "


					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Appoint(s) scheduled for "&Cstr(PreviousDate)&": "&note&"' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

					  objRSSW.Close
			Set objRSSW = Nothing


				Loop


				Response.Write "<font color=red><br><br>ALL NEWLY CHECKED TESTS HAVE BEEN ADDED IN THE REMINDER SECTION<br></font>"



			objREmploy.Close
			Set objREmploy = Nothing

			objRS1.Close
			Set objRS1 = Nothing

		End IF

		If Request.Form("btnSubmit")="Create Pre-KP Reminder"  then
' *******************************************************************************************************
' * Step1: Sent add Reminder
' ******************************************************************************************************


			Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000

        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50

        				objRS1.Fields.Append "PatientID", adInteger, 20


						'Open the recordset
						objRS1.Open



				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qTestToSchedule where (ReminderSent=0  ) and  LetterNotNeeded=0 and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where (ReminderSent=0  ) and  LetterNotNeeded=0 and DateScheduled IS NOT NULL and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF


					If Request.Form("txtReminderSent"&objRS("ScheduleID"))=1 Then

						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))
								objRS1("Appointment") = objRS("TestName")&" "&objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If


				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing

				objRS1.Sort = "AppointDate  "


				Do While Not objRS1.EOF
					PreviousDate=objRS1("AppointDate")
					note = ""

					Do While objRS1("AppointDate")=PreviousDate

					note = note&objRS1("Appointment")&"/"
					PreviousDate=objRS1("AppointDate")
					IDOfPatient=objRS1("PatientID")
					objRS1.MoveNext
					If  objRS1.EOF then
					Exit Do
					End IF

					Loop

					'Start building the SQL string
					strInsert = "Insert into Reminder (PatientID "
					strValues = "Values (" &CStr(IDOfPatient) &" "

					'Add the value if present
					strInsert = strInsert & ", ReminderDate"
					strValues = strValues &", '"&Cstr(PreviousDate) & "' "

					strInsert = strInsert & ", ReminderFor"
					strValues = strValues &", '" &objRS3("EmployFName")&" "&objRS3("EmployLName")& "' "


					strInsert = strInsert & ", Reminder"
					strValues = strValues &", 'Appoint made "&note&"' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing



				Loop


				Response.Write "<font color=red><br><br>ALL NEWLY CHECKED TESTS HAVE BEEN ADDED IN THE REMINDER SECTION<br></font>"


			objRS1.Close
			Set objRS1 = Nothing

		End IF

		If Request.Form("btnSubmit")="Create Post-KP Reminder"  then
' *******************************************************************************************************
' * Step1: Sent add Reminder
' ******************************************************************************************************


			Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000

        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50

        				objRS1.Fields.Append "PatientID", adInteger, 20


						'Open the recordset
						objRS1.Open



				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qTestToSchedule where (ReminderSent=0  ) and  LetterNotNeeded=0 and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where (ReminderSent=0 ) and  LetterNotNeeded=0 and DateScheduled IS NOT NULL and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF


					If Request.Form("txtReminderSent"&objRS("ScheduleID"))=1 Then

						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))
								objRS1("Appointment") = objRS("TestName")&" "&objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If


				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing

				objRS1.Sort = "AppointDate  "


				Do While Not objRS1.EOF
					PreviousDate=objRS1("AppointDate")
					note = ""

					Do While objRS1("AppointDate")=PreviousDate

					note = note&objRS1("Appointment")&"/"
					PreviousDate=objRS1("AppointDate")
					IDOfPatient=objRS1("PatientID")
					objRS1.MoveNext
					If  objRS1.EOF then
					Exit Do
					End IF

					Loop

					'Start building the SQL string
					strInsert = "Insert into Reminder (PatientID "
					strValues = "Values (" &CStr(IDOfPatient) &" "

					'Add the value if present
					strInsert = strInsert & ", ReminderDate"
					strValues = strValues &", '"&Cstr(PreviousDate) & "' "

					strInsert = strInsert & ", ReminderFor"
					strValues = strValues &", '" &objRS3("EmployFName")&" "&objRS3("EmployLName")& "' "


					strInsert = strInsert & ", Reminder"
					strValues = strValues &", 'Appoint made "&note&"' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing


				Loop


				Response.Write "<font color=red><br><br>ALL NEWLY CHECKED TESTS HAVE BEEN ADDED IN THE REMINDER SECTION<br></font>"


			objRS1.Close
			Set objRS1 = Nothing

		End IF


		If Request.Form("btnSubmit")="Create Post-L Reminder"  then
' *******************************************************************************************************
' * Step1: Sent Reminder for Post Liver Side
' ******************************************************************************************************


				Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000

        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50

        				objRS1.Fields.Append "PatientID", adInteger, 20


						'Open the recordset
						objRS1.Open



				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qTestToSchedule where (ReminderSent=0  ) and  LetterNotNeeded=0 and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where (ReminderSent=0 ) and  LetterNotNeeded=0 and DateScheduled IS NOT NULL and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF


					If Request.Form("txtReminderSent"&objRS("ScheduleID"))=1 Then

						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))
								objRS1("Appointment") = objRS("TestName")&" "&objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If


				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing

				objRS1.Sort = "AppointDate  "




				Do While Not objRS1.EOF

				    Set objRSSW =  Server.CreateObject("ADODB.Recordset")
				    objRSSW.Open "Select * from qNurseEmail where PatientID ="&objRS1("PatientID")&" and (Organ='Liver' or Organ='Intestine') and Status<>'Inactive' order by ReferralDate desc ", Oconn, 1, 3

					PreviousDate=objRS1("AppointDate")
					note = ""

					Do While objRS1("AppointDate")=PreviousDate

					note = note&objRS1("Appointment")&"/"
					PreviousDate=objRS1("AppointDate")
					IDOfPatient=objRS1("PatientID")
					objRS1.MoveNext
					If  objRS1.EOF then
					Exit Do
					End IF

					Loop

					'Start building the SQL string
					strInsert = "Insert into Reminder (PatientID "
					strValues = "Values (" &CStr(IDOfPatient) &" "

					'Add the value if present
					strInsert = strInsert & ", ReminderDate"
					strValues = strValues &", '"&Cstr(PreviousDate) & "' "


					strInsert = strInsert & ", ReminderFor"
					strValues = strValues &", '" &objRSSW("EmployFName")&" "&objRSSW("EmployLName")& "' "

					objRSSW.MoveNext
					If not objRSSW.EOF then
					strInsert = strInsert & ", ReminderFor2"
					strValues = strValues &", '" &objRSSW("EmployFName")&" "&objRSSW("EmployLName")& "' "
					End If

					strInsert = strInsert & ", Reminder"
					strValues = strValues &", 'Appoint made "&note&"' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

					objRSSW.Close
		        	Set objRSSW = Nothing

				Loop


				Response.Write "<font color=red><br><br>ALL NEWLY CHECKED TESTS HAVE BEEN ADDED IN THE REMINDER SECTION<br></font>"



			objRS1.Close
			Set objRS1 = Nothing

		End IF

		If Request.Form("btnSubmit")="Create Donor Reminder"  then
' *******************************************************************************************************
' * Step1: Sent Reminder for Post Donor Side
' ******************************************************************************************************


				Set objRS1 = Server.CreateObject("ADODB.Recordset")
						adVarChar = 200
						adInteger = 3
						adDate = 7

        				objRS1.Fields.Append "Appointment", adVarChar, 2000

        				objRS1.Fields.Append "AppointDate", adDate, 50

						objRS1.Fields.Append "AppointTime", adDate, 50

        				objRS1.Fields.Append "PatientID", adInteger, 20


						'Open the recordset
						objRS1.Open



				Set objRS =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then
				objRS.Open "Select* from max_adm.qTestToSchedule where (ReminderSent=0  ) and  LetterNotNeeded=0 and DateScheduled Is NOT Null and  ScheduledBy="&Request.Form("txtSchedulorID")&"  ", oConn, 1, 3
				Else
				objRS.Open "Select* from max_adm.qTestToSchedule where (ReminderSent=0  ) and  LetterNotNeeded=0 and DateScheduled IS NOT NULL and  (ScheduledBy<>1 or ScheduledBy Is Null) ", oConn, 1, 3
				End If

				Do While not objRS.EOF


					If Request.Form("txtReminderSent"&objRS("ScheduleID"))=1 Then

						Schedulor=objRS("ScheduledBy")
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("PatientID") = CLng(objRS("PatientID"))
								objRS1("Appointment") = objRS("TestName")&" "&objRS("Other")
        			      	 	objRS1("AppointDate") = objRS("DateScheduled")
								objRS1("AppointTime") =  Right(objRS("TimeScheduled"),11)
        						objRS1.Update
					End If


				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing

				objRS1.Sort = "AppointDate  "


				Do While Not objRS1.EOF
					PreviousDate=objRS1("AppointDate")
					note = ""

					Do While objRS1("AppointDate")=PreviousDate

					note = note&objRS1("Appointment")&"/"
					PreviousDate=objRS1("AppointDate")
					IDOfPatient=objRS1("PatientID")
					objRS1.MoveNext
					If  objRS1.EOF then
					Exit Do
					End IF

					Loop

					'Start building the SQL string
					strInsert = "Insert into Reminder (PatientID "
					strValues = "Values (" &CStr(IDOfPatient) &" "

					'Add the value if present
					strInsert = strInsert & ", ReminderDate"
					strValues = strValues &", '"&Cstr(PreviousDate) & "' "

					strInsert = strInsert & ", ReminderFor"
					strValues = strValues &", 'Kami Sneddon' "


					strInsert = strInsert & ", Reminder"
					strValues = strValues &", 'Appoint made "&note&"' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing


				Loop


				Response.Write "<font color=red><br><br>ALL NEWLY CHECKED TESTS HAVE BEEN ADDED IN THE REMINDER SECTION<br></font>"


			objRS1.Close
			Set objRS1 = Nothing

		End IF


				%>


					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td><font color="#191995" size=3><b>List of Tests Scheduled</b></font></td>
					</tr>
					</table>
					<br>
					<b>Create reminder one patient at a time or take off list or
					<form action="listTestSchedulorNotifLetter.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
					<input type="hidden" name="txtSchedulorID" value="<%=Request.Form("txtSchedulorID")%>" >
					<input type=submit name=btnSubmit value="go to make letter screen" ID="Submit5">
					</form>
					</b><br>
						<form action="listTestSchedulorNotif.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">

						<%

						Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						if Len(Request.Form("txtSchedulorID"))>0 then%>

						    <input type="hidden" name="txtSchedulorID" value="<%=Request.Form("txtSchedulorID")%>">
						    <%if Request.Form("txtSchedulorID")="1" then
							objRS.Open "Select * from max_adm.qTestToSchedule where ( ReminderSent=0 ) and  LetterNotNeeded=0 and TestingSide<>'LTFU KP' and TestingSide<>'Donor' and TestingSide<>'Pre KP Tx' and TestingSide<>'Post KP Tx'  and ScheduledBy="&Request.Form("txtSchedulorID")&" ", oConn, 1, 3
							Else
							objRS.Open "Select * from max_adm.qTestToSchedule where (ReminderSent=0  ) and  LetterNotNeeded=0 and TestingSide<>'LTFU KP' and TestingSide<>'Donor' and TestingSide<>'Pre KP Tx' and TestingSide<>'Post KP Tx' and  DateScheduled IS NOT NULL and ScheduledBy="&Request.Form("txtSchedulorID")&" ", oConn, 1, 3
							End IF


						Else
						objRS.Open "Select * from max_adm.qTestToSchedule where (ReminderSent=0  ) and  LetterNotNeeded=0 and TestingSide<>'LTFU KP' and TestingSide<>'Donor' and TestingSide<>'Pre KP Tx' and TestingSide<>'Post KP Tx' and DateScheduled IS NOT NULL and  ((ScheduledBy<>50 and ScheduledBy<>1) or ScheduledBy Is Null) ", oConn, 1, 3
						End If
						%>



						<Table border=1 >
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Scheduled by</th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Patient<font color="Red">*</font></th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Testing Side</th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Patient Status</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Test Name<font color="Red">*</font></th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Appointment Date</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Appointment Time</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Sent in Letter</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Sent in Reminder</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Take off List</th>
						<%Do While not objRS.EOF%>

						<TR>
						<%if Request.Form("txtSchedulorID")="1" then%>
						<td align="center">LOCALLY</td>
						<%Else%>
						<td align="center"><%=objRS("EmployFName")%></td>
						<%end If%>
						<TD align="center"><a href="testSchedule.asp?ID=<%=objRS("PatientID")%>">
								 <%=objRS("LastName")%>, <%=objRS("FirstName")%>&nbsp;</a></TD>
						<TD align="center"><%=objRS("TestingSide")%>&nbsp;</TD>
						<TD align="center"><%=objRS("PatientStatus")%> &nbsp; </TD>
						<TD align="center"><%=objRS("TestName")&" "&objRS("Other")%> &nbsp; </TD>
						<TD align="center"><%=objRS("DateScheduled")%>&nbsp;</TD>
						<TD align="center"><%=objRS("TestTime")%>&nbsp;</TD>
						<td align="center">
												<%If objRS("LetterSent") Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> &nbsp;
												<%End If%>
						</td>
						<td align="center">
												<%If objRS("ReminderSent") or Request.Form("txtReminderSent"&objRS("ScheduleID"))=1 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name="txtReminderSent<%=objRS("ScheduleID")%>" value=1 ID="Checkbox1">
												<%End If%>
						</td>
						<td align="center">
												<%If objRS("LetterNotNeeded") or Request.Form("txtLetterNotNeeded"&objRS("ScheduleID"))=1 Then %>
														<font face="Wingdings" size="+2">ü</font>
												<%Else%> <input type=checkbox name="txtLetterNotNeeded<%=objRS("ScheduleID")%>" value=1 ID="Checkbox2">
												<%End If%>
						</td>
						</TR>
							<%objRS.MoveNext

						Loop%>
						</table>
						<br>
						<%If FullAccess then%>

							<input style="width:140px" type=submit name=btnSubmit value="Create Pre-L Reminder" ID="Submit2">

							<input style="width:140px" type=submit name=btnSubmit value="Create Post-L Reminder" ID="Reset4">


							<br /><br />
							<input style="width:140px" type=submit  name=btnSubmit value="Create Donor Reminder" ID="Reset6">

							<input style="width:140px" type=submit  name=btnSubmit value="Save Take Off List" ID="Submit1">

							<%End IF%>
						</form>
					<%objRS.Close
					Set objRS = Nothing



		objRS3.Close
		Set objRS3 = Nothing

		If Len(Request.Form("btnSubmit"))>0  then
' *******************************************************************************************************
' * Step1: Save Reminder in table
' ******************************************************************************************************
            Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtSchedulorID"))>0 then


							if Request.Form("txtSchedulorID")="1" then
							objRS1.Open "Select* from max_adm.qTestToSchedule where ( ReminderSent=0 ) and  LetterNotNeeded=0  and ScheduledBy="&Request.Form("txtSchedulorID")&" ", oConn, 1, 3
							Else
							objRS1.Open "Select* from max_adm.qTestToSchedule where (ReminderSent=0 ) and  LetterNotNeeded=0 and DateScheduled IS NOT NULL and ScheduledBy="&Request.Form("txtSchedulorID")&" ", oConn, 1, 3
							End IF

				Else
				objRS1.Open "Select* from max_adm.qTestToSchedule where DateScheduled Is NOT Null and (ReminderSent=0 )  and LetterNotNeeded=0 and  ((ScheduledBy<>50 and ScheduledBy<>1) or ScheduledBy Is Null)", oConn, 1, 3
						End If

				Do While not objRS1.EOF
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TestScheduling SET "

					'Add the value to the SQL string
					strSQL = strSQL & "PatientID = "& CStr(objRS1("PatientID"))

					If Request.Form("txtReminderSent"&objRS1("ScheduleID"))=1 Then
					strSQL = strSQL & ", ReminderSent = 1 "
					End If
					If Request.Form("txtLetterNotNeeded"&objRS1("ScheduleID"))=1 Then
					strSQL = strSQL & ", LetterNotNeeded = 1 "
					End If

					'Set the Where clause
					strSQL = strSQL & " Where (ScheduleID =" & objRS1("ScheduleID")&") "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					'objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing


					objRS1.MoveNext
					Loop

				objRS1.Close
				Set objRS1 = Nothing



		End If

					oConn.Close
					Set oConn = Nothing%>


					</td>
			</tr>
		</table>
	</body>

</html>

