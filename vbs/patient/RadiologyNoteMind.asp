<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">



	</head>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0" ID="Table2">




					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS3
					Dim objCmd3
					Dim objCmd2
					Dim objCmd1
					Dim objRS4
					Dim objRS2
					Dim objRS5
					Dim patno
					Dim note
					Dim myMail
					Dim ProviderSection
					Dim objRS1
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objCmd
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim LinesCount
					Dim addBlank
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Dim UserRS
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					Set objRS4 = Server.CreateObject("ADODB.recordset")
					objRS4.Open "Select Email, EmployeeID, Title From Employees Where Employeelogin='"&Session("user_id")&"' " , oConn, 1, 3


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					'Set required variables
					adCmdText = 1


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
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" ID="Table1">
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

					<%

					If Len(Request.Form("txtNewConfDate"))>0 Then

							'Start building the SQL string
							strInsert = "Insert into max_adm.RadiologyConf (PatientID"
							strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

							strInsert = strInsert & ", ConfDate"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewConfDate"))&"' "


							strInsert = strInsert & ", Note"
							strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewNote")))&"' "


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

					

			End If


					Set objRS = Server.CreateObject("ADODB.recordset")
					objRS.Open "Select * From max_adm.ReportRadiologyConf Where PatientID="&Request.QueryString("ID")&" order by ConfDate Desc" , oConn, 1, 3
                    

					Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = objRS("PatientID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute


			If Request.Form("btnSubmit") = "SEND" Then

			        'Set required variables
					adCmdText = 1
					
					  'Start building the SQL string to update insurance table
					        strSQL = "UPDATE max_adm.RadiologyConf SET "

					        'Add the value to the SQL string
					        strSQL = strSQL & " NoteAuthenticatedBy = '" & Cstr(UserRS("UserName"))&"' "
					        strSQL = strSQL & ", NoteAuthenticatedDate = '"&Date &" "&Time&"'"

					        'Set the Where clause
					        strSQL = strSQL & " Where (ConfID =" & Request.Form("txtConfID")&") "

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

					        objRS.requery
							
					'Add a communication

					'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(objRS("PatientID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"& Cstr(objRS("ConfDate")) & "' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objRS4("EmployeeID")) & "' "

					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Medical info' "

					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Per Liver Transplant Radiology Conference: "& Cstr(newstr(objRS("Note"))) & "' "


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

					'Sent notification email

						Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Radiology Conference"
							myMail.From=objRS4("Email")
							myMail.Cc=objRS4("Email")

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update


							myMail.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" reviewed at Radiology Conference on "&objRS("ConfDate")&_
							vbCrlf&"Note: "&objRS("Note")


							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select  email  from qNurseEmail where PatientID=" &Request.QueryString("ID")&" and Organ= 'Liver' and Status<>'Inactive' order by ReferralDate desc ", Oconn, 1, 3
							If Len(objRS3("Email"))>0 and Len(objRS("RequestorEmail"))>0 then
							        myMail.To=objRS3("Email")&"; "&objRS("RequestorEmail")
							        myMail.Send
					        ElseIf len(objRS("RequestorEmail"))>0 then
					                myMail.To= objRS("RequestorEmail")
					                myMail.Send
					        ElseIf Len(objRS3("Email"))>0 then
							        myMail.To= objRS3("Email")
							        myMail.Send
							End If

							objRS3.Close
							Set objRS3 = Nothing

							set myMail=nothing

					      
			    'Create the Mindscape note

				patno = "U" & Replace(objRS("HospitalNum"),"-","")
				note = "<html>"

				note = note &"<br><br>"&objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")
				note = note &"<br>Panel Summary Authenticated"
				note = note &"<br>Date of Service: "&objRS("ConfDate")
				note = note &"<br>MAX Note authenticated by "&UserRS("UserName")&", MD on "&Date&" "&Time

				note = note &"<br><br><b>LIVER TRANSPLANT <br> RADIOLOGY CONFERENCE SUMMARY</b>"
				If Len(objRS("CommComments"))>0 then
				note = note &"<br><br>HISTORY:<br>"&Replace(objRS("CommComments"),vbCrLf,"<BR>")
				End If
				If Len(objRS("Requestor"))>0 then
				note = note &"<br><br>Requestor: Dr. "&objRS("Requestor")
				End If
				If Len(objRS("Questions"))>0 then
				note = note &"<br><br>QUESTION:<br>"&Replace(objRS("Questions"),vbCrLf,"<BR>")
				End If
				If Len(objRS("Scans"))>0 then
				note = note &"<br><br>IMAGING:<br>"&Replace(objRS("Scans"),vbCrLf,"<BR>")
				End If
				If Len(objRS("Note"))>0 then
				note = note &"<br><br>PLAN:<br>"&Replace(objRS("Note"),vbCrLf,"<BR>")
				End If
				

				note = note &"<br><br><b>Signature Line</b>"
				note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
				note = note &"<br><br>________________________________________________"
				note = note &"<br>By: "&UserRS("UserName")&", MD"
				note = note &"<br>"&objRS4("Title")&"<br>Box 356174<br>Seattle, WA<br><br><br>CC:"
							objRS1.Requery
							If objRS1.EOF then note = note &"<br>None"

							Do While Not objRS1.EOF

							note = note &"<br><br>"&objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
							if len(objRS1("Address1"))>0 then note = note &"<br>"&objRS1("Address1")
							if len(objRS1("Address2"))>0 then note = note &"<br>"&objRS1("Address2")
							note = note &"<br>"&objRS1("City")&", "&objRS1("State")&" "&objRS1("Zip")


							objRS1.MoveNext
							Loop

				note = note & "</html>"
				'Response.Write note
				saveNote Mid(patno,1,8),note,"PANELSMRY^flex","Transplant Services",objRS("ConfDate"),"","","","","",""

			Else%>
			<form action="RadiologyNoteMind.asp?ID=<%=Request.QueryString ("ID")%>" method=post name=frmDisplay >
						<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO MINDSCAPE</b>
							<input type=hidden name=txtConfID value=<%=objRS("ConfID")%> >
							<input type=submit name=btnSubmit value="SEND" ></font></form>

			<%End IF
					%>


						<%=objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")%>
						<br>Panel Summary Authenticated
						<br>Date of Service: <%=objRS("ConfDate")%>
						<br>MAX Note authenticated by <%=UserRS("UserName")%>, MD on <%=Date&" "&Time%>
						<br>
						<br><br><b>LIVER TRANSPLANT <br> RADIOLOGY CONFERENCE SUMMARY</b>
						<%If Len(objRS("CommComments"))>0 then%>
				        <br><br>HISTORY:<br><%=Replace(objRS("CommComments"),vbCrLf,"<BR>")%>
				        <%End If%>
				        <%If Len(objRS("Requestor"))>0 then%>
				        <br><br>Requestor: Dr. <%=objRS("Requestor")%>
				        <%End If%>
				        <%If Len(objRS("Questions"))>0 then%>
				        <br><br>QUESTION:<br><%=Replace(objRS("Questions"),vbCrLf,"<BR>")%>
				        <%End If%>
				        <%If Len(objRS("Scans"))>0 then%>
				        <br><br>IMAGING:<br><%=Replace(objRS("Scans"),vbCrLf,"<BR>")%>
				        <%End If%>
				        <%If Len(objRS("Note"))>0 then%>
				        <br><br>PLAN:<br><%=Replace(objRS("Note"),vbCrLf,"<BR>")%>
				        <%End If%>
						

						<br><br><b>Signature Line</b>
						<br>Electronically Reviewed/Signed On: <%=Date&" "&Time%>
						<br>
						<br>________________________________________________
						<br>By: <%=UserRS("UserName")%>, MD
						<br><%=objRS4("Title")%>
						<br>Box 356174
						<br>Seattle, WA

						<br>
						<br><br>CC:

						<%
							objRS1.Requery
							If objRS1.EOF then response.write"<br>None"%>

							<%Do While Not objRS1.EOF%>

							<br><br><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%>
							<%if len(objRS1("Address1"))>0 then response.write"<br>"&objRS1("Address1")%>
							<%if len(objRS1("Address2"))>0 then response.write"<br>"&objRS1("Address2")%>
							<br><%=objRS1("City")&", "&objRS1("State")&" "&objRS1("Zip")%>


							<%objRS1.MoveNext


							Loop


							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing


					'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing

					objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing


					UserRS.Close
					Set UserRS=Nothing
					objRS4.Close
							Set objRS4 = Nothing
					oConn.Close
					Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

