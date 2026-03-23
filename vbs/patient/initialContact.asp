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


		<% 'Declare variables needed
					Dim strInsert
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim objParm2
					Dim objParm
					Dim oConn
					Dim objConn
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd5
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim strSQL3
					Dim strSQL4
					Dim strSQL5
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter%>

				<%Set oConn = Server.CreateObject("ADODB.connection")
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

' *******************************************************************************************************
' * Step0: If Other type of patient
' *******************************************************************************************************
	'	If objRS2("PatientType")="Other" Then
	'			Response.Write("<p>No Initial Contact data for Other type of patient</p>")
		%>

	<%
' *******************************************************************************************************
' * Step1: Update Referral status in Workup table of each referral for the patient
' *******************************************************************************************************
	'Else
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
if objRS2("PatientType")="Outside Tx" then
Else
					If not Len(objRS("DeathDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Died'"
					ElseIf 	objRS("Decision")="Denied"  or not Len(objRS("Transferred"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Inactive'"
					ElseIf 	not Len(objRS("Failure"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Graft Failure'"
					ElseIf not Len(objRS("TxDate"))=0 Then
						strSQL = "UPDATE Workup SET Status = 'Transplanted'"
					ElseIf (not objRS1.EOF and objRS("Organ")="Liver") or (not objRS1.EOF and objRS("Organ")="Kidney") or (not objRS1.EOF and objRS("Organ")="Kidney/Pancreas") or (not objRS5.EOF) Then
						strSQL = "UPDATE Workup SET Status = 'Donated'"
					ElseIf (not objRS3.EOF and not Len(objRS3("StopDate"))=0) Then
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

					Set objRS = objCmd.Execute

					'If objRS.EOF Then

						'Set required variables
						'adCmdText = 1

						'Start building the SQL string
						'strInsert = "Insert into Workup (PatientID, Status) Values (" &CStr(Request.QueryString("ID")) & ", 'In Workup')"

						'Create the command object
						'Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						'Set objCmd.ActiveConnection = oConn
						'objCmd.CommandText = strInsert
						'objCmd.CommandType = adCmdText

						'Execute the command
						'objCmd.Execute

						'Close and dereference database objects
						'Set objCmd = Nothing

						'objRS.Close
						'Set objRS = Nothing

						'Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						'strSQL = "Select * from qLookInitial Where PatientID =" & Request.QueryString ("ID") &" "
						'Open the recordset getting the patient details
						'objRS.Open strSQL, Oconn, 1, 3


					'<!-- #include file="initialDisplay.inc" -->

					'<form action="selectReferral.asp" method="post" name="frmUpdate">
					'<input type="hidden" name="Action" value="Update">
					'<input type="hidden" name="ID" value='<%=Request.QueryString ("ID")'>
					'<input type=submit name=btnSubmit value="Update info">
					'</form>

				'Else

			%>
				<%If not objRS.EOF then%>
				<%If  objRS("PatientType")="Liver Tumor" then%>
				<Table border=1 >
				        <th  bgcolor="#dbdbdb" align="center">Referral Date <font color="Red">*</font></th>
				        <th bgcolor="#dbdbdb" align="center">Clinic</th>
						<th bgcolor="#dbdbdb" align="center">Referral Status</th>
						<th bgcolor="#dbdbdb" align="center">Attending</th>


						<%Do While not objRS.EOF%>
						<TR>
						<%if objRS("LiverTumorOnly")=True then %>
						<TD align="center"><a href="../livertumor/selectReferralLiverTumor.asp?Referral=<%=objRS("ReferralID")%>&ID=<%=objRS("PatientID")%>"> <%=objRS("ReferralDate")%></a></TD>
						<td align="center">Liver Tumor</td>
						<%else %>
						<TD align="center"><a href="selectReferral.asp?Referral=<%=objRS("ReferralID")%>&ID=<%=objRS("PatientID")%>"> <%=objRS("ReferralDate")%></a></TD>
						<td align="center"><%=objRS("Organ")%></td>
						<%end If %>

						<TD align="center"><%if objRS("Status")="In Workup" then response.write "Active" else response.write objRS("Status")%> &nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						</TR>
							<%objRS.MoveNext
						Loop%>
					</table>
				<%Else %>
				<Table border=1 >
						<th  bgcolor="#dbdbdb" align="center">Referral Date <font color="Red">*</font></th>
						<th bgcolor="#dbdbdb" align="center">Organ Type <font color="Red">*</font></th>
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
						<%Do While not objRS.EOF%>
						<TR>
						<%if objRS("LiverTumorOnly") then %>
						<TD align="center"><a href="../livertumor/selectReferralLiverTumor.asp?Referral=<%=objRS("ReferralID")%>&ID=<%=objRS("PatientID")%>"> <%=objRS("ReferralDate")%></a></TD>
						<%else %>
						<TD align="center"><a href="selectReferral.asp?Referral=<%=objRS("ReferralID")%>&ID=<%=objRS("PatientID")%>"> <%=objRS("ReferralDate")%></a></TD>
						<%end If %>

						<TD align="center"><%=objRS("Organ")%><%if objRS("HepatologyOnly")=True then response.Write " Hepatology only"%><%if objRS("LiverTumorOnly")=True then response.Write " Tumor only"%><%if objRS("NephrologyOnly")=True then response.Write " Nephrology only"%> &nbsp; </TD>
						<%If objRS("PatientType")="Donor" Then%>
							<TD align="center"><%=objRS("DonorAgree")%> &nbsp; </TD>
							<TD align="center"><%=objRS("Status")%> &nbsp; </TD>
							<TD align="center"><%=Left(objRS("EmployFName"),1)&""&objRS("EmployMInitial")&""&Left(objRS("EmployLName"),1)%> &nbsp; </TD>
						<%Else%>

						<TD align="center"><%=objRS("Status")%> &nbsp; </TD>
						<TD align="center"><%=Left(objRS("EmployFName"),1)&""&objRS("EmployMInitial")&""&Left(objRS("EmployLName"),1)%> &nbsp; </TD>
						<TD align="center"><%=objRS("SWInitial")%> &nbsp; </TD>
						<%End If%>
						</TR>
							<%objRS.MoveNext
						Loop%>
					</table>
                    <%end If %>
                    <%end if %>
					<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Dim LiverTumorFullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")
					LiverTumorFullAccess = UserRS("LiverTumorFullAccess")
					UserRS.Close
					Set UserRS=Nothing


					If LiverTumorFullAccess then %>
					  <form action=../livertumor/addReferralLiverTumor.asp method=post name=frmDisplay>
					  <input type=hidden name=Action value=Add>
					  <input style="width:140px" type=submit name=btnSubmit value="Add New Referral">
					  <input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
					  </form>
					<%ElseIf FullAccess Then%>
					  <form action=addReferral.asp method=post name=frmDisplay>
					  <input type=hidden name=Action value=Add>
					  <input style="width:140px" type=submit name=btnSubmit value="Add New Referral">
					  <input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
					  </form>


					<%End If%>

					<form action=inactiveReferral.asp?ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay>
					<input style="width:140px" type=submit name=btnSubmit value="Inactivate a Referral">
					</form>

				<%'End If
					'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
		'End If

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

