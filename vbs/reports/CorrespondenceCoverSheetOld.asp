<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" bottommargin="0" >



					<p>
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
					txtNote=""

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objUser=Server.CreateObject("ADODB.recordset")
					Set objUser = oConn.Execute("SELECT EmployeeID, EmployFName, EmployLName, Prefixe  FROM " & Request("app") & "Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")


						Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL = "Select * from q" & Request("app") & "Summary Where PatientID =" & Request.QueryString("ID") &" "
					'Open the recordset getting the patient details
					objRS.Open strSQL, oConn,1 , 3



					If Request.Form("Action") = "MAX Communication" then
					     adCmdText = 1
					        if not 	objUser.EOF then

					if Request.Form("Checkbox1") = 1 then txtNote = txtNote &" - Seattle Childrens"
					if Request.Form("Checkbox2") = 1 then txtNote = txtNote &" - All Other Medical Organizations"
					if Request.Form("Checkbox3") = 1 then txtNote = txtNote &" - Letters, Except those from Attorneys"
					if Request.Form("Checkbox4") = 1 then txtNote = txtNote &" - Ambulance Record"
					if Request.Form("Checkbox13") = 1 then txtNote = txtNote &" - Transplant"
					if Request.Form("Checkbox5") = 1 then txtNote = txtNote &" - Outside Discharge Summary"
					if Request.Form("Checkbox6") = 1 then txtNote = txtNote &" - Outside Lab/Pathology"
					if Request.Form("Checkbox7") = 1 then txtNote = txtNote &" - Outside Operative Report"
					if Request.Form("Checkbox8") = 1 then txtNote = txtNote &" - Outside Pharmacy Records"
					if Request.Form("Checkbox9") = 1 then txtNote = txtNote &" - Outside Radiology"
					if Request.Form("Checkbox10") = 1 then txtNote = txtNote &" - Outside Referrals"
					if Request.Form("Checkbox11") = 1 then txtNote = txtNote &" - Outside Records/General"
					if Request.Form("Checkbox12") = 1 then txtNote = txtNote &" - Patient Related Special Handling PHI"
					if len(Request.Form("txtComment"))>0 then
					txtNote = txtNote &": "&Request.Form("txtComment")
					end if

					'Start building the SQL string
					strInsert = "Insert into  " & Request("app") & "Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date() & "' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objUser("EmployeeID")) & "' "

					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Medical info' "

					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Re: "&Request.Form("txtEncounterDate")&" outside note to scan of type "&txtNote&".' "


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

				End IF
					%>

				<center><font size="+2"><b>UWMC General Outside Correspondence Cover Sheet</b></font>
				<form action="CorrespondenceCoverSheet.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay >
				<input type=hidden name=app value=<%=Request("app")%>>
				 <font><i><b>NOTE:</b></font>
				<br><font size="-1">This Cover Sheet is used to identify and index general, non-legal or non-administratively oriented, outside correspondence for a specific patient for scanning into and retrieval from the ORCA version of the medical record.
				Once scanned these documents are not available in the paper physical record.</i></font>
				<br><br><b>Check one item only</b> for each submission.
				<br><i>Use a separate Correspondence Cover Sheet for each type of document, and for each patient.</i>
				</center></font>
				<br>
				<br><b>UWMC Date of Service</b> (Encounter Date) to attach document to <i>if different than attached EPIC label:</i> <input type=text name=txtEncounterDate value="<%=Request.Form("txtEncounterDate")%>" maxlength=50 size=20 ID="Text11">.
				<br>Received/Submitted by: <i>(Legibly print your name)</i>__<u><%=objUSER("EmployFName")&" "&objUSER("EmployLName")%>
				<%If Len(objUSER("Prefixe")) > 0 Then Response.Write ", "&objUSER("Prefixe")%>
				</u>__
				<br><br>
				<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
				<tr><td align="center" bgcolor="#dbdbdb"><b><font size=+2>General Outside Medical Correspondence</font></b>
				<br><i><font size=-1>Includes medical documentation (except Legal/Admin) to/from any of the following organizations and categories:</font></i></td></tr>
				</table>
				<Table border=1 cellpadding="10" cellspacing="0" width="100%" ID="Table2">
				<tr><td><i>(Records may contain the following information)</i>
				<br><b><font size=+1><input type=checkbox  NAME="Checkbox1" value=1 <%if Request.Form("Checkbox1") = 1 then Response.Write "CHECKED"%>>Seattle Childrens</font></b>
				<br><b><font size=+1><input type=checkbox  NAME="Checkbox2" value=1 <%if Request.Form("Checkbox2") = 1 then Response.Write "CHECKED"%>>All Other Medical Organizations</font></b>
				<br><font size=-1>(Including VNS or allied professionals as well as facilities)</font>
				<br><b><font size=+1><input type=checkbox  NAME="Checkbox3" value=1 <%if Request.Form("Checkbox3") = 1 then Response.Write "CHECKED"%>>Letters, Except those from Attorneys</font></b>
				<br><font size=-1>(Includes all letters from insurance companies, patients, and attending physician statements, etc.)</font>
				<br><b><font size=+1><input type=checkbox  NAME="Checkbox4" value=1  <%if Request.Form("Checkbox4") = 1 then Response.Write "CHECKED"%>>Ambulance Record</font></b>
				<br><b><font size=+1><input type=checkbox  NAME="Checkbox13" value=1 <%if Request.Form("Checkbox13") = 1 then Response.Write "CHECKED"%>>Transplant</font></b>
				<br><b><font size=+1><input type=checkbox  NAME="Checkbox5" value=1 <%if Request.Form("Checkbox5") = 1 then Response.Write "CHECKED"%>>Outside Discharge Summary</font></b>
				<br><b><font size=+1><input type=checkbox NAME="Checkbox6" value=1 <%if Request.Form("Checkbox6") = 1 then Response.Write "CHECKED"%>>Outside Lab/Pathology</font></b>
				<br><b><font size=+1><input type=checkbox NAME="Checkbox7" value=1 <%if Request.Form("Checkbox7") = 1 then Response.Write "CHECKED"%>>Outside Operative Report</font></b>
				<br><b><font size=+1><input type=checkbox  NAME="Checkbox8" value=1 <%if Request.Form("Checkbox8") = 1 then Response.Write "CHECKED"%>>Outside Pharmacy Records</font></b>
				<br><b><font size=+1><input type=checkbox  NAME="Checkbox9" value=1 <%if Request.Form("Checkbox9") = 1 then Response.Write "CHECKED"%>>Outside Radiology</font></b>
				<br><b><font size=+1><input type=checkbox NAME="Checkbox10" value=1 <%if Request.Form("Checkbox10") = 1 then Response.Write "CHECKED"%>>Outside Referrals</font></b>
				<br><b><font size=+1><input type=checkbox  NAME="Checkbox11" value=1 <%if Request.Form("Checkbox11") = 1 then Response.Write "CHECKED"%>>Outside Records - General</font></b></td></tr>
				<tr bgcolor=#E0FFFF><td><font size=+1><b><input type=checkbox  NAME="Checkbox12" value=1 <%if Request.Form("Checkbox12") = 1 then Response.Write "CHECKED"%>>Patient Related Special Handling PHI</b></font></td></tr>
				</table>

                    <br>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td  valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1>U<%=objRS("HospitalNum")%></font>
								<br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>UW Medicine</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>Northwest Hospital & Medical Center - University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>UWMC GENERAL CORRESPONDENCE COVER</b>
								<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<img src="../images/GCCBarcode.jpg">
								<br>UH2410 REV MAR 12</td>
								</tr>
								</table>
								</td>

								</tr>
								</table>
				<%If Request.Form("Action") <> "MAX Communication" then %>
					<p style='page-break-before: always'>
					<font face=arial size=+1><b>Comment: <input type=text  NAME="txtComment" size=100 value="<%=Request.Form("txtComment") %>"></b></font>
					<input type=submit name="Action" value="MAX Communication" >
				<%End If%>
                </form>


				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					objUSER.Close
					Set objUSER = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
