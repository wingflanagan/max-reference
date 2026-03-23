<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>Max: Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" bottommargin="0" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objCmd
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objCmd3
					Dim objRS6
					Dim objRSbis
					Dim objCmdbis
					Dim patno
					Dim note
					Dim oConn
					Dim strValues
					Dim objCmd1
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim LinesCount
					Dim addBlank
					dim npi1
							npi1 = 0
							dim npi2
							npi2 = 0
							dim npi3
							npi3 = 0
							dim npi4
							npi4 = 0
							dim npi5
							npi5 = 0
					Dim missingNPI
					missingNPI=""

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Dim UserRS
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



' *******************************************************************************************************
' * Step1: Display the brief OP note for other procedure
' *******************************************************************************************************

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "reportOPNote"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "OPID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Procedure")

					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute

					Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute


	If Request.Form("btnSubmit") = "SEND" Then

			'Save Authentication data into Transplant

				'Set required variables
				adCmdText = 1

				'Start building the SQL string to update insurance table
					strSQL = "UPDATE OtherProc SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", AuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
					strSQL = strSQL & ", AuthenticatedDate = '"&Date &" "&Time&"'"
					If Len(objRS("AuthenticatedDate"))>0 then
					strSQL = strSQL & ", ReAuthent = 1 "
					End If
					'Set the Where clause
					strSQL = strSQL & " Where (ProcID =" & Request.QueryString("Procedure")&") "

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

				'Create the Mindscape note

				 patno = "U" & Replace(objRS("HospitalNum"),"-","")
				note = "<html>"
				If objRS("ReAuthent") then note = note &"<br><font color=red><b>DOCUMENT MODIFIED. DISREGARD PRIOR VERSION(S).</b></Font>"

				note = note &"<br><br>"&objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")
				note = note &"<br>Operative Report Authenticated"
				note = note &"<br>Date of Service: "&objRS("ServiceDate")
				note = note &"<br>MAX Operative Note authenticated by "&objRS("Surgeon1")&", MD on "&Date&" "&Time
				note = note &"<br><br><br><b>OPERATIVE REPORT</b><br>"
				note = note &"<br><br><b>PRE-OPERARIVE DIAGNOSIS(ES)</b>"
				note = note &"<br>"&objRS("PrimDx")
				if len(objRS("SecDx"))>0 then note = note &"<br>"& objRS("SecDx")

				note = note &"<br><br><b>POST-OPERARIVE DIAGNOSIS(ES)</b><br>"
				note = note &"<br>"&objRS("PostPrimDx")
				if len(objRS("PostSecDx"))>0 then note = note &"<br>"& objRS("PostSecDx")

				note = note &"<br><br><b>SURGICAL TEAM:</b>	"
				note = note &"<br>Name of Surgeon: Dr. "&objRS("Surgeon1")
				If objRS("AttendingPresent") Then note = note & ", I was present for the entire procedure."
				If objRS("AttendingPresent")=False Then note = note & ", I was present for the key and critical portions and immediately available for the rest."
				note = note &"<br>Name of Assistant(s): "
				If Len(objRS("Surgeon2"))>0 Then note = note &"Dr. "&objRS("Surgeon2")
				If objRS("Scrubbed1") Then note = note & " assisted on this operation due to lack of a qualified resident."
				if Len(objRS("Surgeon3"))>0 then note = note &", Dr. "&objRS("Surgeon3")
				If objRS("Scrubbed2") Then note = note & " assisted on this operation due to lack of a qualified resident."
				if Len(objRS("Fellow"))>0 then note = note & ", Dr. "&objRS("Fellow")
				If objRS("Scrubbed3") Then note = note & " assisted on this operation due to lack of a qualified resident."
				if Len(objRS("Residents"))>0 then note = note & ", Dr. "&objRS("Residents")
				if Len(objRS("Assistant"))>0 then note = note &", Dr. "&objRS("Assistant")


				note = note &"<br><br><b>PROCEDURE(S)</b> "
				If Len(objRS("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS("Proc1")&" ", Oconn, 1, 3
				note = note &"<br>"&objRS3("CPT")
				objRS3.Close
				Set objRS3 = Nothing
				End If

				If Len(objRS("Proc2"))>0 Then
				Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				objRS4.Open "Select Code, CPT from CPTCodes where Code="&objRS("Proc2")&" ", Oconn, 1, 3
				note = note &"<br>"&objRS4("CPT")
				objRS4.Close
				Set objRS4 = Nothing
				End If

				If Len(objRS("Proc3"))>0 Then
				Set objRS5 =  Server.CreateObject("ADODB.Recordset")
				objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS("Proc3")&" ", Oconn, 1, 3
				note = note &"<br>"&objRS5("CPT")
				objRS5.Close
				Set objRS5 = Nothing
				End If

				If Len(objRS("Proc4"))>0 Then
				Set objRS6 =  Server.CreateObject("ADODB.Recordset")
				objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS("Proc4")&" ", Oconn, 1, 3
				note = note &"<br>"&objRS6("CPT")
				objRS6.Close
				Set objRS6 = Nothing
				End If

				If Len(objRS("Other"))>0 Then
				note = note &"<br>"&objRS("Other")
				ENd IF

				note = note &"<br>Start time: "&objRS("StartTime")&"; Stop time: "&objRS("EndTime")
				note = note &"<br>Type of Incision: "&objRS("Incision")

				note = note &"<br><br><b>ANESTHESIA</b> "
				note = note &"<br>"&objRS("Anesthesia")&" "&objRS("OtherAnesthesia")
				note = note &"<br><br><b>FINDINGS</b> "
				note = note &"<br>"&objRS("Findings")
				note = note &"<br><br><b>ESTIMATED BLOOD LOSS</b> "
				note = note &"<br>"&objRS("BloodLoss")

				note = note &"<br><br><b>URINE OUTPUT</b> "
				note = note &"<br>"&objRS("UrineOP")

				note = note &"<br><br><b>VOLUME REPLACEMENTS</b> "
				If Len(objRS("Crystalloid"))>0 Then note = note &"<br>Crystalloid: "&objRS("Crystalloid")
				If Len(objRS("Albumin"))>0 Then note = note &"<br>Albumin: "&objRS("Albumin")
				If Len(objRS("Blood"))>0 Then note = note &"<br>Blood Products: "&objRS("Blood")
				If Len(objRS("OtherVolume"))>0 Then note = note &"<br>Other: "&objRS("OtherVolume")
				note = note &"<br><br><b>SPECIMEN(s)</b> "
				note = note &"<br>"&objRS("Specimen")
				note = note &"<br><br><b>DRAINS</b> "
				note = note &"<br>"&objRS("Drains")
				note = note &"<br><br><b>COMPLICATIONS</b> "
				note = note &"<br>"&objRS("Complication")
				note = note &"<br><br><b>INSTRUCTIONS</b> "
				note = note &"<br>"&objRS("Instruction")
				note = note &"<br><br><b>PATIENT LOCATION</b> "
				If Len(objRS("Location"))>0 Then note = note &"<br>At  "&objRS("Location")&" "
				If Len(objRS("InOut"))>0 Then note = note &"as an  "&objRS("InOut")&" patient."


				If Len(objRS("Notes"))>0 Then
					note = note &"<br><br><b>SURGEON NOTES</b>"
					note = note &"<br>"&objRS("Notes")
				End If

				note = note &"<br><br><b>Signature Line</b>"
				note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
				note = note &"<br><br>________________________________________________"
				note = note &"<br>By: "&objRS("Surgeon1")&", MD"
				note = note &"<br>"&objRS("MDTitle")&"<br>Box 356174<br>Seattle, WA<br><br><br>CC:"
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

				objRS1.Requery

				if not objRS1.EOF then
								if Len(objRS1("npi"))>0 then npi1=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
								objRS1.MoveNext
								if not objRS1.EOF then
									if Len(objRS1("npi"))>0 then npi2=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
									objRS1.MoveNext
									if not objRS1.EOF then
										if Len(objRS1("npi"))>0 then npi3=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
										objRS1.MoveNext
										if not objRS1.EOF then
											if Len(objRS1("npi"))>0 then npi4=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"

										End If
									End If
								End If
							End If
				'response.Write note
				saveNote Mid(patno,1,8),note,"TRANOP^flex","Transplant Services",objRS("ServiceDate"),npi1,npi2,npi3,npi4,"",""

			Else%>

		<form target="report" action="OpNote.asp?ID=<%=Request.QueryString("ID")%>&Procedure=<%=objRS("ProcID")%>" method=post name=frmDisplay ID="Form1">
						<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO MINDSCAPE</b>
							<input type=submit name=btnSubmit value="SEND" ID="Submit1"></font></form>

			<%End IF
					%>
					<%If objRS("ReAuthent") then%>
					<br><font color="red"><b>DOCUMENT MODIFIED. DISREGARD PRIOR VERSION(S).</b></Font>
					<br>
					<%end If%>
					<br>
					<%=objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")%>
						<br>Operative Report Authenticated
						<br>Date of Service: <%=objRS("ServiceDate")%>
						<br>MAX Operative Note authenticated by <%=objRS("Surgeon1")%>, MD on <%=Date&" "&Time%>
						<br>
						<br><br><b>OPERATIVE REPORT</b>

							<br>
							<br><font face="Arial Black">Pre-op Diagnosis: </font><%=objRS("PrimDx")%><%if len(objRS("SecDx"))>0 then response.Write "<br>"& objRS("SecDx")%>
							<br>
							<br><font face="Arial Black">Post-op Diagnosis: </font><%=objRS("PostPrimDx")%><%if len(objRS("PostSecDx"))>0 then response.Write "<br>"& objRS("PostSecDx")%>
							<br>
							<br><font face="Arial Black">Surgical Team:</font>
							<br>Name of Surgeon: <%="Dr. "&objRS("Surgeon1")%>, <%If objRS("AttendingPresent") Then response.Write " I was present for the entire procedure."%>
																			<%If objRS("AttendingPresent")=False Then response.Write " I was present for the key and critical portions and immediately available for the rest."%>
							<br>Name of Assistants: <%If Len(objRS("Surgeon2"))>0 Then response.Write "Dr. "&objRS("Surgeon2")%><%If objRS("Scrubbed1") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%if Len(objRS("Surgeon3"))>0 then response.Write ", Dr. "&objRS("Surgeon3")%><%If objRS("Scrubbed2") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%if Len(objRS("Fellow"))>0 then response.Write ", Dr. "&objRS("Fellow")%><%If objRS("Scrubbed3") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%if Len(objRS("Residents"))>0 then response.Write ", Dr. "&objRS("Residents")%>
												<%if Len(objRS("Assistant"))>0 then response.Write ", Dr. "&objRS("Assistant")%>


							<br>
							<br><font face="Arial Black">Procedure(s): </font>
							<%If Len(objRS("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS("Proc1")&" ", Oconn, 1, 3%>
							<br><%=objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing
							End If

							If Len(objRS("Proc2"))>0 Then
							Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select Code, CPT from CPTCodes where Code="&objRS("Proc2")&" ", Oconn, 1, 3%>
							<br><%=objRS4("CPT")%>
							<%objRS4.Close
							Set objRS4 = Nothing
							End If

							If Len(objRS("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS("Proc3")&" ", Oconn, 1, 3%>
							<br><%=objRS5("CPT")%>
							<%objRS5.Close
							Set objRS5 = Nothing
							End If

						If Len(objRS("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS("Proc4")&" ", Oconn, 1, 3%>
							<br><%=objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing
							End If%>

						<%If Len(objRS("Other"))>0 Then
						response.write"<br>"&objRS("Other")
							ENd IF
							%>

						<br>Start time: <%=objRS("StartTime")%>; Stop time: <%=objRS("EndTime")%>
						<br>Type of Incision: <%=objRS("Incision")%>
						<br>
						<br><font face="Arial Black">Anesthesia: </font>
						<br><%=objRS("Anesthesia")&" "&objRS("OtherAnesthesia")%>
						<br>
						<br><font face="Arial Black">Findings: </font>
						<br><%=objRS("Findings")%>
						<br>
						<br><font face="Arial Black">Estimated Blood Loss: </font>
						<br><%=objRS("BloodLoss")%>
						<br>
						<br><font face="Arial Black">Urine Output: </font>
						<br><%=objRS("UrineOP")%>
						<br>
						<br><font face="Arial Black">Volume Replacements: </font>
						<%If Len(objRS("Crystalloid"))>0 Then response.write"<br>Crystalloid: "&objRS("Crystalloid")%>
						<%If Len(objRS("Albumin"))>0 Then response.write"<br>Albumin: "&objRS("Albumin")%>
						<%If Len(objRS("Blood"))>0 Then response.write"<br>Blood Products: "&objRS("Blood")%>
						<%If Len(objRS("OtherVolume"))>0 Then response.write"<br>Other: "&objRS("OtherVolume")%>
						<br>
						<br><font face="Arial Black">Specimen(s): </font>
						<br><%=objRS("Specimen")%>
						<br>

						<br><font face="Arial Black">Drains: </font>
						<br><%=objRS("Drains")%>
						<br>
						<br><font face="Arial Black">Complications: </font>
						<br><%=objRS("Complication")%>
						<br>
						<br><font face="Arial Black">Instructions</font>
						<br><%=objRS("Instruction")%>
						<br>
						<br><font face="Arial Black">Patient Location</font>
						<%If Len(objRS("Location"))>0 Then
						response.write"<br>At  "&objRS("Location")&" "
							End If%>
						<%If Len(objRS("InOut"))>0 Then response.write"as an  "&objRS("InOut")&" patient."%>
						<br>
						<br><font face="Arial Black">Notes</font>
						<br><%=objRS("Notes")%>
						<br>



						<br>
						<br>


						<br><br><b>Signature Line</b>
						<br>Electronically Reviewed/Signed On: <%=Date&" "&Time%>
						<br>
						<br>________________________________________________
						<br>By: <%=objRS("Surgeon1")%>, MD
						<br><%=objRS("MDTitle")%>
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
					Set objParm = Nothing
					Set objCmd = Nothing

					UserRS.Close
					Set UserRS=Nothing


					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
