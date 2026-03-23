<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
	<style>
	.break { page-break-before: always; }
	</style>
	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0">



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

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Dim UserRS
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



' *******************************************************************************************************
' * Step1: Display the Op report of a selected living Kidney donor
' *******************************************************************************************************


					Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from qKDonorProcPatient where PatientID =" & Request.QueryString("ID")&"  ", Oconn, 1, 3



			If Request.Form("btnSubmit") = "SEND" Then

			'Save Authentication data into Transplant

				'Set required variables
				adCmdText = 1

				'Start building the SQL string to update insurance table
					strSQL = "UPDATE KDonorProc SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", TxAuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
					strSQL = strSQL & ", TxAuthenticatedDate = '"&Date &" "&Time&"'"
					If Len(objRS("TxAuthenticatedDate"))>0 then
					strSQL = strSQL & ", TxReAuthent = 1 "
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
					
					'Insert Regulatory item 
					strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'OR Dictation','" & Cstr(objRS("OpDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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


			objRS.requery

			'Create the Mindscape note

				patno = "U" & Replace(objRS("HospitalNum"),"-","")
				note = "<html>"
				If objRS("TxReAuthent") then note = note &"<br><font color=red><b>DOCUMENT MODIFIED. DISREGARD PRIOR VERSION(S).</b></Font>"

				note = note &"<br><br>"&objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")
				note = note &"<br>Living Kidney Procurement Note Authenticated"
				note = note &"<br>Date of Service: "&objRS("OpDate")
				note = note &"<br>MAX Operative Note authenticated by "&objRS("Surgeon1")&", MD on "&Date&" "&Time
				note = note &"<br><br><br><b>LIVING KIDNEY DONOR PROCUREMENT REPORT</b><br>"
				note = note &"<br><br><font face=Arial Black>Pre-op Diagnosis: </font>"
				note = note &"<br></font>"&objRS("DxPreOp")
					if len(objRS("DxPreOpOther"))>0 then note = note &"<br>"& objRS("DxPreOpOther")
				note = note &"<br>"
				note = note &"<br><font face=Arial Black>Name of Surgeon: </font>Dr. "&objRS("Surgeon1")
				note = note &"<br><font face=Arial Black>Name of Assistants: </font>"
					If Len(objRS("Surgeon2"))>0 Then note = note &"Dr. "&objRS("Surgeon2")
					If objRS("Scrubbed1") Then note = note & " assisted on this operation due to lack of a qualified resident"
						if Len(objRS("ResidentName"))>0 then note = note &", Dr. "&objRS("ResidentName")
						if Len(objRS("OtherSurgeon"))>0 then note = note &", Dr. "&objRS("OtherSurgeon")
				note = note &"<br>"
				note = note &"<br><font face=Arial Black>Name of Procedure: </font>"&objRS("TypeOP")
				note = note &"<br>Start time: "&objRS("StartTimeonly")&"; Stop time: "&objRS("EndTimeonly")
				note = note &"<br>Type of Incision: "&objRS("IncisionType")&" "&objRS("IncisionTypeOther")
				note = note &"<br>Surgical area: "&objRS("SurgicalArea")
				note = note &"<br>Was conversion to open required for laparoscopic procedure? "&objRS("Conversion")
				note = note &"<br>Reason for Aborted: "&objRS("ReasonAborted")
				note = note &"<br>Kidney Removed: "&objRS("WhereRemoved")
				note = note &"<br>Other Procedures:"
							If Len(objRS("Proc1"))>0 then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select * from CPTCodes where Code="&objRS("Proc1")&"", Oconn, 1, 3

						note = note &"<br>"&objRS3("CPTText")

									'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
							End If
							If Len(objRS("Proc2"))>0 then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select * from CPTCodes where Code="&objRS("Proc2")&"", Oconn, 1, 3

							note = note &"<br>"&objRS3("CPTText")

									'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
							End If

						note = note &"<br><br><font face=Arial Black>Findings</font>"
						note = note &"<br>Number of Renal Artery: "&objRS("RenalArtery")
						note = note &"<br>Number of Renal Vein: "&objRS("RenalVein")
						note = note &"<br>Number of Ureter: "&objRS("Ureter")
						note = note &"<br>Other Findings: "&objRS("Findings")

						note = note &"<br><br><font face=Arial Black>Estimated Blood Loss: </font>"&objRS("BloodLoss")&" ccs"
						if Len(objRS("XClampTime"))>0 then note = note &"<br>X clamp time "&objRS("XClampTime")
							
						note = note &"<br>Was blood transfused: "&objRS("Transfused")
						note = note &"<br>"
							if Len(objRS("PRBC"))>0 then note = note & "PRBC "&objRS("PRBC")&"cc"
							if Len(objRS("WholeBlood"))>0 then note = note &"; Whole Blood "&objRS("WholeBlood")&"cc"
							if Len(objRS("CellSaver"))>0 then note = note & "; Cell Saver "&objRS("CellSaver")&"cc"
							if Len(objRS("Crystalloid"))>0 then note = note & "; Crystalloid "&objRS("Crystalloid")&"cc"
							if Len(objRS("Colloid"))>0 then note = note & "; Colloid "&objRS("Colloid")&"cc"

						note = note &"<br><br><font face=Arial Black>Specimen Removed: </font>"&objRS("WhereRemoved")
							If Len(objRS("SpecimenOther"))>0 then note = note & "<br>Other: "&objRS("SpecimenOther")
						note = note &"<br><br><font face=Arial Black>Other Considerations: </font>"&objRS("Considerations")
						note = note &"<br>Condition: "&objRS("Condition")
						note = note &"<br>Disposition: "&objRS("Disposition")

						note = note &"<br><br><font face=Arial Black>Post-op Diagnosis: </font>"&objRS("DxPostOp")
							if len(objRS("DxPostOpOther"))>0 then note = note & "<br>"& objRS("DxPostOpOther")


				note = note &"<br><br><b>Signature Line</b>"
				note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
				note = note &"<br><br>________________________________________________"
				note = note &"<br>By: "&objRS("Surgeon1")&", MD"
				note = note &"<br>Attending Surgeon<br>Box 356174<br>Seattle, WA<br><br><br>CC:"


				note = note & "</html>"

				saveNote Mid(patno,1,8),note,"TRANOP^flex","Transplant Services",objRS("OpDate"),"","","","","",""

			Else%>
			<form target="report" action="../reports/ProcurmtNoteMind.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
						<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO MINDSCAPE</b>
							<input type=submit name=btnSubmit value="SEND" ></font></form>

			<%End IF
					%>
						<%If objRS("TxReAuthent") then%>
						<br><font color="red"><b>DOCUMENT MODIFIED. DISREGARD PRIOR VERSION(S).</b></Font>
						<br>
						<%end If%>
						<br>

						<%=objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")%>
						<br>Living Kidney Procurement Report Authenticated
						<br>Date of Service: <%=objRS("OpDate")%>
						<br>MAX Operative Note authenticated by <%=objRS("Surgeon1")%>, MD on <%=Date&" "&Time%>
						<br>
						<br><br><b>LIVING KIDNEY DONOR PROCUREMENT REPORT</b>
						<br>
						<br><font face="Arial Black">Pre-op Diagnosis: </font><%=objRS("DxPreOp")%><%if len(objRS("DxPreOpOther"))>0 then response.Write "<br>"& objRS("DxPreOpOther")%>
							<br>
							<br><font face="Arial Black">Name of Surgeon: </font><%="Dr. "&objRS("Surgeon1")%>
							<br><font face="Arial Black">Name of Assistants: </font><%If Len(objRS("Surgeon2"))>0 Then response.Write "Dr. "&objRS("Surgeon2")%>
							<%If objRS("Scrubbed1") Then response.Write " assisted on this operation due to lack of a qualified resident"%>					
												<%if Len(objRS("ResidentName"))>0 then response.Write ", Dr. "&objRS("ResidentName")%>
												<%if Len(objRS("OtherSurgeon"))>0 then response.Write ", Dr. "&objRS("OtherSurgeon")%>
							<br>
							<br><font face="Arial Black">Name of Procedure: </font><%=objRS("TypeOP")%>
							<br>Start time: <%=objRS("StartTimeonly")%>; Stop time: <%=objRS("EndTimeonly")%>
							<br>Type of Incision: <%=objRS("IncisionType")&" "&objRS("IncisionTypeOther")%>
							<br>Surgical area: <%=objRS("SurgicalArea")%>
							<br>Was conversion to open required for laparoscopic procedure? <%=objRS("Conversion")%>
							<br>Reason for Aborted: <%=objRS("ReasonAborted")%>
							<br>Kidney Removed: <%=objRS("WhereRemoved")%>
							<br>Other Procedures:
							<%If Len(objRS("Proc1"))>0 then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select * from CPTCodes where Code="&objRS("Proc1")&"", Oconn, 1, 3
								%>
							<br><%=objRS3("CPTText")%>

									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
							End If%>
							<%If Len(objRS("Proc2"))>0 then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select * from CPTCodes where Code="&objRS("Proc2")&"", Oconn, 1, 3
								%>
							<br><%=objRS3("CPTText")%>

									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
							End If%>

							<br>
							<br><font face="Arial Black">Findings</font>
							<br>Number of Renal Artery: <%=objRS("RenalArtery")%>
							<br>Number of Renal Vein: <%=objRS("RenalVein")%>
							<br>Number of Ureter: <%=objRS("Ureter")%>
							<br>Other Findings: <%=objRS("Findings")%>

							<br>
							<br><font face="Arial Black">Estimated Blood Loss: </font><%=objRS("BloodLoss")%> ccs
							<%if Len(objRS("XClampTime"))>0 then response.Write "<br>X clamp time "&objRS("XClampTime")%>
							<br>Was blood transfused: <%=objRS("Transfused")%>
							<br>
							<%if Len(objRS("PRBC"))>0 then response.Write "PRBC "&objRS("PRBC")&"cc"%>
							<%if Len(objRS("WholeBlood"))>0 then response.Write "; Whole Blood "&objRS("WholeBlood")&"cc"%>
							<%if Len(objRS("CellSaver"))>0 then response.Write "; Cell Saver "&objRS("CellSaver")&"cc"%>
							<%if Len(objRS("Crystalloid"))>0 then response.Write "; Crystalloid "&objRS("Crystalloid")&"cc"%>
							<%if Len(objRS("Colloid"))>0 then response.Write "; Colloid "&objRS("Colloid")&"cc"%>

							<br>
							<br><font face="Arial Black">Specimen Removed: </font><%=objRS("WhereRemoved")%>
							<%If Len(objRS("SpecimenOther"))>0 then response.Write "<br>Other: "&objRS("SpecimenOther")%>
							<br>
							<br><font face="Arial Black">Other Considerations: </font><%=objRS("Considerations")%>
							<br>Condition: <%=objRS("Condition")%>
							<br>Disposition: <%=objRS("Disposition")%>

							<br>
							<br><font face="Arial Black">Post-op Diagnosis: </font><%=objRS("DxPostOp")%><%if len(objRS("DxPostOpOther"))>0 then response.Write "<br>"& objRS("DxPostOpOther")%>


							<br><br><font face="Arial Black">Attending's signature</font>
							<br><%if Len(objRS("Surgeon1"))>0 then response.write "Dr. "&objRS("Surgeon1")%>
							<br>Today's Date/Time: <%=Date&" "&Time%>

						<br><br><b>Signature Line</b>
						<br>Electronically Reviewed/Signed On: <%=Date&" "&Time%>
						<br>
						<br>________________________________________________
						<br>By: <%=objRS("Surgeon1")%>, MD
						<br>Attending Surgeon
						<br>Box 356174
						<br>Seattle, WA


				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing


					UserRS.Close
					Set UserRS=Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>