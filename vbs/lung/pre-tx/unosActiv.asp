<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html>
	<head>
		<title>UNOS Activation</title>
	</head>
	<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
	<script language="javascript">
	function UNOSStatusChanged(objValue) {
  		if (objValue == "Status 7") {
			var r = confirm("Are you sure you want to assign Status 7?");
			if (r == false) {
				alert("Select a different status!");
     		}
     	}
	}
	function DropDownChanged(objValue) {
  		if (objValue == "EcmoVA" || objValue == "EcmoVV") {
    		document.getElementById("ecmo").style.display = "block";
  		}
  		else {
    		document.getElementById("ecmo").style.display = "none";
  		}
  		if (objValue == "Mech") {
    		document.getElementById("mech").style.display = "block";
  		}
  		else {
    		document.getElementById("mech").style.display = "none";
  		}
	}
	</script>
	<body bgcolor=white style='font:10pt Arial'>
		<table style='font:10pt Arial' border="0" cellpadding="0" cellspacing="0">
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRSmax
					Dim myMail
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim strSQL3
					Dim strSQL4
					Dim strSQL5
					Dim objCmd5
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim objParm4
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput,sql,rs,msg,cellTxtAddr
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
					objCmd2.CommandText = "qLungpagePatientInfoReferral"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("Referral")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					%>
			<tr>
				<td valign="top" width="597">
					<table width=635 border=0 cellpadding=0 cellspacing=0 style="font:11pt Arial;color:purple">
					<tr><td><b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%>&nbsp;<%=objRS2("MiddleName")%>&nbsp;&nbsp;U<%=Replace(objRS2("HospitalNum"),"-","")%></td>
					<td><b><%=objRS2("PatientType")%></td>
					<td><b>DOB <%=objRS2("DOB")%></td>
					<td align=right>
					<input type=button value=Print onclick='window.print();'></input>
					</td></tr>
					<tr><td colspan=4><hr></td></tr>
					</table>
					<%
					Dim UserRS
					Dim FullAccess,Job
					Set UserRS = oConn.Execute("SELECT u.LungFullAccess,e.Job" & _
					" FROM Users u LEFT JOIN LungEmployees e ON u.UserLogin = e.EmployeeLogin" & _
					" WHERE u.UserLogin = '" & Session("user_id") & "'")
					FullAccess = UserRS("LungFullAccess")
					Job = UserRS("Job")
					UserRS.Close
					Set UserRS=Nothing

					Set objRS3 = oConn.Execute("SELECT Fax FROM LungEmployees WHERE EmployeeLogin = '" & Session("user_id") & "' AND Fax like '%@%'")
					If Not objRS3.EOF Then cellTxtAddr = objRS3(0)
					objRS3.Close
					Set objRS3 = Nothing

' *******************************************************************************************************
' * Step1: Display the Outcome data of a selected recipient from scroll bar
' *******************************************************************************************************
			If objRS2("PatientType")="Tx Patient" Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxLungClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", ABOCheck1 = '"& Cstr(Request.Form("txtABOCheck1")) & "'"
					strSQL = strSQL & ", ABOCheck2 = '"& Cstr(Request.Form("txtABOCheck2")) & "'"
					strSQL = strSQL & ", WaitlistComment = '"& Cstr(newstr(Request.Form("txtWaitlistComment"))) & "'"
					strSQL = strSQL & ", ResearchComment = '"& Cstr(newstr(Request.Form("txtResearchComment"))) & "'"
					If Request.Form("txtNotifyCaregiverPlan") = "1" Then
						strSQL = strSQL & ",NotifyCaregiverPlan = 1"
					Else
						strSQL = strSQL & ",NotifyCaregiverPlan = 0"
					End If
					If Request.Form("txtNotifyPatientContract") = "1" Then
						strSQL = strSQL & ",NotifyPatientContract = 1"
					Else
						strSQL = strSQL & ",NotifyPatientContract = 0"
					End If
					If Request.Form("txtNotifyCaregiverContract") = "1" Then
						strSQL = strSQL & ",NotifyCaregiverContract = 1"
					Else
						strSQL = strSQL & ",NotifyCaregiverContract = 0"
					End If
					If Request.Form("txtNotifyHealthcareDir") = "1" Then
						strSQL = strSQL & ",NotifyHealthcareDir = 1"
					Else
						strSQL = strSQL & ",NotifyHealthcareDir = 0"
					End If
					If Request.Form("txtNotifyFlightPlan") = "1" Then
						strSQL = strSQL & ",NotifyFlightPlan = 1"
					Else
						strSQL = strSQL & ",NotifyFlightPlan = 0"
					End If
					If Request.Form("txtNotifyFlightPlanNotReq") = "1" Then
						strSQL = strSQL & ",NotifyFlightPlanNotReq = 1"
					Else
						strSQL = strSQL & ",NotifyFlightPlanNotReq = 0"
					End If
					If Request.Form("txtNotifyPtAcknowlgt") = "1" Then
						strSQL = strSQL & ",NotifyPtAcknowlgt = 1"
					Else
						strSQL = strSQL & ",NotifyPtAcknowlgt = 0"
					End If
					If Request.Form("txtNotifySelectCriteria") = "1" Then
						strSQL = strSQL & ",NotifySelectCriteria = 1"
					Else
						strSQL = strSQL & ",NotifySelectCriteria = 0"
					End If
					If Request.Form("txtNotifyHigherStandardRisk") = "1" Then
						strSQL = strSQL & ",NotifyHigherStandardRisk = 1"
					Else
						strSQL = strSQL & ",NotifyHigherStandardRisk = 0"
					End If
					If Request.Form("txtNotifyEduAcknowledgement") = "1" Then
						strSQL = strSQL & ",NotifyEduAcknowledgement = 1"
					Else
						strSQL = strSQL & ",NotifyEduAcknowledgement = 0"
					End If
					If Request.Form("txtNotifySRTRData") = "1" Then
						strSQL = strSQL & ",NotifySRTRData = 1"
					Else
						strSQL = strSQL & ",NotifySRTRData = 0"
					End If
					If Request.Form("txtNotifyPerAntPlanNotReq") = "1" Then
						strSQL = strSQL & ",NotifyPerAntPlanNotReq = 1"
					Else
						strSQL = strSQL & ",NotifyPerAntPlanNotReq = 0"
					End If
					If Request.Form("txtNotifyPerAntPlan") = "1" Then
						strSQL = strSQL & ",NotifyPerAntPlan = 1"
					Else
						strSQL = strSQL & ",NotifyPerAntPlan = 0"
					End If
					If Request.Form("txtNotifyPerAntPlanAdded") = "1" Then
						strSQL = strSQL & ",NotifyPerAntPlanAdded = 1"
					Else
						strSQL = strSQL & ",NotifyPerAntPlanAdded = 0"
					End If
					strSQL = strSQL & ",ECMOMechVent = '" & Request.Form("txtECMOMechVent") & "'"
					If Request.Form("txtVentSite") = "Per" Then
						strSQL = strSQL & ",VentPerSite = 1"
						strSQL = strSQL & ",VentCenSite = 0"
					ElseIf Request.Form("txtVentSite") = "Cen" Then
						strSQL = strSQL & ",VentCenSite = 1"
						strSQL = strSQL & ",VentPerSite = 0"
					End If
					If Request.Form("txtEcmoAmb") = "Amb" Then
						strSQL = strSQL & ",VentEcmoAmbul = 1"
						strSQL = strSQL & ",VentEcmoNonambul = 0"
					ElseIf Request.Form("txtEcmoAmb") = "Namb" Then
						strSQL = strSQL & ",VentEcmoNonambul = 1"
						strSQL = strSQL & ",VentEcmoAmbul = 0"
					End If
					If Request.Form("txtVentEcmoInPlaceTx") = "1" Then
						strSQL = strSQL & ",VentEcmoInPlaceTx = 1"
					Else
						strSQL = strSQL & ",VentEcmoInPlaceTx = 0"
					End If
					If Request.Form("txtMechAmb") = "Amb" Then
						strSQL = strSQL & ",VentMechAmbul = 1"
						strSQL = strSQL & ",VentMechNonambul = 0"
					ElseIf Request.Form("txtMechAmb") = "Namb" Then
						strSQL = strSQL & ",VentMechNonambul = 1"
						strSQL = strSQL & ",VentMechAmbul = 0"
					End If
					If Request.Form("txtVentMechInPlaceTx") = "1" Then
						strSQL = strSQL & ",VentMechInPlaceTx = 1"
					Else
						strSQL = strSQL & ",VentMechInPlaceTx = 0"
					End If
					If Len(Request.Form("txtVentCanDate")) > 0 Then
						strSQL = strSQL & ",VentCanDate = '" & Request.Form("txtVentCanDate") & "'"
					Else
						strSQL = strSQL & ",VentCanDate = null"
					End If
					If Len(Request.Form("txtVentDecDate")) > 0 Then
						strSQL = strSQL & ",VentDecDate = '" & Request.Form("txtVentDecDate") & "'"
					Else
						strSQL = strSQL & ",VentDecDate = null"
					End If
					If Len(Request.Form("txtVentIntDate")) > 0 Then
						strSQL = strSQL & ",VentIntDate = '" & Request.Form("txtVentIntDate") & "'"
					Else
						strSQL = strSQL & ",VentIntDate = null"
					End If
					If Len(Request.Form("txtVentExtDate")) > 0 Then
						strSQL = strSQL & ",VentExtDate = '" & Request.Form("txtVentExtDate") & "'"
					Else
						strSQL = strSQL & ",VentExtDate = null"
					End If
					If Len(Request.Form("txtLASEst")) > 0 Then
						strSQL = strSQL & ",LASEst = '" & Request.Form("txtLASEst") & "'"
					Else
						strSQL = strSQL & ",LASEst = null"
					End If
					If Request.Form("RemovedWait") = 1 Then
						strSQL = strSQL & ",RemovedWait = 1"
					Else
						strSQL = strSQL & ",RemovedWait = 0"
					End If
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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

				Set objRS1 = oConn.Execute("SELECT * FROM LungVsd WHERE ReferralID = " & Request.QueryString("Referral"))
				Do While Not objRS1.EOF
					If Len(Request.Form("txtVsd"&objRS1("VsdID"))) = 0 Then
						oConn.Execute("DELETE FROM LungVsd WHERE VsdID = " & objRS1("VsdID"))
					Else
						sql = "UPDATE LungVsd SET Vsd = '" & Request.Form("txtVsd"&objRS1("VsdID")) & "'"
						If Len(Request.Form("txtVsdStartDate"&objRS1("VsdID"))) > 0 Then
							sql = sql & ",VsdStartDate = '" & Request.Form("txtVsdStartDate"&objRS1("VsdID")) & "'"
						Else
							sql = sql & ",VsdStartDate = null"
						End If
						If Len(Request.Form("txtVsdEndDate"&objRS1("VsdID"))) > 0 Then
							sql = sql & ",VsdEndDate = '" & Request.Form("txtVsdEndDate"&objRS1("VsdID")) & "'"
						Else
							sql = sql & ",VsdEndDate = null"
						End If
						If Request.Form("txtVsdSite"&objRS1("VsdID")) = "Per" Then
							sql = sql & ",VsdPerSite = 1"
							sql = sql & ",VsdCenSite = 0"
						ElseIf Request.Form("txtVsdSite"&objRS1("VsdID")) = "Cen" Then
							sql = sql & ",VsdCenSite = 1"
							sql = sql & ",VsdPerSite = 0"
						End If
						If Request.Form("txtVsdAmb"&objRS1("VsdID")) = "Amb" Then
							sql = sql & ",VsdAmbul = 1"
							sql = sql & ",VsdNonambul = 0"
						ElseIf Request.Form("txtVsdAmb"&objRS1("VsdID")) = "Namb" Then
							sql = sql & ",VsdNonambul = 1"
							sql = sql & ",VsdAmbul = 0"
						End If
						If Request.Form("txtVsdInPlaceTx"&objRS1("VsdID")) = "1" Then
							sql = sql & ",VsdInPlaceTx = 1"
						Else
							sql = sql & ",VsdInPlaceTx = 0"
						End If
						sql = sql & " WHERE VsdID = " & objRS1("VsdID")
						oConn.Execute(sql)
					End If
					objRS1.MoveNext
				Loop
				objRS1.Close
				Set objRS1 = Nothing
				If Len(Request.Form("txtNewVsd")) > 0 Then
					sql = "INSERT INTO LungVsd (ReferralID,Vsd,VsdStartDate,VsdEndDate,VsdPerSite,VsdCenSite,VsdAmbul,VsdNonambul,VsdInPlaceTx)" & _
					" VALUES (" & Request.QueryString("Referral") & ",'" & Request.Form("txtNewVsd") & "'"
					If Len(Request.Form("txtNewVsdStartDate")) > 0 Then
						sql = sql & ",'" & Request.Form("txtNewVsdStartDate") & "'"
					Else
						sql = sql & ",null"
					End If
					If Len(Request.Form("txtNewVsdEndDate")) > 0 Then
						sql = sql & ",'" & Request.Form("txtNewVsdEndDate") & "'"
					Else
						sql = sql & ",null"
					End If
					If Request.Form("txtNewVsdSite") = "Per" Then
						sql = sql & ",1,0"
					ElseIf Request.Form("txtNewVsdSite") = "Cen" Then
						sql = sql & ",0,1"
					Else
						sql = sql & ",null,null"
					End If
					If Request.Form("txtNewVsdAmb") = "Amb" Then
						sql = sql & ",1,0"
					ElseIf Request.Form("txtNewVsdAmb") = "Namb" Then
						sql = sql & ",0,1"
					Else
						sql = sql & ",null,null"
					End If
					If Request.Form("txtNewVsdInPlaceTx") = "1" Then
						sql = sql & ",1)"
					Else
						sql = sql & ",0)"
					End If
					oConn.Execute(sql)
				End If

			'Wait list activities
					'Set required variables
					adCmdText = 1
					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from LungWaitList where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
					Do While not objRS1.EOF
					  If Len(Request.Form("txtStartDate"&objRS1("WaitListID"))) > 0 Then
					    validateDttm Request.Form("txtStartDate"&objRS1("WaitListID"))

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE LungWaitList SET "

						'Add the value to the SQL string
						strSQL = strSQL & " StartDate = '"& Cstr(Request.Form("txtStartDate"&objRS1("WaitListID")))&"'"

						If Len(Request.Form("txtStopDate"&objRS1("WaitListID")))=0 Then
							strSQL = strSQL & ", StopDate = Null"
						Else
					        validateDttm Request.Form("txtStopDate"&objRS1("WaitListID"))
							strSQL = strSQL & ", StopDate = '"& Cstr(Request.Form("txtStopDate"&objRS1("WaitListID")))&"'"
						End If

						If Len(Request.Form("txtSentDate"&objRS1("WaitListID")))>0 Then
							strSQL = strSQL & ", SentDate = '"& Cstr(Request.Form("txtSentDate"&objRS1("WaitListID")))&"'"
						End If
						strSQL = strSQL & ", Organ = '"& Request.Form("txtOrgan"&objRS1("WaitListID"))&"'"
						strSQL = strSQL & ", UNOSStatus = '"& Cstr(Request.Form("txtUNOSStatus"&objRS1("WaitListID")))&"'"
						strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS1("WaitListID"))))&"'"
						strSQL = strSQL & ", Status7Reason = '"& Cstr(newstr(Request.Form("txtStatus7Reason"&objRS1("WaitListID"))))&"'"
						strSQL = strSQL & ", RemovalReason = '"& Cstr(newstr(Request.Form("txtRemovalReason"&objRS1("WaitListID"))))&"'"
						If Len(Request.Form("txtLASScore"&objRS1("WaitListID")))=0 Then
							strSQL = strSQL & ", LASScore = Null"
						Else
							strSQL = strSQL & ", LASScore = "& CDbl(Request.Form("txtLASScore"&objRS1("WaitListID")))
						End If
						'Set the Where clause
						strSQL = strSQL & " Where (WaitListID =" & objRS1("WaitListID")&") "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strSQL
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						If Len(Request.Form("txtRemovalReason"&objRS1("WaitListID"))) > 0 And Len(Request.Form("oldRemovalReason"&objRS1("WaitListID"))) = 0 Then
							msg = objRS2("LastName")&", "&objRS2("FirstName")&" U"&Replace(objRS2("HospitalNum"),"-","")&" removed from UW waiting list."
							sendMail Session("user_id")&"@uw.edu",Session("user_id")&"@uw.edu;"&cellTxtAddr,"",msg,msg&"  Please also remove from UNOS waiting list."
						End If

						'Close and dereference database objects
						Set objCmd3 = Nothing
					  ElseIf Job = "Nurse" Then
					    oConn.Execute("DELETE FROM LungWaitList WHERE WaitListID = " & objRS1("WaitListID"))
					  End If
					  objRS1.MoveNext
					Loop

					If Len(Request.Form("txtNewStartDate"))>0 Then
					    validateDttm Request.Form("txtNewStartDate")

					    'If activated for the first time Email FC councelors
						Set objRS3 =  Server.CreateObject("ADODB.Recordset")
				    	objRS3.Open "Select* from LungWaitList where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

						If objRS3.EOF then

						    Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Recent Transplant Listing"
							myMail.From=Session("user_id")&"@u.washington.edu"
							myMail.Cc=Session("user_id")&"@u.washington.edu"

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							myMail.TextBody=objRS2("LastName")&", "&objRS2("FirstName")&" U"&objRS2("HospitalNum")&" listed for " & Cstr(Request.Form("txtNewOrgan"))&" transplant on "&Request.Form("txtNewStartDate")

							myMail.To="kpesce@u.washington.edu,parvani@uw.edu,kiman21@uw.edu"
							myMail.Send

							set myMail=nothing


						End If

						objRS3.Close
					    Set objRS3 = Nothing

					    Set rs = oConn.Execute("SELECT * FROM LungWaitList WHERE ReferralID = " & Request.QueryString("Referral") & " And StartDate = '" & Request.Form("txtNewStartDate") & "'")
					    If Not rs.EOF Then
					    	Response.Write "<p><font color=red><b>Start Date " & Request.Form("txtNewStartDate") & " already entered!</b></font></p>"
					    	Response.End
					    End If
					    rs.Close
					    Set rs = Nothing

						'Start building the SQL string
						strInsert = "Insert into LungWaitList (ReferralID, StartDate"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", '" & Cstr(Request.Form("txtNewStartDate"))&"' "

						If Len(Request.Form("txtNewStopDate"))>0 Then
					    	validateDttm Request.Form("txtNewStopDate")
							strInsert = strInsert & ", StopDate"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewStopDate"))&"' "
						End If

						If Len(Request.Form("txtNewSentDate"))>0 Then
						strInsert = strInsert & ", SentDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSentDate"))&"' "
						End If

						strInsert = strInsert & ", Organ"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewOrgan"))&"' "

						strInsert = strInsert & ", UNOSStatus"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewUNOSStatus"))&"' "

						strInsert = strInsert & ", Comments"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "

						strInsert = strInsert & ", Status7Reason"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewStatus7Reason")))&"' "

						strInsert = strInsert & ", RemovalReason"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewRemovalReason")))&"' "

						If Len(Request.Form("txtNewLASScore"))>0 Then
						strInsert = strInsert & ", LASScore"
						strValues = strValues &", " & CDbl(Request.Form("txtNewLASScore"))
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

						If Len(Request.Form("txtNewRemovalReason")) > 0 Then
							msg = objRS2("LastName")&", "&objRS2("FirstName")&" U"&Replace(objRS2("HospitalNum"),"-","")&" removed from UW waiting list."
							sendMail Session("user_id")&"@uw.edu",Session("user_id")&"@uw.edu;"&cellTxtAddr,"",msg,msg&"  Please also remove from UNOS waiting list."
						End If

						If Len(Request.Form("txtNewStopDate"))=0 and Request.Form("txtNewUNOSStatus")="Status 1" then


					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into Reminder (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the reminder at 7 days
					strInsert = strInsert & ", ReminderDate"
					strValues = strValues &", '"& Cstr(DateAdd("y",7, Request.Form("txtNewStartDate")))& "'  "
					strInsert = strInsert & ", Reminder"
					strValues = strValues &", 'Reassessment of Status to UNOS for Status 1' "


					strInsert = strInsert & ", ReminderFor"
					strValues = strValues &", '"&Cstr(objRS2("EmployFName")&" "&objRS2("EmployLName"))&"' "

					'Create the command object
					Set objCmd4 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = strInsert &") "& strValues &")"
					objCmd4.CommandType = adCmdText

					'Execute the command
					objCmd4.Execute

					'Close and dereference database objects
					Set objCmd4 = Nothing

						End If


					End If
					objRS1.Close
					Set objRS1 = Nothing

					If Request.Form("txtNewUNOSStatus") = "Status 7" Then%>
						<script language=javascript>alert("Status 7 assigned on U<%=Replace(objRS2("HospitalNum"),"-","")%>!  Change if unintended.");</script>
					<%End If
				End If


' *******************************************************************************************************
' * Step1: Update Referral status in Workup table of each referral for the patient
' *******************************************************************************************************

				Set objCmd = Server.CreateObject("ADODB.command")
				Set objParm = Server.CreateObject("ADODB.Parameter")
				Set objRS = Server.CreateObject("ADODB.recordset")

				Set objCmd.ActiveConnection = oConn
				objCmd.CommandText = "qLungUpdateStatus"
				objCmd.CommandType = adCmdStoredProc

				objParm.Name = "ID"
				objParm.Type = adInteger
				objParm.Direction = adParamInput
				objParm.Value = Request.QueryString("ID")
				objCmd.Parameters.Append objParm

				Set objRS = objCmd.Execute

				adCmdText = 1

				strSQL1 = "Select * from LungTransplants Where LDonorPatientID =" & Request.QueryString ("ID") &""
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
				objRS1.Open strSQL1, Oconn, 1, 3

				Do While not objRS.EOF
					strSQL3 = "Select * from qLungWUWaitlist Where ReferralID =" & objRS("ReferralID") &" order by StartDate desc"
				Set objRS3 = Server.CreateObject("ADODB.Recordset")
				objRS3.Open strSQL3, Oconn, 1, 3


			' *******************************************************************************************************
			' *  Update transplant table with a failure date if the event graft loss occured
			' *******************************************************************************************************

		If Len(objRS("LungType"))>0 then
				strSQL4 = "Select * from Events Where PatientID =" & Request.QueryString ("ID") &" and Type='Lung graft loss' and EventDate>'"&objRS("TxDate")&"' "
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, Oconn, 1, 3

				If objRS4.EOF then
					strSQL5 = "UPDATE LungTransplants set Failure= Null Where TxID =" & objRS("TxID") &" "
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
					strSQL5 = "UPDATE LungTransplants set Failure= '"&objRS4("EventDate")&"' Where TxID =" & objRS("TxID") &" "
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

					If not Len(objRS("DeathDate"))=0 Then
						strSQL = "UPDATE WorkupLung SET Status = 'Died'"
					ElseIf 	objRS("Decision")="Denied"  or not Len(objRS("Transferred"))=0 Then
						strSQL = "UPDATE WorkupLung SET Status = 'Inactive'"
					ElseIf 	not Len(objRS("Failure"))=0 Then
						strSQL = "UPDATE WorkupLung SET Status = 'Graft Failure'"
					ElseIf not Len(objRS("TxDate"))=0 Then
						strSQL = "UPDATE WorkupLung SET Status = 'Transplanted'"
					ElseIf (not objRS1.EOF and objRS("Organ")="Lung") Then
						strSQL = "UPDATE WorkupLung SET Status = 'Donated'"
					ElseIf not objRS3.EOF and not Len(objRS3("StopDate"))=0 Then
						strSQL = "UPDATE WorkupLung SET Status = 'In Workup'"
					ElseIf not objRS3.EOF and not Len(objRS3("StartDate"))=0 Then
						strSQL = "UPDATE WorkupLung SET Status = 'Activated'"
					Else
						strSQL = "UPDATE WorkupLung SET Status = 'In Workup'"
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

				objRS3.Close
				Set objRS3 = Nothing


				objRS.MoveNext
				Loop
				objRS1.Close
				Set objRS1 = Nothing

				objRS.Close
				Set objRS = Nothing
				Set objParm = Nothing
				Set objCmd = Nothing

' *******************************************************************************************************
' * Step2: Display the UNOSActiv list of a selected patient from scrollbar
' *******************************************************************************************************

			Set objRS =  Server.CreateObject("ADODB.Recordset")
			objRS.Open "EXEC qLungPreTxClinical @IDReferral = " & Request.QueryString("Referral"),oConn,1,3

			If Request.Form("Action") = "Update" Then
				If objRS("Status") = "Activated" Then
					sql = "SELECT w1.ReferralID FROM LungWaitList w1" & _
					" WHERE w1.ReferralID = " & Request.QueryString("Referral") & _
					" AND w1.UNOSStatus = 'Status 7'" & _
					" AND w1.StopDate is null" & _
					" AND w1.StartDate = (SELECT max(w2.StartDate) FROM LungWaitList w2 WHERE w1.ReferralID = w2.ReferralID)"
					Set rs = oConn.Execute(sql)
					If Not rs.EOF Then
					  oConn.Execute("UPDATE PatientDemographic SET LungPatientStatus = 'Status 7' WHERE PatientID = " & Request.QueryString("ID"))
					Else
					  oConn.Execute("UPDATE PatientDemographic SET LungPatientStatus = 'Active - Lung List' WHERE PatientID = " & Request.QueryString("ID"))
					End If
					rs.Close
					Set rs = Nothing
				End If
			End If
					Set objRS4 = oConn.Execute("SELECT * from LungWaitList where ReferralID = " & Request.QueryString("Referral") & " ORDER BY StartDate DESC")
					Set objRS3 = oConn.Execute("SELECT LungFirstListed = MIN(StartDate) FROM LungWaitList WHERE ReferralID = " & Request.QueryString("Referral") & " And Organ = 'Lung'")
					Set objRS2 = oConn.Execute("SELECT RemovedWait from PreTxLungClinical where ReferralID = " & Request.QueryString("Referral"))
					Set objRS1 = oConn.Execute("SELECT LungHeartFirstListed = MIN(StartDate) FROM LungWaitList WHERE ReferralID = " & Request.QueryString("Referral") & " And Organ = 'Lung&Heart'")
					%>
					<form action="unosActiv.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
					<input type="hidden" name="Action" value="Update">
					<br><b>UNOS Activation Activities</b>
					<table border=1 CELLPADDING=2 CELLSPACING=0 style='font:8pt Arial'>
							<tr bgcolor=lightyellow><td align="center"><b>Start Date/Time</td>
								<td align="center"><b>End Date/Time</td>
								<td align="center"><b>Organ</td>
								<td align="center"><b>UNOS Status</td>
								<td align="center"><b>Score</td>
								<td align="center"><b>End Reason</td>
								<td align="center"><b>Status 7 Reason</td>
								<td align="center"><b><font color=purple>Removed from UNOS Waiting List:<input type=checkbox name="RemovedWait" value=1 <%If objRS2("RemovedWait") Then Response.Write "CHECKED"%>></font><br>Removal Reason</td>
								<td align="center"><b>Letter Sent Date</td>
								<td align="center"><b>Patient Letter</td>
								<td align="center"><b>Provider Letter</td>
							</tr>
							<tr>
								<td align="center"><input type=text name=txtNewStartDate size=20 style='font:8pt Arial'></td>
								<td align="center"><input type=text name=txtNewStopDate size=20 style='font:8pt Arial'></td>
								<td align="center"><Select name=txtNewOrgan style='font:8pt Arial'>
											<Option Value="<%=objRS("Organ")%>">
											<Option Value="Lung">Lung
											<Option Value="Lung&Heart">Lung&Heart
											</Select></td>
								<td align="center"><Select name=txtNewUNOSStatus style='font:8pt Arial'>
											<Option>
											<Option>LAS Score
											<Option>Status 7
											</Select></td>
								<td align="center"><input type=text name=txtNewLASScore maxlength=5 size=5 style='font:8pt Arial'></td>
								<td align="center"><input type=text name=txtNewComments maxlength=250 size=40 style='font:8pt Arial'></td>
								<td align="center"><Select name=txtNewStatus7Reason style='font:8pt Arial'>
											<Option>
											<Option>Candidate Cannot be Contacted
											<Option>Candidate Choice
											<Option>Candidate for Living Donor Tx Only
											<Option>Candidate Work-up Incomplete
											<Option>COVID-19 Precaution
											<Option>Inappropriate Substance Use
											<Option>Insurance Issues
											<Option>Medical Non-compliance
											<Option>Physician/Surgeon Unavailable
											<Option>Temporarily Too Sick
											<Option>Temporarily Too Well
											<Option>Tx Pending
											<Option>Tx'd-Removal Pending UNet Data Correction
											<Option>Weight Currently Inappropriate for Tx
											</Select></td>
								<td align="center"><Select name=txtNewRemovalReason style='font:8pt Arial'>
 										<Option>
 										<%If Not objRS2("RemovedWait") Then%>
 											<Option value="">Patient MUST first be removed from UNOS waiting list!
										<%Else%>
 											<Option>4 Deceased donor transplant, removed by transplanting center
											<Option>6 Refused transplant
											<Option>7 Transferred to another center
											<Option>8 Died
											<Option>9 Other
											<Option>10 Candidate listed in error
											<Option>11 Candidate listed for Unacceptable antigens only
											<Option>12 Candidate condition improved, tx not needed
											<Option>13 Candidate condition deteriorated, too sick for tx
											<Option>14 Transplant at another center (multi-listed)
											<Option>15 Living Donor tx, removed by transplanting center
											<Option>18 Deceased Donor Emergency Tx
											<Option>19 Deceased donor Multi-organ Tx
											<Option>20 Program inactive for 2+ years
											<Option>21 Patient died during Tx procedure
											<Option>22 Transplanted in another country
											<Option>24 Unable to contact candidate
 										<%End If%>
										</Select></td>
                                <td align="center"><input type=text name=txtNewSentDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 style='font:8pt Arial'></td>
							    <td></td>
							    <td></td>
							</tr>
							<%Do While not objRS4.EOF%>
							<tr>
								<td align="center"><input type=text name="txtStartDate<%=objRS4("WaitListID")%>" size=20 value="<%=objRS4("StartDate")%>" style='font:8pt Arial'></td>
								<td align="center"><input type=text name="txtStopDate<%=objRS4("WaitListID")%>" size=20 value="<%=objRS4("StopDate")%>" style='font:8pt Arial'></td>
								<td align="center"><Select name="txtOrgan<%=objRS4("WaitListID")%>" style='font:8pt Arial'>
											<Option <%If objRS4("Organ")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <%If objRS4("Organ")="Lung&Heart" Then Response.Write "Selected"%>>Lung&Heart
											</Select></td>
								<td align="center"><Select name="txtUNOSStatus<%=objRS4("WaitListID")%>" onchange="UNOSStatusChanged(this.value)" style='font:8pt Arial'>
											<Option <% If objRS4("UNOSStatus")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("UNOSStatus")="LAS Score" Then Response.Write "Selected"%>>LAS Score
											<Option <% If objRS4("UNOSStatus")="Status 7" Then Response.Write "Selected"%>>Status 7
											</Select></td>
								<td align="center"><input type=text name="txtLASScore<%=objRS4("WaitListID")%>" size=5 maxlength=5 value="<%=objRS4("LASScore")%>" style='font:8pt Arial'></td>
								<td align="center"><input type=text name="txtComments<%=objRS4("WaitListID")%>" size=40 maxlength=250 value="<%=objRS4("Comments")%>" style='font:8pt Arial'></td>
								<td align="center"><Select name="txtStatus7Reason<%=objRS4("WaitListID")%>" style='font:8pt Arial'>
											<Option>
											<Option <%If objRS4("Status7Reason")="Candidate Cannot be Contacted" Then Response.Write "Selected"%>>Candidate Cannot be Contacted
											<Option <%If objRS4("Status7Reason")="Candidate Choice" Then Response.Write "Selected"%>>Candidate Choice
											<Option <%If objRS4("Status7Reason")="Candidate for Living Donor Tx Only" Then Response.Write "Selected"%>>Candidate for Living Donor Tx Only
											<Option <%If objRS4("Status7Reason")="Candidate Work-up Incomplete" Then Response.Write "Selected"%>>Candidate Work-up Incomplete
											<Option <%If objRS4("Status7Reason")="COVID-19 Precaution" Then Response.Write "Selected"%>>COVID-19 Precaution
											<Option <%If objRS4("Status7Reason")="Inappropriate Substance Use" Then Response.Write "Selected"%>>Inappropriate Substance Use
											<Option <%If objRS4("Status7Reason")="Insurance Issues" Then Response.Write "Selected"%>>Insurance Issues
											<Option <%If objRS4("Status7Reason")="Medical Non-compliance" Then Response.Write "Selected"%>>Medical Non-compliance
											<Option <%If objRS4("Status7Reason")="Physician/Surgeon Unavailable" Then Response.Write "Selected"%>>Physician/Surgeon Unavailable
											<Option <%If objRS4("Status7Reason")="Temporarily Too Sick" Then Response.Write "Selected"%>>Temporarily Too Sick
											<Option <%If objRS4("Status7Reason")="Temporarily Too Well" Then Response.Write "Selected"%>>Temporarily Too Well
											<Option <%If objRS4("Status7Reason")="Tx Pending" Then Response.Write "Selected"%>>Tx Pending
											<Option <%If objRS4("Status7Reason")="Tx'd-Removal Pending UNet Data Correction" Then Response.Write "Selected"%>>Tx'd-Removal Pending UNet Data Correction
											<Option <%If objRS4("Status7Reason")="Weight Currently Inappropriate for Tx" Then Response.Write "Selected"%>>Weight Currently Inappropriate for Tx
											</Select></td>
								<td align="center"><Select name="txtRemovalReason<%=objRS4("WaitListID")%>" style='font:8pt Arial'>
 										<Option>
 										<%If Len(objRS4("RemovalReason")) = 0 And Not objRS2("RemovedWait") Then%>
 											<Option value="">Patient MUST first be removed from UNOS waiting list!
										<%Else%>
 											<Option <%If objRS4("RemovalReason")="4 Deceased donor transplant, removed by transplanting center" Then Response.Write "Selected"%>>4 Deceased donor transplant, removed by transplanting center
											<Option <%If objRS4("RemovalReason")="6 Refused transplant" Then Response.Write "Selected"%>>6 Refused transplant
											<Option <%If objRS4("RemovalReason")="7 Transferred to another center" Then Response.Write "Selected"%>>7 Transferred to another center
											<Option <%If objRS4("RemovalReason")="8 Died" Then Response.Write "Selected"%>>8 Died
											<Option <%If objRS4("RemovalReason")="9 Other" Then Response.Write "Selected"%>>9 Other
											<Option <%If objRS4("RemovalReason")="10 Candidate listed in error" Then Response.Write "Selected"%>>10 Candidate listed in error
											<Option <%If objRS4("RemovalReason")="11 Candidate listed for Unacceptable antigens only" Then Response.Write "Selected"%>>11 Candidate listed for Unacceptable antigens only
											<Option <%If objRS4("RemovalReason")="12 Candidate condition improved, tx not needed" Then Response.Write "Selected"%>>12 Candidate condition improved, tx not needed
											<Option <%If objRS4("RemovalReason")="13 Candidate condition deteriorated, too sick for tx" Then Response.Write "Selected"%>>13 Candidate condition deteriorated, too sick for tx
											<Option <%If objRS4("RemovalReason")="14 Transplant at another center (multi-listed)" Then Response.Write "Selected"%>>14 Transplant at another center (multi-listed)
											<Option <%If objRS4("RemovalReason")="15 Living Donor tx, removed by transplanting center" Then Response.Write "Selected"%>>15 Living Donor tx, removed by transplanting center
											<Option <%If objRS4("RemovalReason")="18 Deceased Donor Emergency Tx" Then Response.Write "Selected"%>>18 Deceased Donor Emergency Tx
											<Option <%If objRS4("RemovalReason")="19 Deceased donor Multi-organ Tx" Then Response.Write "Selected"%>>19 Deceased donor Multi-organ Tx
											<Option <%If objRS4("RemovalReason")="20 Program inactive for 2+ years" Then Response.Write "Selected"%>>20 Program inactive for 2+ years
											<Option <%If objRS4("RemovalReason")="21 Patient died during Tx procedure" Then Response.Write "Selected"%>>21 Patient died during Tx procedure
											<Option <%If objRS4("RemovalReason")="22 Transplanted in another country" Then Response.Write "Selected"%>>22 Transplanted in another country
											<Option <%If objRS4("RemovalReason")="24 Unable to contact candidate" Then Response.Write "Selected"%>>24 Unable to contact candidate
 										<%End If%>
										</Select><input type=hidden name="oldRemovalReason<%=objRS4("WaitListID")%>" value="<%=objRS4("RemovalReason")%>"></td>
                                <%if Len(objRS4("SentDate"))>0 then  %>
                                <td align="center"><%=objRS4("SentDate")%></td>
                                <%else %>
                                <td align="center"><input type=text name="txtSentDate<%=objRS4("WaitListID")%>" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS4("SentDate")%>" style='font:8pt Arial'></td>
								 <%end if  %>
                                <%If objRS4("StartDate") = objRS3("LungFirstListed") Then%>
								    <td align=center nowrap><a href="../reports/LetterListedPatient.asp?WaitID=<%=objRS4("WaitListID")%>&Organ=Lung" target="report">Listed</a>
								    <br><a href="../reports/CovidPreTxInfoLetter.asp?ID=<%=Request("ID")%>" target="report">COVID-19 Info</a></td>
								    <td align=center><a href="../reports/LetterListedMD.asp?WaitID=<%=objRS4("WaitListID")%>&Organ=Lung" target="report">Listed</a></td>
								<%ElseIf objRS4("StartDate") = objRS1("LungHeartFirstListed") Then%>
								    <td align=center><a href="../reports/LetterListedPatient.asp?WaitID=<%=objRS4("WaitListID")%>&Organ=LungHeart" target="report">Listed</a></td>
								    <td align=center><a href="../reports/LetterListedMD.asp?WaitID=<%=objRS4("WaitListID")%>&Organ=LungHeart" target="report">Listed</a></td>
								<%Else%>
								    <td></td>
								    <td></td>
                                <%End If%>

							</tr>
							<%objRS4.MoveNext
							Loop%>
						</table>
						<%objRS4.Close
						Set objRS4 = Nothing
						objRS3.Close
						Set objRS3 = Nothing
						objRS1.Close
						Set objRS1 = Nothing
						%>
					<b>Pre Listing LAS Estimate:</b> <input type=text name=txtLASEst maxlength=6 size=5 value="<%If Len(objRS("LASEst")) > 0 Then Response.Write objRS("LASEst")%>" onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">
					<br><br><b>ABO Verified By:</b> <input type=text name="txtABOCheck1" size=20 value="<%=objRS("ABOCheck1")%>"> and <input type=text name="txtABOCheck2" size=20 value="<%=objRS("ABOCheck2")%>">
					<br><br><b>Caregiver/Patient Documents</b>
					<br><input type=checkbox name="txtNotifyCaregiverPlan" value=1 <%docUpload objRS("NotifyCaregiverPlan"),"Pre and Post-Op Care Plan"%>
					<br><input type=checkbox name="txtNotifyPatientContract" value=1 <%docUpload objRS("NotifyPatientContract"),"Patient Contract"%>
					<br><input type=checkbox name="txtNotifyCaregiverContract" value=1 <%docUpload objRS("NotifyCaregiverContract"),"Caregiver Contract"%>
					<br><input type=checkbox name="txtNotifyHealthcareDir" value=1 <%docUpload objRS("NotifyHealthcareDir"),"DPOA/Healthcare Directive"%>
					<br><input type=checkbox name="txtNotifyFlightPlan" value=1 <%docUpload objRS("NotifyFlightPlan"),"Flight Plan"%>
					<br><input type=checkbox name="txtNotifyFlightPlanNotReq" value=1 <%docUpload objRS("NotifyFlightPlanNotReq"),"Flight Plan Not Required"%>
					<br><br><b>Class Documents</b>
					<br><input type=checkbox name="txtNotifyPtAcknowlgt" value=1 <%docUpload objRS("NotifyPtAcknowlgt"),"Patient Acknowledgement"%>
					<br><input type=checkbox name="txtNotifySelectCriteria" value=1 <%docUpload objRS("NotifySelectCriteria"),"Selection Criteria"%>
					<br><input type=checkbox name="txtNotifyHigherStandardRisk" value=1 <%docUpload objRS("NotifyHigherStandardRisk"),"Higher than Standard Risk"%>
					<br><input type=checkbox name="txtNotifyEduAcknowledgement" value=1 <%docUpload objRS("NotifyEduAcknowledgement"),"Educational Document Acknowledgement"%>
					<br><input type=checkbox name="txtNotifySRTRData" value=1 <%docUpload objRS("NotifySRTRData"),"SRTR Data Report"%>
					<br><br><b>Antibiotic Plan</b>
					<br><input type=checkbox name="txtNotifyPerAntPlan" value=1 <%docUpload objRS("NotifyPerAntPlan"),"Perioperative Antibiotic Plan"%>
					<br><input type=checkbox name="txtNotifyPerAntPlanNotReq" value=1 <%docUpload objRS("NotifyPerAntPlanNotReq"),"Perioperative Antibiotic Plan Not Required"%>
					<br><input type=checkbox name="txtNotifyPerAntPlanAdded" value=1 <%docUpload objRS("NotifyPerAntPlanAdded"),"Perioperative Antibiotic Plan Added to Wait List"%>
					<br><br>
					<table border=1 cellpadding="1" cellspacing="0" style="font:10pt Arial">
					<tr>
					<td align=center><b>Ventilatory Support Device</td>
					<td align=center>Start</td>
					<td align=center>End</td>
					<td align=center>Site</td>
					<td align=center>Mobility</td>
					<td align=center>In Place at Tx</td>
					</tr>
					<tr>
					<td><Select name=txtNewVsd>
					<option value="">
					<option value="EcmoVA">EcmoVA
					<option value="EcmoVV">EcmoVV
					<option value="Mech">Invasive Mechanical
					</Select></td>
					<td><input type=text name=txtNewVsdStartDate size=9 onBlur="validate_date(this,'Start Date')" maxlength=10></td>
					<td><input type=text name=txtNewVsdEndDate size=9 onBlur="validate_date(this,'End Date')" maxlength=10></td>
					<td><input type=radio name=txtNewVsdSite value=Per>Peripheral <input type=radio name=txtNewVsdSite value=Cen>Central</td>
					<td><input type=radio name=txtNewVsdAmb value=Amb>Ambulatory <input type=radio name=txtNewVsdAmb value=Namb>Nonambulatory</td>
					<td align=center><input type=checkbox name=txtNewVsdInPlaceTx value=1></td>
					</tr>
					<%Set objRS1 = oConn.Execute("SELECT * FROM LungVsd WHERE ReferralID = " & Request.QueryString("Referral") & " ORDER BY VsdStartDate desc,VsdEndDate desc")
					Do While not objRS1.EOF%>
						<tr>
						<td><select name="txtVsd<%=objRS1("VsdID")%>">
						<option value="">
						<option <%If objRS1("Vsd") = "EcmoVA" Then Response.Write "selected"%> value="EcmoVA">EcmoVA
						<option <%If objRS1("Vsd") = "EcmoVV" Then Response.Write "selected"%> value="EcmoVV">EcmoVV
						<option <%If objRS1("Vsd") = "Mech" Then Response.Write "selected"%> value="Mech">Invasive Mechanical
						</Select></td>
						<td><input type=text name="txtVsdStartDate<%=objRS1("VsdID")%>" size=9 onBlur="validate_date(this,'Start Date')" maxlength=10 value="<%=objRS1("VsdStartDate")%>"></td>
						<td><input type=text name="txtVsdEndDate<%=objRS1("VsdID")%>" size=9 onBlur="validate_date(this,'End Date')" maxlength=10 value="<%=objRS1("VsdEndDate")%>"></td>
						<td>
						<input type=radio name="txtVsdSite<%=objRS1("VsdID")%>" <%If objRS1("VsdPerSite") Then Response.Write "checked"%> value=Per>Peripheral
						<input type=radio name="txtVsdSite<%=objRS1("VsdID")%>" <%If objRS1("VsdCenSite") Then Response.Write "checked"%> value=Cen>Central
						</td>
						<td>
						<input type=radio name="txtVsdAmb<%=objRS1("VsdID")%>" <%If objRS1("VsdAmbul") Then Response.Write "checked"%> value=Amb>Ambulatory
						<input type=radio name="txtVsdAmb<%=objRS1("VsdID")%>" <%If objRS1("VsdNonambul") Then Response.Write "checked"%> value=Namb>Nonambulatory
						</td>
						<td align=center><input type=checkbox name="txtVsdInPlaceTx<%=objRS1("VsdID")%>" <%If objRS1("VsdInPlaceTx") Then Response.Write "checked"%> value=1></td>
						</tr>
						<%objRS1.MoveNext
					Loop
					objRS1.Close
					Set objRS1 = Nothing%>
					</table>
					<!--table style='font:10pt Arial' border=0 cellpadding=2 cellspacing=0>
					<tr><td><b>Ventilatory Support Device:</td><td><select name=txtECMOMechVent onchange="DropDownChanged(this.value)">
					<option value="">None
					<option value="EcmoVA" <%If objRS("ECMOMechVent") = "EcmoVA" Then Response.Write "selected"%>>ECMO VA
					<option value="EcmoVV" <%If objRS("ECMOMechVent") = "EcmoVV" Then Response.Write "selected"%>>ECMO VV
					<option value="Mech" <%If objRS("ECMOMechVent") = "Mech" Then Response.Write "selected"%>>Invasive Mechanical
					</select> (since placed on waiting list)</td></tr><tr><td></td><td>
					<%If Mid(objRS("ECMOMechVent"),1,4) = "Ecmo" Then
						Response.Write "<div id='ecmo' style='display:block'>"
					Else
						Response.Write "<div id='ecmo' style='display:none'>"
					End If%>
					<input type=radio name=txtVentSite value=Per <%If objRS("VentPerSite") Then Response.Write "checked"%>>Peripheral Site
					<input type=radio name=txtVentSite value=Cen <%If objRS("VentCenSite") Then Response.Write "checked"%>>Central Site
					<br><input type=radio name=txtEcmoAmb value=Amb <%If objRS("VentEcmoAmbul") Then Response.Write "checked"%>>Ambulatory
					<input type=radio name=txtEcmoAmb value=Namb value=1 <%If objRS("VentEcmoNonambul") Then Response.Write "checked"%>>Nonambulatory
					<br><input type=checkbox name="txtVentEcmoInPlaceTx" value=1 <%If objRS("VentEcmoInPlaceTx") Then Response.Write "checked"%>>In place at the time of transplant.
					<br>Cannulation Date: <input type=text name=txtVentCanDate size=9 onBlur="validate_date(this,'Cannulation Date')" maxlength=10 value=<%=objRS("VentCanDate")%>>
					<br>Decannulation Date: <input type=text name=txtVentDecDate size=9 onBlur="validate_date(this,'Decannulation Date')" maxlength=10 value=<%=objRS("VentDecDate")%>>
					</div>
					<%If objRS("ECMOMechVent") = "Mech" Then
						Response.Write "<div id='mech' style='display:block'>"
					Else
						Response.Write "<div id='mech' style='display:none'>"
					End If%>
					<input type=radio name=txtMechAmb value=Amb <%If objRS("VentMechAmbul") Then Response.Write "checked"%>>Ambulatory
					<input type=radio name=txtMechAmb value=Namb value=1 <%If objRS("VentMechNonambul") Then Response.Write "checked"%>>Nonambulatory
					<br><input type=checkbox name="txtVentMechInPlaceTx" value=1 <%If objRS("VentMechInPlaceTx") Then Response.Write "checked"%>>In place at the time of transplant.
					<br>Intubation Date: <input type=text name=txtVentIntDate size=9 onBlur="validate_date(this,'Intubation Date')" maxlength=10 value=<%=objRS("VentIntDate")%>>
					<br>Extubation Date: <input type=text name=txtVentExtDate size=9 onBlur="validate_date(this,'Extubation Date')" maxlength=10 value=<%=objRS("VentExtDate")%>>
					</div></td></tr></table--><br>
					<b>Waiting List Comments</b>
					<table border=0 cellpadding=2 cellspacing=0 style="font:10pt Arial">
					<tr valign=top><td align=right>Clinical:</td><td><textarea rows=3 cols=65 name="txtWaitlistComment" style="font:10pt Arial"><%=objRS("WaitlistComment")%></textarea></td></tr>
					<tr valign=top><td align=right>Research:</td><td><textarea rows=3 cols=65 name="txtResearchComment" style="font:10pt Arial"><%=objRS("ResearchComment")%></textarea></td></tr>
					</table><br>
					<table style='font:10pt Arial' border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td>
							<%If FullAccess Then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%If Request("btnSubmit") = "Save" Then Response.Write "<font color=purple><b>Save Successful!</b></font>"
							End If%>
							</td>
						</tr>
					</table>
					</form>
					<%
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
			ElseIf objRS2("PatientType")="Donor" or objRS2("PatientType")="Outside Tx" Then%>
			<p>Not available</p>
		<%End If

		Sub validateDttm(dttm)
		  If Len(Trim(dttm)) < 8 Then
		    Response.Write "<font color=red><b>Invalid Date: " & dttm
		    Response.End
		  End If
		  On Error Resume Next
		  dttm = CDate(dttm)
		  If Err.Number <> 0 Then
		    Response.Write "<font color=red><b>Invalid Date: " & dttm
		    Response.End
		  End If
		  On Error Goto 0
		End Sub

		Sub docUpload(received,docType)
		  If received Then Response.Write "checked"
		  Response.Write ">" & docType
		  If received Then
			Set rs = oConn.Execute("SELECT DocID,DocSrc,DocDt,updDt,updBy" & _
			" FROM Docs" & _
			" WHERE PatientID = " & Request.QueryString("ID") & _
			" AND DocType = '" & docType & "'" & _
			" ORDER BY updDt desc")
			If Not rs.EOF Then
				Response.Write "&nbsp;&nbsp;<a href=" & Session("max2url") & "lung/docDownload.aspx?ID=" & Request.QueryString("ID") & "&docId=" & rs("DocID") & " target=doc><u>Doc uploaded " & rs("updDt") & " by " & rs("updBy") & "</u></a>" & _
				"&nbsp;&nbsp;<a href='" & Session("max2url") & "lung/docUpload.aspx?refUpload=1&ID=" & Request.QueryString("ID") & "&docId=" & rs("DocID") & "&DocDt=" & rs("DocDt") & "&docType=" & docType & "&docSrc=" & rs("DocSrc") & "'><font size=1 color=black><u>amend</u></font></a>"
			Else
				Response.Write "&nbsp;&nbsp;<a href='" & Session("max2url") & "lung/docUpload.aspx?refUpload=1&ID=" & Request.QueryString("ID") & "&docId=&DocDt=" & Date & "&docType=" & docType & "&docSrc=UWMC'><font size=1><u>upload doc</u></font></a>"
			End If
			rs.Close
			Set rs = Nothing
		  End If
		End Sub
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
