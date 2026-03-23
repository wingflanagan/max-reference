<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="stylesheets/enb.css" rel="styleSheet" type="text/css">



	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

			<tr>


				<td valign="top" width="597">

				<%'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objCmd
					Dim objCmd1
					Dim objCmd3
					Dim UserRS
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim iReason


				Set oConn = Server.CreateObject("ADODB.connection")
				oConn.open Session("conn_max")

				If Request.Form("Action") = "Save" Then

					'Set required variables
					adCmdText = 1

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from qLungFinanceList  ", oConn, 1, 3

					Do While not objRS1.EOF


						'Start building the SQL string to update immunoReview table
						strSQL = "UPDATE WorkupLung SET "
						strSQL = strSQL & " PatientID = '"&Cstr(objRS1("PatientID"))&"'"
						'Add the value to the SQL string
						If Request.Form("txtFlagIns"&objRS1("InsID")&objRS1("ReferralID"))=1 then
						strSQL = strSQL & ", FlagIns = '1'"
						Elseif Request.Form("txtFlagIns"&objRS1("InsID")&objRS1("ReferralID"))=0 then
						strSQL = strSQL & ", FlagIns = '0'"
						End IF

						'Set the Where clause
						strSQL = strSQL & " Where (ReferralID =" & objRS1("ReferralID")&") "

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

					objRS1.MoveNext
					Loop

					objRS1.Close
					Set objRS1 = Nothing

				End If

				%>


				<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td><font color="#191995" size=3><b>List of Lung Patients to Verify Insurance</b></font></td>
					</tr>
				</table>
				<br>
				<%

						Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from qLungFinanceList "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>


						<form action="finance.asp" method="post" name="frmUpdate" ID="Form1">
						<Table border=1 ID="Table1">
						<th bgcolor="#dbdbdb" align="center"><font color="Red">Urgent Flag</font></th>
						<th  bgcolor="#dbdbdb" align="center">Patient <font color="Red">*</font></th>
						<th bgcolor="#dbdbdb" align="center">Verify By <font color="Red">*</font></th>
						<th bgcolor="#dbdbdb" align="center">U Number</th>
						<th bgcolor="#dbdbdb" align="center">Nurse</th>
						<th bgcolor="#dbdbdb" align="center">Type</th>
						<th bgcolor="#dbdbdb" align="center">Organ</th>
						<th bgcolor="#dbdbdb" align="center">Insurance</th>
						<th bgcolor="#dbdbdb" align="center">Status</th>
						<th bgcolor="#dbdbdb" align="center">....................Communication....................</th>
						<%Do While not objRS.EOF

						If Len(objRS("InsID"))>0 then
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * from max_adm.InsuranceNotes where InsID="&objRS("InsID")&" order by notedate DESC ", Oconn, 1, 3
						End If%>

						<TR>
						<td align="center"><input type=checkbox name="txtFlagIns<%=objRS("InsID")&objRS("ReferralID")%>" value=1 <% If objRS("FlagIns") Then Response.Write "CHECKED"%> ID="Checkbox1"></td>
						<TD align="center">
						<%If objRS("OrderNum")=2 then%>
						  <a target=_top href=<%=Session("max2Url")%>lung/default.aspx?tab=insur&page=vbs/lung/patient/insurance2.asp&ID=<%=objRS("PatientID")%>&MRN=U<%=Replace(objRS("HospitalNum"),"-","")%>><%=objRS("LastName")%>, <%=objRS("FirstName")%></a>
						<%else%>
						  <a target=_top href=<%=Session("max2Url")%>lung/default.aspx?tab=insur&page=vbs/lung/patient/insurance1.asp&ID=<%=objRS("PatientID")%>&MRN=U<%=Replace(objRS("HospitalNum"),"-","")%>><%=objRS("LastName")%>, <%=objRS("FirstName")%></a>
						<%End If%>
						</TD>
						<TD align="center"><%=objRS("VerifyInsByDate")%> &nbsp; </TD>
						<TD align="center"><%=objRS("HospitalNum")%> &nbsp; </TD>
						<TD align="center"><%=objRS("EmployFName")&" "&objRS("EmployLName")%> &nbsp; </TD>
						<TD align="center"><%=objRS("PatientType")%> &nbsp; </TD>
						<TD align="center"><%=objRS("Organ")%> &nbsp; </TD>
						<TD align="center"><%=objRS("OrderNum")&" "&objRS("Type")%>
											<%if objRS("Type")="Private Insurance"  then response.Write ":"%>
											<%=" "&objRS("GroupName")%> &nbsp; </TD>
						<TD align="center"><%=objRS("LungPatientStatus")%> &nbsp; </TD>
						<TD >
						<%if Len(objRS("InsID"))>0 then%>
						<%if not objRS1.EOF then%>
							<%response.write "<i>"&objRS1("NoteDate")&" by "&objRS1("EnteredBy")&": </i>"&objRS1("Note")
							objRS1.Movenext
							if not objRS1.EOF then response.write "<br><i>"&objRS1("NoteDate")&" by "&objRS1("EnteredBy")&": </i>"&objRS1("Note")%>
						<%End If%>
						<%end If%>
							&nbsp; </TD>


						</TR>
							<%if Len(objRS("InsID"))>0 then
							objRS1.Close
							Set objRS1 = Nothing
							end If
							objRS.MoveNext

						Loop
						%>
						</table>

						<%'Verify user access rights


					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM LungEmployees WHERE (Job='Nurse' or Job='PCC') and EmployeeLogin = '" &Session("user_id")& "'")


					If not UserRS.EOF then%>
					<input type="hidden" name="Action" value="Save" ID="Hidden1">
					<input type=submit name=btnSubmit value="Save" ID="Submit1">
					<%End If
					UserRS.Close
					Set UserRS=Nothing%>

					</form>

					<form target="report" action="../lung/reports/financeReport.asp" method=post name=frmDisplay ID="Form2">
					<input type=submit name=btnSubmit value="Printable Report" ID="Submit2"></form>

					<%objRS.Close
					Set objRS = Nothing
					oConn.Close
					Set oConn = Nothing%>



					</td>
			</tr>
		</table>
	</body>

</html>

