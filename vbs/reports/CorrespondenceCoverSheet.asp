<%Option Explicit%>
<html>
	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" bottommargin="0" style="font:10pt Arial"><center>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS3
					Dim objRS4bis
					Dim objRS5
					Dim objRS6
					Dim objRS1max
					Dim iDate
					Dim jDate
					Dim objCmd3
					Dim objRSbis
					Dim objCmdbis
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim objCmd1
					Dim strSQL1
					Dim objParm
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim LinesCount
					Dim addBlank
					Dim objUser
					Dim txtNote
					Function sqlStr(str)
						sqlStr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					txtNote=""

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objUser=Server.CreateObject("ADODB.recordset")
					Set objUser = oConn.Execute("SELECT EmployeeID, EmployFName, EmployLName, Prefixe  FROM " & Request("app") & "Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")

					Set objRS = Server.CreateObject("ADODB.Recordset")
					strSQL = "Select * from q" & Request("app") & "Summary Where PatientID =" & Request.QueryString("ID") &" "
					objRS.Open strSQL, oConn,1 , 3

				If Request("Action") = "Record in Communications" Then
				  adCmdText = 1
				  if not objUser.EOF then
					if Request("Checkbox1") = 1 then txtNote = txtNote & vbcrlf & "Advance Directive/Living Will/Power of Attorney"
					if Request("Checkbox2") = 1 then txtNote = txtNote & vbcrlf & "Care Plan"
					if Request("Checkbox3") = 1 then txtNote = txtNote & vbcrlf & "CE Authorization Form"
					if Request("Checkbox4") = 1 then txtNote = txtNote & vbcrlf & "Continuity of Care document"
					if Request("Checkbox5") = 1 then txtNote = txtNote & vbcrlf & "Department of Social and Health Services (DSHS)"
					if Request("Checkbox6") = 1 then txtNote = txtNote & vbcrlf & "Emergency Department/Urgent Care Note"
					if Request("Checkbox7") = 1 then txtNote = txtNote & vbcrlf & "Legal"
					if Request("Checkbox8") = 1 then txtNote = txtNote & vbcrlf & "Letters"
					if Request("Checkbox9") = 1 then txtNote = txtNote & vbcrlf & "Medicare and Other Insurance"
					if Request("Checkbox10") = 1 then txtNote = txtNote & vbcrlf & "Outside Forms for Provider Completion"
					if Request("Checkbox11") = 1 then txtNote = txtNote & vbcrlf & "Outside Records"
					if Request("Checkbox12") = 1 then txtNote = txtNote & vbcrlf & "Patient-Generated information"
					if Request("Checkbox13") = 1 then txtNote = txtNote & vbcrlf & "Procedure Note or Sedation Record"
					if Request("Checkbox14") = 1 then txtNote = txtNote & vbcrlf & "Progress Note"
					if Request("Checkbox15") = 1 then txtNote = txtNote & vbcrlf & "Request for Release of Information"
					if Request("Checkbox16") = 1 then txtNote = txtNote & vbcrlf & "Referral (Incoming)"
					if Request("Checkbox17") = 1 then txtNote = txtNote & vbcrlf & "Test Results: "&Request("txtCheckbox17")
					if Request("Checkbox18") = 1 then txtNote = txtNote & vbcrlf & "Therapy Plan of Care"
					if Request("Checkbox19") = 1 then txtNote = txtNote & vbcrlf & "Vaccination document"
					if Request("Checkbox20") = 1 then txtNote = txtNote & vbcrlf & "Epic Outside Records Scanning Request"
					if Request("Checkbox21") = 1 then txtNote = txtNote & vbcrlf & "Workers' Compensation (including L&I)"
					if Request("Checkbox22") = 1 then txtNote = txtNote & vbcrlf & Request("txtCheckbox22")
					if Request("Checkbox23") = 1 then txtNote = txtNote & vbcrlf & "Scan to Order: "&Request("txtCheckbox23")
					if Request("Checkbox24") = 1 then txtNote = txtNote & vbcrlf & "Scan to Encounter: "&Request("txtCheckbox24")
					if len(Request("txtComment"))>0 then
						txtNote = txtNote & vbcrlf & vbcrlf & Request("txtComment")
				  	end if

					'Start building the SQL string
					strInsert = "Insert into  " & Request("app") & "Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &",'"&Date() & "'"

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &",'"& Cstr(objUser("EmployeeID")) & "'"

					strInsert = strInsert & ", Type"
					strValues = strValues &",'Medical info'"

					strInsert = strInsert & ", Message"
					strValues = strValues &",'Centralized Medical Records scanning requested for documents:"&sqlStr(txtNote)&"'"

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
				End If
				%>
				<form action="CorrespondenceCoverSheet.asp?ID=<%=Request.QueryString("ID")%>" method=post target=_blank>
				<input type=hidden name=app value=<%=Request("app")%>>
				<font size=+1><b>UW MEDICINE<br>CENTRALIZED MEDICAL RECORDS SCANNING REQUEST</b></font>
				<br>INSTRUCTIONS: Any document without a barcode must be accompanied by this coversheet.<br>
				<%If Request("Action") <> "Record in Communications" And Request("Action") <> "Print Preview" Then
					Response.Write "Document Description (optional): <input type=text name=docDesc size=50>"
				Else
					Response.Write "<font size=+1>"&Request("docDesc")&"</font>"
				End If%>
				<table cellpadding="10" cellspacing="0" width=675 style="font:10pt Arial">
				<tr><td>
				<b><input type=checkbox NAME="Checkbox1" value=1 <%if Request("Checkbox1") = 1 then Response.Write "CHECKED"%>> Advance Directive/Living Will/Power of Attorney</b>
				<br><b><input type=checkbox name="Checkbox2" value=1 <%if Request("Checkbox2") = 1 then Response.Write "CHECKED"%>> Care Plan</b>
				<br><b><input type=checkbox name="Checkbox3" value=1 <%if Request("Checkbox3") = 1 then Response.Write "CHECKED"%>> CE Authorization Form</b>
				<br><b><input type=checkbox name="Checkbox4" value=1 <%if Request("Checkbox4") = 1 then Response.Write "CHECKED"%>> Continuity of Care document</b> <i>(Transfer of care)</i>
				<br><b><input type=checkbox name="Checkbox5" value=1 <%if Request("Checkbox5") = 1 then Response.Write "CHECKED"%>> Department of Social and Health Services (DSHS)</b>
				<br><b><input type=checkbox name="Checkbox6" value=1 <%if Request("Checkbox6") = 1 then Response.Write "CHECKED"%>> Emergency Department/Urgent Care Note</b>
				<br><b><input type=checkbox name="Checkbox7" value=1 <%if Request("Checkbox7") = 1 then Response.Write "CHECKED"%>> Legal</b> <i>(Includes guardianship orders, subpoenas, etc.)</i>
				<br><b><input type=checkbox name="Checkbox8" value=1 <%if Request("Checkbox8") = 1 then Response.Write "CHECKED"%>> Letters</b> <i>(Includes all letters from patients, and attending physician statements, or any other correspondence excluding Legal and Insurance.)</i>
				<br><b><input type=checkbox name="Checkbox9" value=1  <%if Request("Checkbox9") = 1 then Response.Write "CHECKED"%>> Medicare and Other Insurance</b> <i>(Includes ABN, notice of non-coverage, etc.)</i>
				<br><b><input type=checkbox name="Checkbox10" value=1 <%if Request("Checkbox10") = 1 then Response.Write "CHECKED"%>> Outside Forms for Provider Completion</b> <i>(FMLA, disabled parking, Pre Sports physical, etc.)</i>
				<br><b><input type=checkbox name="Checkbox11" value=1 <%if Request("Checkbox11") = 1 then Response.Write "CHECKED"%>> Outside Records</b>
				<br><b><input type=checkbox name="Checkbox12" value=1 <%if Request("Checkbox12") = 1 then Response.Write "CHECKED"%>> Patient-Generated information</b> <i>(Medication lists, glucose records, sleep diary, etc)</i>
				<br><b><input type=checkbox name="Checkbox13" value=1 <%if Request("Checkbox13") = 1 then Response.Write "CHECKED"%>> Procedure Note or Sedation Record</b>
				<br><b><input type=checkbox name="Checkbox14" value=1 <%if Request("Checkbox14") = 1 then Response.Write "CHECKED"%>> Progress Note</b>
				<br><b><input type=checkbox name="Checkbox15" value=1 <%if Request("Checkbox15") = 1 then Response.Write "CHECKED"%>> Request for Release of Information</b>
				<br><b><input type=checkbox name="Checkbox16" value=1 <%if Request("Checkbox16") = 1 then Response.Write "CHECKED"%>> Referral (Incoming)</b>
				<br><b><input type=checkbox name="Checkbox17" value=1 <%if Request("Checkbox17") = 1 then Response.Write "CHECKED"%>>
				<%If Request("Action") <> "Record in Communications" And Request("Action") <> "Print Preview" Then
					Response.Write "Test Results</b> <i>(Specify type of results)</i> <input type=text name=txtCheckbox17 size=50>"
				Else
					Response.Write "Test Results</b>: " & Request("txtCheckbox17")
				End If%>
				<br><b><input type=checkbox name="Checkbox18" value=1 <%if Request("Checkbox18") = 1 then Response.Write "CHECKED"%>> Therapy Plan of Care</b> <i>(Required by CMS for PT, OT, ST)</i>
				<br><b><input type=checkbox name="Checkbox19" value=1 <%if Request("Checkbox19") = 1 then Response.Write "CHECKED"%>> Vaccination document</b>
				<br><b><input type=checkbox name="Checkbox20" value=1 <%if Request("Checkbox20") = 1 then Response.Write "CHECKED"%>> Epic Outside Records Scanning Request</b> <i>(This will be considered on an case-by-case basis)</i>
				<br><b><input type=checkbox name="Checkbox21" value=1 <%if Request("Checkbox21") = 1 then Response.Write "CHECKED"%>> Workers' Compensation</b> <i>(including L&I)</i>
				<br><b><input type=checkbox name="Checkbox22" value=1 <%if Request("Checkbox22") = 1 then Response.Write "CHECKED"%>>
				<%If Request("Action") <> "Record in Communications" And Request("Action") <> "Print Preview" Then
					Response.Write "Other</b> <i>(Specify)</i> <input type=text name=txtCheckbox22 size=50>"
				Else
					Response.Write "Other</b>: " & Request("txtCheckbox22")
				End If%>
				<br><b><input type=checkbox name="Checkbox23" value=1 <%if Request("Checkbox23") = 1 then Response.Write "CHECKED"%>>
				<%If Request("Action") <> "Record in Communications" And Request("Action") <> "Print Preview" Then
					Response.Write "Scan to Order</b> <i>(Provide order date and ordering provider)</i> <input type=text name=txtCheckbox23 size=35>"
				Else
					Response.Write "Scan to Order</b>: " & Request("txtCheckbox23")
				End If%>
				<br><b><input type=checkbox name="Checkbox24" value=1 <%if Request("Checkbox24") = 1 then Response.Write "CHECKED"%>>
				<%If Request("Action") <> "Record in Communications" And Request("Action") <> "Print Preview" Then
					Response.Write "Scan to Encounter</b> <i>(Provide encounter date and provider)</i> <input type=text name=txtCheckbox24 size=35>"
				Else
					Response.Write "Scan to Encounter</b>: " & Request("txtCheckbox24")
				End If%>
                <br>(Please note that if the above information is not provided, your documents will be scanned to the patient level.)
				</td></tr>
				</table>
				<br>Submitting Clinic/Sender Name: <b><%=objUSER("EmployFName")&" "&objUSER("EmployLName")%>
				<%If Len(objUSER("Prefixe")) > 0 Then Response.Write ", "&objUSER("Prefixe")%> - Transplant Services
				</b><br><br>
				<Table border=1 cellpadding="0" cellspacing="0" width=675 style="font:10pt Arial">
				<tr>
				<td width="50%">PT. NO. <b>U<%=Replace(objRS("HospitalNum"),"-","")%></b>
				<br>
				<br>NAME <b><%=objRS("FirstName")&" "&objRS("LastName")%></b>
				<br>
				<br>DOB <b><%=objRS("DOB")%></b>
				</td>
				<td><b>UW Medicine</b>
				<br>UW Medical Center
				<br>Harborview Medical Center
				<br>Northwest Hospital & Medical Center
				<br>Valley Medical Center
				<br>University of Washington Physicians
				<br><b>MEDICAL RECORD SCANNING REQUEST</b>
				<br><br>UH2410 REV AUG 18
				</tr>
				</table>
				<%If Request("Action") <> "Record in Communications" And Request("Action") <> "Print Preview" Then%>
					<p style='page-break-before:always'>
					<input type=submit name="Action" value="Print Preview">
					<br>Comment: <input type=text name="txtComment" size=50>
					<br><input type=submit name="Action" value="Record in Communications">
				<%End If%>
				<%
				objRS.Close
				Set objRS = Nothing
				objUSER.Close
				Set objUSER = Nothing
				oConn.Close
				Set oConn = Nothing%>
		</form>
	</body>
</html>