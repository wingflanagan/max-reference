<%Option Explicit%>
<html>
	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
	<script language="javascript">
	function confirmCopy(url) {
	    if (confirm("Are you sure you want to replace Med Hx & Studies on the new referral with this one's?")) {
	        window.open(url,'_top');
	    } else {
	        false;
	    }
	}
	</script>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
		<%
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
					Dim blnFirstParameter
					Dim rs,job,cnt,toRefId,toRefDt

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

' *******************************************************************************************************
' * Step1: Update Referral status in Workup table of each referral for the patient
' *******************************************************************************************************

				Set objCmd = Server.CreateObject("ADODB.command")
				Set objParm = Server.CreateObject("ADODB.Parameter")
				Set objRS = Server.CreateObject("ADODB.recordset")

				Set objCmd.ActiveConnection = oConn
				objCmd.CommandText = "qHeartUpdateStatus"
				objCmd.CommandType = adCmdStoredProc

				objParm.Name = "ID"
				objParm.Type = adInteger
				objParm.Direction = adParamInput
				objParm.Value = Request.QueryString("ID")
				objCmd.Parameters.Append objParm

				Set objRS = objCmd.Execute

					adCmdText = 1



				Do While not objRS.EOF

				strSQL3 = "Select * from qHeartWUWaitlist Where ReferralID =" & objRS("ReferralID") &" order by StartDate desc"
				Set objRS3 = Server.CreateObject("ADODB.Recordset")
				objRS3.Open strSQL3, Oconn, 1, 3

				Set rs = oConn.Execute("SELECT Job FROM HeartEmployees WHERE EmployeeLogin = '" & Session("user_id") & "'")
				If Not rs.EOF Then job = rs(0)
				rs.Close
				Set rs = Nothing

		If Len(objRS("HeartType"))>0 then
				strSQL4 = "Select * from Events Where PatientID =" & Request.QueryString ("ID") &" and Type='Heart graft loss' and EventDate>'"&objRS("TxDate")&"' "
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, Oconn, 1, 3

				If objRS4.EOF then
					strSQL5 = "UPDATE HeartTransplants set Failure= Null Where TxID =" & objRS("TxID") &" "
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
					strSQL5 = "UPDATE HeartTransplants set Failure= '"&objRS4("EventDate")&"' Where TxID =" & objRS("TxID") &" "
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
						strSQL = "UPDATE WorkupHeart SET Status = 'Died'"
					ElseIf  objRS("Decision")="Denied"or not Len(objRS("Transferred"))=0 Then
						strSQL = "UPDATE WorkupHeart SET Status = 'Inactive'"
					ElseIf 	not Len(objRS("Failure"))=0 Then
						strSQL = "UPDATE WorkupHeart SET Status = 'Graft Failure'"
					ElseIf not Len(objRS("TxDate"))=0 Then
						strSQL = "UPDATE WorkupHeart SET Status = 'Transplanted'"

					ElseIf (not objRS3.EOF and not Len(objRS3("StopDate"))=0) Then
						strSQL = "UPDATE WorkupHeart SET Status = 'In Workup'"
					ElseIf not objRS3.EOF and not Len(objRS3("StartDate"))=0 Then
						strSQL = "UPDATE WorkupHeart SET Status = 'Activated'"
					Else
						strSQL = "UPDATE WorkupHeart SET Status = 'In Workup'"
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
					objCmd.CommandText = "qHeartPreTx"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute



			%>
				<Table border=1 >
						<th  bgcolor="#dbdbdb" align="center">Referral Date <font color="Red">*</font></th>
						<th bgcolor="#dbdbdb" align="center">Organ Type <font color="Red">*</font></th>
						<%If objRS.EOF then%>

						<%ElseIf objRS("PatientType")="Donor" Then%>
							<th bgcolor="#dbdbdb" align="center">Donation Type</th>
						<%Else%>

						<%End If%>
						<th bgcolor="#dbdbdb" align="center">Referral Status</th>
						<th bgcolor="#dbdbdb" align="center">RN</th>
					<%Do While not objRS.EOF%>
						<TR>
						<TD align="center"><a href="selectReferral.asp?Referral=<%=objRS("ReferralID")%>&ID=<%=objRS("PatientID")%>"> <%=objRS("ReferralDate")%></a></TD>
						<TD align="center"><%=objRS("Organ")%> &nbsp; </TD>
						<%If objRS("PatientType")="Donor" Then%>
							<TD align="center"><%=objRS("DonorAgree")%> &nbsp; </TD>
						<%Else%>

						<%End If%>
						<TD align="center"><%=objRS("Status")%> &nbsp; </TD>
						<TD align="center"><%=Left(objRS("EmployFName"),1)&""&objRS("EmployMInitial")&""&Left(objRS("EmployLName"),1)%> &nbsp; </TD>
						<%If cnt = 1 And job = "Nurse" Then%>
							<td><input type="button" value="Copy Med Hx & Studies to <%=toRefDt%> Referral" onClick="confirmCopy('copyReferral.asp?ID=<%=Request.QueryString("ID")%>&FromReferral=<%=objRS("ReferralID")%>&ToReferral=<%=toRefId%>&MRN=U<%=Replace(objRS2("HospitalNum"),"-","")%>')"></td>
						<%End If%>
						</TR>
						<%
						toRefId = objRS("ReferralID")
						toRefDt = objRS("ReferralDate")
						cnt = cnt + 1
						objRS.MoveNext
					Loop%>
					</table>

					<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("HeartFullAccess")
					UserRS.Close
					Set UserRS=Nothing

					If FullAccess Then%>
					  <form action=addReferral.asp?ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay>
					  <input type=hidden name=Action value=Add>
					  <input style="width:140px" type=submit name=btnSubmit value="Add New Referral">
					  <input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
					  </form>
					<%End If%>

					<form action=inactiveReferral.asp?ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay>
					<input style="width:140px" type=submit name=btnSubmit value="Inactivate a Referral">
					</form>

				<%
					'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing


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

