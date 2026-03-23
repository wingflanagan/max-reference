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


					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objCmd5
					Dim objCmd
					Dim objParm2
					Dim ObjRS2
					Dim objParm
					Dim ObjRS
					Dim ObjRS1
					Dim ObjRS4
					Dim ObjRS5
					Dim ObjRS3
					Dim strSQL
					Dim strSQL1
					Dim strSQL3
					Dim strSQL4
					Dim strSQL5
					Dim Counter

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

' *******************************************************************************************************
' * Step0: If Other type of patient
' *******************************************************************************************************
		If objRS2("PatientType")="Other"  Then
				Response.Write("<p>No Pre-Tx data for this type of patient</p>")

' *******************************************************************************************************
' * Step1: Update Referral status in Workup table of each referral for the patient
' *******************************************************************************************************
		Else
				Set objCmd = Server.CreateObject("ADODB.command")
				Set objParm = Server.CreateObject("ADODB.Parameter")
				Set objRS = Server.CreateObject("ADODB.recordset")

				Set objCmd.ActiveConnection = oConn
				objCmd.CommandText = "qUpdateStatus"
				objCmd.CommandType = adCmdStoredProc

				objParm.Name = "ID"
				objParm.Type = adInteger
				objParm.Direction = adParamInput
				objParm.Value = Request.QueryString("ID")
				objCmd.Parameters.Append objParm

				Set objRS = objCmd.Execute

				adCmdText = 1

				strSQL1 = "Select * from qTransplantDonor Where LDonorPatientID =" & Request.QueryString ("ID") &" or  KDonorPatientID =" & Request.QueryString ("ID") &""
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
				objRS1.Open strSQL1, Oconn, 1, 3

				strSQL5 = "Select * from KDonorProc Where PatientID =" & Request.QueryString ("ID") &" and OpDate>'1/1/1980' "
				Set objRS5 = Server.CreateObject("ADODB.Recordset")
				objRS5.Open strSQL5, Oconn, 1, 3



				Do While not objRS.EOF
					strSQL3 = "Select * from qWUWaitlist Where ReferralID =" & objRS("ReferralID") &" order by StartDate desc"
				Set objRS3 = Server.CreateObject("ADODB.Recordset")
				objRS3.Open strSQL3, Oconn, 1, 3

' *******************************************************************************************************
' *  Update transplant table with a failure date if the event graft loss occured
' *******************************************************************************************************

		If Len(objRS("KidneyType"))>0 then
				strSQL4 = "Select * from Events Where PatientID =" & Request.QueryString ("ID") &" and (Type='Kidney graft loss') and EventDate>'"&objRS("TxDate")&"' "
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, Oconn, 1, 3

				If objRS4.EOF then
					strSQL5 = "UPDATE Transplants set Failure= Null Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					'objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing
				Else
					strSQL5 = "UPDATE Transplants set Failure= '"&objRS4("EventDate")&"' Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					'objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing

				End If

					objRS4.Close
					Set objRS4 = Nothing
		End If
		If Len(objRS("PancreasType"))>0 then
				strSQL4 = "Select * from Events Where PatientID =" & Request.QueryString ("ID") &" and (Type='Pancreas graft loss') and EventDate>'"&objRS("TxDate")&"' "
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, Oconn, 1, 3

				If objRS4.EOF then
					strSQL5 = "UPDATE Transplants set Failure= Null Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					'objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing
				Else
					strSQL5 = "UPDATE Transplants set Failure= '"&objRS4("EventDate")&"' Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					'objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing

				End If

					objRS4.Close
					Set objRS4 = Nothing
		End If
		If Len(objRS("LiverType"))>0 then
				strSQL4 = "Select * from Events Where PatientID =" & Request.QueryString ("ID") &" and Type='Liver graft loss' and EventDate>'"&objRS("TxDate")&"' "
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, Oconn, 1, 3

				If objRS4.EOF then
					strSQL5 = "UPDATE Transplants set Failure= Null Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					'objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing
				Else
					strSQL5 = "UPDATE Transplants set Failure= '"&objRS4("EventDate")&"' Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					'objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing

				End If

					objRS4.Close
					Set objRS4 = Nothing
		End If

	If objRS2("PatientType")="Outside Tx" then

				If not Len(objRS("DeathDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Died'"
					ElseIf 	objRS("Decision")="Denied" or not Len(objRS("Transferred"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Inactive'"
					ElseIf 	not Len(objRS("Failure"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Graft Failure'"

					Else
						strSQL = "UPDATE Workup SET Status = 'Transplanted'"
					End If

					'Set the Where clause
					strSQL = strSQL & " Where ReferralID =" & objRS("ReferralID") &" "
					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strSQL
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

	Else

					If not Len(objRS("DeathDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Died'"
					ElseIf 	objRS("Decision")="Denied" or not Len(objRS("Transferred"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Inactive'"
					ElseIf 	not Len(objRS("Failure"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Graft Failure'"
					ElseIf not Len(objRS("TxDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Transplanted'"
					ElseIf (not objRS1.EOF and objRS("Organ")="Liver") or (not objRS1.EOF and objRS("Organ")="Kidney") or (not objRS5.EOF ) Then
						strSQL = "UPDATE Workup SET Status = 'Donated'"
					ElseIf not objRS3.EOF and not Len(objRS3("StopDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'In Workup'"
					ElseIf not objRS3.EOF and not Len(objRS3("StartDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Activated'"
					Else
						strSQL = "UPDATE Workup SET Status = 'In Workup'"
					End If

					'Set the Where clause
					strSQL = strSQL & " Where ReferralID =" & objRS("ReferralID") &" "
					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strSQL
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

		End If

				objRS3.Close
				Set objRS3 = Nothing


				objRS.MoveNext
				Loop
				objRS1.Close
				Set objRS1 = Nothing
				objRS5.Close
				Set objRS5 = Nothing

				objRS.Close
				Set objRS = Nothing
				Set objParm = Nothing
				Set objCmd = Nothing

' *******************************************************************************************************
' * Step2: Display the referrals list of a selected patient from scrollbar
' *******************************************************************************************************

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qPreTx"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute%>

					<p>Select a Referral Date for corresponding Pre-Transplant Clinical information</p>
							<Table border=1 >
							<th  bgcolor="#dbdbdb" align="center">Referral Date</th>
							<th bgcolor="#dbdbdb" align="center">Organ Type</th>
							<%If objRS.EOF then%>
							<%ElseIf objRS("PatientType")="Donor" Then%>
								<th bgcolor="#dbdbdb" align="center">Donation Type</th>
								<th bgcolor="#dbdbdb" align="center">Referral Status</th>
								<th bgcolor="#dbdbdb" align="center">RN</th>
							<%Else%>

							<th bgcolor="#dbdbdb" align="center">Referral Status</th>
							<th bgcolor="#dbdbdb" align="center">RN</th>
							<th bgcolor="#dbdbdb" align="center">SW</th>
							<%End If%>
							<%
							Do While not objRS.EOF
							  if  objRS("NephrologyOnly") then
							  Else%>
							<TR>

							<TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=pretx&page=vbs/pre-tx/currentMed.asp&Referral=<%=objRS("ReferralID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS("HospitalNum")%>><%=objRS("ReferralDate")%></a></TD>
							<TD align="center"><%=objRS("Organ")%><%if objRS("HepatologyOnly")=True then response.Write " Hepatology only"%><%if objRS("LiverTumorOnly")=True then response.Write " Tumor only"%><%if objRS("NephrologyOnly")=True then response.Write " Nephrology only"%> &nbsp; </TD>
							<%If objRS("PatientType")="Donor" Then%>
								<TD align="center"><%=objRS("DonorAgree")%> &nbsp; </TD>
								<TD align="center"><%=objRS("Status")%> &nbsp;
								<TD align="center"><%=Left(objRS("EmployFName"),1)&""&objRS("EmployMInitial")&""&Left(objRS("EmployLName"),1)%> &nbsp; </TD>

							<%Else%>

							<TD align="center"><%=objRS("Status")%> &nbsp;
							<TD align="center"><%=Left(objRS("EmployFName"),1)&""&objRS("EmployMInitial")&""&Left(objRS("EmployLName"),1)%> &nbsp; </TD>
							<TD align="center"><%=objRS("SWInitial")%> &nbsp; </TD>
							<%End If%>

							</TD>
							</TR>
							<%End If
							objRS.MoveNext
							Loop%>
							</table>


				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing
					If FullAccess then%>

						<form action=../patient/addReferral.asp method=post name=frmDisplay>
					<input type=hidden name=Action value=Add>
					<input type=submit name=btnSubmit value="Add new organ referral for this patient">
					<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
					</form>

					<%If objRS2("PatientType")<>"Donor" Then%>
					<form target="report"  action=KPNurseIntakeForm.asp?ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay>
						<input type=submit name=btnSubmit value="KP Nurse Coord. Intake Form">
					</form>
					<%end if %>
					<%End If%>
					<%objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
		End If

					objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</td>
			</tr>
		</table>
	</body>

</html>

