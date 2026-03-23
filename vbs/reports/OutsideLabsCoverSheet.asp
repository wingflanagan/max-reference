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

					         txtNote = " - Outside Lab/Pathology"
					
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

				<center><font size="+2">UWMC Outside Labs/Pathology Cover Sheet</font>
				<form action="OutsideLabsCoverSheet.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay >
				<input type=hidden name=app value=<%=Request("app")%>>
				 <br /><i><b>NOTE:</b>
				<br /><br>This Cover Sheet is used to identify and index <b><u>ONLY</u></b> Outside <b>Labs and /or Pathology</b> Reports for a specific patient for scanning into and retrieval from the ORCA version of the medical record.
				<br /><br /><font size=-1>Once scanned these documents are not available in the paper physical record.
				<br /><br>Use a separate Cover Sheet for each patient.</font></i>
				</center>
				
				<br><b>UWMC Date of Service</b> (Encounter Date) to attach document to <i>if different than attached EPIC label:</i> <input type=text name=txtEncounterDate value="<%=Request.Form("txtEncounterDate")%>" maxlength=50 size=20 ID="Text11">.
				<br /><br><b>Clinic/Unit submitting:</b>____<u>Transplant Services</u>____
				<br /><br />The supplied  <input type=text name=txtPages value="<%=Request.Form("txtPages")%>"  size=8 >   pages behind this cover sheet were Received/Submitted by: <i>(Legibly print your name)</i>__<u><%=objUSER("EmployFName")&" "&objUSER("EmployLName")%>
				<%If Len(objUSER("Prefixe")) > 0 Then Response.Write ", "&objUSER("Prefixe")%>
				</u>__
				<br><br>
				<center><font face="Arial Black"><font size=+3>Outside Labs/Pathology</font></font></center>
                    <br><br /><br /><br /><br><br /><br /><br /><br><br /><br /><br /><br><br />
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
								<br><b>UWMC OUTSIDE LABS/PATHOLOGY COVER</b>
								<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<img src="../images/Croppedbarcode.png">
								<br>UH2949 REV MAY 10</td>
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
