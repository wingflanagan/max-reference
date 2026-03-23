<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">

<SCRIPT LANGUAGE="JavaScript">
<!-- // Nannette Thacker http://www.shiningstar.net
function confirmSubmit()
{
var agree=confirm("Do not leave this Procedure without Saving.\n Are you sure you wish to go there?");
if (agree)
	return true ;
else
	return false ;
}
// -->


	</SCRIPT>

	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">


					<%
					'Declare variables needed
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
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")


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
					%>

			<tr>

				<td valign="top" width="597">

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
				<%


			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE OtherProc SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", Attending1 = '" & Cstr(Request.Form("cboUPIN1")) & "'"
					strSQL = strSQL & ", Attending2 = '" & Cstr(Request.Form("cboUPIN2")) & "'"
					strSQL = strSQL & ", Attending3 = '" & Cstr(Request.Form("cboUPIN3")) & "'"
					strSQL = strSQL & ", Fellow = '" & Cstr(Request.Form("cboFellow")) & "'"
					strSQL = strSQL & ", Residents = '" & Cstr(Request.Form("txtResidents")) & "'"
					strSQL = strSQL & ", Assistant = '" & Cstr(Request.Form("txtAssistant")) & "'"
					strSQL = strSQL & ", Complication = '"& Cstr(newstr(Request.Form("txtComplication"))) & "'"
					strSQL = strSQL & ", Findings = '"& Cstr(newstr(Request.Form("txtFindings"))) & "'"
					strSQL = strSQL & ", BloodLoss = '"& Cstr(newstr(Request.Form("txtBloodLoss"))) & "'"
					strSQL = strSQL & ", Instruction = '"& Cstr(newstr(Request.Form("txtInstruction"))) & "'"
					strSQL = strSQL & ", PrimDx = '"& Cstr(newstr(Request.Form("txtPrimDx"))) & "'"
					strSQL = strSQL & ", SecDx = '"& Cstr(newstr(Request.Form("txtSecDx"))) & "'"
					strSQL = strSQL & ", PostPrimDx = '"& Cstr(newstr(Request.Form("txtPostPrimDx"))) & "'"
					strSQL = strSQL & ", PostSecDx = '"& Cstr(newstr(Request.Form("txtPostSecDx"))) & "'"
					If Len(Request.Form("txtProc1"))=0 Then
						strSQL = strSQL & ", Proc1 = Null "
					Else strSQL = strSQL & ", Proc1 = " &Cstr(Request.Form("txtProc1")) & " "
					End If
					If Len(Request.Form("txtProc2"))=0 Then
						strSQL = strSQL & ", Proc2 = Null "
					Else strSQL = strSQL & ", Proc2 = " &Cstr(Request.Form("txtProc2")) & " "
					End If
					If Len(Request.Form("txtProc3"))=0 Then
						strSQL = strSQL & ", Proc3 = Null "
					Else strSQL = strSQL & ", Proc3 = " &Cstr(Request.Form("txtProc3")) & " "
					End If
					If Len(Request.Form("txtProc4"))=0 Then
						strSQL = strSQL & ", Proc4 = Null "
					Else strSQL = strSQL & ", Proc4 = " &Cstr(Request.Form("txtProc4")) & " "
					End If
					strSQL = strSQL & ", StartTime = '"& Cstr(newstr(Request.Form("txtStartTime"))) & "'"
					strSQL = strSQL & ", EndTime = '"& Cstr(newstr(Request.Form("txtEndTime"))) & "'"
					strSQL = strSQL & ", Incision = '"& Cstr(newstr(Request.Form("txtIncision"))) & "'"
					strSQL = strSQL & ", OtherAnesthesia = '"& Cstr(newstr(Request.Form("txtOtherAnesthesia"))) & "'"
					strSQL = strSQL & ", UrineOP = '"& Cstr(newstr(Request.Form("txtUrineOP"))) & "'"
					strSQL = strSQL & ", Crystalloid = '"& Cstr(newstr(Request.Form("txtCrystalloid"))) & "'"
					strSQL = strSQL & ", Albumin = '"& Cstr(newstr(Request.Form("txtAlbumin"))) & "'"
					strSQL = strSQL & ", Blood = '"& Cstr(newstr(Request.Form("txtBlood"))) & "'"
					strSQL = strSQL & ", OtherVolume = '"& Cstr(newstr(Request.Form("txtOtherVolume"))) & "'"
					strSQL = strSQL & ", Notes = '"& Cstr(newstr(Request.Form("txtNotes"))) & "'"
					strSQL = strSQL & ", Specimen = '"& Cstr(newstr(Request.Form("txtSpecimen"))) & "'"
					strSQL = strSQL & ", Drains = '"& Cstr(newstr(Request.Form("txtDrains"))) & "'"
					strSQL = strSQL & ", Other = '"& Cstr(newstr(Request.Form("txtOther"))) & "'"
					If Request.Form("chkUnusual")=1 Then
						strSQL = strSQL & ", Unusual = 1"
					Else
					strSQL = strSQL & ", Unusual = 0"
					End If

					If Request.Form("txtLocation")="UWMC" Then
						strSQL = strSQL & ", Location = 'UWMC'"
					End If
					If Request.Form("txtLocation")="CHMC" Then
						strSQL = strSQL & ", Location = 'CHMC'"
					End If
					If Request.Form("txtInOut")="In" Then
						strSQL = strSQL & ", InOut = 'In'"
					End If


					If Request.Form("txtInOut")="Out" Then
						strSQL = strSQL & ", InOut = 'Out'"
					End If

					If Request.Form("txtAnesthesia")="General endotracheal" Then
						strSQL = strSQL & ", Anesthesia = 'General endotracheal'"
					End If
					If Request.Form("txtAnesthesia")="LMA" Then
						strSQL = strSQL & ", Anesthesia = 'LMA'"
					End If
					If Request.Form("txtAnesthesia")="Monitored anesthesia care" Then
						strSQL = strSQL & ", Anesthesia = 'Monitored anesthesia care'"
					End If

					If Request.Form("txtAttendingPresent") = 1 Then
					strSQL = strSQL & ", AttendingPresent = 1 "
					Else
					strSQL = strSQL & ", AttendingPresent = 0 "
					End If
					If Request.Form("txtScrubbed1") = 1 Then
					strSQL = strSQL & ", Scrubbed1 = 1 "
					Else
					strSQL = strSQL & ", Scrubbed1 = 0 "
					End If
					If Request.Form("txtScrubbed2") = 1 Then
					strSQL = strSQL & ", Scrubbed2 = 1 "
					Else
					strSQL = strSQL & ", Scrubbed2 = 0 "
					End If
					If Request.Form("txtScrubbed3") = 1 Then
					strSQL = strSQL & ", Scrubbed3 = 1 "
					Else
					strSQL = strSQL & ", Scrubbed3 = 0 "
					End If

					strSQL = strSQL & ", ExtraVesselUsed = '" & Cstr(Request.Form("txtExtraVesselUsed")) & "'"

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


				End If

			If Request.Form("Action") = "Add" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strInsert = "Insert into OtherProc (PatientID, ServiceDate"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ",'" &CStr(Request.Form("txtServiceDate") )& "' "

					If Len(Request.Form("cboUPIN1"))>0 Then
					strInsert = strInsert & ", Attending1"
					strValues = strValues &", '"& Cstr(Request.Form("cboUPIN1")) & "'"
					End If
					If Len(Request.Form("cboUPIN2"))>0 Then
					strInsert = strInsert & ", Attending2"
					strValues = strValues &", '"& Cstr(Request.Form("cboUPIN2")) & "'"
					End If
					If Len(Request.Form("cboUPIN3"))>0 Then
					strInsert = strInsert & ", Attending3"
					strValues = strValues &", '"& Cstr(Request.Form("cboUPIN3")) & "'"
					End If
					If Len(Request.Form("cboFellow"))>0 Then
					strInsert = strInsert & ", Fellow"
					strValues = strValues &", '"& Cstr(Request.Form("cboFellow")) & "'"
					End If
					If Len(Request.Form("txtResidents"))>0 Then
					strInsert = strInsert & ", Residents"
					strValues = strValues &", '"& Cstr(Request.Form("txtResidents")) & "'"
					End If
					If Len(Request.Form("txtAssistant"))>0 Then
					strInsert = strInsert & ", Assistant"
					strValues = strValues &", '"& Cstr(Request.Form("txtAssistant")) & "'"
					End If
					If Len(Request.Form("txtComplication"))>0 Then
					strInsert = strInsert & ", Complication"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtComplication"))) & "'"
					End If

					If Len(Request.Form("txtFindings"))>0 Then
					strInsert = strInsert & ", Findings"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtFindings"))) & "'"
					End If

					If Len(Request.Form("txtBloodLoss"))>0 Then
					strInsert = strInsert & ", BloodLoss"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtBloodLoss"))) & "'"
					End If

					If Len(Request.Form("txtInstruction"))>0 Then
					strInsert = strInsert & ", Instruction"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtInstruction"))) & "'"
					End If
					If Len(Request.Form("txtPrimDx"))>0 Then
					strInsert = strInsert & ", PrimDx"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtPrimDx"))) & "'"
					End If
					If Len(Request.Form("txtSecDx"))>0 Then
					strInsert = strInsert & ", SecDx"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtSecDx"))) & "'"
					End If

					If Len(Request.Form("txtPostPrimDx"))>0 Then
					strInsert = strInsert & ", PostPrimDx"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtPostPrimDx"))) & "'"
					End If
					If Len(Request.Form("txtPostSecDx"))>0 Then
					strInsert = strInsert & ", PostSecDx"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtPostSecDx"))) & "'"
					End If

					If Len(Request.Form("txtProc1"))>0 Then
					strInsert = strInsert & ", Proc1"
					strValues = strValues &", "& Cstr(Request.Form("txtProc1")) & ""
					End If
					If Len(Request.Form("txtProc2"))>0 Then
					strInsert = strInsert & ", Proc2"
					strValues = strValues &", "& Cstr(Request.Form("txtProc2")) & ""
					End If
					If Len(Request.Form("txtProc3"))>0 Then
					strInsert = strInsert & ", Proc3"
					strValues = strValues &", "& Cstr(Request.Form("txtProc3")) & ""
					End If
					If Len(Request.Form("txtProc4"))>0 Then
					strInsert = strInsert & ", Proc4"
					strValues = strValues &", "& Cstr(Request.Form("txtProc4")) & ""
					End If

					If Len(Request.Form("txtStartTime"))>0 Then
					strInsert = strInsert & ", StartTime"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtStartTime"))) & "'"
					End If
					If Len(Request.Form("txtEndTime"))>0 Then
					strInsert = strInsert & ", EndTime"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtEndTime"))) & "'"
					End If
					If Len(Request.Form("txtIncision"))>0 Then
					strInsert = strInsert & ", Incision"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtIncision"))) & "'"
					End If


					If Len(Request.Form("txtUrineOP"))>0 Then
					strInsert = strInsert & ", UrineOP"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtUrineOP"))) & "'"
					End If
					If Len(Request.Form("txtCrystalloid"))>0 Then
					strInsert = strInsert & ", Crystalloid"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtCrystalloid"))) & "'"
					End If
					If Len(Request.Form("txtAlbumin"))>0 Then
					strInsert = strInsert & ", Albumin"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtAlbumin"))) & "'"
					End If
					If Len(Request.Form("txtBlood"))>0 Then
					strInsert = strInsert & ", Blood"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtBlood"))) & "'"
					End If
					If Len(Request.Form("txtOtherVolume"))>0 Then
					strInsert = strInsert & ", OtherVolume"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtOtherVolume"))) & "'"
					End If
					If Len(Request.Form("txtNotes"))>0 Then
					strInsert = strInsert & ", Notes"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtNotes"))) & "'"
					End If

					If Len(Request.Form("txtSpecimen"))>0 Then
					strInsert = strInsert & ", Specimen"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtSpecimen"))) & "'"
					End If

					If Len(Request.Form("txtDrains"))>0 Then
					strInsert = strInsert & ", Drains"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtDrains"))) & "'"
					End If

					If Len(Request.Form("txtOther"))>0 Then
					strInsert = strInsert & ", Other"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtOther"))) & "'"
					End If


					If Request.Form("chkUnusual")=1 Then
						strInsert = strInsert & ", Unusual"
						strValues = strValues &", 1"
					Else
						strInsert = strInsert & ", Unusual"
						strValues = strValues &", 0"
					End If

					If Request.Form("txtAttendingPresent")=1 Then
						strInsert = strInsert & ", AttendingPresent"
						strValues = strValues &", 1"
					Else
						strInsert = strInsert & ", AttendingPresent"
						strValues = strValues &", 0"
					End If

					If Request.Form("txtScrubbed1")=1 Then
						strInsert = strInsert & ", Scrubbed1"
						strValues = strValues &", 1"
					Else
						strInsert = strInsert & ", Scrubbed1"
						strValues = strValues &", 0"
					End If

					If Request.Form("txtScrubbed2")=1 Then
						strInsert = strInsert & ", Scrubbed2"
						strValues = strValues &", 1"
					Else
						strInsert = strInsert & ", Scrubbed2"
						strValues = strValues &", 0"
					End If

					If Request.Form("txtScrubbed3")=1 Then
						strInsert = strInsert & ", Scrubbed3"
						strValues = strValues &", 1"
					Else
						strInsert = strInsert & ", Scrubbed3"
						strValues = strValues &", 0"
					End If


					If Request.Form("txtLocation")="UWMC" Then
						strInsert = strInsert & ", Location"
						strValues = strValues &", 'UWMC'"
					End If

					If Request.Form("txtLocation")="CHMC" Then
						strInsert = strInsert & ", Location"
						strValues = strValues &", 'CHMC'"
					End If

					If Request.Form("txtInOut")="In" Then
						strInsert = strInsert & ", InOut"
						strValues = strValues &", 'In'"

					End If
					If Request.Form("txtInOut")="Out" Then
						strInsert = strInsert & ", InOut"
						strValues = strValues &", 'Out'"
					End If
					If Request.Form("txtAnesthesia")="General endotracheal" Then
						strInsert = strInsert & ", Anesthesia"
						strValues = strValues &", 'General endotracheal'"
					End If
					If Request.Form("txtAnesthesia")="LMA" Then
						strInsert = strInsert & ", Anesthesia"
						strValues = strValues &", 'LMA'"
					End If
					If Request.Form("txtAnesthesia")="Monitored anesthesia care" Then
						strInsert = strInsert & ", Anesthesia"
						strValues = strValues &", 'Monitored anesthesia care'"
					End If

					If Len(Request.Form("txtOtherAnesthesia"))>0 Then
					strInsert = strInsert & ", OtherAnesthesia"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtOtherAnesthesia"))) & "'"
					End If

					If Len(Request.Form("txtExtraVesselUsed"))>0 Then
					strInsert = strInsert & ", ExtraVesselUsed"
					strValues = strValues &", '"& Cstr(Request.Form("txtExtraVesselUsed")) & "'"
					End If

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

					Dim maxnum
					'Get autonumber field value of record just inserted
					strSQL="SELECT Max(ProcID) AS maxnum FROM OtherProc"
					Set objRS1 = oConn.Execute(strSQL)
					maxnum = objRS1("maxnum").Value


					objRS1.Close
					Set objRS1 = Nothing

			End If
					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "reportOPNote"
					objCmd.CommandType = adCmdStoredProc


					If Len(Request.QueryString("Procedure"))>0 then
					objParm.Name = "OPID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Procedure")
					Else
					objParm.Name = "OPID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = maxnum
					End If

					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute
					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="procedure.asp?Procedure=<%=objRS("ProcID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>

							<td><p>Service Date: <font color="Red"><%=objRS("ServiceDate")%></font></p></td>
							<td align="right">Last updated: <%=objRS("LastChange")%></td>
					</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="15%"><p><font face="Arial Black">Surgical</font></p></td>
							<td width="8%" bgcolor="#dbdbdb">MD #1:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td width="22%"><select name=cboUPIN1>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Attending1")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td width="60%"><input type=radio name=txtAttendingPresent value=1 <% If objRS("AttendingPresent") Then Response.Write "CHECKED"%> > Present and
							<input type=radio name=txtAttendingPresent value=0 <% If objRS("AttendingPresent")=False Then Response.Write "CHECKED"%> ID="Radio2"> immediately available for this operation including the key and critical portions</td>
							</tr>
							<tr></tr>
							<tr>
							<td ><p><font face="Arial Black">Team</font></p></td>
							<td bgcolor="#dbdbdb">MD #2:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td width="22%"><select name=cboUPIN2>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Attending2")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td><input type=checkbox name="txtScrubbed1" value=1  <%if objRS("Scrubbed1") then Response.Write "CHECKED"%>>Assisted due to lack of qualified resident</td>
							</tr>
							<tr></tr>
							<tr><td></td>
							<td  bgcolor="#dbdbdb">MD #3:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboUPIN3>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Attending3")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td><input type=checkbox name="txtScrubbed2" value=1  <%if objRS("Scrubbed2") then Response.Write "CHECKED"%> ID="Checkbox2">Assisted due to lack of qualified resident</td>


						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" colspan="2">Fellow:
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees where Job='Fellow'", Oconn, 1, 3
								%>
							<select name=cboFellow>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployLName")%>" <% If objRS("Fellow")=objRS3("EmployLName") Then Response.Write "Selected"%>>
							<%=objRS3("EmployLName")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td><input type=checkbox name="txtScrubbed3" value=1 <%if objRS("Scrubbed3") then Response.Write "CHECKED"%>>Assisted due to lack of qualified resident</td>
							</tr>
							<tr></tr>
							<tr><td></td>
							<td bgcolor="#dbdbdb" colspan="4">Residents:
							<input type=text name=txtResidents size=37 maxlength=50 value="<%=objRS("Residents")%>"></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >Other:</td>
							<td colspan="5">
							<input type=text name=txtAssistant size=40 maxlength=50 value="<%=objRS("Assistant")%>"></td>
						</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%"><p><font face="Arial Black">Pre-op Diagnosis</font></p></td>
							<td width="22%" bgcolor="#dbdbdb">Primary diagnosis:</td>
							<td width="65%"><input type=text name=txtPrimDx maxlength=50 size=40 value="<%=objRS("PrimDx")%>"></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >Secondary diagnosis:</td>
							<td ><input type=text name=txtSecDx size=40 maxlength=50 value="<%=objRS("SecDx")%>"></td>
						</tr>
						<tr></tr>
						<tr>
							<td width="13%"><p><font face="Arial Black">Post-op Diagnosis</font></p></td>
							<td width="22%" bgcolor="#dbdbdb">Primary diagnosis:</td>
							<td width="65%"><input type=text name=txtPostPrimDx maxlength=50 size=40 value="<%=objRS("PostPrimDx")%>" ID="Text1"></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >Secondary diagnosis:</td>
							<td ><input type=text name=txtPostSecDx size=40 maxlength=50 value="<%=objRS("PostSecDx")%>" ID="Text2"></td>
						</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%"><p><font face="Arial Black">Procedures</font></p></td>
							<td width="18%" bgcolor="#dbdbdb">Procedure #1:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY Code", Oconn, 1, 3
								%>
							<td width="69%"><select name=txtProc1>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Code")%>" <% If objRS("Proc1")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >Procedure #2:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY Code", Oconn, 1, 3
								%>
							<td><select name=txtProc2>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Code")%>" <% If objRS("Proc2")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >Procedure #3:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY Code", Oconn, 1, 3
								%>
							<td><select name=txtProc3>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Code")%>" <% If objRS("Proc3")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >Procedure #4:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY Code", Oconn, 1, 3
								%>
							<td><select name=txtProc4>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Code")%>" <% If objRS("Proc4")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td colspan="2" >Start Time: <input type=text name=txtStartTime size=8 maxlength=50 value="<%=objRS("StartTime")%>" >
											Stop Time: <input type=text name=txtEndTime size=8 maxlength=50 value="<%=objRS("EndTime")%>" ></td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb" >Type of Incision:</td>
							<td><input type=text name=txtIncision size=44 maxlength=50 value="<%=objRS("Incision")%>" ></td>

						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb" >Other procedures:</td>
							<td><textarea rows=2 cols=40 name=txtOther><%=objRS("Other")%></textarea></td>

						</tr>
						<tr></tr>
						<tr>
							<td><p><font face="Arial Black">Anesthesia</font></p></td>
							<td colspan="2">
							<input type=radio name=txtAnesthesia value="General endotracheal" <% If objRS("Anesthesia")="General endotracheal" Then Response.Write "CHECKED"%>>General endotracheal
										<input type=radio name=txtAnesthesia value=LMA <% If objRS("Anesthesia")="LMA" Then Response.Write "CHECKED"%>>LMA
										<input type=radio name=txtAnesthesia value="Monitored anesthesia care" <% If objRS("Anesthesia")="Monitored anesthesia care" Then Response.Write "CHECKED"%>>Monitored anesthesia care

							</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2">
							Other:<input type=text name=txtOtherAnesthesia size=44 maxlength=50 value="<%=objRS("OtherAnesthesia")%>" ID="Text4">
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td><p><font face="Arial Black">Findings</font></p></td>
						</tr>
						<tr><td></td>
							<td colspan="2"><textarea rows=4 cols=60 name=txtFindings ID="Textarea1"><%=objRS("Findings")%></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td><p><font face="Arial Black">Estimated Blood Loss</font></p></td>

							<td colspan="2"><input type=text name=txtBloodLoss size=44 maxlength=50 value="<%=objRS("BloodLoss")%>" ID="Text3">	</td>
						</tr>
						<tr></tr>
						<tr>
							<td><p><font face="Arial Black">Urine Output</font></p></td>
							<td colspan="2"><textarea rows=2 cols=40 name=txtUrineOP ID="Textarea2"><%=objRS("UrineOP")%></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td><p><font face="Arial Black">Volume Replacements</font></p></td>
							<td bgcolor="#dbdbdb">Crystalloid:</td>
							<td><input type=text name=txtCrystalloid size=20 maxlength=50 value="<%=objRS("Crystalloid")%>" ID="Text5"></td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Albumin:</td>
							<td><input type=text name=txtAlbumin size=20 maxlength=50 value="<%=objRS("Albumin")%>" ID="Text6"></td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Blood Products:</td>
							<td><input type=text name=txtBlood size=20 maxlength=50 value="<%=objRS("Blood")%>" ID="Text7"></td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Other:</td>
							<td><input type=text name=txtOtherVolume size=20 maxlength=50 value="<%=objRS("OtherVolume")%>" ID="Text8"></td>
						</tr>
						<tr></tr>
						<tr>
							<td><p><font face="Arial Black">Specimen(s)</font></p></td>

							<td colspan="2"><input type=text name=txtSpecimen size=44 maxlength=50 value="<%=objRS("Specimen")%>" ID="Text9">	</td>
						</tr>
						<tr></tr>
						<tr>
							<td><p><font face="Arial Black">Drains</font></p></td>

							<td colspan="2"><input type=text name=txtDrains size=44 maxlength=50 value="<%=objRS("Drains")%>" ID="Text10">	</td>
						</tr>
						<tr></tr>
						<tr>
							<td><p><font face="Arial Black">Other Considerations</font></p></td>
							<td bgcolor="#dbdbdb">Complications:</td>
							<td colspan="2"><textarea rows=2 cols=50 name=txtComplication><%=objRS("Complication")%></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Instructions:</td>
							<td ><textarea rows=7 cols=50 name=txtInstruction><%=objRS("Instruction")%></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >Location:</td>
							<td>
							<input type=radio name=txtLocation value=UWMC <% If objRS("Location")="UWMC" Then Response.Write "CHECKED"%>>UWMC
										<input type=radio name=txtLocation value=CHMC <% If objRS("Location")="CHMC" Then Response.Write "CHECKED"%>>CHMC
							</td>
						</tr>
						<tr></tr>
						<tr></tr>
						<tr>
							<td></td>
							<td colspan="2">Unusual services<input type=checkbox name=chkUnusual value=1
										<% If objRS("Unusual") then Response.Write "Checked"%> ID="Checkbox1">

							</td>
						</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >In/Out patient:</td>
							<td>
							<input type=radio name=txtInOut value=In <% If objRS("InOut")="In" Then Response.Write "CHECKED"%>>In
										<input type=radio name=txtInOut value=Out <% If objRS("InOut")="Out" Then Response.Write "CHECKED"%>>Out
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Notes:</td>
							<td ><textarea rows=8 cols=50 name=txtNotes ID="Textarea3"><%=objRS("Notes")%></textarea></td>
						</tr>
					</table>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					strSQL = "Select  TxID, ReferralID, TxDate, ExtraVesselUsed  from Transplants where (PatientID =" & Request.QueryString("ID")&") and TxDate='"&objRS("ServiceDate")&"' "
					'Open the recordset getting the details
					objRS1.Open strSQL, Oconn, 1, 3
					If not objRS1.EOF  then%>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="15%"><p><font face="Arial Black">Extra Donor Vessels</font></p></td>
							<td width="30%" bgcolor="#dbdbdb">Extra Donor Vessels Used?</td>
							<td width="55%" align="right"><input type=radio name=txtExtraVesselUsed value="No" <% If objRS1("ExtraVesselUsed")="No" Then Response.Write "CHECKED"%>> No
					<input type=radio name=txtExtraVesselUsed value="Yes, sent by OPO" <% If objRS1("ExtraVesselUsed")="Yes, send by OPO" Then Response.Write "CHECKED"%>> Yes, sent by OPO
					<input type=radio name=txtExtraVesselUsed value="Yes, from Storage" <% If objRS1("ExtraVesselUsed")="Yes, from Storage" Then Response.Write "CHECKED"%>> Yes, from Storage
					<BR> (select vessel in <a  href="../transplant/storedVessel.asp?Referral=<%=objRS1("ReferralID")%>&ID=<%=Request.QueryString ("ID")%>&Tx=<%=objRS1("TxID")%>" onclick="return confirmSubmit()"  >extra donor vessels screen</a>)
					</td>

					</table>
					<%End IF%>
					<%Set objRS3 = Server.CreateObject("ADODB.Recordset")
					strSQL = "Select  TxID, ReferralID,TxDate, ExtraVesselUsed  from Transplants where (PatientID =" & Request.QueryString("ID")&") and TxDate<'"&objRS("ServiceDate")&"' order by TxDate desc "
					'Open the recordset getting the details
					objRS3.Open strSQL, Oconn, 1, 3
					If not objRS3.EOF and objRS1.EOF then%>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="15%"><p><font face="Arial Black">Extra Donor Vessels</font></p></td>
							<td width="30%" bgcolor="#dbdbdb">Extra Donor Vessels Used?</td>
							<td width="55%" align="right"><input type=radio name=txtExtraVesselUsed value="No" <% If objRS("ExtraVesselUsed")="No" Then Response.Write "CHECKED"%>> No
					<input type=radio name=txtExtraVesselUsed value="Yes, sent by OPO" <% If objRS("ExtraVesselUsed")="Yes, send by OPO" Then Response.Write "CHECKED"%>> Yes, sent by OPO
					<input type=radio name=txtExtraVesselUsed value="Yes, from Storage" <% If objRS("ExtraVesselUsed")="Yes, from Storage" Then Response.Write "CHECKED"%>> Yes, from Storage
					<BR> (select vessel in <a  href="../transplant/storedVessel.asp?Referral=<%=objRS3("ReferralID")%>&ID=<%=Request.QueryString ("ID")%>&Tx=<%=objRS3("TxID")%>" onclick="return confirmSubmit()" >extra donor vessels screen</a>)
					</td>

					</table>
					<%End IF
					objRS3.Close
					Set objRS3 = Nothing
					objRS1.Close
					Set objRS1 = Nothing%>

					<hr>
					<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					%>


						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%End If%>
								</form></td>

						</tr>
					</table>



		<font face="Arial Black">Operative Report</font>
			<%if Len(objRS("AuthenticatedBy"))>0 then%>
			<br>Authenticated by <%=objRS("AuthenticatedBy")%> on <%=objRS("AuthenticatedDate")%>
			<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>
			<br>
			<%End If%>
			<%If UserRS("username")=objRS("Surgeon1")  then%>

					<form target="report" action="OpNote.asp?ID=<%=Request.QueryString("ID")%>&Procedure=<%=objRS("ProcID")%>" method=post name=frmDisplay ID="Form1">
					<input type=submit name=btnSubmit value="Preview and Authenticate" ID="Submit4"></form>
				<%End IF%>




				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing

					UserRS.Close
					Set UserRS=Nothing


		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

